-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.StatisticalMechanics.SandpileCompleteMaximalIdentity

private theorem sameMaximalIdentityAt (i j : ℕ) (s : Fin i × Fin j) :
    GaoLiMaximalIdentityAt i j s ↔
      D5.S3.StatisticalMechanics.SandpileCompleteMaximalIdentity.maximalIdentityAt i j s := by
  have instancesAgree : SimpleGraph.instDecidableRelFinAdjPathGraph j =
      D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.instDecidableRelFinAdjPathGraph_d5 j :=
    Subsingleton.elim _ _
  unfold GaoLiMaximalIdentityAt
    D5.S3.StatisticalMechanics.SandpileCompleteMaximalIdentity.maximalIdentityAt
  rw [instancesAgree]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, sameMaximalIdentityAt,
    D5.S3.StatisticalMechanics.SandpileCompleteMaximalIdentity.claim] using
    D5.S3.StatisticalMechanics.SandpileCompleteMaximalIdentity.result
