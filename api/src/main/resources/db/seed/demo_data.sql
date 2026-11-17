-- ============================================================
-- SendMe — Données de démonstration (5 tables métier)
-- ============================================================
-- Ajoute 2 lots de 10 lignes liées (20 au total) dans :
--   users, beneficiaries, beneficiary_channels, transactions, notifications
--
-- Idempotent : chaque INSERT est protégé par NOT EXISTS.
-- Remplit aussi email_verification_token / ..._expires_at côté users.
-- Mot de passe des comptes de démo : P@ssword123
-- Hash BCrypt (force 10) vérifié pour "P@ssword123".
--
-- Emplacement : api/src/main/resources/db/seed/demo_data.sql
-- (hors de db/migration : Flyway ne l'exécute donc pas automatiquement)
--
-- Exécution :
--   type api\src\main\resources\db\seed\demo_data.sql | mysql -uroot --default-character-set=utf8mb4 sendme_db
-- ============================================================

SET NAMES utf8mb4;

START TRANSACTION;

-- ────────────────────────────────────────────────────────────
-- 1. USERS (+10) — demo1@sendme.local … demo10@sendme.local
-- ────────────────────────────────────────────────────────────
INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Mamadou','Diallo','demo1@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+224621000001','ROLE_USER',TRUE,'SENDME-DEMO0001',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 30 DAY),DATE_SUB(NOW(), INTERVAL 30 DAY)
FROM users u WHERE u.email='takoudiakatou@gmail.com'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo1@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Aïssatou','Camara','demo2@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+221770000002','ROLE_USER',TRUE,'SENDME-DEMO0002',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 27 DAY),DATE_SUB(NOW(), INTERVAL 27 DAY)
FROM users u WHERE u.email='demo1@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo2@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Ousmane','Bah','demo3@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+225070000003','ROLE_USER',TRUE,'SENDME-DEMO0003',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 24 DAY),DATE_SUB(NOW(), INTERVAL 24 DAY)
FROM users u WHERE u.email='demo2@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo3@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Fatoumata','Sow','demo4@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+223760000004','ROLE_USER',TRUE,'SENDME-DEMO0004',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 21 DAY),DATE_SUB(NOW(), INTERVAL 21 DAY)
FROM users u WHERE u.email='demo3@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo4@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Ibrahima','Barry','demo5@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+226700000005','ROLE_USER',TRUE,'SENDME-DEMO0005',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 18 DAY),DATE_SUB(NOW(), INTERVAL 18 DAY)
FROM users u WHERE u.email='demo4@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo5@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Mariama','Condé','demo6@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+227900000006','ROLE_USER',TRUE,'SENDME-DEMO0006',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 15 DAY),DATE_SUB(NOW(), INTERVAL 15 DAY)
FROM users u WHERE u.email='demo5@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo6@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Alpha','Keïta','demo7@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+233240000007','ROLE_USER',TRUE,'SENDME-DEMO0007',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 12 DAY),DATE_SUB(NOW(), INTERVAL 12 DAY)
FROM users u WHERE u.email='demo6@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo7@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Kadiatou','Touré','demo8@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+212600000008','ROLE_USER',TRUE,'SENDME-DEMO0008',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 9 DAY),DATE_SUB(NOW(), INTERVAL 9 DAY)
FROM users u WHERE u.email='demo7@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo8@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Sékou','Traoré','demo9@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+21620000009','ROLE_USER',TRUE,'SENDME-DEMO0009',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 6 DAY),DATE_SUB(NOW(), INTERVAL 6 DAY)
FROM users u WHERE u.email='demo8@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo9@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Aminata','Sylla','demo10@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+225050000010','ROLE_USER',TRUE,'SENDME-DEMO0010',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 3 DAY),DATE_SUB(NOW(), INTERVAL 3 DAY)
FROM users u WHERE u.email='demo9@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo10@sendme.local');

-- ────────────────────────────────────────────────────────────
-- 2. BENEFICIARIES (+10) — 1 bénéficiaire par utilisateur de démo
-- ────────────────────────────────────────────────────────────
INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Laye','Camara',u.id,DATE_SUB(NOW(), INTERVAL 29 DAY),DATE_SUB(NOW(), INTERVAL 29 DAY)
FROM users u WHERE u.email='demo1@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Laye' AND b.last_name='Camara');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Binta','Diallo',u.id,DATE_SUB(NOW(), INTERVAL 26 DAY),DATE_SUB(NOW(), INTERVAL 26 DAY)
FROM users u WHERE u.email='demo2@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Binta' AND b.last_name='Diallo');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Amadou','Sow',u.id,DATE_SUB(NOW(), INTERVAL 23 DAY),DATE_SUB(NOW(), INTERVAL 23 DAY)
FROM users u WHERE u.email='demo3@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Amadou' AND b.last_name='Sow');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Moussa','Traoré',u.id,DATE_SUB(NOW(), INTERVAL 20 DAY),DATE_SUB(NOW(), INTERVAL 20 DAY)
FROM users u WHERE u.email='demo4@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Moussa' AND b.last_name='Traoré');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Aminata','Koné',u.id,DATE_SUB(NOW(), INTERVAL 17 DAY),DATE_SUB(NOW(), INTERVAL 17 DAY)
FROM users u WHERE u.email='demo5@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Aminata' AND b.last_name='Koné');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Souleymane','Keïta',u.id,DATE_SUB(NOW(), INTERVAL 14 DAY),DATE_SUB(NOW(), INTERVAL 14 DAY)
FROM users u WHERE u.email='demo6@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Souleymane' AND b.last_name='Keïta');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Kofi','Mensah',u.id,DATE_SUB(NOW(), INTERVAL 11 DAY),DATE_SUB(NOW(), INTERVAL 11 DAY)
FROM users u WHERE u.email='demo7@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Kofi' AND b.last_name='Mensah');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Youssef','Alaoui',u.id,DATE_SUB(NOW(), INTERVAL 8 DAY),DATE_SUB(NOW(), INTERVAL 8 DAY)
FROM users u WHERE u.email='demo8@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Youssef' AND b.last_name='Alaoui');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Rim','Ben Salah',u.id,DATE_SUB(NOW(), INTERVAL 5 DAY),DATE_SUB(NOW(), INTERVAL 5 DAY)
FROM users u WHERE u.email='demo9@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Rim' AND b.last_name='Ben Salah');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Yao','Kouassi',u.id,DATE_SUB(NOW(), INTERVAL 2 DAY),DATE_SUB(NOW(), INTERVAL 2 DAY)
FROM users u WHERE u.email='demo10@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Yao' AND b.last_name='Kouassi');

-- ────────────────────────────────────────────────────────────
-- 3. BENEFICIARY_CHANNELS (+10) — 7 Mobile Money + 3 virements
-- ────────────────────────────────────────────────────────────
INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'ORANGE_MONEY','+224621000101','GIN',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 29 DAY),DATE_SUB(NOW(), INTERVAL 29 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo1@sendme.local' AND b.first_name='Laye' AND b.last_name='Camara'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='ORANGE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'WAVE','+221770000102','SEN',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 26 DAY),DATE_SUB(NOW(), INTERVAL 26 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo2@sendme.local' AND b.first_name='Binta' AND b.last_name='Diallo'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='WAVE');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MTN_MOBILE_MONEY','+225070000103','CIV',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 23 DAY),DATE_SUB(NOW(), INTERVAL 23 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo3@sendme.local' AND b.first_name='Amadou' AND b.last_name='Sow'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MTN_MOBILE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MOOV_MONEY','+223760000104','MLI',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 20 DAY),DATE_SUB(NOW(), INTERVAL 20 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo4@sendme.local' AND b.first_name='Moussa' AND b.last_name='Traoré'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MOOV_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'AIRTEL_MONEY','+226700000105','BFA',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 17 DAY),DATE_SUB(NOW(), INTERVAL 17 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo5@sendme.local' AND b.first_name='Aminata' AND b.last_name='Koné'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='AIRTEL_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'ORANGE_MONEY','+227900000106','NER',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 14 DAY),DATE_SUB(NOW(), INTERVAL 14 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo6@sendme.local' AND b.first_name='Souleymane' AND b.last_name='Keïta'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='ORANGE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MTN_MOBILE_MONEY','+233240000107','GHA',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 11 DAY),DATE_SUB(NOW(), INTERVAL 11 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo7@sendme.local' AND b.first_name='Kofi' AND b.last_name='Mensah'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MTN_MOBILE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'MAR','Attijariwafa Bank','MA64011519000001205000534921','BCMAMAMC',TRUE,DATE_SUB(NOW(), INTERVAL 8 DAY),DATE_SUB(NOW(), INTERVAL 8 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo8@sendme.local' AND b.first_name='Youssef' AND b.last_name='Alaoui'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'TUN','Banque Internationale Arabe de Tunisie','TN5910006035183598478831','BIATTNTT',TRUE,DATE_SUB(NOW(), INTERVAL 5 DAY),DATE_SUB(NOW(), INTERVAL 5 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo9@sendme.local' AND b.first_name='Rim' AND b.last_name='Ben Salah'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'CIV','Société Générale Côte d''Ivoire','CI93CI0080111301134291200589','SGCICIAB',TRUE,DATE_SUB(NOW(), INTERVAL 2 DAY),DATE_SUB(NOW(), INTERVAL 2 DAY)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo10@sendme.local' AND b.first_name='Yao' AND b.last_name='Kouassi'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

-- ────────────────────────────────────────────────────────────
-- 4. TRANSACTIONS (+10) — sender / beneficiary / canal liés
-- ────────────────────────────────────────────────────────────
INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1001',50.00,'EUR',478309.00,'GNF',9566.180000,0.75,'COMPLETED','ORANGE_MONEY','demo-idem-1001',u.id,b.id,DATE_SUB(NOW(), INTERVAL 12 DAY),DATE_SUB(NOW(), INTERVAL 12 DAY),'pi_demo_1001','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Laye' AND b.last_name='Camara'
WHERE u.email='demo1@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1001');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1002',75.00,'EUR',49196.78,'XOF',655.957000,1.13,'COMPLETED','WAVE','demo-idem-1002',u.id,b.id,DATE_SUB(NOW(), INTERVAL 11 DAY),DATE_SUB(NOW(), INTERVAL 11 DAY),'pi_demo_1002','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Binta' AND b.last_name='Diallo'
WHERE u.email='demo2@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1002');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1003',120.00,'EUR',78714.84,'XOF',655.957000,1.80,'COMPLETED','MTN_MOBILE_MONEY','demo-idem-1003',u.id,b.id,DATE_SUB(NOW(), INTERVAL 10 DAY),DATE_SUB(NOW(), INTERVAL 10 DAY),'pi_demo_1003','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Amadou' AND b.last_name='Sow'
WHERE u.email='demo3@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1003');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1004',200.00,'EUR',131191.40,'XOF',655.957000,3.00,'COMPLETED','MOOV_MONEY','demo-idem-1004',u.id,b.id,DATE_SUB(NOW(), INTERVAL 9 DAY),DATE_SUB(NOW(), INTERVAL 9 DAY),'pi_demo_1004','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Moussa' AND b.last_name='Traoré'
WHERE u.email='demo4@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1004');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1005',35.00,'EUR',22958.50,'XOF',655.957000,0.53,'PENDING','AIRTEL_MONEY','demo-idem-1005',u.id,b.id,DATE_SUB(NOW(), INTERVAL 8 DAY),DATE_SUB(NOW(), INTERVAL 8 DAY),'pi_demo_1005','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Aminata' AND b.last_name='Koné'
WHERE u.email='demo5@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1005');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1006',90.00,'EUR',59036.13,'XOF',655.957000,1.35,'PROCESSING','ORANGE_MONEY','demo-idem-1006',u.id,b.id,DATE_SUB(NOW(), INTERVAL 7 DAY),DATE_SUB(NOW(), INTERVAL 7 DAY),'pi_demo_1006','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Souleymane' AND b.last_name='Keïta'
WHERE u.email='demo6@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1006');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1007',150.00,'EUR',2130.00,'GHS',14.200000,2.25,'FAILED','MTN_MOBILE_MONEY','demo-idem-1007',u.id,b.id,DATE_SUB(NOW(), INTERVAL 6 DAY),DATE_SUB(NOW(), INTERVAL 6 DAY),'pi_demo_1007','failed',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Kofi' AND b.last_name='Mensah'
WHERE u.email='demo7@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1007');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1008',300.00,'EUR',3240.00,'MAD',10.800000,4.50,'REFUNDED','BANK_TRANSFER','demo-idem-1008',u.id,b.id,DATE_SUB(NOW(), INTERVAL 5 DAY),DATE_SUB(NOW(), INTERVAL 5 DAY),'pi_demo_1008','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Youssef' AND b.last_name='Alaoui'
WHERE u.email='demo8@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1008');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1009',60.00,'EUR',204.00,'TND',3.400000,0.90,'PENDING','BANK_TRANSFER','demo-idem-1009',u.id,b.id,DATE_SUB(NOW(), INTERVAL 4 DAY),DATE_SUB(NOW(), INTERVAL 4 DAY),'pi_demo_1009','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Rim' AND b.last_name='Ben Salah'
WHERE u.email='demo9@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1009');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-1010',180.00,'EUR',118072.26,'XOF',655.957000,2.70,'FAILED','BANK_TRANSFER','demo-idem-1010',u.id,b.id,DATE_SUB(NOW(), INTERVAL 3 DAY),DATE_SUB(NOW(), INTERVAL 3 DAY),'pi_demo_1010','failed',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Yao' AND b.last_name='Kouassi'
WHERE u.email='demo10@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-1010');

-- ────────────────────────────────────────────────────────────
-- 5. NOTIFICATIONS (+10) — 1 notification par transaction
-- ────────────────────────────────────────────────────────────
INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-1001 a été complété avec succès. Le bénéficiaire a reçu 478 309 GNF.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 12 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1001'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-1002 a été complété avec succès. Le bénéficiaire a reçu 49 196,78 XOF.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 11 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1002'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-1003 a été complété avec succès. Le bénéficiaire a reçu 78 714,84 XOF.','TRANSFER_COMPLETED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 10 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1003'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-1004 a été complété avec succès. Le bénéficiaire a reçu 131 191,40 XOF.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 9 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1004'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-1005 initié — traitement en cours vers le bénéficiaire.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 8 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1005'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-1006 en cours de traitement — vous serez notifié à la fin de l''opération.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 7 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1006'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Le transfert TXN-20261117-1007 a échoué. Le montant débité sera remboursé sous 24 heures.','TRANSFER_FAILED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 6 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1007'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_FAILED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Le transfert TXN-20261117-1008 a été remboursé. Le montant est de nouveau disponible sur votre carte.','TRANSFER_REFUNDED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 5 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1008'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_REFUNDED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-1009 initié — traitement en cours vers le bénéficiaire.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 4 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1009'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Le transfert TXN-20261117-1010 a échoué. Le montant débité sera remboursé sous 24 heures.','TRANSFER_FAILED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 3 DAY)
FROM transactions t WHERE t.reference='TXN-20261117-1010'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_FAILED');

-- ────────────────────────────────────────────────────────────
-- 6. USERS — 2e lot (+10) — demo11@sendme.local … demo20@sendme.local
-- ────────────────────────────────────────────────────────────
INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Awa','Ndiaye','demo11@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+221780000011','ROLE_USER',TRUE,'SENDME-DEMO0011',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 48 HOUR),DATE_SUB(NOW(), INTERVAL 48 HOUR)
FROM users u WHERE u.email='demo10@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo11@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Boubacar','Diallo','demo12@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+224622000012','ROLE_USER',TRUE,'SENDME-DEMO0012',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 44 HOUR),DATE_SUB(NOW(), INTERVAL 44 HOUR)
FROM users u WHERE u.email='demo11@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo12@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Hawa','Camara','demo13@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+225080000013','ROLE_USER',TRUE,'SENDME-DEMO0013',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 40 HOUR),DATE_SUB(NOW(), INTERVAL 40 HOUR)
FROM users u WHERE u.email='demo12@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo13@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Issa','Traoré','demo14@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+223770000014','ROLE_USER',TRUE,'SENDME-DEMO0014',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 36 HOUR),DATE_SUB(NOW(), INTERVAL 36 HOUR)
FROM users u WHERE u.email='demo13@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo14@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Fatou','Bintou','demo15@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+226710000015','ROLE_USER',TRUE,'SENDME-DEMO0015',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 32 HOUR),DATE_SUB(NOW(), INTERVAL 32 HOUR)
FROM users u WHERE u.email='demo14@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo15@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Mohamed','Lamine','demo16@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+227910000016','ROLE_USER',TRUE,'SENDME-DEMO0016',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 28 HOUR),DATE_SUB(NOW(), INTERVAL 28 HOUR)
FROM users u WHERE u.email='demo15@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo16@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Grace','Owusu','demo17@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+233250000017','ROLE_USER',TRUE,'SENDME-DEMO0017',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 24 HOUR),DATE_SUB(NOW(), INTERVAL 24 HOUR)
FROM users u WHERE u.email='demo16@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo17@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Salma','El Amrani','demo18@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+212610000018','ROLE_USER',TRUE,'SENDME-DEMO0018',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 20 HOUR),DATE_SUB(NOW(), INTERVAL 20 HOUR)
FROM users u WHERE u.email='demo17@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo18@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Nour','Ben Amor','demo19@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+216210000019','ROLE_USER',TRUE,'SENDME-DEMO0019',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 16 HOUR),DATE_SUB(NOW(), INTERVAL 16 HOUR)
FROM users u WHERE u.email='demo18@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo19@sendme.local');

INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT 'Aya','Koffi','demo20@sendme.local','$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK','+225060000020','ROLE_USER',TRUE,'SENDME-DEMO0020',u.id,TRUE,DATE_SUB(NOW(), INTERVAL 12 HOUR),DATE_SUB(NOW(), INTERVAL 12 HOUR)
FROM users u WHERE u.email='demo19@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM users x WHERE x.email='demo20@sendme.local');

-- ────────────────────────────────────────────────────────────
-- 7. BENEFICIARIES — 2e lot (+10)
-- ────────────────────────────────────────────────────────────
INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Ndeye Fatou','Ndiaye',u.id,DATE_SUB(NOW(), INTERVAL 46 HOUR),DATE_SUB(NOW(), INTERVAL 46 HOUR)
FROM users u WHERE u.email='demo11@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Ndeye Fatou' AND b.last_name='Ndiaye');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Mamadou Saliou','Diallo',u.id,DATE_SUB(NOW(), INTERVAL 42 HOUR),DATE_SUB(NOW(), INTERVAL 42 HOUR)
FROM users u WHERE u.email='demo12@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Mamadou Saliou' AND b.last_name='Diallo');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Awa','Konaté',u.id,DATE_SUB(NOW(), INTERVAL 38 HOUR),DATE_SUB(NOW(), INTERVAL 38 HOUR)
FROM users u WHERE u.email='demo13@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Awa' AND b.last_name='Konaté');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Ibrahim','Coulibaly',u.id,DATE_SUB(NOW(), INTERVAL 34 HOUR),DATE_SUB(NOW(), INTERVAL 34 HOUR)
FROM users u WHERE u.email='demo14@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Ibrahim' AND b.last_name='Coulibaly');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Rasmané','Ouédraogo',u.id,DATE_SUB(NOW(), INTERVAL 30 HOUR),DATE_SUB(NOW(), INTERVAL 30 HOUR)
FROM users u WHERE u.email='demo15@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Rasmané' AND b.last_name='Ouédraogo');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Hadiza','Mahamadou',u.id,DATE_SUB(NOW(), INTERVAL 26 HOUR),DATE_SUB(NOW(), INTERVAL 26 HOUR)
FROM users u WHERE u.email='demo16@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Hadiza' AND b.last_name='Mahamadou');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Kwame','Asante',u.id,DATE_SUB(NOW(), INTERVAL 22 HOUR),DATE_SUB(NOW(), INTERVAL 22 HOUR)
FROM users u WHERE u.email='demo17@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Kwame' AND b.last_name='Asante');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Omar','Benjelloun',u.id,DATE_SUB(NOW(), INTERVAL 18 HOUR),DATE_SUB(NOW(), INTERVAL 18 HOUR)
FROM users u WHERE u.email='demo18@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Omar' AND b.last_name='Benjelloun');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Syrine','Trabelsi',u.id,DATE_SUB(NOW(), INTERVAL 14 HOUR),DATE_SUB(NOW(), INTERVAL 14 HOUR)
FROM users u WHERE u.email='demo19@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Syrine' AND b.last_name='Trabelsi');

INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT 'Serge','Kouadio',u.id,DATE_SUB(NOW(), INTERVAL 10 HOUR),DATE_SUB(NOW(), INTERVAL 10 HOUR)
FROM users u WHERE u.email='demo20@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id=u.id AND b.first_name='Serge' AND b.last_name='Kouadio');

-- ────────────────────────────────────────────────────────────
-- 8. BENEFICIARY_CHANNELS — 2e lot (+10) — 7 Mobile Money + 3 virements
-- ────────────────────────────────────────────────────────────
INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'WAVE','+221780000111','SEN',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 46 HOUR),DATE_SUB(NOW(), INTERVAL 46 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo11@sendme.local' AND b.first_name='Ndeye Fatou' AND b.last_name='Ndiaye'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='WAVE');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'ORANGE_MONEY','+224622000112','GIN',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 42 HOUR),DATE_SUB(NOW(), INTERVAL 42 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo12@sendme.local' AND b.first_name='Mamadou Saliou' AND b.last_name='Diallo'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='ORANGE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MTN_MOBILE_MONEY','+225080000113','CIV',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 38 HOUR),DATE_SUB(NOW(), INTERVAL 38 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo13@sendme.local' AND b.first_name='Awa' AND b.last_name='Konaté'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MTN_MOBILE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MOOV_MONEY','+223770000114','MLI',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 34 HOUR),DATE_SUB(NOW(), INTERVAL 34 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo14@sendme.local' AND b.first_name='Ibrahim' AND b.last_name='Coulibaly'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MOOV_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'ORANGE_MONEY','+226710000115','BFA',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 30 HOUR),DATE_SUB(NOW(), INTERVAL 30 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo15@sendme.local' AND b.first_name='Rasmané' AND b.last_name='Ouédraogo'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='ORANGE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'AIRTEL_MONEY','+227910000116','NER',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 26 HOUR),DATE_SUB(NOW(), INTERVAL 26 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo16@sendme.local' AND b.first_name='Hadiza' AND b.last_name='Mahamadou'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='AIRTEL_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'MTN_MOBILE_MONEY','+233250000117','GHA',NULL,NULL,NULL,TRUE,DATE_SUB(NOW(), INTERVAL 22 HOUR),DATE_SUB(NOW(), INTERVAL 22 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo17@sendme.local' AND b.first_name='Kwame' AND b.last_name='Asante'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='MTN_MOBILE_MONEY');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'MAR','Banque Populaire du Maroc','MA641500000000000000000001','BCPOMAMC',TRUE,DATE_SUB(NOW(), INTERVAL 18 HOUR),DATE_SUB(NOW(), INTERVAL 18 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo18@sendme.local' AND b.first_name='Omar' AND b.last_name='Benjelloun'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'TUN','Amen Bank','TN5912000002000000123456','AMENTNTT',TRUE,DATE_SUB(NOW(), INTERVAL 14 HOUR),DATE_SUB(NOW(), INTERVAL 14 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo19@sendme.local' AND b.first_name='Syrine' AND b.last_name='Trabelsi'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT b.id,'BANK_TRANSFER',NULL,'CIV','Ecobank Côte d''Ivoire','CI93CI0080111301134291200590','ECOCCIAB',TRUE,DATE_SUB(NOW(), INTERVAL 10 HOUR),DATE_SUB(NOW(), INTERVAL 10 HOUR)
FROM beneficiaries b JOIN users u ON u.id=b.user_id
WHERE u.email='demo20@sendme.local' AND b.first_name='Serge' AND b.last_name='Kouadio'
  AND NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id=b.id AND c.channel='BANK_TRANSFER');

-- ────────────────────────────────────────────────────────────
-- 9. TRANSACTIONS — 2e lot (+10) — sender / beneficiary / canal liés
-- ────────────────────────────────────────────────────────────
INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2001',45.00,'EUR',430478.10,'GNF',9566.180000,0.68,'COMPLETED','WAVE','demo-idem-2001',u.id,b.id,DATE_SUB(NOW(), INTERVAL 46 HOUR),DATE_SUB(NOW(), INTERVAL 46 HOUR),'pi_demo_2001','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Ndeye Fatou' AND b.last_name='Ndiaye'
WHERE u.email='demo11@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2001');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2002',110.00,'EUR',1052279.80,'GNF',9566.180000,1.65,'COMPLETED','ORANGE_MONEY','demo-idem-2002',u.id,b.id,DATE_SUB(NOW(), INTERVAL 42 HOUR),DATE_SUB(NOW(), INTERVAL 42 HOUR),'pi_demo_2002','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Mamadou Saliou' AND b.last_name='Diallo'
WHERE u.email='demo12@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2002');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2003',25.00,'EUR',16398.93,'XOF',655.957000,0.38,'PENDING','MTN_MOBILE_MONEY','demo-idem-2003',u.id,b.id,DATE_SUB(NOW(), INTERVAL 38 HOUR),DATE_SUB(NOW(), INTERVAL 38 HOUR),'pi_demo_2003','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Awa' AND b.last_name='Konaté'
WHERE u.email='demo13@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2003');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2004',160.00,'EUR',104953.12,'XOF',655.957000,2.40,'COMPLETED','MOOV_MONEY','demo-idem-2004',u.id,b.id,DATE_SUB(NOW(), INTERVAL 34 HOUR),DATE_SUB(NOW(), INTERVAL 34 HOUR),'pi_demo_2004','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Ibrahim' AND b.last_name='Coulibaly'
WHERE u.email='demo14@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2004');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2005',85.00,'EUR',55756.35,'XOF',655.957000,1.28,'PROCESSING','ORANGE_MONEY','demo-idem-2005',u.id,b.id,DATE_SUB(NOW(), INTERVAL 30 HOUR),DATE_SUB(NOW(), INTERVAL 30 HOUR),'pi_demo_2005','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Rasmané' AND b.last_name='Ouédraogo'
WHERE u.email='demo15@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2005');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2006',300.00,'EUR',196787.10,'XOF',655.957000,4.50,'COMPLETED','AIRTEL_MONEY','demo-idem-2006',u.id,b.id,DATE_SUB(NOW(), INTERVAL 26 HOUR),DATE_SUB(NOW(), INTERVAL 26 HOUR),'pi_demo_2006','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Hadiza' AND b.last_name='Mahamadou'
WHERE u.email='demo16@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2006');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2007',65.00,'EUR',923.00,'GHS',14.200000,0.98,'FAILED','MTN_MOBILE_MONEY','demo-idem-2007',u.id,b.id,DATE_SUB(NOW(), INTERVAL 22 HOUR),DATE_SUB(NOW(), INTERVAL 22 HOUR),'pi_demo_2007','failed',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Kwame' AND b.last_name='Asante'
WHERE u.email='demo17@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2007');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2008',400.00,'EUR',4320.00,'MAD',10.800000,6.00,'COMPLETED','BANK_TRANSFER','demo-idem-2008',u.id,b.id,DATE_SUB(NOW(), INTERVAL 18 HOUR),DATE_SUB(NOW(), INTERVAL 18 HOUR),'pi_demo_2008','succeeded',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Omar' AND b.last_name='Benjelloun'
WHERE u.email='demo18@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2008');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2009',95.00,'EUR',323.00,'TND',3.400000,1.43,'PENDING','BANK_TRANSFER','demo-idem-2009',u.id,b.id,DATE_SUB(NOW(), INTERVAL 14 HOUR),DATE_SUB(NOW(), INTERVAL 14 HOUR),'pi_demo_2009','processing',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Syrine' AND b.last_name='Trabelsi'
WHERE u.email='demo19@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2009');

INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT 'TXN-20261117-2010',70.00,'EUR',45916.99,'XOF',655.957000,1.05,'FAILED','BANK_TRANSFER','demo-idem-2010',u.id,b.id,DATE_SUB(NOW(), INTERVAL 10 HOUR),DATE_SUB(NOW(), INTERVAL 10 HOUR),'pi_demo_2010','failed',0.00
FROM users u JOIN beneficiaries b ON b.user_id=u.id AND b.first_name='Serge' AND b.last_name='Kouadio'
WHERE u.email='demo20@sendme.local'
  AND NOT EXISTS (SELECT 1 FROM transactions t WHERE t.reference='TXN-20261117-2010');

-- ────────────────────────────────────────────────────────────
-- 10. NOTIFICATIONS — 2e lot (+10) — 1 notification par transaction
-- ────────────────────────────────────────────────────────────
INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-2001 a été complété avec succès. Le bénéficiaire a reçu 430 478,10 GNF.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 46 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2001'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-2002 a été complété avec succès. Le bénéficiaire a reçu 1 052 279,80 GNF.','TRANSFER_COMPLETED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 42 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2002'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-2003 initié — traitement en cours vers le bénéficiaire.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 38 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2003'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-2004 a été complété avec succès. Le bénéficiaire a reçu 104 953,12 XOF.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 34 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2004'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-2005 en cours de traitement — vous serez notifié à la fin de l''opération.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 30 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2005'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-2006 a été complété avec succès. Le bénéficiaire a reçu 196 787,10 XOF.','TRANSFER_COMPLETED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 26 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2006'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Le transfert TXN-20261117-2007 a échoué. Le montant débité sera remboursé sous 24 heures.','TRANSFER_FAILED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 22 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2007'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_FAILED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Votre transfert TXN-20261117-2008 a été complété avec succès. Le bénéficiaire a reçu 4 320,00 MAD.','TRANSFER_COMPLETED',TRUE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 18 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2008'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_COMPLETED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Transfert TXN-20261117-2009 initié — traitement en cours vers le bénéficiaire.','TRANSFER_INITIATED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 14 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2009'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_INITIATED');

INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT 'Le transfert TXN-20261117-2010 a échoué. Le montant débité sera remboursé sous 24 heures.','TRANSFER_FAILED',FALSE,t.sender_id,t.id,DATE_SUB(NOW(), INTERVAL 10 HOUR)
FROM transactions t WHERE t.reference='TXN-20261117-2010'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id=t.id AND n.type='TRANSFER_FAILED');



-- ────────────────────────────────────────────────────────────
-- 12. LOT GÉNÉRÉ — demo21 … demo48 (total = 50 utilisateurs)
-- ────────────────────────────────────────────────────────────
-- Ajoute 28 utilisateurs, chacun avec 1 bénéficiaire, 1 canal,
-- 1 transaction et 1 notification (les tokens de vérification email
-- sont remplis par la section 11, qui couvre tous les demo*).
-- Suite de travail 21..48 (table temporaire, non persistée).
CREATE TEMPORARY TABLE IF NOT EXISTS tmp_demo_seq (n INT PRIMARY KEY);
INSERT IGNORE INTO tmp_demo_seq (n) VALUES
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),
(41),(42),(43),(44),(45),(46),(47),(48);

SET @demo_firsts = 'Kadidia,Oumar,Aminata,Bakary,Mariam,Ismaël,Djeneba,Souleymane,Hawa,Abdoulaye,Rokia,Lansana,Fanta,Alseny,Mariama,Thierno,Nabintou,Sékou,Coumba,Maimouna,Alpha,Kadiatou,Amadou,Binta,Youssouf,Salif,Aïcha,Mory';
SET @demo_lasts = 'Diallo,Camara,Bah,Sow,Barry,Condé,Keïta,Traoré,Sylla,Touré,Ndiaye,Konaté,Coulibaly,Ouédraogo,Mahamadou,Asante,Benjelloun,Trabelsi,Kouadio,Koffi,Mensah,Diarra,Fofana,Sangaré,Doumbouya,Cissé,Diakité,Baldé';
SET @demo_ben_firsts = 'Fanta,Mamadou,Binta,Sory,Hawa,Lamine,Kadiatou,Ousmane,Awa,Mohamed,Nene,Sékou,Djibril,Mariama,Ibrahima,Aminata,Fatoumata,Youssouf,Tenin,Alassane,Nana,Boubacar,Ramata,Issa,Kankou,Adama,Saran,Fodé';

-- 12.1 USERS (+28)
INSERT INTO users (first_name, last_name, email, password_hash, phone_number, role, is_active, referral_code, referred_by_id, email_verified, created_at, updated_at)
SELECT
    SUBSTRING_INDEX(SUBSTRING_INDEX(@demo_firsts, ',', s.n - 20), ',', -1),
    SUBSTRING_INDEX(SUBSTRING_INDEX(@demo_lasts, ',', s.n - 20), ',', -1),
    CONCAT('demo', s.n, '@sendme.local'),
    '$2a$10$d6vVUZcTBRl4G0NsFUG.z.xvnyC0TEF6UxYqJh1Lj.BzZESOOValK',
    CONCAT('+2246210', LPAD(s.n, 4, '0')),
    'ROLE_USER',
    TRUE,
    CONCAT('SENDME-DEMO', LPAD(s.n, 4, '0')),
    (SELECT id FROM users WHERE email = 'demo1@sendme.local'),
    TRUE,
    DATE_SUB(NOW(), INTERVAL (49 - s.n) HOUR),
    DATE_SUB(NOW(), INTERVAL (49 - s.n) HOUR)
FROM tmp_demo_seq s
WHERE NOT EXISTS (SELECT 1 FROM users x WHERE x.email = CONCAT('demo', s.n, '@sendme.local'));

-- 12.2 BENEFICIARIES (+28)
INSERT INTO beneficiaries (first_name, last_name, user_id, created_at, updated_at)
SELECT
    SUBSTRING_INDEX(SUBSTRING_INDEX(@demo_ben_firsts, ',', s.n - 20), ',', -1),
    SUBSTRING_INDEX(SUBSTRING_INDEX(@demo_lasts, ',', s.n - 20), ',', -1),
    u.id,
    DATE_SUB(NOW(), INTERVAL (48 - s.n) HOUR),
    DATE_SUB(NOW(), INTERVAL (48 - s.n) HOUR)
FROM tmp_demo_seq s
JOIN users u ON u.email = CONCAT('demo', s.n, '@sendme.local')
WHERE NOT EXISTS (SELECT 1 FROM beneficiaries b WHERE b.user_id = u.id);

-- 12.3 BENEFICIARY_CHANNELS (+28) — canal + pays cohérents (rotation sur 10)
INSERT INTO beneficiary_channels (beneficiary_id, channel, phone_number, country_code, bank_name, iban, bic, is_primary, created_at, updated_at)
SELECT
    b.id,
    CASE MOD(s.n, 10)
        WHEN 0 THEN 'ORANGE_MONEY'   WHEN 1 THEN 'WAVE'
        WHEN 2 THEN 'MTN_MOBILE_MONEY' WHEN 3 THEN 'MOOV_MONEY'
        WHEN 4 THEN 'AIRTEL_MONEY'   WHEN 5 THEN 'ORANGE_MONEY'
        WHEN 6 THEN 'MTN_MOBILE_MONEY' WHEN 7 THEN 'BANK_TRANSFER'
        WHEN 8 THEN 'BANK_TRANSFER'  ELSE 'ORANGE_MONEY'
    END,
    CASE MOD(s.n, 10)
        WHEN 7 THEN NULL WHEN 8 THEN NULL
        ELSE CONCAT('+2246220', LPAD(s.n, 4, '0'))
    END,
    CASE MOD(s.n, 10)
        WHEN 0 THEN 'GIN' WHEN 1 THEN 'SEN' WHEN 2 THEN 'CIV'
        WHEN 3 THEN 'MLI' WHEN 4 THEN 'BFA' WHEN 5 THEN 'NER'
        WHEN 6 THEN 'GHA' WHEN 7 THEN 'MAR' WHEN 8 THEN 'TUN'
        ELSE 'CMR'
    END,
    CASE MOD(s.n, 10)
        WHEN 7 THEN 'Attijariwafa Bank'
        WHEN 8 THEN 'Amen Bank'
        ELSE NULL
    END,
    CASE MOD(s.n, 10)
        WHEN 7 THEN CONCAT('MA64', LPAD(s.n * 7919, 24, '0'))
        WHEN 8 THEN CONCAT('TN59', LPAD(s.n * 7919, 20, '0'))
        ELSE NULL
    END,
    CASE MOD(s.n, 10)
        WHEN 7 THEN 'BCMAMAMC'
        WHEN 8 THEN 'AMENTNTT'
        ELSE NULL
    END,
    TRUE,
    DATE_SUB(NOW(), INTERVAL (48 - s.n) HOUR),
    DATE_SUB(NOW(), INTERVAL (48 - s.n) HOUR)
FROM tmp_demo_seq s
JOIN users u ON u.email = CONCAT('demo', s.n, '@sendme.local')
JOIN beneficiaries b ON b.user_id = u.id
WHERE NOT EXISTS (SELECT 1 FROM beneficiary_channels c WHERE c.beneficiary_id = b.id);

-- 12.4 TRANSACTIONS (+28)
INSERT INTO transactions (reference, amount_sent, currency_sent, amount_received, currency_received, exchange_rate, fees, status, channel, idempotency_key, sender_id, beneficiary_id, created_at, updated_at, stripe_payment_intent_id, stripe_payment_status, discount)
SELECT
    CONCAT('TXN-20261117-3', LPAD(x.n - 20, 3, '0')),
    x.amount,
    'EUR',
    ROUND(x.amount * x.rate, 2),
    x.currency,
    x.rate,
    ROUND(x.amount * 0.015, 2),
    x.status,
    x.channel,
    CONCAT('demo-idem-3', LPAD(x.n - 20, 3, '0')),
    u.id,
    b.id,
    DATE_SUB(NOW(), INTERVAL (48 - x.n) HOUR),
    DATE_SUB(NOW(), INTERVAL (48 - x.n) HOUR),
    CONCAT('pi_demo_3', LPAD(x.n - 20, 3, '0')),
    CASE x.status
        WHEN 'COMPLETED' THEN 'succeeded'
        WHEN 'REFUNDED'  THEN 'succeeded'
        WHEN 'FAILED'    THEN 'failed'
        ELSE 'processing'
    END,
    0.00
FROM (
    SELECT
        s.n,
        (10 * (s.n - 20) + 20) AS amount,
        CASE MOD(s.n, 10)
            WHEN 0 THEN 9566.180000 WHEN 1 THEN 655.957000
            WHEN 2 THEN 655.957000  WHEN 3 THEN 655.957000
            WHEN 4 THEN 655.957000  WHEN 5 THEN 655.957000
            WHEN 6 THEN 14.200000   WHEN 7 THEN 10.800000
            WHEN 8 THEN 3.400000    ELSE 655.957000
        END AS rate,
        CASE MOD(s.n, 10)
            WHEN 0 THEN 'GNF' WHEN 6 THEN 'GHS' WHEN 7 THEN 'MAD'
            WHEN 8 THEN 'TND' WHEN 9 THEN 'XAF'
            ELSE 'XOF'
        END AS currency,
        CASE MOD(s.n, 10)
            WHEN 0 THEN 'ORANGE_MONEY'     WHEN 1 THEN 'WAVE'
            WHEN 2 THEN 'MTN_MOBILE_MONEY' WHEN 3 THEN 'MOOV_MONEY'
            WHEN 4 THEN 'AIRTEL_MONEY'     WHEN 5 THEN 'ORANGE_MONEY'
            WHEN 6 THEN 'MTN_MOBILE_MONEY' WHEN 7 THEN 'BANK_TRANSFER'
            WHEN 8 THEN 'BANK_TRANSFER'    ELSE 'ORANGE_MONEY'
        END AS channel,
        CASE MOD(s.n, 5)
            WHEN 0 THEN 'COMPLETED' WHEN 1 THEN 'PENDING'
            WHEN 2 THEN 'PROCESSING' WHEN 3 THEN 'FAILED'
            ELSE 'REFUNDED'
        END AS status
    FROM tmp_demo_seq s
) x
JOIN users u ON u.email = CONCAT('demo', x.n, '@sendme.local')
JOIN beneficiaries b ON b.user_id = u.id
WHERE NOT EXISTS (
    SELECT 1 FROM transactions t
    WHERE t.reference = CONCAT('TXN-20261117-3', LPAD(x.n - 20, 3, '0'))
);

-- 12.5 NOTIFICATIONS (+28) — 1 par nouvelle transaction
INSERT INTO notifications (message, type, is_read, user_id, transaction_id, created_at)
SELECT
    CONCAT('Votre transfert ', t.reference, ' a été traité (statut ', t.status, ').'),
    CASE t.status
        WHEN 'COMPLETED' THEN 'TRANSFER_COMPLETED'
        WHEN 'REFUNDED'  THEN 'TRANSFER_REFUNDED'
        WHEN 'FAILED'    THEN 'TRANSFER_FAILED'
        ELSE 'TRANSFER_INITIATED'
    END,
    CASE WHEN t.status IN ('COMPLETED', 'REFUNDED') THEN TRUE ELSE FALSE END,
    t.sender_id,
    t.id,
    t.created_at
FROM transactions t
WHERE t.reference LIKE 'TXN-20261117-3%'
  AND NOT EXISTS (SELECT 1 FROM notifications n WHERE n.transaction_id = t.id);

DROP TEMPORARY TABLE IF EXISTS tmp_demo_seq;

-- ────────────────────────────────────────────────────────────
-- 12.6 USERS — tokens de vérification email (tous les comptes demo*)
-- ────────────────────────────────────────────────────────────
-- Les comptes de démo sont déjà vérifiés (email_verified = TRUE).
-- On remplit donc les colonnes avec des tokens uniques déjà EXPIRÉS
-- (created_at + 48 h, plafonné à maintenant - 1 h pour les comptes
--  récents), ce qui correspond à un token consommé.
-- Le login reste fonctionnel ; verifyEmail() renverra « lien expiré ».
UPDATE users
SET email_verification_token = CONCAT('demo-verify-', id, '-4a00-8000-000000000001'),
    email_verification_token_expires_at = LEAST(
        DATE_ADD(created_at, INTERVAL 48 HOUR),
        DATE_SUB(NOW(), INTERVAL 1 HOUR)
    )
WHERE email LIKE 'demo%@sendme.local';

COMMIT;

-- END OF SCRIPT
