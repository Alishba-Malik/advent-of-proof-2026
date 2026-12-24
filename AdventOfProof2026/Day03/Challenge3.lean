import Init.Data.Function 
open Function (Surjective)

def ExistsNonFix (A : Type) : Type :=
  {f : A → A // ∀ x : A, x ≠ f x}

-- Challenges

theorem lawvere {A B : Type} (h₁ : ExistsNonFix B) (f : A → A → B) : ¬ Surjective f := by
  intro h
  obtain ⟨a, ha⟩ := h (fun x => h₁.val (f x x))
  exact h₁.property (f a a) (congrFun ha a)

theorem cantor {A : Type} (f : A → A → Bool) : ¬ Surjective f := by
  exact lawvere ⟨Bool.not, by intro x; cases x <;> decide⟩ f
