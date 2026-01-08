# Order Feature

## Overview

Manages orders and order items lifecycle.

## Structure

- **data**: Order data sources, models, repositories
- **domain**: Order and OrderItem entities, use cases
- **presentation**: Order creation, order history UI

## Entities

- Order: id, orderNumber, items, subtotal, tax, total, createdAt, status
- OrderItem: id, productId, productName, productImage, quantity, unitPrice, totalPrice

## Use Cases

- Create Order
- Add Item to Order
- Remove Item from Order
- Update Item Quantity
- Calculate Order Total
- Get Order History
- Get Order by ID
