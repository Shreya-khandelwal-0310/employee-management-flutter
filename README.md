# Employee Management System - Flutter App

## Overview

This repository contains the Flutter mobile application for the Employee Management System.

The application communicates with an ASP.NET Core Web API backend and allows users to manage employee records through a mobile interface.

## Features

* View Employees
* Add Employee
* Update Employee
* Delete Employee
* Search Employee by Name
* Loading Indicator
* Mobile-Friendly UI
* Real-Time API Integration

## Tech Stack

* Flutter
* Dart
* HTTP Package
* Material Design

## Screens

### Employee List

* View all employees
* Search employees by name

### Add Employee

* Add employee name
* Add employee department

### Update Employee

* Edit employee information

### Delete Employee

* Remove employee records

## Backend Repository

ASP.NET Core Web API:

👉 https://github.com/Shreya-khandelwal-0310/employee-management-api

## Architecture

Flutter Mobile App
↓
HTTP Requests
↓
ASP.NET Core Web API
↓
Entity Framework Core
↓
PostgreSQL Database

## Project Workflow

1. User performs an action in Flutter App.
2. HTTP request is sent to ASP.NET Core API.
3. API processes the request.
4. Entity Framework Core interacts with PostgreSQL.
5. Updated data is returned to Flutter.
6. UI refreshes automatically.

## Learning Outcomes

* Flutter UI Development
* REST API Consumption
* State Management using setState
* Mobile and Backend Integration
* CRUD Operations
* Search Functionality Implementation

## Future Improvements

* User Authentication
* Role-Based Access Control
* Employee Profile Photos
* Pagination
* Cloud Deployment

## Author

Shreya Khandelwal
