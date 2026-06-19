-- Migration: Add request_type to bill_requests to support Call Waiter feature
-- Run this once against the existing database.

ALTER TABLE bill_requests
ADD COLUMN request_type ENUM('bill_request', 'call_waiter')
NOT NULL DEFAULT 'bill_request'
AFTER table_id;
