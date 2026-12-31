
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

# Phase 2: IMDB Movie Review Sentiment Analysis

## 1. Project Overview

The objective of this phase was to develop and evaluate deep learning models for sentiment classification using the IMDB Movie Reviews dataset.

Sentiment analysis is a Natural Language Processing (NLP) task that aims to identify the emotional polarity of textual data. In this project, movie reviews were classified into two categories:

- **Positive:** Reviews expressing a positive opinion.
- **Negative:** Reviews expressing a negative opinion.

The main goal was to compare different neural network architectures and evaluate their performance in classifying movie reviews.

The project included data exploration, SQL analysis, text cleaning, tokenization, sequence preparation, neural network development, model comparison, and hyperparameter experiments.

## 2. Dataset Description

The project used the IMDB Movie Reviews dataset.

| Attribute | Description |
|---|---|
| Dataset | IMDB Movie Reviews |
| Total Reviews | 50,000 |
| Positive Reviews | 25,000 |
| Negative Reviews | 25,000 |
| Target Variable | `sentiment` |
| Text Feature | `text` |
| Classification Type | Binary Classification |

The dataset is balanced, with an equal distribution of positive and negative reviews.

A total of 418 duplicate reviews were identified during the initial data exploration.

## 3. Data Loading and Database Integration

The dataset was loaded from a CSV file using Pandas and stored in a MySQL database.

The database configuration was:

- Database: `ml_capstone`
- Table: `reviews`
- Database Server: MySQL
- Python Integration: SQLAlchemy

An idempotent loading approach was implemented to prevent repeated dataset insertion.

Before loading the data, the number of existing records in the `reviews` table was checked.

If the table was empty, the dataset was inserted. Otherwise, the loading process was skipped.

This approach helped prevent accidental duplicate insertion when running the notebook multiple times.

## 4. Exploratory Data Analysis (EDA)

Exploratory Data Analysis was performed to understand the structure and characteristics of the reviews.

The analysis included:

- Dataset dimensions and column inspection.
- Missing value detection.
- Duplicate review detection.
- Positive and negative sentiment distribution.
- Review character length analysis.
- Word count analysis.
- Most frequent words in positive and negative reviews.
- Word cloud visualization for both sentiment categories.

### Key EDA Findings

- The dataset contains 50,000 reviews with an equal distribution of positive and negative classes.
- No missing values were found in the original review and sentiment columns.
- A total of 418 duplicate reviews were identified.
- Positive and negative reviews showed similar character-length distributions.
- Review length alone did not appear to be a strong feature for distinguishing sentiment.
- Word frequency analysis and word clouds provided an overview of the vocabulary used in each sentiment category.

## 5. SQL Analysis

MySQL was used to perform additional analytical queries on the review dataset.

Five SQL queries were implemented to investigate:

1. Distribution and percentage of positive and negative reviews.
2. Average, minimum, and maximum review length by sentiment.
3. Number of reviews containing the word `great`, grouped by sentiment.
4. Number of reviews containing the word `bad`, grouped by sentiment.
5. Total number of records and ID range validation.

These queries provided additional information about the dataset and helped validate the database contents.

## 6. Text Cleaning and Preprocessing

Before training the models, the review texts were cleaned and transformed into numerical representations.

The following preprocessing steps were applied:

- HTML entities were decoded using `html.unescape`.
- HTML tags were removed.
- Extra whitespace was removed.
- Text was converted to lowercase.
- Cleaned text was stored in a new column named `clean_text`.

The dataset was then divided into training and testing sets using an 80/20 ratio.

The split used:

- Test Size: 20%
- Random State: 42
- Stratification: Enabled

Stratification was used to preserve the sentiment distribution in both training and testing datasets.

### Tokenization and Sequence Preparation

For the sequence-based neural network models, Keras Tokenizer was used.

The main configuration included:

| Parameter | Value |
|---|---|
| Maximum Vocabulary Size | 20,000 |
| OOV Token | `<OOV>` |
| Embedding Dimension | 64 |
| Maximum Sequence Length | 600 |
| Padding | Post-padding |
| Truncating | Post-truncating |

The tokenizer was fitted only on the training data to avoid using information from the test set.

For the Dense model, the Bag-of-Words (BoW) approach was used with a maximum of 20,000 features and binary word occurrence values.

For the deeper LSTM experiment, the embedding dimension was changed to 32.

## 7. Neural Network Architectures

Three neural network architectures were developed and evaluated.

### 7.1 Dense Neural Network

The Dense model used a Bag-of-Words representation of the reviews.

**Architecture:**

- Input layer with 20,000 features.
- Dense layer with 128 neurons and ReLU activation.
- Dropout layer (0.3).
- Dense layer with 64 neurons and ReLU activation.
- Dropout layer (0.3).
- Output layer with one neuron and Sigmoid activation.

This model learns relationships between word occurrence patterns and sentiment labels.

### 7.2 Long Short-Term Memory (LSTM)

The LSTM model was designed to process sequences of words and learn contextual patterns in review texts.

**Architecture:**

- Embedding layer with 20,000 vocabulary entries.
- Embedding dimension of 64.
- LSTM layer with 32 units.
- Dropout layer (0.2).
- Sigmoid output layer.

The LSTM architecture processes textual sequences and can capture information from word order and context.

### 7.3 Convolutional Neural Network (CNN)

The CNN model used one-dimensional convolutional layers to extract local patterns from textual sequences.

**Architecture:**

- Embedding layer with 20,000 vocabulary entries.
- Embedding dimension of 64.
- Conv1D layer with 128 filters and kernel size of 5.
- GlobalMaxPooling1D layer.
- Dropout layer (0.3).
- Dense layer with 64 neurons and ReLU activation.
- Dropout layer (0.2).
- Sigmoid output layer.

The CNN model was designed to identify useful local patterns and features within review texts.

## 8. Model Training and Evaluation

All three main models were trained using the following configuration:

| Parameter | Value |
|---|---|
| Optimizer | Adam |
| Loss Function | Binary Crossentropy |
| Batch Size | 128 |
| Validation Split | 20% |
| Early Stopping | Enabled |
| Evaluation Dataset | Test Set |

Early Stopping was used to monitor validation loss and restore the weights from the best-performing epoch.

The models were evaluated using the following metrics:

- Accuracy
- Precision
- Recall
- F1-score
- Test Loss
- Training Time
- Number of Training Epochs

## 9. Model Performance Comparison

The following table summarizes the performance of the three main architectures on the test dataset.

| Metric | Dense | LSTM | CNN |
|---|---:|---:|---:|
| Accuracy | **89.99%** | 88.65% | 89.54% |
| Loss | **0.2490** | 0.2729 | 0.2522 |
| Precision | 0.8920 | **0.9042** | 0.8815 |
| Recall | 0.9100 | 0.8646 | **0.9136** |
| F1-score | **0.9009** | 0.8840 | 0.8973 |
| Epochs | 4 | 6 | 5 |
| Training Time (seconds) | 17.67 | 278.74 | 78.37 |

### Model Comparison Discussion

- **Dense Neural Network:** Achieved the highest test accuracy and F1-score. It also had the shortest training time among the three models.
- **LSTM:** Achieved the highest Precision but required considerably more training time.
- **CNN:** Achieved the highest Recall, meaning it identified a larger proportion of positive reviews.

Overall, the Dense model provided the best balance between classification performance and computational efficiency in this experiment.

## 10. Hyperparameter Experiments

Additional experiments were conducted to investigate the effects of different model configurations.

### 10.1 Dropout Experiment

The dropout rate was increased from 0.2 to 0.4 in an LSTM model.

The purpose was to investigate whether stronger regularization could improve generalization.

The experiment did not demonstrate a clear improvement in test performance.

### 10.2 Sequence Length Experiment

The maximum sequence length was reduced from 600 to 300.

**Results:**

- Maximum Sequence Length: 300
- Test Accuracy: 88.72%
- Test Loss: 0.2780

Reducing sequence length can decrease computational requirements, but it may also remove useful information from longer reviews.

### 10.3 LSTM Depth Experiment

A deeper LSTM architecture with two recurrent layers was evaluated.

**Architecture:**

- Embedding layer with dimension 32.
- First LSTM layer with 32 units and `return_sequences=True`.
- Dropout layer (0.2).
- Second LSTM layer with 16 units.
- Dropout layer (0.2).
- Sigmoid output layer.

**Results:**

- Test Accuracy: 89.21%
- Test Loss: 0.2701

The deeper architecture did not outperform the original Dense model.

It should also be noted that the embedding dimension changed in this experiment, so the result cannot be attributed to network depth alone.

### 10.4 Increased Dropout in the Deeper LSTM

A further regularization experiment was conducted by increasing the dropout rate in the two-layer LSTM architecture.

**Results:**

- Test Accuracy: 88.52%
- Test Loss: 0.2910

The results indicate that increasing dropout did not improve the performance of this configuration.

## 11. Learning Curves and Overfitting Analysis

Training and validation accuracy and loss were monitored for the three main architectures.

The learning curves showed signs of overfitting:

- Training accuracy continued to increase.
- Validation loss increased after its initial improvement.
- The difference between training and validation performance became more noticeable during later epochs.

Early Stopping was used to reduce unnecessary training and restore the weights associated with the lowest validation loss.

Although Early Stopping helped control overfitting, it did not necessarily eliminate it completely.

## 12. Classification Threshold Selection

The classification threshold was optimized for the Dense Neural Network.

The default threshold of 0.50 was evaluated alongside alternative thresholds ranging from 0.30 to 0.70, using validation predictions.

Precision, Recall, and F1-score were calculated for each threshold.

The F1-score was used as the primary metric to compare the different thresholds and identify the most suitable decision boundary.

A threshold of 0.50 achieved the highest validation F1-score of 0.8963 and was therefore retained for the final evaluation.

### Final Classification Results

The final evaluation was performed on the test dataset using the selected threshold.

| Metric | Negative | Positive |
|---|---:|---:|
| Precision | 0.91 | 0.89 |
| Recall | 0.89 | 0.91 |
| F1-score | 0.90 | 0.90 |
| Support | 5,000 | 5,000 |

**Overall Results:**

- Selected Threshold: 0.50
- Test Accuracy: 89.99%
- Correct Predictions: 8,999
- Incorrect Predictions: 1,001

### Confusion Matrix

| | Predicted Negative | Predicted Positive |
|---|---:|---:|
| Actual Negative | 4,449 | 551 |
| Actual Positive | 450 | 4,550 |

The confusion matrix indicates that the model correctly classified most positive and negative reviews.

## 13. Final Model Selection

Based on the experimental results, the Dense Neural Network was selected as the best overall model.

It achieved:

- Test Accuracy: 89.99%
- Test Loss: 0.2490
- Precision: 0.8920
- Recall: 0.9100
- F1-score: 0.9009

Although the CNN achieved slightly higher Recall and the LSTM achieved higher Precision, the Dense model provided the highest overall F1-score and the shortest training time.

The selected classification threshold was 0.50.

Therefore, the Dense Neural Network was considered the most effective architecture among the three evaluated models in terms of predictive performance and computational efficiency.

## 14. Phase 2 Conclusion

This phase demonstrated the application of Natural Language Processing and deep learning techniques to movie review sentiment classification.

The IMDB dataset was explored and analyzed using Pandas, MySQL, and visualization tools.

Text preprocessing, tokenization, and numerical representation techniques were then applied to prepare the reviews for neural network training.

Three different neural network architectures were developed and compared:

- Dense Neural Network
- Long Short-Term Memory (LSTM)
- Convolutional Neural Network (CNN)

The Dense Neural Network achieved the best overall performance, with 89.99% test accuracy and an F1-score of 0.9009, while requiring considerably less training time than the sequence-based models.

Additional experiments involving dropout rate, sequence length, and LSTM depth showed that more complex architectures and stronger regularization do not necessarily lead to better results.

Classification threshold optimization was also performed using validation predictions, with 0.50 selected as the optimal threshold.

Overall, this phase demonstrated how SQL, Natural Language Processing, and deep learning can be combined to analyze textual data and classify movie reviews based on sentiment.
