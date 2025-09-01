(define-module (ninja rule)
  #:use-module (ice-9 format)
  #:export (ninja:rule))

(define* (ninja:rule #:key (name "") (command "") (desc #f) (deps #f) (where #f))
  (let ((outstr "")
        (port (or where (current-output-port))))
    (set! outstr
      (string-append
        (format #f "rule ~a\n" name)
        (format #f "    command = ~a\n" command)))
      (when desc
        (set! outstr
          (string-append outstr
            (format #f "    description = ~a\n" desc))))
      (when deps
        (set! outstr
          (string-append outstr
            (format #f "    deps = ~a\n" deps))))
      (display outstr port)))
