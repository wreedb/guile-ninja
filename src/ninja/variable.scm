(define-module (ninja variable)
  #:use-module (ice-9 format)
  #:export (ninja:var))

(define* (ninja:var #:key (name #f) (value #f) (where #f))
  (let ((port (or where (current-output-port))))
    (if (list? value)
        (begin
          (display
            (format #f "~a = ~a\n" name (string-join value " ")) port))
        (begin
          (display
            (format #f "~a = ~a\n" name value) port)))))
