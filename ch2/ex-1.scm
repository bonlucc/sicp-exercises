(include "chapter-utils.scm")

(define (make-rat num den)
    (let ((abs-num (abs num))
          (abs-den (abs den)))
         (let ((negative-rat (is-negative-rat num den))
               (gcd (greatest-common-divisor abs-num abs-den)))
              (if negative-rat
                  (cons (* (/ abs-num gcd) -1) (/ abs-den gcd))
                  (cons (/ abs-num gcd) (/ abs-den gcd))))))

(print-rat (make-rat 20 8))