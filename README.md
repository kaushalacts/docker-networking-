# 🐳 Docker Networking Guide - Interactive Visualization

> **Day 15 of 100** in the #justvisualise learning series

An interactive web application that explains Docker networking concepts through visual diagrams. Learn why `localhost:3306` fails between containers and how to fix it with proper networking.

 

## 🎯 What You'll Learn

- Container Isolation: Why Docker containers can't communicate via localhost
- Network Namespaces: How Docker creates isolated network environments  
- Service Discovery: How custom networks enable DNS resolution
- Best Practices: Proper container networking configurations

## 🖼️ Features

- Interactive Diagrams: Toggle between problem and solution scenarios
- Real Examples: E-commerce app with web and database containers
- Command References: Copy-ready Docker commands
- Network Comparison: Visual comparison of network types

## 📋 Problem Scenario

```bash
# This setup fails ❌
docker run -d --name ecommerce-db -p 3306:3306 mysql:8.0
docker run -d --name ecommerce-web -p 8080:80 web-app

# Web app tries: localhost:3306 → Connection refused
