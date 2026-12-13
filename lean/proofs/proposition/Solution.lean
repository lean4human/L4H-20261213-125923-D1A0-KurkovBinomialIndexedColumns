import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨A, hA⟩ := h.1
  have hz : A 1 0 = 0 := hA.2.1 1 (by decide)
  have ho : A 0 1 = 1 := hA.1 1
  have hcell := hA.2.2 1 1 (by decide) (by decide)
  have hblock : arrayBlock 1 = 1 := by norm_num [arrayBlock]
  rw [hblock] at hcell
  change A 1 1 = A 1 0 + 1 * A 0 1 at hcell
  rw [hz, ho] at hcell
  have hformula := h.2 A hA 1 2
  change A 1 1 = 3 at hformula
  omega
