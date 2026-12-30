import SE.CommonGround

/-!
# Neutrality Check

Given a framework, written as a finite list of statements, and a finite vocabulary,
`diagnose` gives one of three answers:

* `inconsistent`: no valuation satisfies the framework.
* `neutral`: the framework is neutral on the vocabulary.
* `notNeutral evidence`: the framework is consistent, and it rules out the
  combination in `evidence`. Nothing in the evidence is spare.

The check tries every combination, so its work doubles with each atom.
It is meant to be small and certain, as a reference for testing faster programs.

This is an exploration. It is not part of a theory, and CI does not build it.
-/

set_option autoImplicit false

namespace Exploration.NeutralityCheck

open SE.CommonGround.Logic
open SE.CommonGround.Scope

variable {Atom : Type}

/-! ## The program -/

/-- The answers. Evidence pairs an atom with the truth value it has in the combination. -/
inductive Diagnosis (Atom : Type) where
  | inconsistent
  | neutral
  | notNeutral (evidence : List (Atom × Bool))
  deriving Repr, DecidableEq

/-- The atoms that occur in a formula. -/
def atomsOf : Formula Atom → List Atom
  | .atom a => [a]
  | .bot => []
  | .neg f => atomsOf f
  | .conj f g => atomsOf f ++ atomsOf g

/-- Every way to choose which of the listed atoms are true. -/
def choices : List Atom → List (List Atom)
  | [] => [[]]
  | a :: atoms => choices atoms ++ (choices atoms).map (a :: ·)

variable [DecidableEq Atom]

/-- Whether a formula is true when exactly the listed atoms are true. -/
def evalList (trueAtoms : List Atom) : Formula Atom → Bool
  | .atom a => decide (a ∈ trueAtoms)
  | .bot => false
  | .neg f => !evalList trueAtoms f
  | .conj f g => evalList trueAtoms f && evalList trueAtoms g

/-- Whether the framework rules out a combination, found by trying every choice. -/
def rulesOut (framework : List (Formula Atom)) (combination : List (Atom × Bool)) : Bool :=
  !(choices (framework.flatMap atomsOf ++ combination.map Prod.fst)).any fun t =>
    framework.all (evalList t) && combination.all fun p => decide (p.1 ∈ t) == p.2

/-- Drop each part of the combination that is not needed to rule it out. -/
def trim (framework : List (Formula Atom)) :
    List (Atom × Bool) → List (Atom × Bool) → List (Atom × Bool)
  | kept, [] => kept
  | kept, p :: rest =>
    if rulesOut framework (kept ++ rest) then trim framework kept rest
    else trim framework (kept ++ [p]) rest

/-- Every combination of truth values for the vocabulary. -/
def combinations (vocabulary : List Atom) : List (List (Atom × Bool)) :=
  (choices vocabulary).map fun t => vocabulary.map fun a => (a, decide (a ∈ t))

/-- Diagnose a framework on a vocabulary. -/
def diagnose (vocabulary : List Atom) (framework : List (Formula Atom)) : Diagnosis Atom :=
  if rulesOut framework [] then .inconsistent
  else
    match (combinations vocabulary).find? (rulesOut framework) with
    | none => .neutral
    | some combination => .notNeutral (trim framework [] combination)

/-! ## Running it

Each input line holds a vocabulary and then the statements, separated by semicolons:
`a b; ~ & a b` is the vocabulary `a b` and the statement "not both a and b".
Statements put the operation first: `~` for not, `&` for and, and `!` for the contradiction.
Atoms are written with letters, digits, `_`, and `-`.

The answer names each atom that a statement uses and the vocabulary does not hold.
Such atoms are allowed, but a misspelled one could make a framework look neutral.
-/

/-- Whether a word can name an atom. -/
def isName (s : String) : Bool :=
  s ≠ "" && s.all fun c => c.isAlphanum || c = '_' || c = '-'

/-- Read one formula, and return it with the unread words. -/
def readFormula : Nat → List String → Option (Formula String × List String)
  | 0, _ => none
  | _, [] => none
  | _ + 1, "!" :: rest => some (.bot, rest)
  | n + 1, "~" :: rest => (readFormula n rest).map fun (f, rest) => (.neg f, rest)
  | n + 1, "&" :: rest => do
    let (f, rest) ← readFormula n rest
    let (g, rest) ← readFormula n rest
    return (.conj f g, rest)
  | _ + 1, a :: rest => if isName a then some (.atom a, rest) else none

/-- The words of a line. -/
def words (s : String) : List String :=
  ((s.replace "\t" " ").splitOn " ").filter (· ≠ "")

/-- The atoms that the statements use and the vocabulary does not hold. -/
def outside (vocabulary : List String) (framework : List (Formula String)) : List String :=
  ((framework.flatMap atomsOf).filter (· ∉ vocabulary)).eraseDups

/-- Diagnose one input line. A line that cannot be read gives `unreadable`. -/
def answer (line : String) : String :=
  match line.splitOn ";" with
  | [] => "unreadable"
  | vocabulary :: statements =>
    let read (s : String) : Option (Formula String) :=
      match readFormula (words s).length (words s) with
      | some (f, []) => some f
      | _ => none
    match (words vocabulary).all isName, statements.mapM read with
    | true, some framework =>
      let diagnosis := match diagnose (words vocabulary) framework with
        | .inconsistent => "inconsistent"
        | .neutral => "neutral"
        | .notNeutral evidence =>
          "notNeutral" ++ String.join (evidence.map fun (a, b) => s!" {a}={if b then 1 else 0}")
      match outside (words vocabulary) framework with
      | [] => diagnosis
      | atoms => s!"{diagnosis}; outside the vocabulary: {" ".intercalate atoms}"
    | _, _ => "unreadable"

/-! ## What the answers mean -/

/-- The set that holds exactly the listed items. -/
def listed {α : Type} (l : List α) : MathlibMini.Set α := MathlibMini.Set.ofPredicate (· ∈ l)

/-- A valuation gives each atom of the combination its stated truth value. -/
def Matches (w : Valuation Atom) (combination : List (Atom × Bool)) : Prop :=
  ∀ p ∈ combination, (w p.1 ↔ p.2 = true)

/-- Some valuation satisfies the framework and matches the combination. -/
def Allows (framework : List (Formula Atom)) (combination : List (Atom × Bool)) : Prop :=
  ∃ w : Valuation Atom, Satisfies w (listed framework) ∧ Matches w combination

/-! ## The proofs -/

omit [DecidableEq Atom] in
theorem mem_listed {α : Type} {l : List α} {a : α} : a ∈ listed l ↔ a ∈ l :=
  MathlibMini.Set.mem_ofPredicate_iff

omit [DecidableEq Atom] in
theorem satisfies_listed {w : Valuation Atom} {framework : List (Formula Atom)} :
    Satisfies w (listed framework) ↔ ∀ f ∈ framework, eval w f :=
  ⟨fun h f hf => h f (mem_listed.mpr hf), fun h f hf => h f (mem_listed.mp hf)⟩

omit [DecidableEq Atom] in
/-- Every valuation agrees with one of the choices on the listed atoms. -/
theorem exists_choice (w : Valuation Atom) : ∀ atoms : List Atom,
    ∃ t ∈ choices atoms, ∀ a ∈ atoms, (a ∈ t ↔ w a) ∧ ∀ b ∈ t, b ∈ atoms ∧ w b := by
  intro atoms
  suffices h : ∃ t ∈ choices atoms, ∀ a, a ∈ t ↔ a ∈ atoms ∧ w a by
    obtain ⟨t, ht, h⟩ := h
    exact ⟨t, ht, fun a ha => ⟨(h a).trans (and_iff_right ha), fun b hb => (h b).mp hb⟩⟩
  induction atoms with
  | nil => exact ⟨[], List.mem_singleton.mpr rfl, fun a => by simp⟩
  | cons b atoms ih =>
    obtain ⟨t, ht, h⟩ := ih
    by_cases hb : w b
    · refine ⟨b :: t, List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨t, ht, rfl⟩)), fun a => ?_⟩
      rw [List.mem_cons, List.mem_cons, h]
      constructor
      · rintro (rfl | ⟨h1, h2⟩)
        · exact ⟨Or.inl rfl, hb⟩
        · exact ⟨Or.inr h1, h2⟩
      · rintro ⟨rfl | h1, h2⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨h1, h2⟩
    · refine ⟨t, List.mem_append.mpr (Or.inl ht), fun a => ?_⟩
      rw [List.mem_cons, h]
      constructor
      · exact fun ⟨h1, h2⟩ => ⟨Or.inr h1, h2⟩
      · rintro ⟨rfl | h1, h2⟩
        · exact (hb h2).elim
        · exact ⟨h1, h2⟩

/-- Evaluating with a list agrees with `eval` when the list agrees with the valuation. -/
theorem evalList_iff {t : List Atom} {w : Valuation Atom} : ∀ f : Formula Atom,
    (∀ a ∈ atomsOf f, (a ∈ t ↔ w a)) → (evalList t f = true ↔ eval w f)
  | .atom a, h => by
    simpa [evalList, eval] using h a List.mem_cons_self
  | .bot, _ => by simp [evalList, eval]
  | .neg f, h => by
    have := evalList_iff f h
    simp only [evalList, eval, Bool.not_eq_true', ← this, Bool.not_eq_true]
  | .conj f g, h => by
    have hf := evalList_iff f fun a ha => h a (List.mem_append.mpr (Or.inl ha))
    have hg := evalList_iff g fun a ha => h a (List.mem_append.mpr (Or.inr ha))
    simp only [evalList, eval, Bool.and_eq_true, hf, hg]

/-- `rulesOut` is right: it says yes exactly when no valuation allows the combination. -/
theorem rulesOut_iff (framework : List (Formula Atom)) (combination : List (Atom × Bool)) :
    rulesOut framework combination = true ↔ ¬ Allows framework combination := by
  have key : ((choices (framework.flatMap atomsOf ++ combination.map Prod.fst)).any fun t =>
      framework.all (evalList t) && combination.all fun p => decide (p.1 ∈ t) == p.2) = true ↔
        Allows framework combination := by
    simp only [List.any_eq_true, Bool.and_eq_true, List.all_eq_true, beq_iff_eq]
    constructor
    · rintro ⟨t, _, hf, hc⟩
      refine ⟨(· ∈ t), satisfies_listed.mpr fun f h =>
        (evalList_iff f fun _ _ => Iff.rfl).mp (hf f h), fun p hp => ?_⟩
      rw [← hc p hp, decide_eq_true_eq]
    · rintro ⟨w, hf, hc⟩
      obtain ⟨t, ht, h⟩ := exists_choice w (framework.flatMap atomsOf ++ combination.map Prod.fst)
      refine ⟨t, ht, fun f hfm => ?_, fun p hp => ?_⟩
      · refine (evalList_iff f fun a ha => (h a ?_).1).mpr (satisfies_listed.mp hf f hfm)
        exact List.mem_append.mpr (Or.inl (List.mem_flatMap.mpr ⟨f, hfm, ha⟩))
      · have hp' := (h p.1 (List.mem_append.mpr
          (Or.inr (List.mem_map.mpr ⟨p, hp, rfl⟩)))).1.trans (hc p hp)
        cases hb : p.2 <;> simp [hb] at hp' ⊢ <;> exact hp'
  rw [rulesOut, Bool.not_eq_true', ← key, Bool.not_eq_true]

omit [DecidableEq Atom] in
/-- Whatever allows a combination allows each part of it. -/
theorem Allows.mono {framework : List (Formula Atom)} {c d : List (Atom × Bool)}
    (h : Allows framework c) (hsub : ∀ p ∈ d, p ∈ c) : Allows framework d :=
  h.imp fun _ hw => ⟨hw.1, fun p hp => hw.2 p (hsub p hp)⟩

/-- Trimming keeps the combination ruled out, uses only its parts, and leaves nothing spare. -/
theorem trim_spec (framework : List (Formula Atom)) : ∀ rest kept : List (Atom × Bool),
    ¬ Allows framework (kept ++ rest) →
    (∀ p ∈ kept, ∀ d : List (Atom × Bool), (∀ q ∈ d, q ∈ kept ++ rest ∧ q ≠ p) →
      Allows framework d) →
    ¬ Allows framework (trim framework kept rest) ∧
      (∀ p ∈ trim framework kept rest, p ∈ kept ++ rest) ∧
      ∀ p ∈ trim framework kept rest, ∀ d : List (Atom × Bool),
        (∀ q ∈ d, q ∈ trim framework kept rest ∧ q ≠ p) → Allows framework d := by
  intro rest
  induction rest with
  | nil =>
    intro kept hno hmin
    simp only [List.append_nil] at hno hmin
    simpa only [trim, List.append_nil] using ⟨hno, fun _ hp => hp, hmin⟩
  | cons p rest ih =>
    intro kept hno hmin
    have hsub : ∀ q ∈ kept ++ rest, q ∈ kept ++ p :: rest := fun q hq =>
      (List.mem_append.mp hq).elim (fun h => List.mem_append.mpr (Or.inl h))
        fun h => List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ h))
    by_cases hr : rulesOut framework (kept ++ rest) = true
    · rw [trim, ite_eq_left hr]
      obtain ⟨h1, h2, h3⟩ := ih kept ((rulesOut_iff _ _).mp hr) fun q hq d hd =>
        hmin q hq d fun x hx => ⟨hsub x (hd x hx).1, (hd x hx).2⟩
      exact ⟨h1, fun q hq => hsub q (h2 q hq), h3⟩
    · have hallows : Allows framework (kept ++ rest) :=
        Classical.byContradiction fun h => hr ((rulesOut_iff _ _).mpr h)
      have hassoc : (kept ++ [p]) ++ rest = kept ++ p :: rest := by simp
      rw [trim, ite_eq_right hr]
      have := ih (kept ++ [p]) (hassoc ▸ hno) fun q hq d hd => by
        rw [hassoc] at hd
        rcases List.mem_append.mp hq with hq | hq
        · exact hmin q hq d hd
        · have hqp := List.mem_singleton.mp hq
          refine hallows.mono fun x hx => ?_
          obtain ⟨hx1, hx2⟩ := hd x hx
          rcases List.mem_append.mp hx1 with h | h
          · exact List.mem_append.mpr (Or.inl h)
          · exact (List.mem_cons.mp h).elim (fun e => (hx2 (e.trans hqp.symm)).elim)
              fun h => List.mem_append.mpr (Or.inr h)
      rwa [hassoc] at this

/-- The program finds no combination exactly when the framework is neutral. -/
theorem find_eq_none_iff (vocabulary : List Atom) (framework : List (Formula Atom)) :
    (combinations vocabulary).find? (rulesOut framework) = none ↔
      NeutralOn (listed vocabulary) (listed framework) := by
  simp only [combinations, List.find?_eq_none, List.mem_map, forall_exists_index, and_imp,
    forall_apply_eq_imp_iff₂, rulesOut_iff, Classical.not_not]
  constructor
  · intro h u
    obtain ⟨t, ht, hagree⟩ := exists_choice u vocabulary
    obtain ⟨w, hw, hm⟩ := h t ht
    refine ⟨w, hw, fun a ha => ?_⟩
    have ha := mem_listed.mp ha
    have := hm (a, decide (a ∈ t)) (List.mem_map.mpr ⟨a, ha, rfl⟩)
    exact this.trans (decide_eq_true_iff.trans (hagree a ha).1)
  · intro h t _
    obtain ⟨w, hw, hagree⟩ := h (· ∈ t)
    refine ⟨w, hw, fun p hp => ?_⟩
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hp
    exact (hagree a (mem_listed.mpr ha)).trans decide_eq_true_iff.symm

omit [DecidableEq Atom] in
theorem allows_nil {framework : List (Formula Atom)} :
    Allows framework [] ↔ ∃ w : Valuation Atom, Satisfies w (listed framework) :=
  exists_congr fun _ => and_iff_left fun _ hp => (by cases hp)

/-- The answer is `inconsistent` exactly when no valuation satisfies the framework. -/
theorem diagnose_eq_inconsistent_iff (vocabulary : List Atom) (framework : List (Formula Atom)) :
    diagnose vocabulary framework = .inconsistent ↔
      ¬ ∃ w : Valuation Atom, Satisfies w (listed framework) := by
  rw [← allows_nil, ← rulesOut_iff]
  unfold diagnose
  split
  · next h => exact ⟨fun _ => h, fun _ => rfl⟩
  · next h => refine ⟨fun he => ?_, fun he => (h he).elim⟩; split at he <;> cases he

/-- The answer is `neutral` exactly when the framework is neutral on the vocabulary. -/
theorem diagnose_eq_neutral_iff (vocabulary : List Atom) (framework : List (Formula Atom)) :
    diagnose vocabulary framework = .neutral ↔
      NeutralOn (listed vocabulary) (listed framework) := by
  rw [← find_eq_none_iff]
  unfold diagnose
  split
  · next h =>
    refine ⟨fun he => (by cases he), fun he => ?_⟩
    obtain ⟨w, hw, _⟩ := (find_eq_none_iff vocabulary framework).mp he fun _ => True
    exact ((rulesOut_iff _ _).mp h (allows_nil.mpr ⟨w, hw⟩)).elim
  · split
    · next h => exact ⟨fun _ => h, fun _ => rfl⟩
    · next h => exact ⟨fun he => (by cases he), fun he => (by rw [h] at he; cases he)⟩

/--
When the answer is `notNeutral`, the framework is consistent and not neutral, and
the evidence is sound: it uses only the vocabulary, some valuation matches it,
the framework rules it out, and leaving out any one part makes it allowed.
-/
theorem of_diagnose_eq_notNeutral {vocabulary : List Atom} {framework : List (Formula Atom)}
    {evidence : List (Atom × Bool)} (h : diagnose vocabulary framework = .notNeutral evidence) :
    (∃ w : Valuation Atom, Satisfies w (listed framework)) ∧
      ¬ NeutralOn (listed vocabulary) (listed framework) ∧
      (∀ p ∈ evidence, p.1 ∈ vocabulary) ∧
      (∃ w : Valuation Atom, Matches w evidence) ∧
      ¬ Allows framework evidence ∧
      ∀ p ∈ evidence, ∀ part : List (Atom × Bool),
        (∀ q ∈ part, q ∈ evidence ∧ q ≠ p) → Allows framework part := by
  refine ⟨Classical.byContradiction fun hn => ?_, fun hn => ?_, ?_⟩
  · rw [(diagnose_eq_inconsistent_iff _ _).mpr hn] at h; cases h
  · rw [(diagnose_eq_neutral_iff _ _).mpr hn] at h; cases h
  · unfold diagnose at h
    split at h
    · cases h
    · split at h
      · cases h
      · next combination hfind =>
        cases h
        have hout := (rulesOut_iff _ _).mp (List.find?_some hfind)
        obtain ⟨t, _, rfl⟩ := List.mem_map.mp (List.mem_of_find?_eq_some hfind)
        obtain ⟨h1, h2, h3⟩ := trim_spec framework _ [] hout fun p hp => (by cases hp)
        refine ⟨fun p hp => ?_, ⟨(· ∈ t), fun p hp => ?_⟩, h1, h3⟩
        · obtain ⟨a, ha, rfl⟩ := List.mem_map.mp (h2 p hp)
          exact ha
        · obtain ⟨a, _, rfl⟩ := List.mem_map.mp (h2 p hp)
          exact decide_eq_true_iff.symm

/-- A consistent framework that is not neutral always gets evidence. -/
theorem exists_diagnose_eq_notNeutral_iff (vocabulary : List Atom)
    (framework : List (Formula Atom)) :
    (∃ evidence, diagnose vocabulary framework = .notNeutral evidence) ↔
      (∃ w : Valuation Atom, Satisfies w (listed framework)) ∧
        ¬ NeutralOn (listed vocabulary) (listed framework) := by
  refine ⟨fun ⟨_, h⟩ => ⟨(of_diagnose_eq_notNeutral h).1, (of_diagnose_eq_notNeutral h).2.1⟩, ?_⟩
  rintro ⟨hs, hn⟩
  cases h : diagnose vocabulary framework with
  | inconsistent => exact ((diagnose_eq_inconsistent_iff _ _).mp h hs).elim
  | neutral => exact (hn ((diagnose_eq_neutral_iff _ _).mp h)).elim
  | notNeutral evidence => exact ⟨evidence, rfl⟩

end Exploration.NeutralityCheck

/-- Diagnose each line of a file. -/
def main (arguments : List String) : IO UInt32 := do
  if arguments.isEmpty then
    IO.eprintln "Name one or more files to check."
    return 2
  for file in arguments do
    for line in ← IO.FS.lines file do
      IO.println (Exploration.NeutralityCheck.answer line)
  return 0
