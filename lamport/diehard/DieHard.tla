-------------------------------- MODULE DieHard --------------------------------
EXTENDS Integers
VARIABLES small, big

TypeOK     == /\ small \in 0..3
              /\ big   \in 0..5

\* Uncomment the line below to have TLC print out puzzle solution for you *\
\* NotSolved  == big /= 4 *\

Init       == /\ big   = 0
              /\ small = 0

\* Names must be defined before they are used *\
FillSmall  == /\ small' = 3
              /\ big'   = big
FillBig    == /\ big'   = 5
              /\ small' = small

(* 
  There are two cases:
  1. There is room in big for the water in small
  2. There isn't room in big for the water in small
  Which case applies depends on the total amount  of water in each jug.
*)
EmptySmall == /\ small' = 0
              /\ big'   = big

EmptyBig   == /\ big'   = 0
              /\ small' = small

SmallToBig == IF big + small <= 5
              THEN /\ big'   = big + small
                   /\ small' = 0
              ELSE /\ big'   = 5
                   /\ small' = small - (5 - big)

BigToSmall == IF big + small <= 3
              THEN /\ big'   = 0
                   /\ small' = big + small
              ELSE /\ big'   = big - (3 - small)
                   /\ small' = 3

\* Possible actions *\
Next       == \/ FillSmall
              \/ FillBig
              \/ EmptySmall
              \/ EmptyBig
              \/ SmallToBig
              \/ BigToSmall
================================================================================
