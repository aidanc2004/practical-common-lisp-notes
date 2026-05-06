;;;; Chapter 6 - Variables

(defun foo (x y z)
  "Create 3 bindings to hold the arguments and then sum them"
  (+ x y z))

;(defun setf-test (x)
;  "Pass a variable to a function that SETFs it, prints value before and after"
;  (format t "Before: ~d~%" x)
;  (setf-to-factorial x)
;  (format t "After:  ~d~%" x))
;
;; Output with (setf-test 10):
;; | Before: 10
;; |   Before: 10
;; |   After:  3628800
;; | After:  10
;; DOESN'T CHANGE because it's lexical

; prints "10 20 NIL", returns 20
(let ((x 10) (y 20) z)
  (format t "~d ~d ~d~%" x y z)
  y)

;; Shadowing
(defun shadowing (x)
  "Demonstrates shadowing (like in every other programming language)"
  (format t "Parameter: ~a~%" x)
  (let ((x 2))
    (format t "Outer LET: ~a~%" x)
    (let ((x 3))
      (format t "Inner LET: ~a~%" x))
    (format t "Outer LET: ~a~%" x))
  (format t "Parameter: ~a~%" x))

(defun let-asterisk ()
  "Assign using previous variables in the variable list with LET*"
  (let* ((x 10)
         (y (+ x 10))) ; Use X in Y assignment, with LET: "Undefined Variable"
    (list x y)))

;; Define a closure that increments count by 1 whenever it's called.
;; "closes over" the binding created by LET
(defparameter *closure*
  (let ((count 0))
    #'(lambda () (setf count (1+ count)))))
; (funcall *closure*) => 1
; (funcall *closure*) => 2
; (funcall *closure*) => 3

(defparameter *multi-counter*
  (let ((count 0))
    (list #'(lambda () (incf count))
          #'(lambda () (decf count))
          #'(lambda () count))))

;; LET/LET*            -> Always lexical variables
;; DEFPARAMETER/DEFVRA -> Always dynamic variables

; Always assigns initial value, must always be given an initial value
(defparameter *gap-tolerance* 0.001
  "Tolerance to be allowed in widget gaps.")

; Only assigns initial value when undefined, could be given no initial value
; Use for data to keep when editing the source code as it doesn't overwrite
(defvar *count* 0
  "Count of widgets made so far.")

; NOTE: + naming convention is not universally followed
(defconstant +constant-variable+ 123)

(defun inc-widget-count ()
  "Increment *count* by 1"
  (incf *count*))

;; Dynamic binding
;(let ((*global* *example*))
;  (stuff)) ; Shadows *global* with *example* inside of STUFF

(defparameter *example* 10)

(defun use-example ()
  "Print, increment, then print *example*"
  (format t "Before assignment: ~d~%" *example*)
  (setf *example* (* *example* 2))
  (format t "After assignment: ~d~%" *example*))

(defun dynamic-binding ()                ; Assuming default (*example* = 10)
  (use-example)                          ; 10   -> 20
  (let ((*example* 1028)) (use-example)) ; 1028 -> 2056 (only for LET)
  (use-example))                         ; 20   -> 40

;; Assignment
(let ((x 1) (y 2))
  (format t "~%X: ~d, Y: ~d~%" x y)
  (format t "(setf x 10 y 20)~%")
  (setf x 10 y 20) ; Returns last assigned variable: 20
  (format t "X: ~d, Y: ~d~%" x y))

; SETF:
; Simple variable:    (setf x 10) 
; Array:              (setf (aref a 0) 10)
; Hash table:         (setf (gethash 'key hash) 10)
; Slot named 'field': (setf (field o) 10)

;; INCF and DECF modify macros
;; (modifies the value at a place based on it's current value)
(let ((x 0))
  (incf x)     ; == (setf x (+ x 1))
  (decf x)     ; == (setf x (- x 1))
  (incf x 10)  ; == (setf x (+ x 10))
  (decf x 10)) ; == (setf x (- x 10))

;; Increment a random element in an array, couldn't use SETF normally
;; without LET because RANDOM changes whenever you call it
;;
;; (incf (aref *array* (random (length *array*))))

;; ROTATE values
(let ((x 10) (y 20))
  (format t "X: ~d, Y: ~d~%" x y)  ; X: 10, Y: 20
  (rotatef x y)
  (format t "X: ~d, Y: ~d~%" x y)) ; X: 20, Y: 10

;; SHIFT values (to the left)
(let ((x 10) (y 20))
  (format t "X: ~d, Y: ~d~%" x y)  ; X: 10, Y: 20
  (shiftf x y 123)
  (format t "X: ~d, Y: ~d~%" x y)) ; X: 20, Y: 123
