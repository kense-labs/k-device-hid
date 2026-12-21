---- MODULE Contract ----
\* sync: 8cfbd91b0d939e349519d59c94079cac17da06a8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8cfbd91
\* anchor accepted: verification/model.k:5@8cfbd91
\* anchor post: verification/model.k:5@8cfbd91
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12}
Observed == {11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8cfbd91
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
