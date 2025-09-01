#!/usr/bin/env -S guile --no-auto-compile
;; -*- mode: scheme; -*- vim:ft=scheme
!#

(define srcdir (in-vicinity (canonicalize-path ".") "src"))

(set! %load-path (cons srcdir %load-path))
(set! %load-compiled-path (cons srcdir %load-compiled-path))

(use-modules (ice-9 pretty-print)
             (ice-9 string-fun)
             (ninja)
             (ninja rule)
             (ninja variable)
             (ninja build))

(define sources
  (list "src/ninja/rule.scm"
        "src/ninja/build.scm"
        "src/ninja/variable.scm"
        "src/ninja.scm"))

(ninja:var "PREFIX" "/usr")
(ninja:var "GUILD" "guild")

(ninja:rule
  #:name "guild"
  #:command "guild compile -L src -O2 ${in} -o ${out} >/dev/null 2>&1"
  #:desc "GUILE ${name}")

(map
  (lambda (g)
    (let ((guile-object (string-replace-substring g ".scm" ".go")))
      (ninja:build (list guile-object) "guild" #:inputs (list g) #:variables (list (cons "name" (car (last-pair (string-split guile-object #\/)))))))) sources)
