-- trureturing-ref: 535a61d9363636db5c5fc9d172ae6101e76f057a
import Target
import D5.S3.Combinatorics.Graph.Domination.MinusFourReassembly

theorem wishpool_solution : wishpool_target_prop := by
  classical
  unfold wishpool_target_prop
  intro N
  obtain ⟨n, hn, G, hconn, hroot⟩ :=
    D5.S3.Combinatorics.Graph.Domination.MinusFourReassembly.result N
  refine ⟨n, hn, G, hconn, ?_⟩
  unfold AlikhaniGriswoldMinusFour.dominationEvaluation
  refine Eq.trans ?_ hroot
  refine Finset.sum_congr ?_ (fun _ _ => rfl)
  apply Finset.ext
  intro S
  simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ, true_and,
    D5.S3.Combinatorics.Graph.DominatingSetAverage.mem_domSets, SimpleGraph.IsDominating]
