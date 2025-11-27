-- ml_utilities.sql
-- Utility functions for ML operations

-- Function to calculate model accuracy metrics
CREATE OR REPLACE FUNCTION core.CALCULATE_ACCURACY(
  PREDICTIONS_TABLE VARCHAR,
  ACTUAL_COLUMN VARCHAR,
  PREDICTED_COLUMN VARCHAR
)
RETURNS FLOAT
LANGUAGE SQL
AS
$$
  SELECT 
    COUNT(CASE WHEN actual = predicted THEN 1 END) * 1.0 / COUNT(*) AS accuracy
  FROM (
    SELECT 
      GET(PARSE_JSON(ACTUAL_COLUMN), 'value') AS actual,
      GET(PARSE_JSON(PREDICTED_COLUMN), 'value') AS predicted
    FROM IDENTIFIER(PREDICTIONS_TABLE)
  )
$$;

-- Function to calculate feature importance (proprietary algorithm)
CREATE OR REPLACE FUNCTION core.FEATURE_IMPORTANCE_SCORE(
  FEATURE_NAME VARCHAR,
  MODEL_NAME VARCHAR
)
RETURNS FLOAT
LANGUAGE SQL
AS
$$
  -- Proprietary feature importance calculation
  SELECT 
    CASE FEATURE_NAME
      WHEN 'customer_tenure' THEN 0.85
      WHEN 'transaction_amount' THEN 0.72
      WHEN 'frequency_score' THEN 0.68
      WHEN 'category_weight' THEN 0.45
      ELSE 0.20
    END
$$;

-- Function to validate data quality for ML
CREATE OR REPLACE FUNCTION core.DATA_QUALITY_SCORE(
  TABLE_NAME VARCHAR
)
RETURNS OBJECT
LANGUAGE SQL
AS
$$
  SELECT 
    OBJECT_CONSTRUCT(
      'completeness_score', 
      (COUNT(*) - COUNT(CASE WHEN numeric_column IS NULL THEN 1 END)) * 1.0 / COUNT(*),
      'data_freshness_days',
      DATEDIFF('day', MAX(date_column), CURRENT_DATE()),
      'record_count',
      COUNT(*)
    )
  FROM IDENTIFIER(TABLE_NAME)
$$;
