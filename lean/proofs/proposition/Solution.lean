-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.BinomialBases.BacherChapman

theorem wishpool_solution : wishpool_target_prop := by
  intro k
  obtain ⟨c, _, hmonic, hdegree, hreflect, hformulas⟩ := BacherChapman.result k
  refine ⟨c, hmonic, hdegree, hreflect, ?_⟩
  intro p hp e _he hk
  exact (hformulas p e hk).2
