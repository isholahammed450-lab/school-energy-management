(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-UNAUTHORIZED (err u401))
(define-constant ERR-INVALID-CONSUMPTION (err u400))
(define-constant ERR-NOT-FOUND (err u404))

(define-data-var reading-counter uint u0)

(define-map energy-readings
  { school-id: principal, reading-id: uint }
  { kwh: uint, cost-usd: uint, unit-price: uint }
)

(define-map building-stats
  { school-id: principal }
  { total-kwh: uint, total-cost: uint, reading-count: uint, avg-daily-kwh: uint }
)

(define-map sustainability-score
  { school-id: principal }
  { score: uint, target-kwh: uint, achieved: bool }
)

(define-public (record-consumption (school-id principal) (kwh uint) (cost-usd uint) (unit-price uint))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-UNAUTHORIZED)
    (asserts! (> kwh u0) ERR-INVALID-CONSUMPTION)
    (let ((reading-id (var-get reading-counter)))
      (begin
        (map-set energy-readings
          { school-id: school-id, reading-id: reading-id }
          { kwh: kwh, cost-usd: cost-usd, unit-price: unit-price }
        )
        (var-set reading-counter (+ reading-id u1))
        (let ((current-stats (map-get? building-stats { school-id: school-id })))
          (match current-stats
            stats (map-set building-stats
              { school-id: school-id }
              {
                total-kwh: (+ (get total-kwh stats) kwh),
                total-cost: (+ (get total-cost stats) cost-usd),
                reading-count: (+ (get reading-count stats) u1),
                avg-daily-kwh: (/ (+ (get total-kwh stats) kwh) (+ (get reading-count stats) u1))
              }
            )
            (map-set building-stats
              { school-id: school-id }
              { total-kwh: kwh, total-cost: cost-usd, reading-count: u1, avg-daily-kwh: kwh }
            )
          )
        )
        (ok true)
      )
    )
  )
)

(define-public (set-sustainability-target (school-id principal) (target-kwh uint))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-UNAUTHORIZED)
    (map-set sustainability-score
      { school-id: school-id }
      { score: u0, target-kwh: target-kwh, achieved: false }
    )
    (ok true)
  )
)

(define-public (check-conservation-goal (school-id principal))
  (begin
    (let ((stats (unwrap! (map-get? building-stats { school-id: school-id }) ERR-NOT-FOUND))
          (target (unwrap! (map-get? sustainability-score { school-id: school-id }) ERR-NOT-FOUND)))
      (if (<= (get avg-daily-kwh stats) (get target-kwh target))
        (begin
          (map-set sustainability-score
            { school-id: school-id }
            { score: u100, target-kwh: (get target-kwh target), achieved: true }
          )
          (ok { goal-met: true, efficiency-percentage: (/ (* (get avg-daily-kwh stats) u100) (get target-kwh target)) })
        )
        (ok { goal-met: false, efficiency-percentage: (/ (* (get avg-daily-kwh stats) u100) (get target-kwh target)) })
      )
    )
  )
)

(define-read-only (get-building-stats (school-id principal))
  (map-get? building-stats { school-id: school-id })
)

(define-read-only (get-energy-reading (school-id principal) (reading-id uint))
  (map-get? energy-readings { school-id: school-id, reading-id: reading-id })
)

(define-read-only (get-sustainability-score (school-id principal))
  (map-get? sustainability-score { school-id: school-id })
)

