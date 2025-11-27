-- ml_trainer.sql
-- Simple ML trainer procedure for testing

CREATE OR REPLACE PROCEDURE core.ML_TRAINER(
  MODEL_TYPE VARCHAR,
  TRAINING_TABLE VARCHAR,
  OUTPUT_MODEL_NAME VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN
  -- Simple training logic for testing
  RETURN 'SUCCESS: Model ' || OUTPUT_MODEL_NAME || ' trained with type ' || MODEL_TYPE || ' using table ' || TRAINING_TABLE;
END;
$$;
