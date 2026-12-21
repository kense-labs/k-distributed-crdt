---- MODULE Contract ----
\* sync: 5b6b7894a8f3dd39a1cd7c5dd60c8c1f5f56275c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5b6b789
\* anchor accepted: verification/model.k:5@5b6b789
\* anchor post: verification/model.k:5@5b6b789
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,13,14}
Observed == {3,4,5,6,7,8,9,10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5b6b789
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
