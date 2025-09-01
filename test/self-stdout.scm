#!/usr/bin/env -S guile --no-auto-compile
;; -*- mode: scheme; -*- vim:ft=scheme
!#

(define srcdir (in-vicinity (canonicalize-path ".") "src"))

(set! %load-path (cons srcdir %load-path))
(set! %load-compiled-path (cons srcdir %load-compiled-path))

(use-modules (ice-9 string-fun)
             (ninja util)
             (ninja rule)
             (ninja variable)
             (ninja build))

(define sources
  (list "src/ninja/rule.scm"
        "src/ninja/build.scm"
        "src/ninja/variable.scm"
        "src/ninja/util.scm"))

(ninja:var
  #:name "PREFIX"
  #:value "/usr")

(ninja:var
  #:name "GUILD"
  #:value "guild")

  (ninja:rule
    #:name "guild"
    #:command "guild compile -L src -O2 ${in} -o ${out} >/dev/null 2>&1"
    #:desc "GUILE ${name}")

  (ninja:rule
    #:name "clean"
    #:command "rm -f ${path}"
    #:desc "CLEAN ${name}")

(define all:builds '())
(define all:cleans '())

(for-each
  (lambda (g)
    (let* ((guile-object (string-replace-substring g ".scm" ".go"))
           (basename (car (last-pair (string-split guile-object #\/))))
           (fixed-name (string-replace-substring guile-object "/" "-")))
      (ninja:build
        #:outputs (list guile-object)
        #:rule "guild"
        #:inputs (list g)
        #:variables (list (cons "name" basename)))
      (ninja:build
        #:outputs (list (string-append "clean_" fixed-name))
        #:rule "clean"
        #:variables (list (cons "name" basename)
                          (cons "path" guile-object)))

      (set! all:builds (cons guile-object all:builds))
      (set! all:cleans (cons (string-append "clean_" fixed-name) all:cleans))))
  sources)

(ninja:build
  #:outputs (list "all")
  #:rule "phony"
  #:inputs all:builds)

(ninja:build
  #:outputs (list "clean")
  #:rule "phony"
  #:inputs all:cleans)

(ninja:default "all")
