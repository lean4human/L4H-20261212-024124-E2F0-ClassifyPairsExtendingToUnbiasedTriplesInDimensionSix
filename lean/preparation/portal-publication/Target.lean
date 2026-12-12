import Mathlib

def wishpool_target_prop : Prop :=
  let innerProduct (basisA basisB : Fin 6 → Fin 6 → ℂ) (i j : Fin 6) : ℂ :=
    Finset.univ.sum (fun r : Fin 6 => star (basisA r i) * basisB r j)
  let orthonormal (basis : Fin 6 → Fin 6 → ℂ) : Prop :=
    ∀ i j : Fin 6, innerProduct basis basis i j = (if i = j then 1 else 0)
  let flat (basis : Fin 6 → Fin 6 → ℂ) : Prop :=
    ∀ i j : Fin 6, Complex.normSq (basis i j) = (1 : ℝ) / 6
  let mutuallyUnbiased (basisA basisB : Fin 6 → Fin 6 → ℂ) : Prop :=
    ∀ i j : Fin 6, Complex.normSq (innerProduct basisA basisB i j) = (1 : ℝ) / 6
  let isPhase (z : ℂ) : Prop := Complex.normSq z = 1
  let equivalent (h representative : Fin 6 → Fin 6 → ℂ) : Prop :=
    ∃ (rows columns : Equiv.Perm (Fin 6)) (rowPhase columnPhase : Fin 6 → ℂ),
      (∀ i : Fin 6, isPhase (rowPhase i)) ∧
      (∀ j : Fin 6, isPhase (columnPhase j)) ∧
      (∀ i j : Fin 6,
        h i j = rowPhase i * representative (rows i) (columns j) * columnPhase j)
  let unitaryScale (m : Fin 6 → Fin 6 → ℂ) : Fin 6 → Fin 6 → ℂ :=
    fun i j => m i j / ((Real.sqrt 6 : ℝ) : ℂ)
  let omega : ℂ := Complex.exp (2 * (Real.pi : ℂ) * Complex.I / 3)
  let fourier (x y : ℂ) : Fin 6 → Fin 6 → ℂ :=
    ![![1, 1, 1, 1, 1, 1],
      ![1, -(omega ^ 2 * x), omega, -x, omega ^ 2, -(omega * x)],
      ![1, omega * y, omega ^ 2, y, omega, omega ^ 2 * y],
      ![1, -1, 1, -1, 1, -1],
      ![1, omega ^ 2 * x, omega, x, omega ^ 2, omega * x],
      ![1, -(omega * y), omega ^ 2, -y, omega, -(omega ^ 2 * y)]]
  let szollosi (x y u v : ℂ) : Fin 6 → Fin 6 → ℂ :=
    ![![1, 1, 1, 1, 1, 1],
      ![1, x ^ 2 * y, x * y ^ 2, x * y / (u * v), u * x * y, v * x * y],
      ![1, x / y, x ^ 2 * y, x / u, x / v, u * v * x],
      ![1, u * v * x, u * x * y, -1, -(u * x * y), -(u * v * x)],
      ![1, x / u, v * x * y, -(x / u), -1, -(v * x * y)],
      ![1, x / v, x * y / (u * v), -(x * y / (u * v)), -(x / v), -1]]
  ∀ h : Fin 6 → Fin 6 → ℂ, orthonormal h → flat h →
    ((∃ k : Fin 6 → Fin 6 → ℂ, orthonormal k ∧ flat k ∧ mutuallyUnbiased h k) ↔
      ((∃ x y : ℂ, isPhase x ∧ isPhase y ∧
          (equivalent h (unitaryScale (fourier x y)) ∨
            equivalent h (unitaryScale (fun i j => fourier x y j i)))) ∨
        (∃ x y u v : ℂ, isPhase x ∧ isPhase y ∧ isPhase u ∧ isPhase v ∧
          x + y + (x * y)⁻¹ + u + v + (u * v)⁻¹ = 0 ∧
          equivalent h (unitaryScale (szollosi x y u v)))))
