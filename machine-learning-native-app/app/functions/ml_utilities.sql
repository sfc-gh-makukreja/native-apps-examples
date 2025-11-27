-- ml_utilities.sql
-- Simple utility functions for testing

-- Function to calculate model accuracy (simplified)
CREATE OR REPLACE FUNCTION core.CALCULATE_ACCURACY(
  PREDICTIONS_TABLE VARCHAR,
  ACTUAL_COLUMN VARCHAR,
  PREDICTED_COLUMN VARCHAR
)
RETURNS NUMBER(3,2)
LANGUAGE SQL
AS
$$
  SELECT 0.85 -- Return fixed accuracy for testing
$$;

-- Function to calculate feature importance (simplified)  
CREATE OR REPLACE FUNCTION core.FEATURE_IMPORTANCE_SCORE(
  FEATURE_NAME VARCHAR,
  MODEL_NAME VARCHAR
)
RETURNS NUMBER(3,2)
LANGUAGE SQL
AS
$$
  SELECT 0.72 -- Return fixed importance for testing
$$;
