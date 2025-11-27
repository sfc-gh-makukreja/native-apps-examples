-- data_transformer.sql
-- Simple data transformation procedure for testing

CREATE OR REPLACE PROCEDURE core.DATA_TRANSFORMER(
  INPUT_TABLE VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN
  -- Simple transformation logic for testing
  RETURN 'SUCCESS: Transformed data from table ' || INPUT_TABLE;
END;
$$;
