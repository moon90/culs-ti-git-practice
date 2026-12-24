# Task 3: a command language parsed with a PEG.
# Self-check: janet peg/test.janet

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")

      :digit (range "09")
      :word-end (look (+ " " -1))

      :hour (number
              (+ (* (range "01") :digit)
                 (* "2" (range "03")))
              10)

      :minute (number (* (range "05") :digit) 10)

      :time (/ (* :hour ":" :minute :word-end)
               ,(fn [hour minute]
                  {:hour hour :minute minute}))

      :id (number (* (range "19") (any :digit)) 10)

      # Stop command
      :stop
      (+ (/ (* "stop" :word-end
                :S "at" :word-end :S :time)
             ,(fn [time]
                {:command :stop :time time}))

         (* "stop" :word-end
            (constant {:command :stop})))

      # Done command
      :done
      (/ (* "done" :word-end :S :id :word-end)
         ,(fn [id]
            {:command :done :id id}))

      # Tags
      :tag-char (+ (range "az" "09") "-")

      :tag (* "#" (capture (some :tag-char))
              :word-end)

      :tags (group (any (* :S :tag)))

      # List range
      :list-range
      (+ (* "today" :word-end (constant :today))
         (* "week" :word-end (constant :week))
         (* "all" :word-end (constant :all)))

      # List command
      :list
      (+ (/ (* "list" :word-end
                :S :list-range :tags)
             ,(fn [range tags]
                {:command :list
                 :range range
                 :tags tags}))

         (/ (* "list" :word-end :tags)
            ,(fn [tags]
               {:command :list
                :tags tags})))

      # Quoted title
      :quoted-char
      (+ (* "\\" (capture (+ "\"" "\\")))
         (capture (if-not (+ "\"" "\\") 1)))

      :quoted-title
      (* "\"" (% (some :quoted-char))
         "\"" :word-end)

      # Bare title
      :reserved
      (* (+ "due" "at" "for") :word-end)

      :bare-word
      (if-not (+ "#" :reserved)
        (some (if-not (+ " " "\"") 1)))

      :bare-title
      (* (capture (* :bare-word
                     (any (* :S :bare-word))))
         :word-end)

      :title (+ :quoted-title :bare-title)

      # Start command
      :start
      (+ (/ (* "start" :word-end
                :S :title :tags
                :S "at" :word-end :S :time)
             ,(fn [title tags time]
                {:command :start
                 :title title
                 :tags tags
                 :time time}))

         (/ (* "start" :word-end
                :S :title :tags)
            ,(fn [title tags]
               {:command :start
                :title title
                :tags tags})))

            # Date rules
      :year (number (4 :digit) 10)

      :month
      (number
        (+ (* "0" (range "19"))
           (* "1" (range "02")))
        10)

      :day
      (number
        (+ (* "0" (range "19"))
           (* (range "12") :digit)
           (* "3" (range "01")))
        10)

      :date
      (/ (* :year "-" :month "-" :day :word-end)
         ,(fn [year month day]
            {:year year
             :month month
             :day day}))

      # Duration rules
      :nat (number (some :digit) 10)

      :duration
      (+ (/ (* :nat "h" :nat "m" :word-end)
             ,(fn [hours minutes]
                (+ (* hours 60) minutes)))

         (/ (* :nat "h" :word-end)
            ,(fn [hours]
               (* hours 60)))

         (* :nat "m" :word-end))

      # Optional parts of add command
      :at-part
      (* :S "at" :word-end :S
         (constant :time) :time)

      :due-part
      (* :S "due" :word-end :S
         (constant :date) :date
         (? :at-part))

      :for-part
      (* :S "for" :word-end :S
         (constant :duration) :duration)

      # Add command
      :add
      (/ (* "add" :word-end
            :S :title :tags
            (? :due-part)
            (? :for-part))
         ,(fn [title tags & fields]
            (struct :command :add
                    :title title
                    :tags tags
                    ;fields)))

      :main (* :_ (+ :stop :done :list :start :add) :_ -1)}))

(defn parse
  "The command line as a dictionary, or nil when invalid."
  [line]
  (first (peg/match grammar line)))