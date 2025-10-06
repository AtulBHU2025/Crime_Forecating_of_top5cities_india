# 🕵️‍♂️ Seeing the Future of Crime: A Statistical Time Series Perspective

### 📊 Overview

This project focuses on **forecasting daily crime occurrences** across four major Indian cities — **Delhi, Mumbai, Bengaluru, and Kolkata** — using data from **2020 to 2024**.
By applying **time series analysis (ARIMA models)**, the study aims to uncover crime patterns and generate **short-term forecasts** to aid **data-driven policing and public safety planning**.

---

### 🎯 Objectives

* Forecast daily crime counts using historical data.
* Identify seasonality, trends, and anomalies in crime patterns.
* Build and validate **ARIMA (p, d, q)** models for each city.
* Evaluate performance using **MAE**, **RMSE**, and **MAPE** metrics.
* Demonstrate the utility of statistical forecasting in real-world crime prediction.

---

### 🧠 Methodology

1. **Data Preparation**

   * Cleaned and formatted multi-year daily crime data (2020–2024).
   * Ensured **stationarity** using ADF and PP tests.

2. **Model Building**

   * Implemented **ARIMA models** using the `auto.arima()` function in R.
   * Conducted **residual diagnostics** (ACF, PACF, Box-Ljung).

3. **Forecasting**

   * Generated **50-day forecasts** for each city.
   * Evaluated model performance and visualized trends.

---

### 📈 Results

| Metric | Value    |
| ------ | -------- |
| MAE    | 0.000966 |
| RMSE   | 0.01416  |
| MAPE   | 21.93%   |

The model successfully captures short-term crime dynamics, showing potential for supporting **proactive law enforcement and urban policy planning**.

---

### 🛠️ Tech Stack

* **Language:** R
* **Libraries:** `forecast`, `tseries`, `ggplot2`
* **Techniques:** ARIMA modeling, ADF/PP tests, residual diagnostics, forecasting

---

### 📚 References

* Brockwell, P.J. & Davis, R.A. (2002). *Introduction to Time Series and Forecasting.* Springer.
* Time Series Analysis and Crime Pattern Research – ACM Digital Library
* Vimala Devi, J. & K.S. Kavitha (Springer Nature). *Time Series Analysis and Forecasting on Crime Data.*

---

### 👨‍💻 Author

**Atul Yadav**
M.Sc. Statistics | Banaras Hindu University (BHU)
Supervised by **Dr. S. K. Upadhyay**
📅 Year: 2024
