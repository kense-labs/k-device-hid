---- MODULE Contract ----
\* sync: 3a78b6b2b1733d3eaf17e2ee6650865f211a7d61
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3a78b6b
\* anchor accepted: verification/model.k:5@3a78b6b
\* anchor post: verification/model.k:5@3a78b6b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12}
Observed == {11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3a78b6b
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
