
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    limit_bal INTEGER NOT NULL CHECK (limit_bal > 0),
    sex INTEGER NOT NULL CHECK (sex IN (1, 2)),
    education INTEGER NOT NULL CHECK (education BETWEEN 1 AND 4),
    marriage INTEGER NOT NULL CHECK (marriage BETWEEN 1 AND 3),
    age INTEGER NOT NULL CHECK (age > 0)
);

CREATE TABLE IF NOT EXISTS monthly_bills (
    customer_id INTEGER NOT NULL,
    month TEXT NOT NULL,
    bill_amount INTEGER NOT NULL,
    PRIMARY KEY (customer_id, month),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS monthly_payments (
    customer_id INTEGER NOT NULL,
    month TEXT NOT NULL,
    payment_amount INTEGER NOT NULL
        CHECK (payment_amount >= 0),
    PRIMARY KEY (customer_id, month),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS repayment_status (
    customer_id INTEGER NOT NULL,
    month TEXT NOT NULL,
    pay_status INTEGER NOT NULL
        CHECK (pay_status BETWEEN -2 AND 8),
    PRIMARY KEY (customer_id, month),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS customer_features (
    customer_id INTEGER PRIMARY KEY,
    "util_1" REAL NOT NULL,
    "util_2" REAL NOT NULL,
    "util_3" REAL NOT NULL,
    "util_4" REAL NOT NULL,
    "util_5" REAL NOT NULL,
    "util_6" REAL NOT NULL,
    "util_avg_6m" REAL NOT NULL,
    "util_max_6m" REAL NOT NULL,
    "util_trend" REAL NOT NULL,
    "util_std_6m" REAL NOT NULL,
    "pay_ratio_1" REAL NOT NULL,
    "no_bill_1" INTEGER NOT NULL,
    "pay_ratio_2" REAL NOT NULL,
    "no_bill_2" INTEGER NOT NULL,
    "pay_ratio_3" REAL NOT NULL,
    "no_bill_3" INTEGER NOT NULL,
    "pay_ratio_4" REAL NOT NULL,
    "no_bill_4" INTEGER NOT NULL,
    "pay_ratio_5" REAL NOT NULL,
    "no_bill_5" INTEGER NOT NULL,
    "pay_ratio_avg" REAL NOT NULL,
    "pay_ratio_min" REAL NOT NULL,
    "no_bill_count" INTEGER NOT NULL,
    "pay_1_delay" INTEGER NOT NULL,
    "pay_1_minus2_flag" INTEGER NOT NULL,
    "pay_1_minus1_flag" INTEGER NOT NULL,
    "pay_2_delay" INTEGER NOT NULL,
    "pay_2_minus2_flag" INTEGER NOT NULL,
    "pay_2_minus1_flag" INTEGER NOT NULL,
    "pay_3_delay" INTEGER NOT NULL,
    "pay_3_minus2_flag" INTEGER NOT NULL,
    "pay_3_minus1_flag" INTEGER NOT NULL,
    "pay_4_delay" INTEGER NOT NULL,
    "pay_4_minus2_flag" INTEGER NOT NULL,
    "pay_4_minus1_flag" INTEGER NOT NULL,
    "pay_5_delay" INTEGER NOT NULL,
    "pay_5_minus2_flag" INTEGER NOT NULL,
    "pay_5_minus1_flag" INTEGER NOT NULL,
    "pay_6_delay" INTEGER NOT NULL,
    "pay_6_minus2_flag" INTEGER NOT NULL,
    "pay_6_minus1_flag" INTEGER NOT NULL,
    "months_delayed_6m" INTEGER NOT NULL,
    "max_delay_6m" INTEGER NOT NULL,
    "total_delay_6m" INTEGER NOT NULL,
    "recent_delay" INTEGER NOT NULL,
    "delay_streak" INTEGER NOT NULL,
    "delay_trend" INTEGER NOT NULL,
    "ead" INTEGER NOT NULL,
    "avg_bill_6m" REAL NOT NULL,
    "avg_payment_6m" REAL NOT NULL,
    "zero_payment_months" INTEGER NOT NULL,
    "negative_bill_months" INTEGER NOT NULL,
    "balance_trend" INTEGER NOT NULL,
    "age_group" TEXT NOT NULL,
    "limit_tier" TEXT NOT NULL,
    "utilisation_band" TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS default_outcomes (
    customer_id INTEGER PRIMARY KEY,
    default_next_month INTEGER NOT NULL
        CHECK (default_next_month IN (0, 1)),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE INDEX IF NOT EXISTS idx_bills_month
ON monthly_bills(month);

CREATE INDEX IF NOT EXISTS idx_payments_month
ON monthly_payments(month);

CREATE INDEX IF NOT EXISTS idx_repayment_month
ON repayment_status(month);

CREATE INDEX IF NOT EXISTS idx_repayment_pay_status
ON repayment_status(pay_status);

CREATE INDEX IF NOT EXISTS idx_default_outcome
ON default_outcomes(default_next_month);
