-- data_transformer.sql
-- Advanced data transformation for ML preprocessing

CREATE OR REPLACE PROCEDURE core.DATA_TRANSFORMER(
  INPUT_TABLE VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS CALLER
AS
$$
DECLARE
  consumer_db STRING;
  transformed_rows INTEGER;
  result_message STRING;
BEGIN
  -- Get environment references
  SELECT REF_VALUE INTO consumer_db FROM config.REFERENCES WHERE REF_NAME = 'consumer_database';
  
  -- Security and audit
  CALL internal.AUDIT_LOGGER('DATA_TRANSFORMER', 'STARTED - Table: ' || INPUT_TABLE);
  CALL internal.SECURITY_HANDLER('VALIDATE_TRANSFORM_ACCESS');
  
  -- Proprietary data transformation pipeline (IP protected)
  -- Feature engineering and data preprocessing
  EXECUTE IMMEDIATE 'CREATE OR REPLACE TABLE ' || consumer_db || '.ml_features.transformed_data AS
    WITH feature_engineering AS (
      SELECT 
        *,
        -- Proprietary feature engineering algorithms
        CASE WHEN numeric_column > 0 THEN LOG(numeric_column) ELSE 0 END AS log_feature,
        DATEDIFF(day, date_column, CURRENT_DATE()) AS days_since,
        -- Advanced statistical transformations
        (numeric_column - AVG(numeric_column) OVER()) / STDDEV(numeric_column) OVER() AS z_score,
        -- Proprietary ML-specific transformations
        CASE 
          WHEN category_column IN (''high_value'', ''premium'') THEN 1.0
          WHEN category_column = ''standard'' THEN 0.5
          ELSE 0.0
        END AS category_weight
      FROM ' || consumer_db || '.' || INPUT_TABLE || '
      WHERE numeric_column IS NOT NULL
    ),
    advanced_features AS (
      SELECT 
        *,
        -- Proprietary advanced feature creation
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY date_column) AS sequence_number,
        LAG(numeric_column, 1) OVER (PARTITION BY customer_id ORDER BY date_column) AS previous_value
      FROM feature_engineering
    )
    SELECT 
      *,
      -- Final proprietary transformations
      CASE WHEN previous_value IS NOT NULL THEN numeric_column - previous_value ELSE 0 END AS delta_value
    FROM advanced_features';
  
  -- Get transformation count
  EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM ' || consumer_db || '.ml_features.transformed_data'
    INTO transformed_rows;
  
  result_message := 'SUCCESS: Transformed ' || transformed_rows || ' rows from ' || INPUT_TABLE;
  
  -- Log completion
  CALL internal.AUDIT_LOGGER('DATA_TRANSFORMER', 'COMPLETED - ' || result_message);
  
  RETURN result_message;
EXCEPTION
  WHEN OTHER THEN
    CALL internal.AUDIT_LOGGER('DATA_TRANSFORMER', 'ERROR - ' || SQLERRM);
    RETURN 'ERROR: ' || SQLERRM;
END;
$$;
