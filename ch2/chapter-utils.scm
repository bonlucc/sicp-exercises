(define (xor a b)
    (or (and a (not b)) (and b (not a))))

(define (greatest-common-divisor a b)
    (if (= b 0)
        a
        (greatest-common-divisor b (remainder a b))))

(define (numer rational) (car rational))

(define (denom rational) (cdr rational))

(define (is-negative-rat a b)
    (xor (>= a 0) (>= b 0)))

(define (print-rat rat)
    (newline)
    (display (numer rat))
    (display "/")
    (display (denom rat))
    (newline))
