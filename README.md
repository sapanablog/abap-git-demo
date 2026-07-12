# Medical ERP CAP

A full-stack ERP system for medical equipment distribution built using **SAP CAP (Java)**, **Spring Boot**, **SAP Fiori Elements**, and **SAP HANA Cloud**.

The project simulates a real-world enterprise application for managing inventory, customer orders, packing lists, and invoices for a medical equipment supplier.

---

## Features

### Inventory Management
- Manage medical articles
- Batch (Lot) tracking
- Warehouse inventory
- Reserved and available quantity management
- Article value help
- Draft-enabled CRUD

### Order Management
- Create customer orders
- Customer value help
- Order status management
- Inventory status tracking
- Total amount calculation
- Draft-enabled Fiori Object Page

### Master Data
- Articles
- Customers
- Providers

### Finance
- Invoice Management (In Progress)

### Logistics
- Packing Lists (In Progress)

---

## Technology Stack

### Backend
- SAP CAP Java
- Spring Boot
- Java 21
- OData V4
- SAP HANA Cloud

### Frontend
- SAP Fiori Elements
- SAPUI5
- List Report
- Object Page

### Database
- SAP HANA Cloud

### Development
- SAP Business Application Studio
- Maven
- CDS
- Git
- GitHub

---

## Project Structure

```
app/
 └── logistics/
      └── Fiori Elements UI

db/
 ├── schema.cds
 └── data/

srv/
 ├── services.cds
 └── Java Event Handlers

_i18n/

pom.xml
mta.yaml
```

---

## Modules

| Module | Status |
|---------|--------|
| Inventory |  Completed |
| Orders |  Completed |
| Order Items |  In Progress |
| Packing Lists |  In Progress |
| Invoices |  In Progress |
| Dashboard |  Planned |

---

## Current Capabilities

- Inventory CRUD
- Order CRUD
- Customer Lookup (Value Help)
- Article Lookup (Value Help)
- Java Event Handlers
- CDS Modeling
- Draft Support
- Fiori Elements UI
- OData V4 Services

---

## Screenshots

### Inventory Management

_Add screenshots here_

### Order Management

_Add screenshots here_

---

## Running the Project

### Clone

```bash
git clone https://github.com/sapanablog/Medical-ERP-CAP.git
```

### Build

```bash
mvn clean install
```

### Run

```bash
mvn spring-boot:run
```

Open the Fiori application from SAP Business Application Studio.

---

## Future Enhancements

- Order Item Management
- Packing List Generation
- Invoice Generation
- Warehouse Dashboard
- Role-Based Authorization
- Analytics & KPIs
- PDF Invoice Export
- SAP BTP Deployment

---

## Author

**Sapana Gupta**


- GitHub: https://github.com/sapanablog

---

## License

This project is developed for educational and portfolio purposes.
