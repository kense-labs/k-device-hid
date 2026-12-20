---- MODULE Contract ----
\* sync: 86254cb32a49851184809b1c4f2dc4c48e1e83ce
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@86254cb
\* anchor accepted: verification/model.k:5@86254cb
\* anchor post: verification/model.k:5@86254cb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12}
Observed == {11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@86254cb
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
