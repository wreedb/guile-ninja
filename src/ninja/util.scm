(define-module (ninja util)
  #:use-module (ice-9 popen)
  #:export (ninja:default))

(define* (ninja:default target #:key (where #f))
  (let ((port (or where (current-output-port))))
    (display (format #f "default ~a\n" target) port)))
