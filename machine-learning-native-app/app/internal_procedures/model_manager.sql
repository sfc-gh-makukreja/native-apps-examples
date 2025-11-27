-- model_manager.sql
-- Simple internal model manager procedure for testing

CREATE OR REPLACE PROCEDURE internal.MODEL_MANAGER(
  ACTION VARCHAR,
  MODEL_NAME VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN
  -- Simple model management logic for testing
  RETURN 'SUCCESS: Model management action ' || ACTION || ' performed on ' || MODEL_NAME;
END;
$$;
