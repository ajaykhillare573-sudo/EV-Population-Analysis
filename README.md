# ⚡ Electric Vehicle (EV) Population Analysis

Exploratory data analysis of **305,661 electric vehicle registrations** (99.7% from Washington State, USA) using Python and SQL.

![Dashboard](images/dashboard.png)

## 🎯 Business Questions
1. How are registered EVs distributed across model years?
2. Which brands and models lead the market?
3. What is the split between Battery EVs (BEV) and Plug-in Hybrids (PHEV)?
4. Where are EVs concentrated?
5. How has electric range changed?

## 📊 Key Insights
- **BEVs dominate:** 80.7% BEV vs 19.3% PHEV.
- **Tesla leads** with 40.7% share; Chevrolet is a distant second at 6.7%.
- **Model Y** alone is 22.4% of all vehicles, followed by Model 3 and Nissan Leaf.
- **Geographic concentration:** King County holds 47.8% of Washington's EVs; King, Snohomish and Pierce together hold 68.9%.
- **Model year 2023** has the most registered vehicles (61,307).
- **Range improved:** average researched BEV range rose from about 76 miles (2011) to 277 miles (2020).

## 💡 Recommendations
- Prioritise charging infrastructure in King, Snohomish and Pierce counties, and study access gaps in other counties.
- Non-Tesla brands are fragmented, so there is room for a strong number-two player.

## 🛠️ Tools
Python, Pandas, Matplotlib, SQLite (CTEs and window functions), Jupyter Notebook

## 📁 Project Structure
```
EV-Analysis-Project/
├── data/EV_Analysis.csv.gz      # compressed raw data
├── notebooks/EV_Analysis.ipynb  # cleaning, EDA, SQL
├── sql/ev_queries.sql           # analysis queries
├── images/                      # charts and dashboard
├── outputs/                     # summary CSVs
├── requirements.txt
└── README.md
```

## ▶️ How to Run
```bash
pip install -r requirements.txt
cd notebooks
jupyter notebook EV_Analysis.ipynb
```

## ⚠️ Data Limitations
- This is a snapshot of registered vehicles. **Model year is not the sale or registration year**, and recent model years (especially 2027) are incomplete.
- Electric range is known for only 33.8% of vehicles (`0` means not researched), mostly older BEVs and PHEVs.
- Results describe Washington State and should not be generalised to other markets.
