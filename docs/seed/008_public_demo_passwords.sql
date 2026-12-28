-- CareLanka seed 008 - sets the shared demo logins in TEST_ACCOUNTS.md back to their published
-- password, CareLanka#2026. For a hosted database whose passwords were changed after seeding.
-- Safe to run again. The administrator is left out on purpose: that login is private.
-- The hashes are the ones in 001_identity.sql, and the emails match DemoAccounts in appsettings.json.

UPDATE staff_members AS s
SET password_hash = demo.password_hash,
    updated_at = now()
FROM (VALUES
    ('staff.jayasuriya@carelanka.lk', 'AQAAAAIAAYagAAAAEC4BX8IMVN3U85XIxj6Khfq9XWWSI+dk20yHVCyIImPMt2e+/wT9Brm+SAFQpywgNg=='),
    ('nurse.perera@carelanka.lk', 'AQAAAAIAAYagAAAAEJ6WgQ9Wtb91a2eHJQ3lEoVC2aIIJI42X9npfUFTxMl7NAid9bDx2fQ7Lotj6cepsA=='),
    ('dr.silva@carelanka.lk', 'AQAAAAIAAYagAAAAEDieu0Vgs9uMCso+JVVWEABFisF+O6x9RyeowaF4dqS8p54Uq6AdsJTvYw02r5dpxg=='),
    ('duty.rajapaksa@carelanka.lk', 'AQAAAAIAAYagAAAAECaFvpfXXELqulf+Nk9WchGh9dvpPZnlVIizQsmJAqj0MF86xrDYvKGCCEcNvHq1wA=='),
    ('equip.bandara@carelanka.lk', 'AQAAAAIAAYagAAAAEDTQLjSs/kFoc4vG6lPvTd2kRnyURNI4YfqoVfUv+DN789fAy3U6NSoHCVkeT4hrxQ=='),
    ('crew.fernando@carelanka.lk', 'AQAAAAIAAYagAAAAEIrtiEHUuSr7fqusZOgi2yPIVGVwVUbsHY7SlUpm2YDocakGkIfanTXxqPpwD6F7Sw==')
) AS demo (email, password_hash)
WHERE s.email = demo.email
  AND s.is_active
RETURNING s.email, s.role;
