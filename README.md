# Acme Widget Co Sales System

A proof of concept sales system for Acme Widget Co, implementing a shopping basket with product catalog, delivery charges, and special offers.


## How to Run

### Setup
```bash
bundle install
```

### Run the Demo
```bash
ruby main.rb
```

### Run Tests (Optional)
```bash
bundle exec rspec
```

## Design Overview

The system is built with four main components that work together to provide a flexible, extensible shopping basket implementation.

### ProductCatalog

Manages the product inventory and pricing.

```ruby
catalog = ProductCatalog.default
catalog.price("R01") # => BigDecimal("32.95")
```

### DeliveryCalculator

Implements the tiered delivery charge logic.

```ruby
calculator = DeliveryCalculator.default
calculator.fee_for(BigDecimal("75.00")) # => BigDecimal("2.95")
```

### Offers::BuyOneGetOneHalfPrice

Implements the "buy one, get second half price" promotion.

```ruby
offer = Offers::BuyOneGetOneHalfPrice.new("R01")
offer.discount(["R01", "R01"], catalog) # => BigDecimal("16.48")
```

### Basket

The main interface that orchestrates all components.

```ruby
basket = Basket.new
basket.add("R01")
basket.add("R01") 
basket.total # => 54.37
```

## Assumptions

### Invalid Product Codes
- `basket.add("X99")` returns `false` and logs an error message
- Invalid items are **not** added to the basket
- Calculation continues normally with valid items only

### Discount Calculation Order
- **Offers applied first**, then delivery calculated on discounted amount
- This ensures customers get the best possible delivery tier
- Example: $95 order with $20 discount = $75, $2.95 delivery (not free)

### Money Handling
- **BigDecimal** used throughout for precise currency calculations
- **ROUND_HALF_UP** used for intermediate calculations (e.g., half prices)
- **Final total** returned as Float rounded to 2 decimal places
- No penny rounding errors in calculations

### Offer Logic
- Only **pairs** of items qualify for buy-one-get-one-half-price
- Odd items don't receive discount (3 items = 1 pair + 1 full price)
- Multiple pairs work correctly (4 items = 2 discounted pairs)

## Dependencies

- **Ruby**: Developed and tested with Ruby 3.x
- **BigDecimal**: For precise money calculations (added to the Gemfile to ensure consistent behavior across environments)
- **RSpec**: For comprehensive test coverage (development/test only)

## Testing

The implementation includes comprehensive test coverage with **19 test cases**

Run tests with: `bundle exec rspec`

## Future Extensibility

The modular design supports easy extension:

- **New Products**: Add to ProductCatalog
- **Different Delivery Rules**: Create new DeliveryCalculator
- **Additional Offers**: Implement new classes following the offer interface
- **Multiple Offers**: Pass array of offer rules to Basket

## Code Quality

- **Frozen String Literals**: Performance optimization
- **Error Handling**: Graceful handling of invalid product codes  
- **Separation of Concerns**: Each class has a single responsibility
- **Immutability**: ProductCatalog and offers are stateless
- **Precision**: BigDecimal eliminates floating-point errors