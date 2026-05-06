;;; Chapter 3 - Practical: A Simple Database

(defvar *db* nil)

(defun add-record (cd)
  "Add a CD to *db*"
  (push cd *db*))

(defun dump-db ()
  "Print out *db*"
  (dolist (cd *db*) ; Essentially 'foreach cd in *db*'
    (format t "~{~a:~10t~a~%~}~%" cd))) ; ~{~} to loop over list

(defun make-cd (title artist rating ripped)
  "Create a CD with a TITLE, ARTIST, RATING out of 10, and RIPPED"
  (list :title title
        :artist artist
        :rating rating
        :ripped ripped))

(defun prompt-read (prompt)
  "Prompt the user for an input and return it"
  (format *query-io* "~a: " prompt) ; *query-io* = input stream
  (force-output *query-io*)         ; don't wait for a newline
  (read-line *query-io*))           ; read from the input stream

(defun prompt-for-cd ()
  "Prompt the user to input a CD"
  (make-cd
   (prompt-read "Title")
   (prompt-read "Arist")
   (or (parse-integer (prompt-read "Rating") :junk-allowed t) 0)
   (y-or-n-p "Ripped")))

(defun add-cds ()
  "Prompt the users for a list of CDs and save them to *db*"
  (loop (add-record (prompt-for-cd))
        (if (not (y-or-n-p "Another?"))
            (return))))

(defun save-db (filename)
  "Save *db* to FILENAME"
  (with-open-file (out filename
                   :direction :output
                   :if-exists :supersede)
    (with-standard-io-syntax
      (print *db* out))))

(defun load-db (filename)
  "Load FILENAME into *db*"
  (with-open-file (in filename)
    (with-standard-io-syntax
      (setf *db* (read in)))))

(defun select-by-artist (artist)
  "Get all CDs from *db* from a specific ARTIST"
  (remove-if-not
   #'(lambda (cd) (equal (getf cd :artist) artist))
   *db*))

(defun select (selector-fn)
  "Select CDs from *db* where SELECTOR-FN is T"
  (remove-if-not selector-fn *db*))

;; (defun where (&key artist title rating (ripped nil rippedp))
;;   "Returns a selector-fn that matches all passed keywords"
;;   #'(lambda (cd)
;;       (and
;;        (if title   (equal (getf cd :title)   title) t)
;;        (if artist  (equal (getf cd :artist) artist) t)
;;        (if rating  (equal (getf cd :rating) rating) t)
;;        (if rippedp (equal (getf cd :ripped) ripped) t))))

(defun update (selector-fn &key artist title rating (ripped nil rippedp))
  "Updates CDs in *db* where selector-fn is T based on passed keywords"
  (setf *db*
        (mapcar
         #'(lambda (row)
             (when (funcall selector-fn row)
               (if title   (setf (getf row :title)  title))
               (if artist  (setf (getf row :artist) artist))
               (if rating  (setf (getf row :rating) rating))
               (if rippedp (setf (getf row :ripped) ripped)))
             row)
         *db*)))

(defun delete-rows (selector-fn)
  (setf *db* (remove-if selector-fn *db*)))

(defun make-comparison-expr (field value)
  `(equal (getf cd ,field) ,value))

(defun make-comparisons-list (fields)
  (loop while fields
        collecting (make-comparison-expr (pop fields) (pop fields))))

(defmacro where (&rest clauses)
  `#'(lambda (cd) (and ,@(make-comparisons-list clauses))))
