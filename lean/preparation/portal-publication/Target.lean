import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Logic.Function.Iterate

def chenPairSum (n : ℕ) : ℕ :=
  (List.range' 1 n).foldl
    (fun best d => if d ∣ n then min best (d + n / d) else best) (1 + n)

def chenStep (k n : ℕ) : ℕ :=
  if n.Prime then k * n + 1 else chenPairSum n

def chenOrbit (i : ℕ) : ℕ := (chenStep 2)^[i] 5

def wishpool_target_prop : Prop :=
  (List.range 67).map chenOrbit =
    [5,11,23,47,95,24,10,7,15,8,6,
     5,11,23,47,95,24,10,7,15,8,6,
     5,11,23,47,95,24,10,7,15,8,6,
     5,11,23,47,95,24,10,7,15,8,6,
     5,11,23,47,95,24,10,7,15,8,6,
     5,11,23,47,95,24,10,7,15,8,6,5] ∧
  (List.range 11).map chenOrbit = [5,11,23,47,95,24,10,7,15,8,6] ∧
  ((List.range 11).map chenOrbit).Nodup ∧
  chenOrbit 11 = 5 ∧
  (∀ j : ℕ, 0 < j → j < 11 → chenOrbit j ≠ 5) ∧
  (∀ i : ℕ, chenOrbit (i + 11) = chenOrbit i)
