-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.ZeroDivisor.DJSNaturalCompression

open D5.S3.Combinatorics.Graph.ZeroDivisor.DJSNaturalCompression

theorem wishpool_solution : wishpool_target_prop := by
  intro rel T A ringA finiteA a b hab
  let upstreamFunctor : QuotientDigraphFunctor rel :=
    { graph := @T.graph
      adj_mk := @T.adj_mk
      map := @T.map
      map_mk := @T.map_mk
      map_adj := @T.map_adj
      map_id := @T.map_id
      map_comp := @T.map_comp }
  have hrel : (rel A).r a b := Quotient.exact hab
  exact exists_units_of_equivalent upstreamFunctor.toCompression hrel
