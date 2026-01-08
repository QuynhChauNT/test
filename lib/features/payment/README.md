# Payment Feature

## Overview

Handles payment processing and payment methods.

## Structure

- **data**: Payment data sources, models, repositories
- **domain**: Payment entities, payment method entities, use cases
- **presentation**: Payment selection, payment processing UI

## Entities

- Payment: id, orderId, amount, paymentMethodId, status, timestamp
- PaymentMethod: id, name, type (cash, card, digital), enabled

## Use Cases

- Get Payment Methods
- Process Payment
- Refund Payment
- Get Payment History
