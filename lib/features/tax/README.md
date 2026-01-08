# Tax Feature

## Overview

Manages tax configuration and calculations.

## Structure

- **data**: Tax configuration data sources, models, repositories
- **domain**: Tax entities, tax calculation use cases
- **presentation**: Tax configuration UI

## Entities

- TaxConfig: id, name, rate, type (percentage, fixed), enabled
- OrderTax: orderId, taxConfigId, amount (snapshot for orders)

## Use Cases

- Get Tax Configurations
- Calculate Tax for Order
- Apply Tax to Order
- Get Tax by ID
