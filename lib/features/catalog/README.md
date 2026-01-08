# Catalog Feature

## Overview

Manages product catalog and categories.

## Structure

- **data**: Product and category data sources, models, repositories
- **domain**: Product and Category entities, use cases
- **presentation**: Product list, category management UI

## Entities

- Product: id, name, image, price, stock, categoryId, description
- Category: id, name, icon, displayOrder

## Use Cases

- Get Products
- Get Product by ID
- Get Categories
- Search Products
- Filter Products by Category
