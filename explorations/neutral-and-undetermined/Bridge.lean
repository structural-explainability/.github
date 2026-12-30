import SE.CommonGround.Scope.InScope
import SE.StructuralAssurability.Layer30_Core.Settlement

/-! Free play: Common Ground's neutrality, read through Structural Assurability. -/

open SE.CommonGround.Logic SE.CommonGround.Scope SE.StructuralAssurability

universe u
variable {Atom : Type u}

/-- The worlds a framework admits are the valuations that satisfy it. -/
abbrev frameworkWorlds (F : MathlibMini.Set (Formula Atom)) : WorldSpace (Valuation Atom) where
  admissible v := Satisfies v F

/-- The claim that a formula is true. -/
abbrev formulaClaim (f : Formula Atom) : Claim (Valuation Atom) where
  holds v := eval v f

/-- The observation that reveals nothing. -/
abbrev nothing : ObservationModel (Valuation Atom) Unit where
  observe _ := ()

/-- The framework leaves a formula open: some admitted world has it true, some false. -/
abbrev Open (F : MathlibMini.Set (Formula Atom)) (f : Formula Atom) : Prop :=
  undeterminedAt (frameworkWorlds F) nothing (formulaClaim f) ()

/-- A formula that logic alone does not settle. -/
def Contingent (f : Formula Atom) : Prop := (∃ v, eval v f) ∧ ∃ v, ¬ eval v f

/-- 1. A neutral framework leaves open every question about `V` that logic leaves open. -/
theorem open_of_neutralOn {V : Vocabulary Atom} {F : MathlibMini.Set (Formula Atom)}
    (h : NeutralOn V F) {f : Formula Atom} (hf : FormulaIn V f) (hc : Contingent f) :
    Open F f := by
  obtain ⟨⟨u, hu⟩, ⟨u', hu'⟩⟩ := hc
  obtain ⟨w, hw, ha⟩ := h u
  obtain ⟨w', hw', ha'⟩ := h u'
  exact ⟨⟨w, hw, rfl, (eval_congr ha f hf).mpr hu⟩,
    ⟨w', hw', rfl, fun he => hu' ((eval_congr ha' f hf).mp he)⟩⟩

/-- One formula can say exactly what `u` says about the atoms of `V` in a list. -/
theorem exists_description (V : Vocabulary Atom) (u : Valuation Atom) (l : List Atom) :
    ∃ f, FormulaIn V f ∧ ∀ w, eval w f ↔ ∀ a ∈ l, a ∈ V → (w a ↔ u a) := by
  induction l with
  | nil => exact ⟨.neg .bot, trivial, fun w => ⟨fun _ a ha => (by cases ha), fun _ h => h⟩⟩
  | cons b l ih =>
    obtain ⟨g, hg, hs⟩ := ih
    by_cases hb : b ∈ V
    · by_cases hu : u b
      · refine ⟨.conj (.atom b) g, ⟨hb, hg⟩, fun w => ?_⟩
        rw [eval_conj, eval_atom, hs]
        constructor
        · rintro ⟨h, h'⟩ a ha haV
          rcases List.mem_cons.mp ha with rfl | ha
          · exact ⟨fun _ => hu, fun _ => h⟩
          · exact h' a ha haV
        · exact fun h => ⟨(h b List.mem_cons_self hb).mpr hu,
            fun a ha => h a (List.mem_cons_of_mem _ ha)⟩
      · refine ⟨.conj (.neg (.atom b)) g, ⟨hb, hg⟩, fun w => ?_⟩
        rw [eval_conj, eval_neg, eval_atom, hs]
        constructor
        · rintro ⟨h, h'⟩ a ha haV
          rcases List.mem_cons.mp ha with rfl | ha
          · exact ⟨fun x => (h x).elim, fun x => (hu x).elim⟩
          · exact h' a ha haV
        · exact fun h => ⟨fun x => hu ((h b List.mem_cons_self hb).mp x),
            fun a ha => h a (List.mem_cons_of_mem _ ha)⟩
    · refine ⟨g, hg, fun w => ?_⟩
      rw [hs]
      constructor
      · intro h a ha haV
        rcases List.mem_cons.mp ha with rfl | ha
        · exact (hb haV).elim
        · exact h a ha haV
      · exact fun h a ha => h a (List.mem_cons_of_mem _ ha)

/-- 2. On a finite vocabulary the two ideas are the same. -/
theorem neutralOn_iff_open {V : Vocabulary Atom} {F : MathlibMini.Set (Formula Atom)}
    (hfin : ∃ l : List Atom, ∀ a, a ∈ V → a ∈ l) (hsat : ∃ w, Satisfies w F) :
    NeutralOn V F ↔ ∀ f, FormulaIn V f → Contingent f → Open F f := by
  refine ⟨fun h f hf hc => open_of_neutralOn h hf hc, fun h u => ?_⟩
  obtain ⟨l, hl⟩ := hfin
  obtain ⟨f, hf, hs⟩ := exists_description V u l
  have done : ∀ w, Satisfies w F → eval w f → Permits V F u :=
    fun w hw he => ⟨w, hw, fun a ha => (hs w).mp he a (hl a ha) ha⟩
  by_cases hc : ∃ v, ¬ eval v f
  · obtain ⟨⟨w, hw, _, he⟩, _⟩ := h f hf ⟨⟨u, (hs u).mpr fun _ _ _ => Iff.rfl⟩, hc⟩
    exact done w hw he
  · obtain ⟨w, hw⟩ := hsat
    exact done w hw (Classical.byContradiction fun hn => hc ⟨w, hn⟩)

/-- The framework that says only "not both". -/
def notBoth : MathlibMini.Set (Formula Bool) :=
  {Formula.neg (.conj (.atom true) (.atom false))}

theorem satisfies_notBoth {v : Valuation Bool} :
    Satisfies v notBoth ↔ ¬ (v true ∧ v false) :=
  ⟨fun h => h _ (MathlibMini.Set.mem_singleton_iff.mpr rfl), fun h f hf => by
    have : f = _ := MathlibMini.Set.mem_singleton_iff.mp hf
    subst this; exact h⟩

/-- 3. Leaving every single claim open is weaker than being neutral. -/
theorem each_open_but_not_neutral :
    (∀ a, Open notBoth (.atom a)) ∧ ¬ NeutralOn (MathlibMini.Set.ofPredicate fun _ => True) notBoth := by
  constructor
  · intro a
    refine ⟨⟨fun b => b = a, satisfies_notBoth.mpr ?_, rfl, rfl⟩,
      ⟨fun _ => False, satisfies_notBoth.mpr fun h => h.1, rfl, fun h => h⟩⟩
    rintro ⟨h, h'⟩
    exact Bool.noConfusion (h.trans h'.symm)
  · intro h
    obtain ⟨w, hw, ha⟩ := h fun _ => True
    have all : ∀ b, w b := fun b => (ha b (MathlibMini.Set.mem_ofPredicate_iff.mpr trivial)).mpr trivial
    exact satisfies_notBoth.mp hw ⟨all _, all _⟩

#print axioms open_of_neutralOn
#print axioms neutralOn_iff_open
#print axioms each_open_but_not_neutral
