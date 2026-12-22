# 📊 Zuber - Does Bad Weather Make Trips Longer in Chicago?

**Business Question:** Zuber is launching in Chicago. Should it adjust estimated arrival times and pricing when there is bad weather on the Loop -> O'Hare route?

**Tools:** SQL, Python (pandas, scipy), Matplotlib

**Dataset:** Chicago Taxi Trips (Nov 2017) + Chicago Weather 2017

## Result in 10 Seconds
Yes. With bad weather, trips from Loop to O'Hare take on average **~7 minutes longer**.
Hypothesis test with alpha = 0.05: we reject the null hypothesis. Weather does affect trip duration.

## Key Findings

**1. Flash Cab and Taxi Affiliation Services dominate**
They are the 2 companies with the most trips from Nov 1-7, 2017. The rest were grouped as "Other" to avoid distorting the analysis.

**2. The market is highly concentrated**
75% of companies have fewer than 2,106 trips, but the maximum is 19,558. The Top 10 neighborhoods concentrate 72.3% of trips. That is why the analysis focused on Loop -> O'Hare.

**3. Bad weather = longer trips (statistically proven)**
- H0: The average Loop -> O'Hare duration is the same with good and bad weather
- H1: The average duration is different
- Result: H0 is rejected with alpha 0.05. The difference is statistically significant.

## Business Recommendation for Zuber

1.  **Adjust ETA + dynamic pricing:** Add ~7 min to the estimate on bad weather days on the airport route. Avoid cancellations due to delays.
2.  **More drivers in bad weather:** Schedule more availability when the forecast is adverse, because demand and duration increase at the same time.
3.  **Notify the user:** "Today there is bad weather, your trip may take 7 min longer" - improves experience and reduces complaints / service cancellations.

## What I Did Technically
- **SQL:** JOIN of trips + companies by taxi_id, filtered Loop -> O'Hare
- **Cleaning:** Conversion to DATE with `pd.to_datetime()`, removal of 0-second trips (0.56% of data)
- **Web Scraping:** Weather table retrieval with `bs4`
- **Statistics:** Hypothesis test to compare means by weather condition

## Files
- `Caso_Zuber.ipynb` - Full analysis
- `queries_zuber.sql` - Main SQL queries

## Visualizations
Top 10 Neighborhoods:
<img width="1888" height="1122" alt="image" src="https://github.com/user-attachments/assets/71f44b81-1a55-4de8-b37a-71426785e08c" />

Weather Condition vs Trip Duration:
<img width="2620" height="888" alt="image" src="https://github.com/user-attachments/assets/e3e4c305-cdce-410b-9309-e0757a5176b8" />

Companies with Highest Trip Demand:
<img width="1898" height="1218" alt="image" src="https://github.com/user-attachments/assets/ac99e4af-4405-4ca2-a86f-2806f4528e3c" />

---
**Author:** Mariel | Data Analyst | SQL, Python, Excel
**LinkedIn:** (https://www.linkedin.com/in/mariel-ramirez28/)
