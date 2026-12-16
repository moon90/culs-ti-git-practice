
# Task 1: deterministic finite automata.
# Self-check: janet dfa/test.janet

# Representation:
# :states       - all states
# :alphabet     - allowed input bytes
# :start        - initial state
# :accepting    - accepting states
# :transitions  - nested transition mappings

(defn accepts?
  "Return true if the DFA accepts the input."
  [dfa input]
  (var state (get dfa :start))
  (var valid true)

  (each byte input
    (if (some |(= $ byte) (get dfa :alphabet))
      (do
        (set state
          (get (get (get dfa :transitions) state) byte))
        (when (= state nil)
          (set valid false)
          (break)))
      (do
        (set valid false)
        (break))))

  (if (and valid
           (some |(= $ state) (get dfa :accepting)))
    true
    false))

(defn complete?
  "Check whether every required transition exists."
  [dfa]
  (var result true)
  (each state (get dfa :states)
    (each byte (get dfa :alphabet)
      (when (= nil
        (get (get (get dfa :transitions) state) byte))
        (set result false))))
  result)

(defn state-count
  "Return the number of states."
  [dfa]
  (length (get dfa :states)))

# Even number of a's.
(def even-as
  {:states [:even :odd]
   :alphabet [97 98]
   :start :even
   :accepting [:even]
   :transitions
   {:even {97 :odd 98 :even}
    :odd  {97 :even 98 :odd}}})

# Binary numbers divisible by 3.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet [48 49]
   :start :r0
   :accepting [:r0]
   :transitions
   {:r0 {48 :r0 49 :r1}
    :r1 {48 :r2 49 :r0}
    :r2 {48 :r1 49 :r2}}})

# Words ending with ab.
(def ends-with-ab
  {:states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :accepting [:q2]
   :transitions
   {:q0 {97 :q1 98 :q0}
    :q1 {97 :q1 98 :q2}
    :q2 {97 :q1 98 :q0}}})

# Exactly ab, without a dead state.
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :accepting [:q2]
   :transitions
   {:q0 {97 :q1}
    :q1 {98 :q2}
    :q2 {}}})