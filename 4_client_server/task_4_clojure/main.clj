(require '[clojure.string :as str] '[clojure.java.io :as io])
(import '[java.net ServerSocket Socket InetAddress] '[java.io PrintWriter])
(def port 9104)
(def store (atom {}))
(defn response [line]
  (let [[op k v] (str/split (or line "") #" " 3)]
    (cond
      (and (= op "SET") (seq k) (some? v)) (do (swap! store assoc k v) "OK")
      (and (= op "GET") (seq k) (nil? v)) (if-let [value (get @store k)] (str "OK " value) "ERR missing")
      (and (= op "DEL") (seq k) (nil? v)) (let [[old _] (swap-vals! store dissoc k)] (if (contains? old k) "OK" "ERR missing"))
      (= line "SIZE") (str "OK " (count @store))
      :else "ERR command")))
(defn serve []
  (with-open [server (ServerSocket. port 16 (InetAddress/getByName "127.0.0.1"))]
    (println "KV listening on" port)
    (while true
      (let [socket (.accept server)]
        (future
          (try
            (with-open [s socket r (io/reader s :encoding "UTF-8") w (io/writer s :encoding "UTF-8")]
              (.write w (str (response (.readLine r)) "\n")) (.flush w))
            (catch Exception e (binding [*out* *err*] (println (.getMessage e))))))))))
(defn client [command]
  (with-open [s (Socket. "127.0.0.1" port) r (io/reader s :encoding "UTF-8") w (io/writer s :encoding "UTF-8")]
    (.write w (str command "\n")) (.flush w) (println (.readLine r))))
(let [[mode & args] *command-line-args*]
  (case mode "server" (serve) "client" (client (str/join " " args)) (println "server | client SET k v | client GET k")))
(shutdown-agents)
