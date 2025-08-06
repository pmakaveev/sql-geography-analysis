#  Geography SQL Analysis Project

##  Project Description

This project is based on an SQL database provided by SoftUni. It contains information about countries, continents, mountains, peaks and rivers. The aim of the analysis is to examine the geographical and demographic characteristics of different regions, using techniques such as filtering, aggregation, grouping, and joins.

---

##  Database Structure

The following tables were used:

- `countries` – contains data about countries (name, capital, area, population, continent);
- `continents` – list of continents;
- `mountains` – mountain ranges;
- `peaks` – mountain peaks with elevation;
- `mountains_countries` – relation between mountains and countries.

---

##  Analysis Topics

###  Part 1: Countries and Continents:
- Total number of countries;
- Largest and smallest countries by area;
- Number of countries in Europe;
- Largest and smallest countries by area in Europe;
- Number of countries per continent;
- Average population per continent.

###  Part 2: Mountains and Peaks:
- Highest and lowest peaks;
- Number of mountains in which the peaks are located;
- Total number of peaks;
- Mountains with the most peaks;
- Mountains with more than 3 peaks.

###  Part 3: Demographic Analysis:
- Population density per continent;
- Most densely populated countries;
- Capitals of the largest countries.

###  Part 4: Mountain Ranges by Country:
- Average elevation per mountain range;
- Countries with the highest mountain peaks.

All SQL queries are available in the file `geography_analysis.sql`.

---

##  Conclusions

- Russia is the largest country by area; The Vatican is the smallest.
- Asia has the highest population density.
- The Andes have the highest number of peaks in this dataset.
- Karakoram has the highest average peak elevation, according to this dataset.
- Monaco is the most densely populated country.

---

##  Limitations

This database is for educational purposes and the following limitations should be considered:
- Some country or mountain data may be incomplete or simplified;
- Values like population or area are not up to date;
- The project is meant for educational and demonstrational purposes only.

---

##  Technologies Used

- SQL (MySQL)
- MySQL Workbench
- Markdown

---

##  Author

Created by Petar Makaveev

The project is for educational purposes and aims to demonstrate the ability to use various SQL tools.