---- MODULE Contract ----
\* sync: 626fbffd44a3b9759e1f87f7ed47da1aff5dd2e1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@626fbff
\* anchor accepted: verification/model.k:5@626fbff
\* anchor post: verification/model.k:5@626fbff
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12}
Observed == {11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@626fbff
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
