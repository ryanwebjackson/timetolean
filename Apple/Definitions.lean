import Apple.Fruit

/-- An apple is any fruit in the genus Malus. -/
def IsApple (f : Fruit) : Prop :=
  f.genus = "Malus"

/-- An eating apple is the domesticated, edible kind. -/
def IsEatingApple (f : Fruit) : Prop :=
  IsApple f ∧ f.species = "domestica" ∧ f.edible = true
