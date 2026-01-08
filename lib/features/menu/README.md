# Menu Feature

## Overview

Manages menus and menu-product associations.

## Structure

- **data**: Menu data sources, models, repositories
- **domain**: Menu, MenuProduct entities, use cases
- **presentation**: Menu management UI

## Entities

- Menu: id, name, description, startDate, endDate, active
- MenuProduct: id, menuId, productId, price (can override product price), available

## Use Cases

- Get Active Menus
- Get Menu by ID
- Get Products in Menu
- Create Menu
- Add Product to Menu
- Update Menu Product Price
- Toggle Product Availability
