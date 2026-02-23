# Voter Data Preparation 
Replicating voter turnout figures from the 2024 general election in North Carolina from the NC State Board of Elections (NCSBE). 

# Background 
Exploring public data available from the North Carolina State Board of Elections (NCSBE). Given the size of the file, I used DuckDB/SQL in R Studio to explore and subset the data.

# About the Data 
Current Voter history data can be downloaded from the NCSBE website. Data is updated every Saturday and includes where voters are currently registered as of the most recent snapshot. Accordingly, it's important to note that the figures shown by county are based on the county that the individual voted in the 2024 General election. Voters may have moved out of the state since the 2024 General election, this account for a portion of why the figures are off slightly by 100 - 1000. Should you want to match the figures exactly, you could use the historical voter history data from NCSBE. 