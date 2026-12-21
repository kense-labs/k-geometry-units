---- MODULE Contract ----
\* sync: 9b7b0aeab50974c478888be0d9e2d63c729e1a78
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9b7b0ae
\* anchor accepted: verification/model.k:5@9b7b0ae
\* anchor post: verification/model.k:5@9b7b0ae
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14}
Observed == {9,10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9b7b0ae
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
