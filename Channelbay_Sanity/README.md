# ChannelBay Daily Sanity Test Automation

This automation system runs daily sanity tests across multiple ChannelBay environments and generates comprehensive Excel reports with sequential test case IDs.

## Features

- ✅ Runs tests across 4 environments sequentially
- ✅ Sequential test case ID numbering (TC_001, TC_002, etc.)
- ✅ Comprehensive Excel reporting with multiple sheets
- ✅ Individual test case details and overall suite results
- ✅ Environment-wise statistics and health status
- ✅ Automatic cleanup of old reports
- ✅ Logging and error handling
- ✅ Cron job scheduling support

## Environment URLs

1. **channelbay.estoreautomate.com** - https://channelbay.estoreautomate.com
2. **channelbay2.estoreautomate.com** - https://channelbay2.estoreautomate.com
3. **app.channelbay.io** - https://app.channelbay.io
4. **prodtest.channelbay.io** - https://prodtest.channelbay.io/

## Test Files

The following 11 test suites are executed in order:

1. `Signup/sign_up_flow.robot`
2. `Miscellaneous/Verify_all_modules.robot`
3. `Customers/Customer_flow_Billing_Shipping_different.robot`
4. `Inventory/Add_Product_Multivariant_With_Multiple_Options.robot`
5. `Orders/order_creation_flow.robot`
6. `Returns/Create_return_flow.robot`
7. `Returns/Return_Refund_flow.robot`
8. `Mapping/Two_Variant_mapping.robot`
9. `Suppliers/Supplier_flow.robot`
10. `Purchase_Orders/Create_Purchase_orders.robot`
11. `Purchase_Orders/Purchase_order_Receive_flow.robot`

**Total Test Cases**: 44 (11 tests × 4 environments)

## Setup Instructions

### 1. Install Dependencies

```bash
# Install Python dependencies
pip install -r requirements.txt

# Or install individually
pip install pandas openpyxl robotframework robotframework-seleniumlibrary
```

### 2. Make Scripts Executable

```bash
chmod +x daily_sanity_automation.py
chmod +x run_daily_sanity.sh
```

### 3. Test the Setup

```bash
# Dry run to see what would be executed
python3 daily_sanity_automation.py --dry-run

# Run a single test for testing
python3 daily_sanity_automation.py --env "app.channelbay.io" --test "Signup/sign_up_flow.robot"
```

## Usage

### Manual Execution

```bash
# Run all tests across all environments
python3 daily_sanity_automation.py

# Run tests for a specific environment
python3 daily_sanity_automation.py --env "app.channelbay.io"

# Run a specific test on all environments
python3 daily_sanity_automation.py --test "Signup/sign_up_flow.robot"

# Use the shell wrapper script
./run_daily_sanity.sh
```

### Scheduled Execution (Cron)

Add to your crontab for daily execution at 6:00 AM:

```bash
# Edit crontab
crontab -e

# Add this line for daily execution at 6:00 AM
0 6 * * * /home/akshay/PycharmProjects/pythonProject2/Channelbay_Sanity/run_daily_sanity.sh

# Or run every weekday at 6:00 AM
0 6 * * 1-5 /home/akshay/PycharmProjects/pythonProject2/Channelbay_Sanity/run_daily_sanity.sh
```

## Report Structure

The Excel report contains 4 sheets:

### 1. Test Suite Summary
- Test Case ID (TC_001, TC_002, etc.)
- Environment and URL
- Test Suite name and file
- Overall Status (PASS/FAIL/ERROR/TIMEOUT)
- Error descriptions
- Links to detailed log and report files

### 2. Individual Test Cases
- Detailed breakdown of each test case within suites
- Sub-test case IDs (TC_001.1, TC_001.2, etc.)
- Individual test case status and messages
- Start/end timestamps

### 3. Statistics
- Overall pass/fail statistics
- Environment-wise performance metrics
- Success rates and failure analysis

### 4. Environment Summary
- Health status for each environment
- Pass rates and issue detection
- Quick overview of environment performance

## Test Case ID System

Test case IDs are assigned sequentially across all environments:

```
TC_001: sign_up_flow on channelbay.estoreautomate.com
TC_002: Verify_all_modules on channelbay.estoreautomate.com
...
TC_011: Purchase_order_Receive_flow on channelbay.estoreautomate.com
TC_012: sign_up_flow on channelbay2.estoreautomate.com
...
TC_044: Purchase_order_Receive_flow on prodtest.channelbay.io
```

## File Structure

```
Channelbay_Sanity/
├── daily_sanity_automation.py    # Main automation script
├── run_daily_sanity.sh          # Shell wrapper script
├── requirements.txt              # Python dependencies
├── README.md                    # This file
├── Test_Reports/               # Generated reports directory
│   ├── Daily_Sanity_Report_*.xlsx
│   ├── sanity_run_*.log
│   └── environment_specific_folders/
├── Signup/
│   └── sign_up_flow.robot
├── Miscellaneous/
│   └── Verify_all_modules.robot
├── Customers/
│   └── Customer_flow_Billing_Shipping_different.robot
├── Inventory/
│   └── Add_Product_Multivariant_With_Multiple_Options.robot
├── Orders/
│   └── order_creation_flow.robot
├── Returns/
│   ├── Create_return_flow.robot
│   └── Return_Refund_flow.robot
├── Mapping/
│   └── Two_Variant_mapping.robot
├── Suppliers/
│   └── Supplier_flow.robot
└── Purchase_Orders/
    ├── Create_Purchase_orders.robot
    └── Purchase_order_Receive_flow.robot
```

## Environment Variables

The script automatically sets these variables for each test:

- `BASE_URL`: The environment URL being tested
- `ENVIRONMENT`: The environment name

You can use these in your Robot Framework test files.

## Troubleshooting

### Common Issues

1. **Missing Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

2. **Permission Issues**
   ```bash
   chmod +x daily_sanity_automation.py run_daily_sanity.sh
   ```

3. **Test File Not Found**
   - Check that all robot files exist in the correct directories
   - Update the `TEST_FILES` list in the Python script if needed

4. **Robot Framework Issues**
   - Ensure ChromeDriver or WebDriver is installed
   - Check that Robot Framework can access browser drivers

### Logs

- Main execution logs: `Test_Reports/sanity_run_YYYYMMDD_HHMMSS.log`
- Scheduler logs: `Test_Reports/daily_sanity_scheduler.log`
- Individual test logs: `Test_Reports/environment_timestamp/`

## Customization

### Adding New Environments

Edit the `ENVIRONMENTS` dictionary in `daily_sanity_automation.py`:

```python
ENVIRONMENTS = {
    "new.environment.com": "https://new.environment.com",
    # ... existing environments
}
```

### Adding New Test Files

Add to the `TEST_FILES` list in `daily_sanity_automation.py`:

```python
TEST_FILES = [
    "NewFolder/new_test.robot",
    # ... existing tests
]
```

### Email Notifications

Uncomment and configure the email section in `run_daily_sanity.sh`:

```bash
echo "$body" | mail -s "$subject" -a "$report_file" your-email@example.com
```

## Support

For issues or questions, check the logs in `Test_Reports/` directory and verify all dependencies are installed correctly.

## Version

Current version: 1.0.0
Last updated: 2025-08-06
