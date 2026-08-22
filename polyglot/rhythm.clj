(ns accidental-orchestra.rhythm)

(def meters {:clearing-throat [3 3 2] :negotiating-chairs [2 2 3 1]
             :small-parade [2 1 2 1 2] :cursor-waltz [3 3]
             :window-chorale [4 4] :unfinished-encore [3 2 3]})

(defn pulse-times [tempo beats]
  (let [quarter (/ 60.0 tempo)]
    (reductions + 0 (map #(* quarter %) beats))))

(defn rotate-meter [meter event-count]
  (let [n (mod event-count (count meter))]
    (concat (drop n meter) (take n meter))))

(defn accidental-pattern [movement tempo event-count]
  (let [meter (get meters movement (:clearing-throat meters))
        rotated (rotate-meter meter event-count)]
    {:movement movement :tempo tempo :beats rotated
     :seconds (pulse-times tempo rotated)
     :accent (first rotated)}))
