
# Machine Learning Capstone Project

## Project Overview

This repository contains two machine learning projects developed as part of a Machine Learning Capstone.

The project focuses on two different problems:

1. Customer Churn Prediction
2. IMDB Movie Review Sentiment Analysis

Both projects involve data exploration, preprocessing, database integration, model development, evaluation, and result analysis.

## Repository Structure

```text
ml-capstone/
├── data/
│   ├── IMDB_Dataset.csv
│   └── WA_Fn-UseC_-Telco-Customer-Churn.csv
├── notebooks/
│   ├── churn_eda.ipynb
│   └── review_eda_notebook.ipynb
├── src/
│   ├── imdb_setup.sql
│   ├── queries.sql
│   ├── queries_reviews.sql
│   └── start_sql.sql
├── .gitignore
├── README.md
└── requirements.txt
```

## Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Scikit-learn
- TensorFlow / Keras
- MySQL
- SQLAlchemy
- Jupyter Notebook

## Phase 1: Telecom Customer Churn Analysis and Prediction

### 1. Project Overview

The objective of this phase was to analyze customer behavior in a telecommunications company and develop machine learning models to predict customer churn.

Customer churn refers to customers discontinuing their services. Identifying customers who are more likely to leave can help businesses better understand customer behavior and develop effective retention strategies.

This phase included exploratory data analysis (EDA), SQL-based data analysis, data preprocessing, classification modeling, model evaluation, and customer segmentation using K-Means clustering.

### 2. Dataset Description

The project used the IBM Telco Customer Churn dataset.

| Attribute | Description |
|---|---|
| Total Records | 7,043 |
| Original Features | 21 |
| Target Variable | `Churn` |
| Active Customers | 5,174 (73.46%) |
| Churned Customers | 1,869 (26.54%) |

The target variable, `Churn`, indicates whether a customer left the company (`Yes`) or continued using its services (`No`).

The dataset contains customer demographic information, subscribed services, contract details, payment methods, and billing information.

### 3. Data Analysis and Exploratory Data Analysis

Exploratory Data Analysis (EDA) was performed to understand customer characteristics and identify patterns associated with churn.

Key findings included:

- **Contract Type:** Month-to-month contracts had the highest churn rate (42.71%), while two-year contracts had the lowest (2.83%).
- **Payment Method:** Customers using electronic checks had a churn rate of 45.29%.
- **Internet Service:** Fiber optic customers had a higher churn rate (41.9%) compared with DSL customers (19.0%).
- **Technical Support:** Customers without technical support had a higher churn rate (41.6%).
- **Customer Tenure:** Customers with shorter tenure were more likely to churn. The churn rate was 47.44% for customers with 0–12 months of tenure.
- **Monthly Charges:** Customers who churned had higher average monthly charges (74.44) compared with active customers (61.27).

These findings indicate associations between customer characteristics and churn, rather than proving direct causal relationships.

### 4. SQL Data Analysis

MySQL was used to store and analyze customer data.

SQL queries were written to investigate:

- Customer churn distribution.
- Churn rates across different contract types.
- Average monthly charges by churn status.
- Churn rates by payment method.
- Customer tenure and its relationship with churn.

The SQL analysis helped identify important customer groups and provided additional insights for the machine learning stage.

### 5. Data Preprocessing

Before training the classification models, the dataset was cleaned and transformed.

The following preprocessing steps were applied:

- Handled 11 missing values in `TotalCharges` by replacing them with zero. All these records belonged to customers with zero tenure and no churn.
- Removed the `customerID` column because it was an identifier rather than a meaningful predictive feature.
- Applied `StandardScaler` to numerical features:
  - `tenure`
  - `MonthlyCharges`
  - `TotalCharges`
- Applied `OrdinalEncoder` to the `Contract` feature using the following order:
  - Month-to-month
  - One year
  - Two year
- Applied `OneHotEncoder` to nominal categorical features.
- Kept `SeniorCitizen` as a passthrough feature.
- Split the dataset into training and testing sets using an 80/20 ratio and stratification to preserve the target class distribution.

### 6. Classification Models

Four machine learning models were trained to predict customer churn:

1. Logistic Regression
2. K-Nearest Neighbors (KNN)
3. Keras Neural Network
4. SGDClassifier

The models were evaluated using Accuracy, Precision, Recall, and F1-score.

### 7. Model Performance Comparison

| Model | Accuracy | Precision | Recall | F1-score |
|---|---:|---:|---:|---:|
| Logistic Regression | 73.95% | 0.5060 | 0.7861 | **0.6157** |
| KNN | 79.49% | 0.6246 | 0.5695 | 0.5958 |
| Keras Neural Network | 79.49% | 0.6441 | 0.5080 | 0.5680 |
| SGDClassifier | **79.91%** | **0.6619** | 0.4973 | 0.5679 |

### 8. Model Evaluation and Discussion

The results show that the models performed differently depending on the evaluation metric.

- **Logistic Regression** achieved the highest Recall (0.7861) and F1-score (0.6157). It was the strongest model for identifying customers likely to churn while maintaining a balance between Precision and Recall.
- **SGDClassifier** achieved the highest Accuracy (79.91%) and Precision (0.6619), but its lower Recall indicates that it missed a larger proportion of actual churn cases.
- **KNN** achieved an Accuracy of 79.49% and an F1-score of 0.5958.
- **Keras Neural Network** achieved an Accuracy of 79.49%, but its Recall and F1-score were lower than those of Logistic Regression.

Since the dataset contains more active customers than churned customers, Accuracy alone is not sufficient to evaluate model performance. Recall and F1-score are particularly important when identifying customers at risk of leaving is a priority.

Based on the F1-score, Logistic Regression was selected as the best-performing model among the evaluated classifiers.

### 9. Customer Segmentation Using K-Means

K-Means clustering was applied to active customers (`Churn = No`) to identify groups with similar characteristics.

The clustering process included:

- Selecting active customers only (5,174 records).
- Preparing and scaling numerical and categorical features.
- Evaluating different cluster counts using the Elbow Method and Silhouette Score.
- Comparing cluster quality and interpretability.

Although K=2 achieved the highest Silhouette Score (0.2451), K=3 was selected because the Elbow Method and the resulting customer profiles provided more interpretable segments.

The three identified customer groups broadly represented:

1. Customers with longer tenure and higher charges.
2. Customers without internet service.
3. Customers with shorter tenure and mostly month-to-month contracts.

The clustering results provide an additional perspective on active customer behavior and may help support future customer segmentation strategies.

### 10. Phase 1 Conclusion

In this phase, customer churn was analyzed using SQL and exploratory data analysis, followed by the development of several machine learning classification models.

The analysis highlighted important associations between churn and factors such as contract type, payment method, internet service, technical support, monthly charges, and customer tenure.

Among the evaluated classification models, Logistic Regression achieved the highest F1-score and Recall, making it the most suitable model in this experiment when identifying potential churn cases is a priority.

K-Means clustering was also used to explore different groups of active customers.

Overall, this phase demonstrated how data analysis, SQL, supervised machine learning, and unsupervised learning can be combined to better understand customer behavior and support data-driven business decisions.