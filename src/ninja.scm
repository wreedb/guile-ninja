(define-module (ninja)
  #:export (ninja:default))

(define (ninja:default target)
  (format #t "default ~a~%" target))
