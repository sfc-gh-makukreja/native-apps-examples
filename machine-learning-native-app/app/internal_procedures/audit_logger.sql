-- audit_logger.sql
-- Simple internal audit logger for testing

CREATE OR REPLACE PROCEDURE internal.AUDIT_LOGGER(
  PROCEDURE_NAME VARCHAR,
  LOG_MESSAGE VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN
  -- Simple audit logging for testing
  RETURN 'SUCCESS: Logged ' || PROCEDURE_NAME || ' - ' || LOG_MESSAGE;
END;
$$;
