-- setup_script.sql
-- Machine Learning Native App Setup Script
-- This script demonstrates enterprise ML workflows with external procedure files

-- Create application roles following official patterns
CREATE APPLICATION ROLE IF NOT EXISTS app_public;
CREATE APPLICATION ROLE IF NOT EXISTS app_user;
CREATE APPLICATION ROLE IF NOT EXISTS app_admin;

-- Grant basic privileges
GRANT USAGE ON SCHEMA PUBLIC TO APPLICATION ROLE app_public;
GRANT USAGE ON SCHEMA PUBLIC TO APPLICATION ROLE app_user;

-- Create versioned schemas following official patterns
CREATE OR ALTER VERSIONED SCHEMA core;
CREATE OR ALTER VERSIONED SCHEMA internal;
CREATE OR ALTER VERSIONED SCHEMA config;

-- Grant schema access using official role names
GRANT USAGE ON SCHEMA core TO APPLICATION ROLE app_public;
GRANT USAGE ON SCHEMA core TO APPLICATION ROLE app_user;
GRANT USAGE ON SCHEMA config TO APPLICATION ROLE app_public;
GRANT USAGE ON SCHEMA config TO APPLICATION ROLE app_user;
GRANT ALL PRIVILEGES ON SCHEMA internal TO APPLICATION ROLE app_admin;

-- Create configuration management procedures
-- These handle environment-agnostic configuration
CREATE OR REPLACE PROCEDURE config.REGISTER_SINGLE_CALLBACK(REF_NAME STRING, OPERATION STRING, REF_OR_ALIAS STRING)
RETURNS STRING
LANGUAGE SQL
AS
$$
BEGIN
  CASE (OPERATION)
    WHEN 'ADD' THEN
      INSERT INTO config.REFERENCES (REF_NAME, REF_VALUE, CREATED_AT)
      VALUES (REF_NAME, REF_OR_ALIAS, CURRENT_TIMESTAMP());
    WHEN 'REMOVE' THEN
      DELETE FROM config.REFERENCES WHERE REF_NAME = REF_NAME;
    WHEN 'CLEAR' THEN
      DELETE FROM config.REFERENCES;
  END CASE;
  RETURN 'SUCCESS';
END;
$$;

-- Create configuration table for runtime references
CREATE TABLE IF NOT EXISTS config.REFERENCES (
  REF_NAME STRING,
  REF_VALUE STRING,
  CREATED_AT TIMESTAMP_NTZ,
  PRIMARY KEY (REF_NAME)
);

-- Load external stored procedures from files using stage references
-- This approach keeps procedures in separate files for IP protection

-- Public procedures (visible to consumers) - loaded from stage
EXECUTE IMMEDIATE FROM '@app_src.stage/app/procedures/ml_trainer.sql';
EXECUTE IMMEDIATE FROM '@app_src.stage/app/procedures/ml_predictor.sql';
EXECUTE IMMEDIATE FROM '@app_src.stage/app/procedures/data_transformer.sql';

-- Internal procedures (app-only, hidden from consumers) - loaded from stage
EXECUTE IMMEDIATE FROM '@app_src.stage/app/internal_procedures/model_manager.sql';
EXECUTE IMMEDIATE FROM '@app_src.stage/app/internal_procedures/security_handler.sql';
EXECUTE IMMEDIATE FROM '@app_src.stage/app/internal_procedures/audit_logger.sql';

-- Functions - loaded from stage
EXECUTE IMMEDIATE FROM '@app_src.stage/app/functions/ml_utilities.sql';

-- Grant appropriate permissions to public procedures
GRANT USAGE ON PROCEDURE core.ML_TRAINER(VARCHAR, VARCHAR, VARCHAR) TO APPLICATION ROLE app_public;
GRANT USAGE ON PROCEDURE core.ML_PREDICTOR(VARCHAR, VARCHAR) TO APPLICATION ROLE app_public;
GRANT USAGE ON PROCEDURE core.DATA_TRANSFORMER(VARCHAR) TO APPLICATION ROLE app_user;

-- Internal procedures remain accessible only to admin role
GRANT USAGE ON PROCEDURE internal.MODEL_MANAGER(VARCHAR, VARCHAR) TO APPLICATION ROLE app_admin;
GRANT USAGE ON PROCEDURE internal.SECURITY_HANDLER(VARCHAR) TO APPLICATION ROLE app_admin;
GRANT USAGE ON PROCEDURE internal.AUDIT_LOGGER(VARCHAR, VARCHAR) TO APPLICATION ROLE app_admin;

-- Create version tracking for change management
CREATE TABLE IF NOT EXISTS config.VERSION_HISTORY (
  VERSION_ID STRING,
  VERSION_LABEL STRING,
  DEPLOYMENT_TIME TIMESTAMP_NTZ,
  CHANGE_DESCRIPTION STRING,
  PRIMARY KEY (VERSION_ID)
);

-- Insert current version
INSERT INTO config.VERSION_HISTORY VALUES (
  'V1_0',
  '1.0',
  CURRENT_TIMESTAMP(),
  'Initial deployment with ML procedures and IP protection'
);
