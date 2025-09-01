(define-module (ninja rule)
  #:use-module (ice-9 format)
  #:export (ninja:rule))

(define* (ninja:rule #:key (name #t) (command #t) (desc #f) (deps #f))
  (format #t "rule ~a~%" name)
  (format #t "  command = ~a~%" command)
  (when desc
    (format #t "  description = ~a~%" desc))
  (when deps
    (format #t "  deps = ~a~%" deps)))
