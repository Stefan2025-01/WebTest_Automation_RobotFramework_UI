# WebTest Automation – Robot Framework UI

Automated end-to-end UI tests for [Sauce Demo](https://www.saucedemo.com/) built with **Robot Framework**, **Browser** (Playwright), and **FakerLibrary**.

## Tech Stack
- **Framework:** Robot Framework
- **Browser Automation:** Robot Framework `Browser` library (Playwright)
- **Test Data:** `FakerLibrary`

## Project Structure
```text
resource/
├── common.resource
│── locators/
│   └── basket_locators.resource
│   └── login_locators.resource
│   └── main_locators.resource
├── page/
│   └── basket_page.resource
│   └── login_page.resource
│   └── main_page.resource
├── workflow/
│   └── login.resource
└── tests/
    └── checkout.robot
```

## Covered Scenarios

    Successful login and full checkout flow (Complete Shopping Process Flow)

    Negative login validation with wrong password (Negative Login With Wrong Password)

## Known Application Limitation

    On Sauce Demo, the item quantity (QTY) in the cart is static (1) and cannot be modified in the UI. Tests therefore verify single-unit quantities or multiple distinct items.   

## Running Test Locally:

robot --outputdir results resource/tests/checkout.robot



## Reports: (log.html, report.html) are generated in the results/ directory.

