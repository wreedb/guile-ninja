(define-module (ninja build)
  #:use-module (ice-9 string-fun)
  #:use-module (ice-9 rdelim)
  #:use-module (ice-9 format)
  #:use-module (ice-9 optargs)
  #:export (ninja:build))

(define* (ninja:build #:key (outputs '()) (rule "") (inputs '()) (implicit '()) (variables '()) (where #f))
  (let ((port (or where (current-output-port)))
        (vars (if (not (null? variables))
                  (string-join
                    (map (lambda (v)
                           (string-append "    " (car v) " = " (cdr v)))
                         variables)
                    "\n")
                  "")))
    (display (string-append
      (format #f "build ~a: ~a" (string-join outputs " ") rule)
      (if (null? inputs)
          ""
          (format #f " ~a" (string-join inputs " ")))
      "\n"
      vars
      (if (string=? vars "") "" "\n")) port)))
