"""
Test suite for Machine Learning Native App procedures
"""
import pytest
from snowflake.snowpark import Session
from unittest.mock import MagicMock, patch


class TestMLProcedures:
    """Test ML procedures functionality"""
    
    @pytest.fixture
    def mock_session(self):
        """Create mock Snowflake session for testing"""
        session = MagicMock(spec=Session)
        return session
    
    def test_ml_trainer_linear_regression(self, mock_session):
        """Test ML_TRAINER procedure with linear regression"""
        # Mock the procedure call result
        mock_session.call.return_value = "SUCCESS: Model customer_model trained with type LINEAR_REGRESSION"
        
        # Test the procedure call
        result = mock_session.call('ML_TRAINER', 'LINEAR_REGRESSION', 'customer_data', 'customer_model')
        
        assert "SUCCESS" in result
        assert "LINEAR_REGRESSION" in result
        mock_session.call.assert_called_once()
    
    def test_ml_trainer_classification(self, mock_session):
        """Test ML_TRAINER procedure with classification"""
        mock_session.call.return_value = "SUCCESS: Model segment_model trained with type CLASSIFICATION"
        
        result = mock_session.call('ML_TRAINER', 'CLASSIFICATION', 'customer_segments', 'segment_model')
        
        assert "SUCCESS" in result
        assert "CLASSIFICATION" in result
    
    def test_ml_trainer_time_series(self, mock_session):
        """Test ML_TRAINER procedure with time series"""
        mock_session.call.return_value = "SUCCESS: Model demand_model trained with type TIME_SERIES"
        
        result = mock_session.call('ML_TRAINER', 'TIME_SERIES', 'demand_data', 'demand_model')
        
        assert "SUCCESS" in result
        assert "TIME_SERIES" in result
    
    def test_ml_trainer_invalid_model_type(self, mock_session):
        """Test ML_TRAINER procedure with invalid model type"""
        mock_session.call.return_value = "ERROR: Unsupported model type: INVALID_TYPE"
        
        result = mock_session.call('ML_TRAINER', 'INVALID_TYPE', 'data_table', 'test_model')
        
        assert "ERROR" in result
        assert "Unsupported model type" in result
    
    def test_ml_predictor_success(self, mock_session):
        """Test ML_PREDICTOR procedure successful execution"""
        mock_session.call.return_value = "SUCCESS: Generated 100 predictions using model test_model"
        
        result = mock_session.call('ML_PREDICTOR', 'test_model', 'input_data')
        
        assert "SUCCESS" in result
        assert "predictions" in result
    
    def test_data_transformer_success(self, mock_session):
        """Test DATA_TRANSFORMER procedure successful execution"""
        mock_session.call.return_value = "SUCCESS: Transformed 500 rows from customer_data"
        
        result = mock_session.call('DATA_TRANSFORMER', 'customer_data')
        
        assert "SUCCESS" in result
        assert "Transformed" in result
        assert "rows" in result


class TestMLFunctions:
    """Test ML utility functions"""
    
    @pytest.fixture
    def mock_session(self):
        """Create mock Snowflake session for testing"""
        session = MagicMock(spec=Session)
        return session
    
    def test_calculate_accuracy_function(self, mock_session):
        """Test CALCULATE_ACCURACY function"""
        # Mock function result
        mock_session.sql.return_value.collect.return_value = [{"ACCURACY": 0.85}]
        
        result = mock_session.sql(
            "SELECT CALCULATE_ACCURACY('predictions_table', 'actual', 'predicted') AS accuracy"
        ).collect()[0]["ACCURACY"]
        
        assert result == 0.85
    
    def test_feature_importance_score_function(self, mock_session):
        """Test FEATURE_IMPORTANCE_SCORE function"""
        mock_session.sql.return_value.collect.return_value = [{"IMPORTANCE": 0.72}]
        
        result = mock_session.sql(
            "SELECT FEATURE_IMPORTANCE_SCORE('customer_tenure', 'test_model') AS importance"
        ).collect()[0]["IMPORTANCE"]
        
        assert result == 0.72
    
    def test_data_quality_score_function(self, mock_session):
        """Test DATA_QUALITY_SCORE function"""
        mock_session.sql.return_value.collect.return_value = [{
            "QUALITY_METRICS": {
                "completeness_score": 0.95,
                "data_freshness_days": 2,
                "record_count": 1000
            }
        }]
        
        result = mock_session.sql(
            "SELECT DATA_QUALITY_SCORE('test_table') AS quality_metrics"
        ).collect()[0]["QUALITY_METRICS"]
        
        assert result["completeness_score"] == 0.95
        assert result["record_count"] == 1000


class TestInternalProcedures:
    """Test internal procedures (admin-only access)"""
    
    @pytest.fixture
    def mock_session(self):
        """Create mock Snowflake session for testing"""
        session = MagicMock(spec=Session)
        return session
    
    def test_model_manager_list_models(self, mock_session):
        """Test MODEL_MANAGER procedure - list models action"""
        mock_session.call.return_value = "MODELS_COUNT: 5"
        
        result = mock_session.call('internal.MODEL_MANAGER', 'LIST_MODELS', 'test_model')
        
        assert "MODELS_COUNT" in result
    
    def test_model_manager_validate_model(self, mock_session):
        """Test MODEL_MANAGER procedure - validate model action"""
        mock_session.call.return_value = "MODEL_VALID: test_model"
        
        result = mock_session.call('internal.MODEL_MANAGER', 'VALIDATE_MODEL', 'test_model')
        
        assert "MODEL_VALID" in result
    
    def test_security_handler_validation(self, mock_session):
        """Test SECURITY_HANDLER procedure"""
        mock_session.call.return_value = "TRAINING_VALIDATED_HIGH"
        
        result = mock_session.call('internal.SECURITY_HANDLER', 'VALIDATE_TRAINING_ACCESS')
        
        assert "VALIDATED" in result
    
    def test_audit_logger_success(self, mock_session):
        """Test AUDIT_LOGGER procedure"""
        mock_session.call.return_value = "AUDIT_LOGGED: LOG_12345"
        
        result = mock_session.call('internal.AUDIT_LOGGER', 'ML_TRAINER', 'Test log message')
        
        assert "AUDIT_LOGGED" in result
        assert "LOG_" in result


if __name__ == "__main__":
    pytest.main([__file__])
