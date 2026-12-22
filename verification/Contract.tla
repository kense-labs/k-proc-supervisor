---- MODULE Contract ----
\* sync: 0cc8f76a60261a1ea5165c85188f37318797a7a5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0cc8f76
\* anchor accepted: verification/model.k:5@0cc8f76
\* anchor post: verification/model.k:5@0cc8f76
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,7,8,9,17,18,19,22,23,24,32,33,34,37,38,39,46,47}
Observed == {2,3,4,7,8,9,17,18,19,22,23,24,32,33,34,37,38,39,46,47}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0cc8f76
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
