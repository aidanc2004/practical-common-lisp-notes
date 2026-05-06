;;;; Chapter 5 - Functions

(defun name (parameter*)
  "Optional documentation string."
  body-form*)

(defun verbose-sum (x y)
  "Sum X and Y after printing a message."
  (format t "Summing ~d and ~d.~%" x y)
  (+ x y))

(defun optional-params (a b &optional c (d 123))
  "Takes 2-4 arguments, with 123 for the default value of the 4th argument"
  (list a b c d))

(defun make-rectangle (width &optional (height width))
  "Makes a rectangle that's WIDTH x HEIGHT."
  (format t "~dx~d.~%" width height))

(defun was-x-supplied (&optional (x 128 x-supplied-p))
  "Prints if X was supplied or if the default value was used."
  (if x-supplied-p
      (format t "X was supplied, passed value: ~d~%" x)
      (format t "X was NOT supplied, default value: ~d~%" x)))

(defun print-arguments (&rest xs)
  "Print out all arguments or tell the user if there aren't any."
  (if (= 0 (length xs))
      (format t "Print *what* arguments?")
      (dolist (x xs)
        (format t "Argument: ~s~%" x))))

(defun keyword-params (&key ((:apple a) 10) (b 123 b-supplied-p) c)
  "Pass in optional keyword arguments :apple, :b, or :c."
  (list a b c b-supplied-p))

(defun optional-&-key (x &optional y &key z)
  "WARNING: (optional-&-key 1 :z 3) will put :z in y and error"
  (list x y z))

(defun rest-&-key (&rest rest &key a b c)
  "(rest-&-key :a 1 :b 2 :c 3) => ((:A 1 :B 2 :C 3) 1 2 3)"
  (list rest a b c))

(defun product>n (n)
  "Return the first pair (i j) where i,j < 10 and (* i j) > N"
  (dotimes (i 10)
    (dotimes (j 10)
      (when (> (* i j) n)
        (return-from product>n (list i j))))))

(defun plot (fn min max &optional (step 1))
  "Plot return values of FN from MIN to MAX stepping by STEP"
  (loop for i from min to max by step do
    (loop repeat (funcall fn i) do (format t "*"))
    (format t "~%")))

;; Call with known number of arguments: (funcall #'plot #'1+ 0 100 10)
;; Call with list to pass as arguments: (apply #'plot (list #'1+ 0 100 10))
;; Call with loose plus list arguments: (apply #'plot #'1+ (list 0 100 10))
