---- MODULE Contract ----
\* sync: e92a0787441c2872ffa41d9a0d36e708ac7e4c7a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e92a078
\* anchor accepted: verification/model.k:5@e92a078
\* anchor post: verification/model.k:5@e92a078
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,12,18}
Observed == {10,12,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e92a078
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
