library(tidyverse)
library(readr)
library(lubridate)
library(DBI)
library(duckdb)

# Using SQL via DuckDB in R Studio to explore and prepare the data
# Data from NCSBE Voter History Data, Look at ReadME for more information. 

con <- dbConnect(duckdb(), dbdir = "my_project_data.duckdb")
dbExecute(con, "CREATE TABLE nc_voterhistory AS 
          SELECT 
          * 
          FROM read_csv_auto('ncvhis_Statewide.txt', ignore_errors=true)
          ")

#Creating Election Year Column 
dbExecute(con, 'ALTER TABLE nc_voterhistory ADD COLUMN election_year INTEGER')
dbExecute(con, 'UPDATE nc_voterhistory SET election_year = EXTRACT(YEAR FROM "election_lbl"::DATE);')


#Subsetting Data to just votes in 2024 General Election  
dbExecute(con, "CREATE TABLE general_2024 AS 
          SELECT 
          * 
          FROM nc_voterhistory
          WHERE election_year = 2024 
          AND election_desc = '11/05/2024 GENERAL'
          ")

#Save changes to the table when done
dbDisconnect(con, shutdown = TRUE)



## Figures below within 1 - 2k of the figures posted on NCSBE website, refer to ReadME on more info.
dbGetQuery(con, "
  SELECT 
  DISTINCT(voted_county_desc),
  COUNT(*) as BALLOTS
  FROM general_2024
  GROUP BY voted_county_desc
  ORDER BY BALLOTS DESC
  ")

