# RailSky

RailSky is a premium, full-stack web application for booking train and flight tickets. It is designed to provide a luxurious and seamless user experience for travelers, while offering robust management tools for travel agents and system administrators.

Built with Java EE, this project demonstrates a scalable MVC architecture with a custom-built glassmorphism UI design.

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Database Schema](#database-schema)
- [API Reference](#api-reference)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Usage Guide](#usage-guide)
- [Future Enhancements](#future-enhancements)

## Features

### User Roles & Capabilities

#### 1. Administrator (`ADMIN`)
-   **User Management**: View all registered users and delete accounts if necessary.
-   **Listing Oversight**: Review pending listings from agents and Approve or Reject them.
-   **System Settings**: Configure global application settings (e.g., commission rates, support email) dynamically.
-   **Analytics Dashboard**: View real-time statistics on total users, listings, and bookings.

#### 2. Travel Agent (`AGENT`)
-   **Listing Management**: Create new travel listings (Flights, Trains, Buses).
-   **Status Tracking**: View the approval status (Pending, Active, Rejected) of their submitted listings.
-   **Dashboard**: Manage their portfolio of travel options.

#### 3. Traveler (`TRAVELER`)
-   **Smart Search**: Filter listings by source, destination, date, and travel type (Flight/Train).
-   **Booking System**: Book tickets for active listings.
-   **Secure Payments**: Integrated with **Kira Pay** for secure and seamless transactions.
-   **Itinerary Management**: View booking history and download ticket details.
-   **Interactive UI**: Experience a modern, responsive interface with glassmorphism effects.

## Architecture

RailSky follows the **Model-View-Controller (MVC)** design pattern:

-   **Model**: Java Beans (`User`, `Listing`, `Booking`) representing data and DAOs (`UserDAO`, `ListingDAO`) handling database interactions.
-   **View**: JSP (JavaServer Pages) files responsible for rendering the UI. JSTL is used for logic within views.
-   **Controller**: Java Servlets (`AdminServlet`, `AgentServlet`, `TravelerServlet`) handling HTTP requests, processing business logic, and routing to appropriate views.

## Database Schema

The application uses a relational MySQL database with the following key tables:

-   **`users`**: Stores user credentials and roles (`ADMIN`, `AGENT`, `TRAVELER`).
-   **`listings`**: Stores travel options created by agents. Includes fields for route, schedule, price, and status.
-   **`bookings`**: Links travelers to listings, tracking booking status and PNR.
-   **`settings`**: Key-value store for system-wide configurations.
-   **`messages`**: (Backend Ready) Stores communication between users.
-   **`itineraries`**: Stores generated itinerary files.

## API Reference

### Authentication
-   `POST /register`: Create a new user account.
-   `POST /login`: Authenticate a user and create a session.
-   `GET /logout`: Invalidate the session.
-   `POST /api/payment/webhook`: Handle payment status updates from Kira Pay.

### Admin (`/admin/*`)
-   `GET /dashboard`: View analytics.
-   `GET /users`: List all users.
-   `POST /delete-user`: Remove a user.
-   `GET /listings`: View all listings.
-   `POST /approve-listing`: Update listing status (Approve/Reject).
-   `GET /settings`: View system settings.
-   `POST /update-setting`: Modify a setting value.

### Agent (`/agent/*`)
-   `GET /dashboard`: Agent overview.
-   `GET /my-listings`: View agent's submitted listings.
-   `GET /add-listing`: Form to create a new listing.
-   `POST /create-listing`: Submit a new listing for approval.

### Traveler (`/traveler/*`)
-   `GET /dashboard`: Search interface.
-   `GET /search`: Query active listings.
-   `POST /book`: Create a booking.
-   `GET /my-bookings`: View booking history.
-   `GET /view-ticket`: View specific booking details.

## Tech Stack

-   **Backend**: Java (JDK 1.8+), Servlet API 4.0, JSP 2.3.
-   **Database**: MySQL 8.0+.
-   **Build Tool**: Maven 3.6+.
-   **Frontend**: HTML5, Vanilla CSS3 (Glassmorphism), JavaScript (ES6+).
-   **Server**: Apache Tomcat 9 (Embedded via Cargo).
-   **Libraries**: JSTL, Gson (JSON processing), MySQL Connector.
-   **Payments**: Kira Pay SDK.

## Getting Started

### Prerequisites
-   **Java**: JDK 8 or newer installed and configured in PATH.
-   **Maven**: Apache Maven installed.
-   **MySQL**: A running MySQL server instance.

### Installation

1.  **Clone the Repository**
    ```bash
    git clone https://github.com/GauravKumarGupta-code/RailSky.git
    cd RailSky
    ```

2.  **Database Setup**
    -   Log in to your MySQL console.
    -   Execute the schema script:
        ```sql
        source src/main/resources/schema.sql;
        ```
    -   Load initial data:
        ```sql
        source src/main/resources/seed.sql;
        ```

3.  **Build the Project**
    ```bash
    mvn clean package
    ```

4.  **Run the Application**
    ```bash
    mvn cargo:run
    ```
    The server will start on port `8082`.

5.  **Access the App**
    Open your browser and navigate to:
    [http://localhost:8082/railsky/](http://localhost:8082/railsky/)

## Usage Guide

1.  **Log in as Admin** (`admin@railsky.com` / `admin123role`) to configure settings and view the dashboard.
2.  **Log in as Agent** (`mmt.agent@railsky.com` / `mmt123`) to post a new flight or train listing.
3.  **Log in as Admin** again to **Approve** the new listing.
4.  **Log in as Traveler** (`user@railsky.com` / `user123`) to search for the new route and book a ticket.
5.  **Complete Payment** using the secure Kira Pay interface.
6.  **View Ticket** in the "My Bookings" section.
