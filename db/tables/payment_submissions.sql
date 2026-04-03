--liquibase formatted sql

--changeset rahul:020-create-payment-submissions
CREATE TABLE payment_submissions (
                                      id BIGSERIAL PRIMARY KEY,
                                      order_id BIGINT NOT NULL,
                                      provider VARCHAR(30) NOT NULL,
                                      expected_amount NUMERIC(15,2) NOT NULL,
                                      paid_amount NUMERIC(15,2),
                                      payer_mobile VARCHAR(30),
                                      transaction_reference VARCHAR(120),
                                      receipt_image_url TEXT,
                                      remarks TEXT,
                                      verification_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
                                      submitted_at TIMESTAMP WITHOUT TIME ZONE,
                                      verified_at TIMESTAMP WITHOUT TIME ZONE,
                                      verified_by VARCHAR(100),
                                      rejection_reason TEXT,
                                      created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                                      updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
                                      created_by VARCHAR(100) DEFAULT 'SYSTEM',
                                      updated_by VARCHAR(100),
                                      CONSTRAINT fk_payment_submissions_order
                                          FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
                                      CONSTRAINT chk_payment_submissions_provider
                                          CHECK (provider IN ('ESEWA', 'KHALTI', 'BANK_TRANSFER')),
                                      CONSTRAINT chk_payment_submissions_expected_amount_non_negative
                                          CHECK (expected_amount >= 0),
                                      CONSTRAINT chk_payment_submissions_paid_amount_non_negative
                                          CHECK (paid_amount IS NULL OR paid_amount >= 0),
                                      CONSTRAINT chk_payment_submissions_verification_status
                                          CHECK (verification_status IN ('PENDING', 'VERIFIED', 'REJECTED'))
);

--changeset rahul:020-create-payment-submissions-order-index
CREATE INDEX idx_payment_submissions_order_id ON payment_submissions(order_id);

--changeset rahul:020-create-payment-submissions-provider-index
CREATE INDEX idx_payment_submissions_provider ON payment_submissions(provider);

--changeset rahul:020-create-payment-submissions-status-index
CREATE INDEX idx_payment_submissions_verification_status ON payment_submissions(verification_status);
