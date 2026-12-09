(ns paper-folds)
(defn folds [n]
  (if (zero? n) []
      (let [prev (folds (dec n))]
        (vec (concat prev [:down] (map #(if (= % :down) :up :down) (reverse prev)))))))
(let [n (if-let [s (first *command-line-args*)] (Integer/parseInt s) 4)
      result (folds n)]
  (println "Число сгибаний:" n)
  (println "Последовательность (влево-направо):" (clojure.string/join " " (map name result))))
