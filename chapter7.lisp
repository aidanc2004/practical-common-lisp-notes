;;;; Chapter 7 - Macros: Standard Control Constructs

(defmacro my-when (condition &rest body)
  `(if ,condition (progn ,@body)))
; ,  = splice in place
; ,@ = splice list in place

(defmacro my-unless (condition &rest body)
  `(if (not ,condition) (progn ,@body)))

(dolist (x (list 1 2 3))
  (print x)
  (if (evenp x)
      (return))) ; Break early, only prints 1 2

(dotimes (i 4)
  (print i))     ; Prints 0-3

;; Print times tables from 1 to 20
(dotimes (x 20)
  (dotimes (y 20)
    (format t "~3d " (* (1+ x) (1+ y))))
  (format t "~%"))

;; (do (variable-defintiion*)
;;     (end-test-form result-form*)
;;   statement*)
;;
;; (var init-form step-form)

(do ((i 0 (1+ i))) ; Variable list
    ((>= i 4))     ; End list
  (print i))       ; Body

;; Compute eleventh fibonaci number
(do ((n 0 (1+ n))   ; Step forms use previous value
     (cur 0 next)
     (next 1 (+ cur next)))
    ((= 10 n) cur)) ; NOTE: Doesn't have a body

;; Print "Waiting..." every 60 seconds (no variables)
;; (do ()
;;     ((> (get-universial-time) *some-future-date*))
;;   (format t "Waiting...~%")
;;   (sleep 60))

;; Simple version of loop: infinite with no variables
;; (loop
;;   body-form*)

;; Same as "Waiting..." program above
;; (loop
;;   (when (> (get-universial-time) *some-future-date*)
;;     (return))
;;   (format t "Waiting...~%")
;;   (sleep 60))

;; Equivalent DO and (extended) LOOP statements
(do ((nums nil) (i 1 (1+ i)))
    ((> i 10) (nreverse nums))
  (push i nums))
(loop for i from 1 to 10 collecting i)

;; Sum first ten squares
(loop for x from 1 to 10 summing (expt x 2))

;; Count vowels in a string
(loop for x across "the quick brown fox jumps over the lazy dog"
      counting (find x "aeiou"))

;; Print 1-10
(loop for i below 10
      do (format t "~d " (1+ i))
      finally (terpri))

;; Eleventh Fibonacci number
(loop for i below 10
      and a = 0 then b
      and b = 1 then (+ b a)
      finally (return a))
