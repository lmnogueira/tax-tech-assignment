# Sales Tax Receipt (Tax Tech Assignment)

This is a Ruby application designed to parse a text input simulating a basket shopping cart and return the receipt plus tax calculated based on fixed rules.


## Problem Statement and Constraints

- Exempt categories: are determined by keywords in the description case-insensitive: book, chocolate, pills to cover books, food, and medical from the spec examples. Other products like “music CD” and “perfume” are subject to basic sales tax.
- Imported: means the word “imported” appears in the description as in the spec examples.
- Input: Lines use a single “ at ” space-at-space to separate description from price; price is a decimal number. Used regexp to extract only the decimal numbers at the end of each input line.
- Output: All amounts are formatted to two decimal places.
- Rounding: is applied per unit to each tax component basic and import, then multiplied by quantity; the line total is quantity × unit price + total tax for the line.
- Tax rules:
```
 Basic sales tax:
   10% on all goods 
   except: books, food, and medical products.
 Import duty:
   5% on all imported goods (no exemptions).
```
## Solution Caveats

- I decided to keep the Receipt as simple as possible and not break it into smaller objects, such as an array of Items. This decision was made to keep the processed lines immutable and ensure the solution is thread-safe by design.

- Some improvements could be made if the project requires a more adaptable design to handle multiple tax configurations such as adding a Strategy pattern and Decorators. However, this would be overkill given that we only need to handle two fixed tax behaviors.

- I decided to handle the input by reading a text file from spec/fixtures, so anyone can easily run a test.


## Requirements

- Ruby >= 4.0.1

## How to run and test 

### Install dependencies (for tests)

```bash
bundle install
```

### Run the application

Run from a receipt fixtures file containing a basket path:

```bash
ruby bin/run spec/fixtures/basket1.txt
ruby bin/run spec/fixtures/basket2.txt
ruby bin/run spec/fixtures/basket3.txt
```

Run with no args to load the 3 baskets.

```bash
ruby bin/run
```


### Run tests

```bash
bundle exec rspec
```

## Basket file Input format

One line per item:

```
{quantity} {description} at {unit_price}
```

Examples:
```bash
2 book at 12.49
1 imported bottle of perfume at 47.50
```
Place your basket file into spec/fixtures to run your tests.

## Design

- Object-oriented, composition and injection: Receipt uses Parser, Classifier, TaxCalculator, and ReceiptBuilder. Each class has a single responsibility. Dependencies can be injected to facilitate test.
- Thread-safe: No mutable shared state; dependencies are stateless or passed per call.
- Tested: Unit tests for each component and specific tests for the 3 spec baskets.

### File Structure

| File | Responsibility |
|------|----------------|
| lib/input_parser.rb | Parse input lines into quantity, description, unit price |
| lib/item_classifier.rb | Classify item as exempt (book/food/medical) and/or imported |
| lib/item_tax_calculator.rb | compute line total and Rounded tax |
| lib/receipt_builder.rb | Format receipt printable string  |
| lib/receipt.rb | Compose the above and produce the full receipt |


