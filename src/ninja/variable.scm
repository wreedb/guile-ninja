(define-module (ninja variable)
  #:use-module (ice-9 format)
  #:export (ninja:var))

(define (ninja:var key . vals)
  (format #t "~a = ~a" key (string-join vals " "))
  (newline))
