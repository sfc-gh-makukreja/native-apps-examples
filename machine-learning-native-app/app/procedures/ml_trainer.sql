-- ml_trainer.sql
-- Machine Learning model training procedure with environment-agnostic design

CREATE OR REPLACE PROCEDURE core.ML_TRAINER(
  MODEL_TYPE VARCHAR,
  TRAINING_TABLE VARCHAR,
  OUTPUT_MODEL_NAME VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS CALLER
AS
$$
DECLARE
  consumer_db STRING;
  result_message STRING;
BEGIN
  -- Get environment references (no hardcoded database names)
  SELECT REF_VALUE INTO consumer_db FROM config.REFERENCES WHERE REF_NAME = 'consumer_database';
  
  -- Call internal audit/security procedures
  CALL internal.AUDIT_LOGGER('ML_TRAINER', 'STARTED - Model: ' || MODEL_TYPE);
  CALL internal.SECURITY_HANDLER('VALIDATE_TRAINING_ACCESS');
  
  -- Proprietary ML training logic (IP protected)
  CASE (UPPER(MODEL_TYPE))
    WHEN 'LINEAR_REGRESSION' THEN
      EXECUTE IMMEDIATE 'CREATE OR REPLACE MODEL ' || consumer_db || '.ml_models.' || OUTPUT_MODEL_NAME ||
        ' FROM (SELECT * FROM ' || consumer_db || '.' || TRAINING_TABLE || ') TARGET customer_lifetime_value';
        
    WHEN 'CLASSIFICATION' THEN
      EXECUTE IMMEDIATE 'CREATE OR REPLACE MODEL ' || consumer_db || '.ml_models.' || OUTPUT_MODEL_NAME ||
        ' FROM (SELECT * FROM ' || consumer_db || '.' || TRAINING_TABLE || ') TARGET classification_label';
        
    WHEN 'TIME_SERIES' THEN
      EXECUTE IMMEDIATE 'CREATE OR REPLACE MODEL ' || consumer_db || '.ml_models.' || OUTPUT_MODEL_NAME ||
        ' FROM (SELECT * FROM ' || consumer_db || '.' || TRAINING_TABLE || 
        ') TARGET forecast_value PARTITION BY entity ORDER BY date_column';
        
    ELSE
      result_message := 'ERROR: Unsupported model type: ' || MODEL_TYPE;
      RETURN result_message;
  END CASE;
  
  result_message := 'SUCCESS: Model ' || OUTPUT_MODEL_NAME || ' trained with type ' || MODEL_TYPE;
  
  -- Log successful completion
  CALL internal.AUDIT_LOGGER('ML_TRAINER', 'COMPLETED - ' || result_message);
  
  RETURN result_message;
EXCEPTION
  WHEN OTHER THEN
    CALL internal.AUDIT_LOGGER('ML_TRAINER', 'ERROR - ' || SQLERRM);
    RETURN 'ERROR: ' || SQLERRM;
END;
$$;
