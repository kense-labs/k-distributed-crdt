---- MODULE Contract ----
\* sync: ff24f6c0c23a7db3a66d0d7209f41215fa297765
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ff24f6c
\* anchor accepted: verification/model.k:5@ff24f6c
\* anchor post: verification/model.k:5@ff24f6c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,13,14}
Observed == {3,4,5,6,7,8,9,10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ff24f6c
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
