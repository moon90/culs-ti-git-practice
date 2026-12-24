# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)
(defn move-states
  [nfa current byte]
  (def seen @{})
  (each state current
    (each target
      (or (get (get (get nfa :transitions) state) byte) [])
      (put seen target true)))

  (def result @[])
  (each state (get nfa :states)
    (when (get seen state)
      (array/push result state)))
  (tuple ;result))
(defn epsilon-closure
  "Return all states reachable through epsilon transitions."
  [nfa current]

  (def seen @{})
  (def pending @[])

  (each state current
    (when (not (get seen state))
      (put seen state true)
      (array/push pending state)))

  (var index 0)

  (while (< index (length pending))
    (def state (get pending index))

    (each target
      (or (get (get (get nfa :transitions) state) :epsilon) [])
      (when (not (get seen target))
        (put seen target true)
        (array/push pending target)))

    (set index (+ index 1)))

  (def result @[])

  (each state (get nfa :states)
    (when (get seen state)
      (array/push result state)))

  (tuple ;result))  

(defn accepting-subset?
  [nfa current]
  (var accepted false)
  (each state current
    (when (some |(= $ state) (get nfa :accepting))
      (set accepted true)))
  accepted)

(defn nfa-accepts?
  "Return true if the NFA accepts the input."
  [nfa input]

  (var current
    (epsilon-closure nfa (tuple (get nfa :start))))

  (var valid true)

  (each byte input
    (if (some |(= $ byte) (get nfa :alphabet))
      (set current
        (epsilon-closure nfa
          (move-states nfa current byte)))
      (do
        (set valid false)
        (break))))

  (if (and valid (accepting-subset? nfa current))
    true
    false))

(defn nfa->dfa
  "Convert an NFA into an equivalent complete DFA."
  [nfa]

  (def start(epsilon-closure nfa (tuple (get nfa :start))))
  (def alphabet (get nfa :alphabet))

  (def states @[start])
  (def accepting @[])
  (def transitions @{})
  (def seen @{})

  (put seen start true)

  (var index 0)

  (while (< index (length states))
    (def current (get states index))

    (when (accepting-subset? nfa current)
      (array/push accepting current))

    (def row @{})

    (each byte alphabet
      (def next-subset
        (epsilon-closure nfa
          (move-states nfa current byte)))

      (put row byte next-subset)

      (when (not (get seen next-subset))
        (put seen next-subset true)
        (array/push states next-subset)))

    (put transitions current row)

    (set index (+ index 1)))

  {:states (tuple ;states)
   :alphabet alphabet
   :start start
   :accepting (tuple ;accepting)
   :transitions transitions})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet [97 98]
   :start :q0
   :accepting [:q3]
   :transitions
   {:q0 {97 [:q0 :q1] 98 [:q0]}
    :q1 {97 [:q2] 98 [:q2]}
    :q2 {97 [:q3] 98 [:q3]}
    :q3 {}}})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:states [:p0 :p1 :p2]
   :alphabet [97 98]
   :start :p0
   :accepting [:p2]
   :transitions
   {:p0 {97 [:p0 :p1] 98 [:p0]}
    :p1 {98 [:p2]}
    :p2 {}}})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star
  {:states [:s0 :s1]
   :alphabet [97 98]
   :start :s0
   :accepting [:s1]
   :transitions
   {:s0 {97 [:s0]
         :epsilon [:s1]}
    :s1 {98 [:s1]}}})
(def a-plus-or-b-plus
  {:states [:t0 :t1 :t2 :t3 :t4]
   :alphabet [97 98]
   :start :t0
   :accepting [:t2 :t4]
   :transitions
   {:t0 {:epsilon [:t1 :t3]}
    :t1 {97 [:t2]}
    :t2 {97 [:t2]}
    :t3 {98 [:t4]}
    :t4 {98 [:t4]}}})
