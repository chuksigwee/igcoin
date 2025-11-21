;; igcoin.clar
;; SIP-010 compatible fungible token for IGCoin

(impl-trait 'ST000000000000000000002AMW42H.pox-3-trait.sip-010-trait)

(define-fungible-token igcoin)

(define-data-var total-supply uint u0)

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

(define-constant TOKEN-NAME "IGCoin")
(define-constant TOKEN-SYMBOL "IGC")
(define-constant TOKEN-DECIMALS u6)

(define-read-only (get-name)
  (ok TOKEN-NAME))

(define-read-only (get-symbol)
  (ok TOKEN-SYMBOL))

(define-read-only (get-decimals)
  (ok TOKEN-DECIMALS))

(define-read-only (get-balance (owner principal))
  (ok (ft-get-balance igcoin owner)))

(define-read-only (get-total-supply)
  (ok (var-get total-supply)))

(define-private (is-owner (sender principal))
  (is-eq sender (contract-owner)))

(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-owner tx-sender) ERR-NOT-AUTHORIZED)
    (try! (ft-mint? igcoin amount recipient))
    (var-set total-supply (+ (var-get total-supply) amount))
    (ok true)))

(define-public (burn (amount uint) (sender principal))
  (begin
    (asserts! (is-owner tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (>= (ft-get-balance igcoin sender) amount) ERR-INSUFFICIENT-BALANCE)
    (try! (ft-burn? igcoin amount sender))
    (var-set total-supply (- (var-get total-supply) amount))
    (ok true)))

(define-public (transfer (amount uint) (sender principal) (recipient principal))
  (begin
    (asserts! (is-eq sender tx-sender) ERR-NOT-AUTHORIZED)
    (try! (ft-transfer? igcoin amount sender recipient none))
    (ok true)))
