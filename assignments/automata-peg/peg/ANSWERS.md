# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, the set of valid command lines is a regular language because it consists of fixed patterns, optional parts, repetition, and alternatives without recursive nesting. These patterns can be recognized by a finite automaton. However, a PEG is a good tool because it can capture titles, tags, dates, times, and numbers and convert them into a structured dictionary during parsing.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a semantic problem rather than a syntax problem. The date follows the required YYYY-MM-DD format, and its month and day are within the individual allowed ranges. However, it is not a valid calendar date. I would check calendar validity in the application logic after parsing because month lengths and leap years are easier to handle separately, keeping the grammar simple.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: PEG uses ordered choice and accepts the first successful alternative. If `Nh` matches `1h` first without checking the word boundary, it leaves `30m` unconsumed. The full-line match then fails, and PEG does not return to try another alternative that had already been skipped. In my grammar, I place `NhMm` before `Nh` and also check the word boundary, so `1h30m` is correctly parsed and converted into 90 minutes.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG uses ordered choice, which selects the first successful alternative instead of considering all possible parse trees. Therefore, the parsing result is deterministic for a given grammar and input. In exchange, a PEG gives up the ability to represent multiple possible interpretations of the same input. The order of alternatives becomes important and can affect which strings are accepted.

Sources and help used (if any):

- Course assignment instructions and the provided PEG tests.
- ChatGPT: assistance with PEG grammar design, implementation, captures, debugging, theoretical explanations, and drafting the answers.
