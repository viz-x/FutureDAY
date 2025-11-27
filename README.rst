====================================
Future Day Predictor
====================================

A graphical SWI-Prolog application that predicts what day of the week any future date will fall on.

Features
========

* **Date Calculation**: Calculate the day of the week for any future date
* **Time Breakdown**: Shows results in weeks + days format
* **Quick Presets**: One-click buttons for common time periods (tomorrow, week, month, year)
* **User-Friendly GUI**: Built with XPCE for an intuitive interface
* **Auto-Fill Today**: Automatically fills in today's date as the starting point
* **Date Validation**: Ensures dates are valid before calculation

Prerequisites
=============

* **SWI-Prolog** (version 7.0 or higher)
* **XPCE GUI library** (usually included with SWI-Prolog)

Installing SWI-Prolog
---------------------

**Windows:**
  Download from: https://www.swi-prolog.org/download/stable

**macOS:**
  ::

    brew install swi-prolog

**Linux (Ubuntu/Debian):**
  ::

    sudo apt-get install swi-prolog

Installation
============

1. Clone or download this repository
2. Ensure the file is saved as ``future_day_predictor.pl``
3. Navigate to the directory containing the file

Running the Application
=======================

Method 1: Command Line
----------------------

::

  swipl -s future_day_predictor.pl -g main

Method 2: From SWI-Prolog Console
----------------------------------

::

  ?- [future_day_predictor].
  ?- main.

Method 3: Double-click (Windows only)
--------------------------------------

* Right-click the ``.pl`` file
* Open with → SWI-Prolog
* Type ``main.`` in the console

Usage
=====

1. **Enter Base Date**: 
   
   * Type a date in YYYY-MM-DD format (e.g., 2025-12-25)
   * Or click "Use Today" to automatically fill today's date

2. **Enter Days to Add**:
   
   * Type any positive number
   * Or use quick preset buttons (Tomorrow, Week, Month, Year)

3. **Calculate**:
   
   * Click the "Calculate" button
   * View the result showing the future date and day of the week

Example
=======

::

  Input:
    Base Date: 2025-11-27
    Days to Add: 100

  Output:
    Result: 2026-03-07 is a SATURDAY (14 weeks + 2 days)

Code Structure
==============

::

  future_day_predictor.pl
  ├── Weekday Mapping        # Maps numbers (1-7) to day names
  ├── Date Math Functions    # Core date calculation logic
  │   ├── future_date_from/4
  │   ├── parse_base_date/2
  │   └── days_between/3
  ├── GUI Callbacks          # Functions triggered by button clicks
  │   ├── fill_today/1
  │   └── predict/3
  └── GUI Creation          # XPCE interface setup
      └── create_gui/0

Key Functions
=============

future_date_from/4
------------------
Calculates a future date given a starting date and number of days to add.

parse_base_date/2
-----------------
Parses a date string in YYYY-MM-DD format and validates it.

days_between/3
--------------
Calculates the number of days between two dates.

predict/3
---------
Main callback function that processes user input and displays results.

Error Handling
==============

The application handles several error cases:

* **Invalid date format**: Shows error if date isn't in YYYY-MM-DD format
* **Invalid dates**: Rejects dates like February 30th
* **Non-numeric input**: Shows error if days field contains non-numbers
* **Negative days**: Prevents calculating dates in the past

Troubleshooting
===============

"Unknown directive use_module/1"
--------------------------------
* Ensure you're using SWI-Prolog, not another Prolog variant
* Update to the latest version of SWI-Prolog

GUI doesn't appear
------------------
* Check that XPCE is installed: ``?- use_module(library(pce)).``
* On Linux, you may need: ``sudo apt-get install swi-prolog-x``

"Days must be a number" error
------------------------------
* This is now fixed in the current version
* The code properly converts text input to numbers

License
=======

This project is free to use and modify for educational and personal purposes.

Contributing
============

Feel free to fork this project and submit improvements via pull requests!

Contact
=======

For questions or suggestions, please open an issue in the repository.

----

**Enjoy predicting the future!**
