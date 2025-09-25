# Country Phone Number Generator - Full Application Specification

## 1. Product Overview & Value Proposition

This product helps teams generate phone numbers that look realistic and are structurally valid using international formatting rules (E.164, national formats), but are synthetic and not tied to real subscribers. The app accelerates testing, demo data preparation, and bulk dataset creation while minimizing the risk of contacting real people.

**Value:**

*   Save time creating test datasets
*   Exportable in CSV/JSON for immediate use in apps and tests
*   Fine-grained control: country, region, mobile/landline, operator patterns, formatting styles
*   API-first design for automation
*   Responsible use defaults to non-assigned ranges and opt-in validation

## 2. Key Features

*   Single number generator with preview in multiple formats (E.164, international, national)
*   Bulk generation with configurable quantity (1–10M with rate limiting)
*   Filters: country, region/state, operator, number type (mobile/landline/VOIP/shortcode), formatting style, include separators, extensions
*   Output formats: CSV, JSON, SQL insert script
*   API tokens for programmatic generation (rate-limited)
*   Save & reuse presets
*   History and favorites
*   Download sample dataset templates
*   Localized UI and translations
*   Built-in safeguards: default to test ranges where possible, disclaimers, and opt-out for potentially real ranges
*   Admin dashboard: usage metrics, billing, abuse detection

## 3. Target Users & Personas

*   **QA Engineer (Aisha):** Needs 50k numbers with a mobile-only profile for load testing. Wants CSV with +{country}{national} and national formats.
*   **Developer (Tom):** Wants an API to generate numbers on-the-fly for automated tests.
*   **Marketer (Priya):** Needs fake data for demo customers in 10 countries.
*   **Teacher (Sheikh):** Wants examples of international number formatting for a class.

## 4. High-level Architecture & Tech Stack

*   **Frontend:** Flutter for mobile and web.
*   **Backend:** Node.js/TypeScript (Express or Fastify) or Python (FastAPI).
*   **Database:** PostgreSQL for metadata & users.
*   **Caching:** Redis for rate-limiting and caching.
*   **Task Queue:** Worker queue (BullMQ or Celery) for heavy bulk generation.
*   **Storage:** S3-compatible for export files.
*   **Authentication & Billing:** Firebase Auth & Stripe for billing.
*   **Deployment:** Docker, Kubernetes, CI/CD (GitHub Actions)
*   **Testing:** Unit/integration tests, contract tests for API.

## 5. Plan

This is the plan to build the application:

1.  **Phase 1: Core Functionality (Mobile & Web)**
    *   Set up the basic Flutter application structure for both mobile and web.
    *   Implement the main "Quick Generate" screen with the following components:
        *   Country selector with flags and calling codes.
        *   Number type toggle (Mobile/Landline/VoIP/All).
        *   Quantity input.
        *   Format toggle (E.164/International/National).
        *   "Safe Mode" toggle.
        *   "Generate" button.
    *   Display the generated numbers in a list with a "copy" button.
2.  **Phase 2: Backend & API**
    *   Set up the backend server using Node.js/TypeScript or Python.
    *   Implement the core number generation logic based on `libphonenumber` or a similar library.
    *   Create the initial API endpoints:
        *   `POST /api/v1/generate`
        *   `GET /api/v1/countries`
3.  **Phase 3: Bulk Generation & History**
    *   Implement the "Bulk" generation screen.
    *   Set up a task queue to handle large generation requests asynchronously.
    *   Create the "History" screen to display past generations.
4.  **Phase 4: User Accounts & Authentication**
    *   Integrate Firebase Authentication for user sign-up and login.
    *   Implement the "Account" screen.
5.  **Phase 5: Presets & API Keys**
    *   Implement the ability to save and reuse generation presets.
    *   Add the "API Keys" section for developers.
6.  **Phase 6: Billing & Monetization**
    *   Integrate Stripe for handling subscriptions and payments.
    *   Implement the "Billing" screen.
7.  **Phase 7: Admin & Analytics**
    *   Build an admin dashboard to monitor usage and manage the application.
    *   Integrate analytics to track key metrics.
8.  **Phase 8: Legal & Launch**
    *   Finalize and add all legal pages.
    *   Prepare for launch.
