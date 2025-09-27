# Phone Number Formatting and Validation Dataset

This repository contains a dataset of phone number formatting and validation rules for 195 countries. The data is provided in JSON and CSV formats.

## Dataset Schema

Each entry in the dataset has the following structure:

- `country`: The official common name of the country.
- `iso2`: The ISO 3166-1 alpha-2 code of the country.
- `calling_code`: The E.164 country calling code.
- `e164_mobile_example`: A canonical example of a mobile number in E.164 format.
- `e164_fixed_line_example`: A canonical example of a fixed-line number in E.164 format (where applicable).
- `national_example`: An example of a number in a commonly used national format.
- `national_format`: A description of the national number format.
- `validation_regex`: A regex for validating the national number format.
- `notes`: Additional notes about the country's numbering plan.

## How to Use

### Phone Number Validation

To validate a phone number for a specific country, you can use the `validation_regex` provided for that country. The regex is designed to validate the national format of the number.

**Note:** The provided regexes may or may not account for spaces, hyphens, or parentheses. It is recommended to strip these characters from the input string before applying the regex.

### Converting to E.164 Format

To convert a phone number from a national format to the canonical E.164 format, follow these steps:

1.  **Strip non-digit characters:** Remove all characters except digits from the phone number string. Some regexes might already handle this.
2.  **Handle the national trunk prefix:** Many countries use a trunk prefix (usually `0`) for national calls. This prefix must be removed when converting to E.164 format. Check the `notes` for each country to see if a trunk prefix is used.
3.  **Prepend the country code:** Add the `+` sign followed by the country's `calling_code` to the beginning of the number.

**Example (for Pakistan):**

-   National number: `0300 1234567`
-   Strip non-digits: `03001234567`
-   Remove trunk prefix `0`: `3001234567`
-   Prepend country code `+92`: `+923001234567`

## Disclaimer

This dataset has been compiled from various sources and is provided for guidance. While we have aimed for accuracy, numbering plans can change. For critical applications, it is recommended to use a dedicated phone number validation library (like Google's `libphonenumber`) or to consult the official numbering plan administrators for each country.
