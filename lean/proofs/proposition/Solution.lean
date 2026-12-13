import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨⟨A, hA⟩, asserted⟩
  have block : arrayBlock 1 = 1 := by decide +kernel
  have recurrence := hA.2.2 1 1 (by decide) (by decide)
  have entry : A 1 1 = 1 := by
    rw [recurrence, block]
    simp [hA.2.1 1 (by decide), hA.1 1]
  have h := asserted A hA 1 2
  change A 1 1 = Nat.stirlingFirst 3 2 at h
  rw [entry] at h
  exact (by decide : (1 : ℕ) ≠ Nat.stirlingFirst 3 2) h
