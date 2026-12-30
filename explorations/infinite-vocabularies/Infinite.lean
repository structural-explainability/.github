import SE.StructuralExplainability

/-!
# Infinite Vocabularies

Structural Explainability proves that a satisfiable framework is neutral on a FINITE
vocabulary exactly when it leaves undetermined every formula over the vocabulary
that logic alone does not settle. This draft removes the word "finite".

The proof has three parts:

1. Grow a set of formulas as far as possible while each finite part stays satisfiable.
2. Compactness: if each finite part of a theory is satisfiable, the theory is satisfiable.
3. The two results, for any vocabulary.

This is an exploration. It is not part of a theory, and CI does not build it.
-/

set_option autoImplicit false

namespace Exploration.InfiniteVocabularies

open SE.CommonGround.Logic
open SE.CommonGround.Scope
open SE.StructuralAssurability
open SE.StructuralExplainability

universe u v w x

variable {Atom : Type u}

/-! ## Part 1. Grow as far as possible -/

/-- Each finite part, written as a list, is satisfiable. -/
def FinitelySatisfiable (T : Formula Atom → Prop) : Prop :=
  ∀ l : List (Formula Atom), (∀ f ∈ l, T f) → ∃ v, ∀ f ∈ l, eval v f

/-- `T` with one more formula. -/
def add (T : Formula Atom → Prop) (f : Formula Atom) : Formula Atom → Prop :=
  fun g => T g ∨ g = f

open Classical in
/-- Add one new formula if some new formula can be added. Otherwise change nothing. -/
noncomputable def next (T : Formula Atom → Prop) : Formula Atom → Prop :=
  if h : ∃ f, ¬ T f ∧ FinitelySatisfiable (add T f) then add T h.choose else T

/-- The stages reached from `T₀` by adding formulas and collecting earlier stages. -/
inductive Stage (T₀ : Formula Atom → Prop) : (Formula Atom → Prop) → Prop
  | next (T) : Stage T₀ T → Stage T₀ (next T)
  | union (A : (Formula Atom → Prop) → Prop) : (∀ T, A T → Stage T₀ T) →
      Stage T₀ fun f => T₀ f ∨ ∃ T, A T ∧ T f

theorem le_next (T : Formula Atom → Prop) : ∀ f, T f → next T f := by
  intro f hf
  unfold next
  split
  · exact Or.inl hf
  · exact hf

theorem start_le {T₀ T : Formula Atom → Prop} (h : Stage T₀ T) : ∀ f, T₀ f → T f := by
  induction h with
  | next T _ ih => exact fun f hf => le_next T f (ih f hf)
  | union A _ _ => exact fun f hf => Or.inl hf

theorem ext {S T : Formula Atom → Prop} (h : ∀ f, S f → T f) (h' : ∀ f, T f → S f) : S = T :=
  funext fun f => propext ⟨h f, h' f⟩

/-- Every stage strictly below `C` has its next stage inside `C`. -/
def Tidy (T₀ C : Formula Atom → Prop) : Prop :=
  ∀ S, Stage T₀ S → (∀ f, S f → C f) → S ≠ C → ∀ f, next S f → C f

theorem below_or_above {T₀ C : Formula Atom → Prop} (hC : Stage T₀ C) (ht : Tidy T₀ C)
    {S : Formula Atom → Prop} (hS : Stage T₀ S) :
    (∀ f, S f → C f) ∨ (∀ f, next C f → S f) := by
  induction hS with
  | next S hS ih =>
    rcases ih with h | h
    · by_cases he : S = C
      · exact Or.inr (he ▸ fun _ hf => hf)
      · exact Or.inl (ht S hS h he)
    · exact Or.inr fun f hf => le_next S f (h f hf)
  | union A _ ih =>
    by_cases h : ∃ T, A T ∧ ∀ f, next C f → T f
    · obtain ⟨T, hT, hle⟩ := h
      exact Or.inr fun f hf => Or.inr ⟨T, hT, hle f hf⟩
    · refine Or.inl fun f hf => ?_
      rcases hf with hf | ⟨T, hT, hf⟩
      · exact start_le hC f hf
      · exact (ih T hT).elim (fun h' => h' f hf) fun h' => (h ⟨T, hT, h'⟩).elim

theorem tidy {T₀ C : Formula Atom → Prop} (hC : Stage T₀ C) : Tidy T₀ C := by
  induction hC with
  | next C hC ih =>
    intro S hS hle hne
    rcases below_or_above hC ih hS with h | h
    · by_cases he : S = C
      · exact he ▸ fun _ hf => hf
      · exact fun f hf => le_next C f (ih S hS h he f hf)
    · exact (hne (ext hle h)).elim
  | union A hA ih =>
    intro S hS hle hne
    have hex : ∃ T, A T ∧ ∀ f, S f → T f := by
      apply Classical.byContradiction
      intro hno
      refine hne (ext hle fun f hf => ?_)
      rcases hf with hf | ⟨T, hT, hf⟩
      · exact start_le hS f hf
      · rcases below_or_above (hA T hT) (ih T hT) hS with h | h
        · exact (hno ⟨T, hT, h⟩).elim
        · exact h f (le_next T f hf)
    obtain ⟨T, hT, hST⟩ := hex
    by_cases he : S = T
    · subst he
      rcases below_or_above hS (ih S hT) (Stage.union A hA) with h | h
      · exact (hne (ext hle h)).elim
      · exact h
    · exact fun f hf => Or.inr ⟨T, hT, ih T hT S hS hST he f hf⟩

/-- Any two stages are nested. -/
theorem nested {T₀ S T : Formula Atom → Prop} (hS : Stage T₀ S) (hT : Stage T₀ T) :
    (∀ f, S f → T f) ∨ (∀ f, T f → S f) :=
  (below_or_above hT (tidy hT) hS).imp id fun h f hf => h f (le_next T f hf)

/-- Every stage keeps each finite part satisfiable. -/
theorem finitelySatisfiable_of_stage {T₀ T : Formula Atom → Prop}
    (h₀ : FinitelySatisfiable T₀) (h : Stage T₀ T) : FinitelySatisfiable T := by
  induction h with
  | next T _ ih =>
    unfold next
    split
    · next h => exact h.choose_spec.2
    · exact ih
  | union A hA ih =>
    intro l hl
    -- A finite list lies inside one stage, because stages are nested.
    have hone : (∀ f ∈ l, T₀ f) ∨ ∃ T, A T ∧ ∀ f ∈ l, T f := by
      clear ih
      induction l with
      | nil => exact Or.inl fun f hf => (by cases hf)
      | cons g l ihl =>
        have hg := hl g List.mem_cons_self
        rcases ihl fun f hf => hl f (List.mem_cons_of_mem _ hf) with h | ⟨T, hT, h⟩
        · rcases hg with hg | ⟨U, hU, hg⟩
          · exact Or.inl fun f hf => (List.mem_cons.mp hf).elim (fun e => e ▸ hg) (h f)
          · exact Or.inr ⟨U, hU, fun f hf => (List.mem_cons.mp hf).elim (fun e => e ▸ hg)
              fun hf => start_le (hA U hU) f (h f hf)⟩
        · rcases hg with hg | ⟨U, hU, hg⟩
          · exact Or.inr ⟨T, hT, fun f hf => (List.mem_cons.mp hf).elim
              (fun e => e ▸ start_le (hA T hT) g hg) (h f)⟩
          · rcases nested (hA T hT) (hA U hU) with hle | hle
            · exact Or.inr ⟨U, hU, fun f hf => (List.mem_cons.mp hf).elim (fun e => e ▸ hg)
                fun hf => hle f (h f hf)⟩
            · exact Or.inr ⟨T, hT, fun f hf => (List.mem_cons.mp hf).elim
                (fun e => e ▸ hle g hg) (h f)⟩
    rcases hone with h | ⟨T, hT, h⟩
    · exact h₀ l h
    · exact ih T hT l h

/-- A largest extension exists: nothing more can be added to it. -/
theorem exists_largest {T₀ : Formula Atom → Prop} (h₀ : FinitelySatisfiable T₀) :
    ∃ M : Formula Atom → Prop, (∀ f, T₀ f → M f) ∧ FinitelySatisfiable M ∧
      ∀ f, FinitelySatisfiable (add M f) → M f := by
  have hM : Stage T₀ fun f => T₀ f ∨ ∃ T, Stage T₀ T ∧ T f := Stage.union _ fun _ h => h
  refine ⟨_, start_le hM, finitelySatisfiable_of_stage h₀ hM, fun f hf => ?_⟩
  apply Classical.byContradiction
  intro hnot
  have hex : ∃ f, ¬ (T₀ f ∨ ∃ T, Stage T₀ T ∧ T f) ∧
      FinitelySatisfiable (add (fun f => T₀ f ∨ ∃ T, Stage T₀ T ∧ T f) f) := ⟨f, hnot, hf⟩
  refine hex.choose_spec.1 (Or.inr ⟨_, Stage.next _ hM, ?_⟩)
  unfold next
  rw [dite_eq_left hex]
  exact Or.inr rfl

/-! ## Part 2. Compactness -/

/-- If each finite part of a theory is satisfiable, the whole theory is satisfiable. -/
theorem compactness {T₀ : Formula Atom → Prop} (h₀ : FinitelySatisfiable T₀) :
    ∃ v, ∀ f, T₀ f → eval v f := by
  obtain ⟨M, hle, hM, hmax⟩ := exists_largest h₀
  -- A formula left out of `M` conflicts with some finite part of `M`.
  have hout : ∀ f, ¬ M f → ∃ l : List (Formula Atom), (∀ g ∈ l, M g) ∧
      ∀ v, (∀ g ∈ l, eval v g) → ¬ eval v f := by
    intro f hf
    apply Classical.byContradiction
    intro hno
    refine hf (hmax f fun l hl => ?_)
    -- Separate the listed formulas that are in `M` from the copies of `f`.
    have hsplit : ∃ k : List (Formula Atom), (∀ g ∈ k, M g) ∧
        ∀ v, (∀ g ∈ k, eval v g) → eval v f → ∀ g ∈ l, eval v g := by
      clear hno
      induction l with
      | nil => exact ⟨[], fun g hg => (by cases hg), fun _ _ _ g hg => (by cases hg)⟩
      | cons a l ih =>
        obtain ⟨k, hk, hv⟩ := ih fun g hg => hl g (List.mem_cons_of_mem _ hg)
        rcases hl a List.mem_cons_self with ha | ha
        · refine ⟨a :: k, fun g hg => (List.mem_cons.mp hg).elim (fun e => e ▸ ha) (hk g),
            fun v h hf g hg => ?_⟩
          rcases List.mem_cons.mp hg with rfl | hg
          · exact h g List.mem_cons_self
          · exact hv v (fun g hg => h g (List.mem_cons_of_mem _ hg)) hf g hg
        · refine ⟨k, hk, fun v h hf g hg => ?_⟩
          rcases List.mem_cons.mp hg with rfl | hg
          · exact ha ▸ hf
          · exact hv v h hf g hg
    obtain ⟨k, hk, hv⟩ := hsplit
    apply Classical.byContradiction
    intro hunsat
    exact hno ⟨k, hk, fun v h he => hunsat ⟨v, hv v h he⟩⟩
  -- So `M` contains everything that a finite part of it guarantees.
  have hclosed : ∀ f (l : List (Formula Atom)), (∀ g ∈ l, M g) →
      (∀ v, (∀ g ∈ l, eval v g) → eval v f) → M f := by
    intro f l hl himp
    apply Classical.byContradiction
    intro hf
    obtain ⟨k, hk, hno⟩ := hout f hf
    obtain ⟨v, hv⟩ := hM (l ++ k) fun g hg => (List.mem_append.mp hg).elim (hl g) (hk g)
    exact hno v (fun g hg => hv g (List.mem_append.mpr (Or.inr hg)))
      (himp v fun g hg => hv g (List.mem_append.mpr (Or.inl hg)))
  -- Read a valuation from `M`. It makes true exactly the formulas in `M`.
  have htruth : ∀ f, eval (fun a => M (.atom a)) f ↔ M f := by
    intro f
    induction f with
    | atom a => exact Iff.rfl
    | bot =>
      refine ⟨fun h => h.elim, fun h => ?_⟩
      obtain ⟨v, hv⟩ := hM [.bot] fun g hg => List.mem_singleton.mp hg ▸ h
      exact hv _ List.mem_cons_self
    | neg f ih =>
      rw [eval_neg, ih]
      constructor
      · intro hf
        obtain ⟨l, hl, hno⟩ := hout f hf
        exact hclosed _ l hl hno
      · intro hn hf
        obtain ⟨v, hv⟩ := hM [.neg f, f] fun g hg => by
          rcases List.mem_cons.mp hg with rfl | hg
          · exact hn
          · exact List.mem_singleton.mp hg ▸ hf
        exact hv (.neg f) List.mem_cons_self (hv f (List.mem_cons_of_mem _ List.mem_cons_self))
    | conj f g ihf ihg =>
      rw [eval_conj, ihf, ihg]
      constructor
      · rintro ⟨hf, hg⟩
        refine hclosed _ [f, g] (fun k hk => ?_) fun v hv =>
          ⟨hv f List.mem_cons_self, hv g (List.mem_cons_of_mem _ List.mem_cons_self)⟩
        rcases List.mem_cons.mp hk with rfl | hk
        · exact hf
        · exact List.mem_singleton.mp hk ▸ hg
      · intro h
        have hs : ∀ k ∈ [Formula.conj f g], M k := fun k hk => List.mem_singleton.mp hk ▸ h
        exact ⟨hclosed f _ hs fun v hv => (hv _ List.mem_cons_self).1,
          hclosed g _ hs fun v hv => (hv _ List.mem_cons_self).2⟩
  exact ⟨_, fun f hf => (htruth f).mpr (hle f hf)⟩

/-! ## Part 3. The results, for any vocabulary -/

/-- The listed formulas that belong to `R`, joined into one formula over `V`. -/
theorem exists_joined {V : Vocabulary Atom} {R : MathlibMini.Set (Formula Atom)}
    (hR : TheoryIn V R) (l : List (Formula Atom)) :
    ∃ g, FormulaIn V g ∧ (∀ v, Satisfies v R → eval v g) ∧
      ∀ v, eval v g → ∀ f ∈ l, f ∈ R → eval v f := by
  induction l with
  | nil => exact ⟨.neg .bot, trivial, fun _ _ h => h, fun _ _ f hf => (by cases hf)⟩
  | cons a l ih =>
    obtain ⟨g, hg, hs, hv⟩ := ih
    by_cases ha : a ∈ R
    · refine ⟨.conj a g, ⟨hR a ha, hg⟩, fun v h => ⟨h a ha, hs v h⟩, fun v h f hf hfR => ?_⟩
      rcases List.mem_cons.mp hf with rfl | hf
      · exact h.1
      · exact hv v h.2 f hf hfR
    · refine ⟨g, hg, hs, fun v h f hf hfR => ?_⟩
      rcases List.mem_cons.mp hf with rfl | hf
      · exact (ha hfR).elim
      · exact hv v h f hf hfR

/--
A satisfiable framework is neutral on ANY vocabulary exactly when it leaves
undetermined every formula over that vocabulary that is true under some valuation
and false under another.
-/
theorem neutralOn_iff_undeterminedAt_of_any {V : Vocabulary Atom}
    {F : MathlibMini.Set (Formula Atom)} (hsatisfiable : ∃ w, Satisfies w F) :
    NeutralOn V F ↔
      ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
        undeterminedAt (frameworkWorlds F) noEvidence (formulaClaim f) () := by
  refine ⟨fun h f hf ht hn => undeterminedAt_of_neutralOn h hf ht hn, fun h => ?_⟩
  refine neutralOn_iff_compatible.mpr fun R hR ⟨u, hu⟩ => ?_
  have hfin : FinitelySatisfiable fun f => f ∈ R ∨ f ∈ F := by
    intro l hl
    obtain ⟨g, hg, hs, hv⟩ := exists_joined hR l
    -- Some valuation satisfies the framework and the joined formula.
    have hw : ∃ w, Satisfies w F ∧ eval w g := by
      by_cases hc : ∃ v, ¬ eval v g
      · obtain ⟨⟨w, hw, _, he⟩, _⟩ := h g hg ⟨u, hs u hu⟩ hc
        exact ⟨w, hw, he⟩
      · obtain ⟨w, hw⟩ := hsatisfiable
        exact ⟨w, hw, Classical.byContradiction fun hn => hc ⟨w, hn⟩⟩
    obtain ⟨w, hw, he⟩ := hw
    exact ⟨w, fun f hf => (hl f hf).elim (hv w he f hf) (hw f)⟩
  obtain ⟨w, hw⟩ := compactness hfin
  exact ⟨w, satisfies_union_iff.mpr ⟨fun f hf => hw f (Or.inl hf), fun f hf => hw f (Or.inr hf)⟩⟩

open SE.CommonGround.Result SE.Framework SE.NeutralSubstrate.Neutrality SE.Referent SE.Substrate

/--
`neutral_of_undeterminedAt`, for ANY vocabulary: a substrate whose commitments are
satisfiable and lie in the vocabulary is neutral when every admissible framework
leaves undetermined every formula over it that logic alone does not settle.
-/
theorem neutral_of_undeterminedAt_of_any
    {R : ReferentCarriers.{v}}
    {S : SubstrateSystem.{u, v, w} (language Atom) R} {s : S.Carrier}
    {M : FrameworkSystem.{u, x} (language Atom).carrier} {V : Vocabulary Atom}
    (hvocabulary : TheoryIn V (S.commitments s))
    (hsatisfiable : ∃ v : Valuation Atom, Satisfies v (S.commitments s))
    (hundetermined :
      ∀ framework,
        framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
          ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
            undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim f) ()) :
    Neutral (semanticConsequenceSystem Atom) S s M :=
  neutral_of_neutralOn hvocabulary hsatisfiable fun framework hframework =>
    (neutralOn_iff_undeterminedAt_of_any
      (consistent_iff_satisfiable.mp
        (admissibleFramework_iff.mp (mem_frameworkClass_iff.mp hframework)).1)).mpr
      (hundetermined framework hframework)

/-- The atoms that occur in a formula. -/
def atomsOf : Formula Atom → List Atom
  | .atom a => [a]
  | .bot => []
  | .neg f => atomsOf f
  | .conj f g => atomsOf f ++ atomsOf g

theorem formulaIn_iff {V : Vocabulary Atom} : ∀ f : Formula Atom,
    FormulaIn V f ↔ ∀ a ∈ atomsOf f, a ∈ V
  | .atom a => ⟨fun h b hb => List.mem_singleton.mp hb ▸ h, fun h => h a List.mem_cons_self⟩
  | .bot => ⟨fun _ _ hb => (by cases hb), fun _ => trivial⟩
  | .neg f => formulaIn_iff f
  | .conj f g => by
    refine (and_congr (formulaIn_iff f) (formulaIn_iff g)).trans ⟨fun h a ha => ?_, fun h => ?_⟩
    · exact (List.mem_append.mp ha).elim (h.1 a) (h.2 a)
    · exact ⟨fun a ha => h a (List.mem_append.mpr (Or.inl ha)),
        fun a ha => h a (List.mem_append.mpr (Or.inr ha))⟩

/--
`undeterminedAt_iff_forall_neutral`, for ANY vocabulary: the condition holds exactly
when every substrate with satisfiable commitments over the vocabulary is neutral.
-/
theorem undeterminedAt_iff_forall_neutral_of_any
    {R : ReferentCarriers.{v}} (regime : ReferentialRegime R)
    {M : FrameworkSystem.{u, x} (language Atom).carrier} {V : Vocabulary Atom} :
    (∀ framework,
        framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
          ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
            undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim f) ()) ↔
      ∀ (S : SubstrateSystem.{u, v, w} (language Atom) R) (s : S.Carrier),
        TheoryIn V (S.commitments s) → (∃ v, Satisfies v (S.commitments s)) →
          Neutral (semanticConsequenceSystem Atom) S s M := by
  refine ⟨fun h S s hV hs => neutral_of_undeterminedAt_of_any hV hs h, ?_⟩
  intro h framework hframework f hf
  -- One formula has finitely many atoms, so the finite theorem applies to it.
  let V' : Vocabulary Atom := MathlibMini.Set.ofPredicate fun a => a ∈ atomsOf f
  have hmem : ∀ a, a ∈ V' ↔ a ∈ atomsOf f := fun _ => MathlibMini.Set.mem_ofPredicate_iff
  refine (undeterminedAt_iff_forall_neutral.{u, v, w, x} regime (V := V')
    ⟨atomsOf f, fun a ha => (hmem a).mp ha⟩).mpr (fun S s hV hs => h S s (fun g hg => ?_) hs)
    framework hframework f ((formulaIn_iff f).mpr fun a ha => (hmem a).mpr ha)
  exact (formulaIn_iff g).mpr fun a ha =>
    (formulaIn_iff f).mp hf a ((hmem a).mp ((formulaIn_iff g).mp (hV g hg) a ha))

/-! ## An example with infinitely many atoms -/

/-- A framework that says nothing, over an infinite vocabulary, is neutral on all of it. -/
example : NeutralOn (MathlibMini.Set.ofPredicate fun _ : Nat => True)
    (MathlibMini.Set.ofPredicate fun _ : Formula Nat => False) := by
  have hsilent : ∀ v, Satisfies v (MathlibMini.Set.ofPredicate fun _ : Formula Nat => False) :=
    fun _ _ hf => (MathlibMini.Set.mem_ofPredicate_iff.mp hf).elim
  exact (neutralOn_iff_undeterminedAt_of_any ⟨fun _ => True, hsilent _⟩).mpr
    fun _ _ ⟨v, hv⟩ ⟨v', hv'⟩ => ⟨⟨v, hsilent v, rfl, hv⟩, ⟨v', hsilent v', rfl, hv'⟩⟩

#print axioms compactness
#print axioms neutralOn_iff_undeterminedAt_of_any
#print axioms neutral_of_undeterminedAt_of_any
#print axioms undeterminedAt_iff_forall_neutral_of_any

end Exploration.InfiniteVocabularies
