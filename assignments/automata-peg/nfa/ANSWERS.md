# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I represent the NFA using a Janet struct with `:states`, `:alphabet`, `:start`, `:accepting`, and `:transitions`. Each transition contains a tuple of possible next states. During subset construction, I represent each DFA state as a tuple of NFA states in a consistent order. I did not need to change Task 1 because my DFA representation already supports tuples as states.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each DFA state represents a subset of the NFA states. Each of the n states can either be included or excluded from a subset, giving 2ⁿ possible subsets, including the empty subset. This is an upper bound because some subsets may not be reachable from the initial state.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last three symbols to determine whether the third symbol from the end is `a`. Since each symbol can be `a` or `b`, there are 2³ = 8 possible combinations, and all are reachable. Any two different combinations can be distinguished by adding zero, one, or two symbols to move a differing position to the third position from the end. For example, the words `bba` and `bbb` can be distinguished by the suffix `bb`. The resulting word `bbabb` is accepted, but `bbbbb` is rejected. Therefore, no smaller DFA can recognize this language.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: There are 16 possible subsets, but only 8 are reachable, so 8 subsets are never reached. All reachable subsets contain q0 because q0 is the initial state and has a self-loop for both `a` and `b`. Therefore, q0 always remains in the set of possible states.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a set of states contains the original states and all states reachable through zero or more ε-transitions without consuming any input symbol. In `nfa-accepts?`, I apply ε-closure to the initial state and after reading each input symbol. In `nfa->dfa`, I apply it when creating the initial subset and after computing each next subset. I use a work list and a visited-state table to handle multiple ε-transitions and avoid infinite loops caused by cycles.

Sources and help used (if any):

- Course assignment instructions and the provided NFA tests.
- ChatGPT: assistance with NFA representation, implementation, subset construction, theoretical explanations, and drafting the answers.
- ChatGPT: assistance with epsilon-closure implementation, epsilon-NFA design, and the bonus theory answer.