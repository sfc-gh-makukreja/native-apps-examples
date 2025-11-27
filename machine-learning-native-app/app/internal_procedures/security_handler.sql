-- security_handler.sql
-- Simple internal security handler for testing

CREATE OR REPLACE PROCEDURE internal.SECURITY_HANDLER(
  SECURITY_CHECK VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN
  -- Simple security validation for testing
  RETURN 'SUCCESS: Security check ' || SECURITY_CHECK || ' validated';
END;
$$;
