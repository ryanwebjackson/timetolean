import Apple.Definitions
import Apple.Examples

theorem crabapple_is_apple : IsApple crabapple := rfl

theorem rotten_apple_is_apple : IsApple rottenApple := rfl

theorem lunch_is_eating_apple : IsEatingApple lunchApple :=
  ⟨rfl, rfl, rfl⟩

theorem banana_not_apple : ¬ IsApple banana := by
  simp [IsApple, banana]

theorem pear_not_apple : ¬ IsApple pear := by
  simp [IsApple, pear]

theorem crabapple_not_eating_apple : ¬ IsEatingApple crabapple := by
  intro h
  exact absurd h.2.1 (by decide)

theorem eating_apples_are_apples (f : Fruit) (h : IsEatingApple f) :
    IsApple f :=
  h.1
