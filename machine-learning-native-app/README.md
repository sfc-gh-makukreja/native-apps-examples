# Machine Learning Native App

This example demonstrates how to build an enterprise-grade Machine Learning Native Application using the Snowflake Native App Framework with advanced features including:

- **External Stored Procedures** for IP protection
- **Environment-Agnostic Deployment** with references
- **Advanced ML Workflows** with model training, prediction, and data transformation
- **Internal Security & Audit** procedures hidden from consumers
- **Enterprise Architecture** patterns for production deployment

## 🚀 Quick Start

```bash
# Clone and navigate to this example
cd machine-learning-native-app

# 1. Create sample data (required for testing)
snow sql -f prepare/provider_data.sql

# 2. Deploy the app using Snowflake CLI
snow app run

# 3. Bind references for environment-agnostic deployment
snow sql -q "ALTER APPLICATION machine_learning_app ADD REFERENCE consumer_database DATABASE ML_DEMO_DB;"
snow sql -q "ALTER APPLICATION machine_learning_app ADD REFERENCE consumer_warehouse WAREHOUSE ML_DEMO_WH;"

# 4. Test ML procedures with sample data
snow sql -q "CALL machine_learning_app.core.ML_TRAINER('LINEAR_REGRESSION', 'SAMPLE_DATA.CUSTOMER_DATA', 'customer_clv_model');"
snow sql -q "CALL machine_learning_app.core.ML_PREDICTOR('customer_clv_model', 'SAMPLE_DATA.NEW_CUSTOMER_DATA');"
snow sql -q "CALL machine_learning_app.core.DATA_TRANSFORMER('SAMPLE_DATA.CUSTOMER_DATA');"
```

## 📋 Prerequisites

- Snowflake CLI installed and configured
- Account with Native Apps enabled
- Warehouse and database access for testing

## 🏗️ Architecture

### Core Components

1. **Public ML Procedures** (`app/procedures/`)
   - `ML_TRAINER`: Advanced model training with multiple algorithms
   - `ML_PREDICTOR`: Batch prediction with confidence scoring
   - `DATA_TRANSFORMER`: Feature engineering and preprocessing

2. **Internal Procedures** (`app/internal_procedures/`)
   - `MODEL_MANAGER`: Model lifecycle management (hidden from consumers)
   - `SECURITY_HANDLER`: Environment-specific security validation
   - `AUDIT_LOGGER`: Compliance and audit logging

3. **Utility Functions** (`app/functions/`)
   - Model accuracy calculations
   - Feature importance scoring
   - Data quality validation

### Key Features

- **IP Protection**: All business logic in external files, not visible in setup script
- **Environment Detection**: Automatic PROD/QA/DEV environment detection
- **Security Layers**: Different validation levels based on environment
- **Audit Compliance**: Complete activity logging for enterprise requirements

## 🔧 Usage Examples

### Model Training
```sql
-- Train a linear regression model
CALL ML_TRAINER('LINEAR_REGRESSION', 'sales_data', 'sales_forecast_model');

-- Train a classification model  
CALL ML_TRAINER('CLASSIFICATION', 'customer_segments', 'segment_classifier');

-- Train a time series model
CALL ML_TRAINER('TIME_SERIES', 'demand_history', 'demand_forecast');
```

### Predictions
```sql
-- Generate batch predictions
CALL ML_PREDICTOR('sales_forecast_model', 'new_sales_data');

-- Results automatically stored in predictions.batch_predictions table
SELECT * FROM predictions.batch_predictions 
WHERE confidence_score > 0.7;
```

### Data Transformation
```sql
-- Advanced feature engineering
CALL DATA_TRANSFORMER('raw_customer_data');

-- Access transformed features
SELECT * FROM ml_features.transformed_data LIMIT 10;
```

## 🧪 Testing

```bash
# Set up test environment
conda env create -f local_test_env.yml
conda activate machine-learning-native-app-testing

# Run tests
pytest test/
```

## 📊 Sample Data

The `prepare/` directory contains sample datasets:
- Customer demographics and transaction data
- Sales forecasting datasets
- Product recommendation training data

## 🔒 Security & Compliance

- **Multi-level Security**: Environment-specific validation (HIGH/MEDIUM/LOW)
- **Audit Logging**: All operations logged with risk assessment
- **Access Control**: Role-based permissions (app_public, app_user, app_admin)
- **Data Protection**: Internal procedures invisible to consumers

## 📈 Enterprise Features

### Environment-Agnostic Deployment
- No hardcoded database names
- Automatic environment detection (PROD/QA/DEV)
- Consumer binds their own database/warehouse at install

### Advanced Model Management
- Model versioning and lifecycle management
- Automated model validation and archival
- Performance monitoring and alerting

### Compliance & Governance
- Complete audit trail with risk scoring
- Production error alerting
- Regulatory compliance reporting

## 🤝 Contributing

This example is part of the official Snowflake Native Apps examples repository. Contributions welcome under Apache 2.0 License.

## 📚 Related Examples

- [Snowflake Cortex](../snowflake-cortex/) - Basic Cortex LLM integration
- [Declarative Sharing](../declarative-sharing-native-apps-tutorial/) - Data sharing with Native Apps

## 📖 Documentation

- [Snowflake Native App Framework](https://docs.snowflake.com/en/developer-guide/native-apps/native-apps-about)
- [Snowflake CLI](https://docs.snowflake.com/en/developer-guide/snowflake-cli-v2/index)
- [Snowflake ML](https://docs.snowflake.com/en/developer-guide/snowpark-ml/index)
