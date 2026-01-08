# POS Feature

## Overview

Point of Sale UI orchestration - combines catalog, order, and payment features.

## Structure

- **presentation**: Main POS interface (no domain/data layers)
  - Main page with side navigation
  - Home page with product browsing and cart
  - Checkout flow

## Components

- Side Menu Navigation
- Product Grid Display
- Category Tabs
- Shopping Cart
- Order Summary
- Checkout Interface

## Note

This is a presentation-only feature that orchestrates other features:

- Uses **catalog** for product browsing
- Uses **order** for cart management
- Uses **payment** for checkout
- Uses **tax** for calculations
