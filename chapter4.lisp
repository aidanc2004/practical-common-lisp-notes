;;;; Chapter 4 - Syntax and Semantics

3/7    ; Fraction 3 over 7
1.0    ; Float
1.0e0  ; Also Float
1.0d0  ; Double
1.0e-4 ; Scientific notation

; Variable naming conventions
(defparameter *global-variable*
  "This is a global variable")
(defconstant +constant-variable+
  "This is a constant variable") ; NOTE: I've only seen this in the book

;;; MACROS

;; The evaluation of a macro form proceeds in two phases:
;; 1. First, the elements of the macro form are passed, unevaluated, to the
;; macro function.
;; 2. the form returned by the macro function--called its expansion--is
;; evaluated according to the normal evaluation rules.
(defmacro backwards (expr)
  (reverse expr))

;;; EQUALITY OPERATORS

;; EQ     -> Object identity (Think pointers), BAD for numbers or characters
;; EQL    -> EQ, but two objects of the same class are equivalent
;; EQUAL  -> Looser/less discriminatory EQL, also works for strings
;;           (note that (equal 1 1.0) is NIL because it's a float and integer)
;; EQUALP -> Like EQUALP but uses mathematical value and ignores case
;;           (i.e. (equalp 1 1.0) is T because they are mathematically equal)

;;; COMMENTS

;;;; FOUR SEMICOLONS  -> File Header Comment
;;;  THREE SEMICOLONS -> Paragraph that applies to a large section of code
;;   TWO SEMICOLONS   -> Applies to the code that follows
;    ONE SEMICOLON    -> Only applies to this line
