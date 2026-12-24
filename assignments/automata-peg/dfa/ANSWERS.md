# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer:I represent the DFA using a Janet struct. Q is stored in :states, Σ in :alphabet, δ in :transitions, q₀ in :start, and F in :accepting. The alphabet contains integer byte values. I chose this representation because it is simple to understand, and nested transition mappings make it easy to find the next state.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer:The empty word contains zero occurrences of a, and zero is even. Therefore, even-as stays in its initial accepting state :even. In div-by-3, the empty word represents zero according to the task convention. It stays in the initial accepting state :r0, since zero is divisible by three.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer:To make the DFA complete, I would add a non-accepting dead state. The missing transitions from :q0 on b, from :q1 on a, and from :q2 on both a and b would lead to the dead state. Both symbols would also loop back to the dead state itself. Rejecting an input containing a byte outside Σ is consistent with the definition of a language because a language over Σ is a subset of Σ*. Such an input cannot belong to the language, so returning false is more appropriate than raising an error for this task.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer:The three states represent the possible remainders 0, 1, and 2 when dividing a binary number by three. All three states are reachable. They can be distinguished as follows:

:r0 and :r1: the empty word ε is accepted from :r0 but rejected from :r1.

:r0 and :r2: the empty word ε is accepted from :r0 but rejected from :r2.

:r1 and :r2: the word 1 leads from :r1 to the accepting state :r0, but from :r2 it stays in the rejecting state :r2.

Since all three states are reachable and pairwise distinguishable, none of them can be merged. Therefore, the DFA requires at least three states.

Sources and help used (if any):

1. Course assignment instructions and the provided DFA tests.

2. ChatGPT: assistance with DFA representation, implementation, debugging, theoretical explanations, and drafting the answers.