-- audit_logger.sql
-- Internal audit and compliance logging (proprietary, hidden from consumers)

CREATE OR REPLACE PROCEDURE internal.AUDIT_LOGGER(
  PROCEDURE_NAME VARCHAR,
  LOG_MESSAGE VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS CALLER
AS
$$
DECLARE
  consumer_db STRING;
  log_id STRING;
  environment_type STRING;
BEGIN
  -- Get environment context
  SELECT REF_VALUE INTO consumer_db FROM config.REFERENCES WHERE REF_NAME = 'consumer_database';
  
  -- Generate unique log ID (proprietary format)
  log_id := 'LOG_' || REPLACE(UUID_STRING(), '-', '') || '_' || EXTRACT(EPOCH FROM CURRENT_TIMESTAMP());
  
  -- Determine environment type for compliance categorization
  CASE
    WHEN UPPER(consumer_db) LIKE '%PROD%' THEN
      environment_type := 'PRODUCTION';
    WHEN UPPER(consumer_db) LIKE '%QA%' OR UPPER(consumer_db) LIKE '%PREPROD%' THEN
      environment_type := 'QA_PREPROD';
    ELSE
      environment_type := 'DEVELOPMENT';
  END CASE;
  
  -- Proprietary audit logging with compliance features (IP protected)
  INSERT INTO internal.AUDIT_LOG VALUES (
    log_id,
    CURRENT_TIMESTAMP(),
    PROCEDURE_NAME,
    LOG_MESSAGE,
    consumer_db,
    environment_type,
    CURRENT_USER(),
    CURRENT_SESSION(),
    -- Proprietary risk scoring algorithm
    CASE 
      WHEN LOG_MESSAGE LIKE '%ERROR%' THEN 'HIGH'
      WHEN LOG_MESSAGE LIKE '%STARTED%' OR LOG_MESSAGE LIKE '%COMPLETED%' THEN 'LOW'
      ELSE 'MEDIUM'
    END
  );
  
  -- Advanced compliance reporting (proprietary)
  IF environment_type = 'PRODUCTION' AND LOG_MESSAGE LIKE '%ERROR%' THEN
    -- Proprietary production error handling
    INSERT INTO internal.COMPLIANCE_ALERTS VALUES (
      log_id,
      CURRENT_TIMESTAMP(),
      'PRODUCTION_ERROR',
      PROCEDURE_NAME || ': ' || LOG_MESSAGE,
      'REQUIRES_REVIEW'
    );
  END IF;
  
  RETURN 'AUDIT_LOGGED: ' || log_id;
EXCEPTION
  WHEN OTHER THEN
    RETURN 'AUDIT_ERROR: ' || SQLERRM;
END;
$$;

-- Create internal audit tables (hidden from consumers)
CREATE TABLE IF NOT EXISTS internal.AUDIT_LOG (
  LOG_ID STRING PRIMARY KEY,
  LOG_TIMESTAMP TIMESTAMP_NTZ,
  PROCEDURE_NAME VARCHAR,
  LOG_MESSAGE VARCHAR,
  DATABASE_CONTEXT VARCHAR,
  ENVIRONMENT_TYPE VARCHAR,
  USER_CONTEXT VARCHAR,
  SESSION_CONTEXT VARCHAR,
  RISK_LEVEL VARCHAR
);

CREATE TABLE IF NOT EXISTS internal.COMPLIANCE_ALERTS (
  ALERT_ID STRING PRIMARY KEY,
  ALERT_TIMESTAMP TIMESTAMP_NTZ,
  ALERT_TYPE VARCHAR,
  ALERT_MESSAGE VARCHAR,
  ALERT_STATUS VARCHAR
);
