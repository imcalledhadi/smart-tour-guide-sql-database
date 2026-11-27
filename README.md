# Smart Tour Guide Database - MySQL Relational System 🏔️

A normalized **10-table MySQL relational database** designed to organize tourism data across **13 scenic & northern destinations of Pakistan**, developed for the Database Systems course at **COMSATS University Islamabad**.

![ER Diagram](ER%20Diagram.png)

## 🎯 Overview

Smart Tour Guide serves as the structured data backbone for a travel portal or mobile app, linking every city (`cities`) via foreign-key `city_id` (`1:N` multiplicity) to **130+ curated records** across 9 supporting entities.

### Covered Destinations (13 Cities)
Murree · Naran · Skardu · Hunza · Swat · Kumrat · Fairy Meadows · Chitral · Minimarg · Quetta · Charo Machi · Neelum · Muzaffarabad

## 🗄️ Database Schema (10 Tables)

| Table | Key Attributes | Relationship |
| :--- | :--- | :--- |
| `cities` | `city_id (PK)`, `city_name`, `province`, `description` | Parent entity |
| `hotels` | `hotel_id (PK)`, `hotel_name`, `city_id (FK)`, `rating`, `contact_number` | `N:1` → `cities` |
| `restaurants` | `restaurant_id (PK)`, `restaurant_name`, `city_id (FK)`, `type`, `contact_number` | `N:1` → `cities` |
| `transportation` | `transport_id (PK)`, `city_id (FK)`, `transport_type`, `name`, `contact` | `N:1` → `cities` |
| `picnic_spots` | `spot_id (PK)`, `city_id (FK)`, `spot_name`, `description` | `N:1` → `cities` |
| `lakes` | `lake_id (PK)`, `lake_name`, `city_id (FK)`, `area` | `N:1` → `cities` |
| `tourist_activities` | `activity_id (PK)`, `city_id (FK)`, `activity_name`, `description` | `N:1` → `cities` |
| `travel_guides` | `guide_id (PK)`, `guide_name`, `city_id (FK)`, `phone`, `description` | `N:1` → `cities` |
| `surrounding_points` | `point_id (PK)`, `city_id (FK)`, `point_name`, `type`, `description` | `N:1` → `cities` |
| `local_markets` | `market_id (PK)`, `market_name`, `city_id (FK)`, `description` | `N:1` → `cities` |

## 🚀 Usage

1. Create and import the database in **MySQL `8.0.43`** (or compatible MySQL 8.0+):
   ```sql
   CREATE DATABASE smarttourguide;
   USE smarttourguide;
   SOURCE smarttourguide.sql;
   ```
2. Run sample analytical queries:
   ```sql
   -- Find all lakes and top-rated hotels in Skardu
   SELECT c.city_name, l.lake_name, h.hotel_name, h.rating
   FROM cities c
   JOIN lakes l ON c.city_id = l.city_id
   JOIN hotels h ON c.city_id = h.city_id
   WHERE c.city_name = 'Skardu';
   ```

## 📂 Repository Contents

- `smarttourguide.sql` - Full MySQL dump (DDL + seed data for all 10 tables)
- `ER Diagram.png` - Entity-Relationship diagram
- `Project Report.pdf` - Full design documentation, multiplicity tables, and critical analysis
- `Tables.pdf` & `Database.xlsx` - Tabular schema and dataset reference

## 👥 Authors

- **Muhammad Abdul Hadi** (`FA23-BCE-056`) - [Portfolio](https://abdulhadi-portfolio.web.app/) · [GitHub](https://github.com/imcalledhadi) · [LinkedIn](https://www.linkedin.com/in/imcalledhadi/)
- **Muhammad Affan** (`FA23-BCE-057`)
- **Muhammad Faizan Tariq** (`FA23-BCE-123`)
