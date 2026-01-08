# Outlet Feature

## Overview

Manages outlets, sections, and table/room locations.

## Structure

- **data**: Outlet, section, location data sources, models, repositories
- **domain**: Outlet, Section, Location entities, use cases
- **presentation**: Outlet management, table/room selection UI

## Entities

- Outlet: id, name, address, phone, settings
- Section: id, outletId, name, type (dine-in, takeaway, delivery)
- Location: id, sectionId, name, capacity, status (available, occupied)

## Use Cases

- Get Outlets
- Get Sections by Outlet
- Get Locations by Section
- Update Location Status
- Reserve Location
