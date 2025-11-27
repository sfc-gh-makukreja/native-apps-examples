# Machine Learning Native App

Welcome to the Machine Learning Native App! This application provides enterprise-grade ML capabilities directly in your Snowflake account.

## 🔧 Getting Started

After installing this app, you'll have access to powerful ML procedures for training models, generating predictions, and transforming data.

### Initial Setup

1. **Bind References**: Connect your database and warehouse
   ```sql
   -- Bind your database for ML operations
   ALTER APPLICATION machine_learning_app 
   ADD REFERENCE consumer_database DATABASE your_database;
   
   -- Bind your warehouse for compute
   ALTER APPLICATION machine_learning_app 
   ADD REFERENCE consumer_warehouse WAREHOUSE your_warehouse;
   ```

2. **Verify Installation**
   ```sql
   -- Check available procedures
   SHOW PROCEDURES IN APPLICATION machine_learning_app;
   ```

## 🤖 ML Procedures

### Model Training
Train various types of ML models with your data:

```sql
-- Linear regression for forecasting
CALL ML_TRAINER('LINEAR_REGRESSION', 'my_schema.sales_data', 'sales_model');

-- Classification for customer segmentation  
CALL ML_TRAINER('CLASSIFICATION', 'my_schema.customer_data', 'segment_model');

-- Time series forecasting
CALL ML_TRAINER('TIME_SERIES', 'my_schema.demand_data', 'demand_model');
```

### Generating Predictions
Use trained models for batch predictions:

```sql
-- Generate predictions with confidence scores
CALL ML_PREDICTOR('sales_model', 'my_schema.new_sales_data');

-- View results (automatically created)
SELECT * FROM my_database.predictions.batch_predictions 
WHERE confidence_score > 0.8;
```

### Data Transformation
Prepare your data for ML with advanced feature engineering:

```sql
-- Transform raw data for ML
CALL DATA_TRANSFORMER('my_schema.raw_customer_data');

-- Access engineered features
SELECT * FROM my_database.ml_features.transformed_data LIMIT 10;
```

## 📊 Utility Functions

### Model Performance
```sql
-- Calculate model accuracy
SELECT CALCULATE_ACCURACY(
  'predictions.batch_predictions', 
  'actual_value', 
  'prediction'
) AS accuracy_score;
```

### Feature Analysis
```sql
-- Get feature importance scores
SELECT FEATURE_IMPORTANCE_SCORE('customer_tenure', 'sales_model') AS importance;
```

### Data Quality
```sql
-- Assess data quality for ML
SELECT DATA_QUALITY_SCORE('my_schema.training_data') AS quality_metrics;
```

## 🔒 Security & Permissions

This app uses role-based access control:

- **app_public**: Access to basic ML functions
- **app_user**: Full ML workflow access
- **app_admin**: Administrative functions (auto-granted to app owner)

## 💡 Best Practices

1. **Data Preparation**: Ensure your data has consistent column names and types
2. **Model Naming**: Use descriptive names for easy model management
3. **Validation**: Always check prediction confidence scores
4. **Environment**: Test in development before production deployment

## 🆘 Troubleshooting

### Common Issues

**Error: Table not found**
- Verify your database reference is correctly bound
- Check table names and schema paths

**Error: Insufficient privileges**
- Ensure proper role grants for the application
- Verify warehouse access for compute operations

**Low prediction confidence**
- Review training data quality
- Consider data transformation for better features

### Getting Help

For issues or questions:
1. Check the logs in `config.AUDIT_LOG` table
2. Review version history in `config.VERSION_HISTORY`
3. Contact your Snowflake administrator

## 📈 What's Next?

- Train models with your production data
- Set up automated prediction workflows
- Explore advanced ML features and customization options
- Review audit logs for compliance requirements

---

*This Native App follows enterprise security and compliance standards with full audit logging and role-based access control.*
