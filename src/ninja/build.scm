(define-module (ninja build)
  #:use-module (ice-9 string-fun)
  #:use-module (ice-9 rdelim)
  #:use-module (ice-9 format)
  #:use-module (ice-9 optargs)
  #:export (ninja:build))

(define* (ninja:build outputs rule #:key (inputs '()) (implicit '()) (variables '()))
  (format #t "build ~a: ~a" 
          (string-join outputs " ") 
          rule)
  (unless (null? inputs)
    (format #t " ~a" (string-join inputs " ")))
  (newline)
  (unless (null? variables)
    (for-each
      (lambda (var)
        (format #t "    ~a = ~a" (car var) (cdr var))
        (newline)) variables)))
