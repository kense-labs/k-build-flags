---- MODULE Contract ----
\* sync: 151a7df3003093a99927b1c9274429a0ae29411d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@151a7df
\* anchor accepted: verification/model.k:5@151a7df
\* anchor post: verification/model.k:5@151a7df
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5,6,7}
Observed == {1,2,3,5,6,7}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@151a7df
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
