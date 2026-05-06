;;;; Chapter 8 - Macros: Defining Your Own

(defun foo (x)
  (when (> x 10) (print 'big)))
;; Using definition from chapter 7, expands at compile time to:
(defun foo (x)
  (if (> x 10) (progn (print 'big))))
;; At compile time, no data is associated with X as the code is UNEVALUATED

;; DEFMACRO:
;; (defmacro name (parameter*)
;;   "Optional documentation string."
;;   body-form*)

;; NOTE: Write at least ONE example of a macro first (what you *want* to be
;;       able to write to help with writing the actual macro definition.

;; Steps to writing a macro:
;; 1. Write a sample call to the macro and the code it should expand into or
;;    vice versa.
;; 2. Write code that generates the handwritten expansion from the arguments
;;    in the sample call.
;; 3. Make sure the macro abstraction doesn't "leak".

;;; A Sample Macro: do-primes (Like DOTIMES or DOLIST but over prime numbers)

(defun primep (number)
  (when (> number 1)
    (loop for fac from 2 to (isqrt number) never (zerop (mod number fac)))))

(defun next-prime (number)
  (loop for n from number when (primep n) return n))

;; Write example call first:
(do-primes (p 0 19)
  (format t "~d " p))

;; Could be handwritten as:
(do ((p (next-prime 0) (next-prime (1+ p))))
    ((> p 19))
  (format t "~d " p))

;; Finally write the macro:
;; (NOTE: Macro parameters are destructuring)
(defmacro do-primes ((var start end) &body body)
  `(do ((,var (next-prime ,start) (next-prime (1+ ,var))))
       ((> ,var ,end))
     ,@body))

;; Backquote (`):
;; Like ' but you can "unquote" subexpresions with , or ,@ to "splice" in
;; a list into the enclosing list
;; See "Table 8-1" for backquote examples

;; Example: DO-PRIMES without using the backquote
;; (defmacro do-primes-a ((var start end) &body body)
;;   (append '(do)
;;           (list  (list (list var
;;                              (list 'next-prime start)
;;                              (list 'next-prime (list '1+ var)))))
;;           (list (list (list '> var end)))
;;           body))

;; Return the result of one level of macro expansion
;; IN SLIME: use C-C RET to expand any macro form using MACROEXPAND-1
(macroexpand-1 '(do-primes (p 0 19) (format t "~d " p)))

;;; Plugging the Leaks

(do-primes (p 0 (random 100))
  (format t "~d " p))
;; RANDOM will be called EACH TIME the end test is evaluated.
;; Shouldn't declare a new variable "ending-value" in DO because it may conflict
;; and shadow an already existing variable

;; GENSYM: returns a new symbol each time it's called, so it will never
;;         conflict with an existing variable.
(defmacro do-primes ((var start end) &body body)
  (let ((ending-value-name (gensym)))
    `(do ((,var (next-prime ,start) (next-prime (1+ ,var)))
          (,ending-value-name ,end))
         ((> ,var ,ending-value-name))
       ,@body)))

;; Ex. (,ending-value-name ,end) becomes (#:G285 19)
(macroexpand-1 '(do-primes (p 0 19) (format t "~d " p)))

;; To avoid leaks:
;; 1. Include any subforms in the expansion in positions that will be evaluated
;;    in the same order as the subforms appear in the macro call (unless there's
;;    a particular reason to do otherwise).
;; 2. Make sure subforms are evaluated only once (Ex. RANDOM) by creating a
;;    variable to hold the value (unless there's a particular reason to do
;;    otherwise)
;; 3. Use GENSYM at macro expansion time to create variable names in the
;;    expansion to prevent conflicting with other variables.

;;; Macro-writing macros

;; Make a macro with-gensyms to generate code to automatically make GENSYMs
(defmacro do-primes ((var start end) &body body)
  (with-gensyms (ending-value-name)
    `(do ((,var (next-prime ,start) (next-prime (1+ ,var)))
          (,ending-value-name ,end))
         ((> ,var ,ending-value-name))
       ,@body)))

(defmacro with-gensyms ((&rest names) &body body)
  `(let ,(loop for n in names collect `(,n (gensym)))
     ,@body))

(do-primes (p 0 19) (format t "~d " p))
