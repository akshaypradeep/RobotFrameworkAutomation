#!/usr/bin/env python3
"""
Daily Sanity Test Automation Script for ChannelBay
Runs specified Robot Framework test cases across multiple environments
and generates Excel reports with sequential test case IDs.
"""

import os
import sys
import subprocess
import datetime
import xml.etree.ElementTree as ET
from pathlib import Path
import pandas as pd
import logging
import argparse
from typing import Dict, List, Tuple

# Environment URLs in execution order
ENVIRONMENTS = {
    "channelbay.estoreautomate.com": "https://channelbay.estoreautomate.com",
    "channelbay2.estoreautomate.com": "https://channelbay2.estoreautomate.com", 
    "app.channelbay.io": "https://app.channelbay.io",
    "prodtest.channelbay.io": "https://prodtest.channelbay.io/"
}

# Test files mapping (actual file names in execution order)
TEST_FILES = [
    "Signup/sign_up_flow.robot",
    "Miscellaneous/Verify_all_modules.robot", 
    "Customers/Customer_flow_Billing_Shipping_different.robot",
    "Inventory/Add_Product_Multivariant_With_Multiple_Options.robot",
    "Orders/order_creation_flow.robot",
    "Returns/Create_return_flow.robot",
    "Returns/Return_Refund_flow.robot", 
    "Mapping/Two_Variant_mapping.robot",
    "Suppliers/Supplier_flow.robot",
    "Purchase_Orders/Create_Purchase_orders.robot",
    "Purchase_Orders/Purchase_order_Receive_flow.robot"
]

class SanityTestRunner:
    def __init__(self, base_path: str = "."):
        self.base_path = Path(base_path)
        self.reports_dir = self.base_path / "Test_Reports"
        self.reports_dir.mkdir(exist_ok=True)
        
        # Global test case ID counter for sequential numbering
        self.test_case_counter = 1
        
        # Setup logging
        timestamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
        log_file = self.reports_dir / f"sanity_run_{timestamp}.log"
        logging.basicConfig(
            level=logging.INFO,
            format='%(asctime)s - %(levelname)s - %(message)s',
            handlers=[
                logging.FileHandler(log_file),
                logging.StreamHandler(sys.stdout)
            ]
        )
        self.logger = logging.getLogger(__name__)
        
    def run_robot_test(self, test_file: str, environment: str, url: str) -> Tuple[str, Dict]:
        """Run a single Robot Framework test for a specific environment."""
        
        # Create environment specific output directory
        timestamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
        env_name = environment.replace(".", "_").replace("/", "_")
        output_dir = self.reports_dir / f"{env_name}_{timestamp}"
        output_dir.mkdir(exist_ok=True)
        
        test_name = Path(test_file).stem
        output_prefix = f"{test_name}_{env_name}"
        
        # Robot Framework command with environment variables
        cmd = [
            "robot",
            "--variable", f"BASE_URL:{url}",
            "--variable", f"ENVIRONMENT:{environment}",
            "--outputdir", str(output_dir),
            "--output", f"{output_prefix}_output.xml",
            "--log", f"{output_prefix}_log.html", 
            "--report", f"{output_prefix}_report.html",
            "--name", f"{test_name} on {environment}",
            "--loglevel", "INFO",
            str(self.base_path / test_file)
        ]
        
        self.logger.info(f"Running TC_{self.test_case_counter:03d}: {test_name} on {environment}")
        
        try:
            result = subprocess.run(
                cmd, 
                capture_output=True, 
                text=True, 
                timeout=1800  # 30 minutes timeout
            )
            
            # Parse output XML for detailed results
            output_xml = output_dir / f"{output_prefix}_output.xml"
            test_results = self.parse_robot_output(output_xml)
            
            status = "PASS" if result.returncode == 0 else "FAIL"
            
            return status, {
                "return_code": result.returncode,
                "stdout": result.stdout,
                "stderr": result.stderr,
                "output_dir": str(output_dir),
                "test_results": test_results,
                "log_file": str(output_dir / f"{output_prefix}_log.html"),
                "report_file": str(output_dir / f"{output_prefix}_report.html"),
                "output_xml": str(output_xml)
            }
            
        except subprocess.TimeoutExpired:
            self.logger.error(f"Test {test_name} on {environment} timed out")
            return "TIMEOUT", {"error": "Test execution timed out after 30 minutes"}
        except Exception as e:
            self.logger.error(f"Error running test {test_name} on {environment}: {str(e)}")
            return "ERROR", {"error": str(e)}
    
    def parse_robot_output(self, xml_file: Path) -> Dict:
        """Parse Robot Framework output XML to extract test case details."""
        if not xml_file.exists():
            return {"error": "Output XML not found"}
            
        try:
            tree = ET.parse(xml_file)
            root = tree.getroot()
            
            results = {
                "total_tests": 0,
                "passed": 0,
                "failed": 0,
                "test_cases": []
            }
            
            # Find all test cases
            for test in root.findall(".//test"):
                test_name = test.get("name", "Unknown Test")
                status_elem = test.find("status")
                
                if status_elem is not None:
                    status = status_elem.get("status", "UNKNOWN")
                    start_time = status_elem.get("starttime", "")
                    end_time = status_elem.get("endtime", "")
                    message = status_elem.text or ""
                    
                    results["test_cases"].append({
                        "name": test_name,
                        "status": status,
                        "start_time": start_time,
                        "end_time": end_time,
                        "message": message.strip() if message else ""
                    })
                    
                    results["total_tests"] += 1
                    if status == "PASS":
                        results["passed"] += 1
                    else:
                        results["failed"] += 1
            
            return results
            
        except Exception as e:
            return {"error": f"Failed to parse XML: {str(e)}"}
    
    def run_all_tests(self) -> List[Dict]:
        """Run all test files across all environments with sequential test case IDs."""
        all_results = []
        
        self.logger.info("=" * 60)
        self.logger.info("STARTING DAILY SANITY TEST AUTOMATION")
        self.logger.info("=" * 60)
        self.logger.info(f"Timestamp: {datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        self.logger.info(f"Environments: {list(ENVIRONMENTS.keys())}")
        self.logger.info(f"Test files: {len(TEST_FILES)} test suites")
        self.logger.info(f"Total expected test runs: {len(ENVIRONMENTS) * len(TEST_FILES)}")
        
        # Run tests in order: all tests for env1, then all tests for env2, etc.
        for env_name, url in ENVIRONMENTS.items():
            self.logger.info(f"\n{'='*50}")
            self.logger.info(f"ENVIRONMENT: {env_name}")
            self.logger.info(f"URL: {url}")
            self.logger.info(f"{'='*50}")
            
            for test_file in TEST_FILES:
                test_path = self.base_path / test_file
                current_tc_id = self.test_case_counter
                
                if not test_path.exists():
                    self.logger.warning(f"TC_{current_tc_id:03d}: Test file not found - {test_file}")
                    all_results.append({
                        "test_case_id": current_tc_id,
                        "environment": env_name,
                        "url": url,
                        "test_file": test_file,
                        "test_name": Path(test_file).stem,
                        "overall_status": "FILE_NOT_FOUND",
                        "error": f"Test file {test_file} not found",
                        "test_cases": [],
                        "timestamp": datetime.datetime.now().isoformat()
                    })
                    self.test_case_counter += 1
                    continue
                
                status, details = self.run_robot_test(test_file, env_name, url)
                
                # Prepare error message for failed tests
                error_message = ""
                if status in ["FAIL", "ERROR", "TIMEOUT"]:
                    error_message = details.get("error", "")
                    if not error_message and "stderr" in details:
                        error_message = details["stderr"][:500]  # Limit error message length
                
                result_entry = {
                    "test_case_id": current_tc_id,
                    "environment": env_name,
                    "url": url,
                    "test_file": test_file,
                    "test_name": Path(test_file).stem,
                    "overall_status": status,
                    "error": error_message,
                    "timestamp": datetime.datetime.now().isoformat(),
                    **details
                }
                
                all_results.append(result_entry)
                
                # Log result
                status_symbol = "✓" if status == "PASS" else "✗"
                self.logger.info(f"{status_symbol} TC_{current_tc_id:03d}: {status}")
                
                self.test_case_counter += 1
                
        self.logger.info(f"\n{'='*60}")
        self.logger.info("ALL TESTS COMPLETED")
        self.logger.info(f"{'='*60}")
        return all_results
    
    def generate_excel_report(self, results: List[Dict]) -> str:
        """Generate Excel report with sequential test case IDs."""
        timestamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
        excel_file = self.reports_dir / f"Daily_Sanity_Report_{timestamp}.xlsx"
        
        # Prepare summary data
        summary_data = []
        detailed_data = []
        
        for result in results:
            tc_id = result["test_case_id"]
            env = result["environment"]
            test_name = result["test_name"]
            overall_status = result["overall_status"]
            error_msg = result.get("error", "")
            
            # Summary row with main test suite result
            summary_row = {
                "Test Case ID": f"TC_{tc_id:03d}",
                "Environment": env,
                "URL": result.get("url", ""),
                "Test Suite": test_name,
                "Test File": result["test_file"],
                "Overall Status": overall_status,
                "Error/Description": error_msg,
                "Timestamp": result.get("timestamp", ""),
                "Log File": result.get("log_file", ""),
                "Report File": result.get("report_file", "")
            }
            summary_data.append(summary_row)
            
            # Individual test case details if available
            if "test_results" in result and "test_cases" in result["test_results"]:
                sub_case_num = 1
                for tc in result["test_results"]["test_cases"]:
                    detailed_row = {
                        "Test Case ID": f"TC_{tc_id:03d}.{sub_case_num}",
                        "Main TC ID": f"TC_{tc_id:03d}",
                        "Environment": env,
                        "URL": result.get("url", ""),
                        "Test Suite": test_name,
                        "Test Case Name": tc["name"],
                        "Status": tc["status"],
                        "Start Time": tc["start_time"],
                        "End Time": tc["end_time"],
                        "Message": tc["message"],
                        "Log File": result.get("log_file", ""),
                        "Report File": result.get("report_file", "")
                    }
                    detailed_data.append(detailed_row)
                    sub_case_num += 1
        
        # Create Excel file with multiple sheets
        with pd.ExcelWriter(excel_file, engine='openpyxl') as writer:
            # Summary sheet
            summary_df = pd.DataFrame(summary_data)
            summary_df.to_excel(writer, sheet_name='Test Suite Summary', index=False)
            
            # Detailed sheet
            if detailed_data:
                detailed_df = pd.DataFrame(detailed_data)
                detailed_df.to_excel(writer, sheet_name='Individual Test Cases', index=False)
            
            # Statistics sheet
            stats_data = self.generate_statistics(results)
            stats_df = pd.DataFrame(stats_data)
            stats_df.to_excel(writer, sheet_name='Statistics', index=False)
            
            # Environment Summary
            env_summary = self.generate_environment_summary(results)
            env_df = pd.DataFrame(env_summary)
            env_df.to_excel(writer, sheet_name='Environment Summary', index=False)
        
        # Apply formatting to Excel file
        self.format_excel_report(excel_file)
        
        self.logger.info(f"Excel report generated: {excel_file}")
        return str(excel_file)
    
    def format_excel_report(self, excel_file: Path):
        """Apply formatting to the Excel report."""
        try:
            from openpyxl import load_workbook
            from openpyxl.styles import Font, PatternFill, Alignment
            
            wb = load_workbook(excel_file)
            
            # Format each sheet
            for sheet_name in wb.sheetnames:
                ws = wb[sheet_name]
                
                # Header formatting
                header_font = Font(bold=True, color="FFFFFF")
                header_fill = PatternFill(start_color="366092", end_color="366092", fill_type="solid")
                
                # Apply header formatting
                for cell in ws[1]:
                    cell.font = header_font
                    cell.fill = header_fill
                    cell.alignment = Alignment(horizontal="center", vertical="center")
                
                # Status column formatting (if exists)
                if sheet_name in ['Test Suite Summary', 'Individual Test Cases']:
                    status_col = None
                    for idx, cell in enumerate(ws[1], 1):
                        if 'Status' in str(cell.value):
                            status_col = idx
                            break
                    
                    if status_col:
                        for row in ws.iter_rows(min_row=2, min_col=status_col, max_col=status_col):
                            for cell in row:
                                if cell.value == "PASS":
                                    cell.fill = PatternFill(start_color="C6EFCE", end_color="C6EFCE", fill_type="solid")
                                elif cell.value in ["FAIL", "ERROR", "TIMEOUT", "FILE_NOT_FOUND"]:
                                    cell.fill = PatternFill(start_color="FFC7CE", end_color="FFC7CE", fill_type="solid")
                
                # Auto-adjust column widths
                for column in ws.columns:
                    max_length = 0
                    column_letter = column[0].column_letter
                    for cell in column:
                        try:
                            if len(str(cell.value)) > max_length:
                                max_length = len(str(cell.value))
                        except:
                            pass
                    adjusted_width = min(max_length + 2, 50)  # Max width 50
                    ws.column_dimensions[column_letter].width = adjusted_width
            
            wb.save(excel_file)
            
        except ImportError:
            self.logger.warning("openpyxl not available for Excel formatting")
        except Exception as e:
            self.logger.warning(f"Could not format Excel file: {str(e)}")
    
    def generate_statistics(self, results: List[Dict]) -> List[Dict]:
        """Generate comprehensive statistics."""
        stats = []
        
        # Overall statistics
        total_runs = len(results)
        passed_runs = sum(1 for r in results if r["overall_status"] == "PASS")
        failed_runs = total_runs - passed_runs
        
        stats.extend([
            {"Metric": "OVERALL STATISTICS", "Value": "", "Details": ""},
            {"Metric": "Total Test Suite Runs", "Value": total_runs, "Details": f"Across {len(ENVIRONMENTS)} environments"},
            {"Metric": "Passed Test Suites", "Value": passed_runs, "Details": f"{(passed_runs/total_runs*100):.2f}%" if total_runs > 0 else "0.00%"},
            {"Metric": "Failed Test Suites", "Value": failed_runs, "Details": f"{(failed_runs/total_runs*100):.2f}%" if total_runs > 0 else "0.00%"},
            {"Metric": "", "Value": "", "Details": ""}
        ])
        
        # Environment-wise statistics
        env_stats = {}
        for result in results:
            env = result["environment"]
            if env not in env_stats:
                env_stats[env] = {"total": 0, "passed": 0, "failed": 0, "errors": []}
            env_stats[env]["total"] += 1
            if result["overall_status"] == "PASS":
                env_stats[env]["passed"] += 1
            else:
                env_stats[env]["failed"] += 1
                if result.get("error"):
                    env_stats[env]["errors"].append(result["test_name"])
        
        stats.append({"Metric": "ENVIRONMENT STATISTICS", "Value": "", "Details": ""})
        
        for env, data in env_stats.items():
            pass_rate = (data["passed"]/data["total"]*100) if data["total"] > 0 else 0
            stats.extend([
                {"Metric": f"{env}", "Value": "", "Details": ""},
                {"Metric": f"  Total Tests", "Value": data["total"], "Details": ""},
                {"Metric": f"  Passed", "Value": data["passed"], "Details": f"{pass_rate:.2f}%"},
                {"Metric": f"  Failed", "Value": data["failed"], "Details": ", ".join(data["errors"][:3]) + ("..." if len(data["errors"]) > 3 else "")}
            ])
        
        return stats
    
    def generate_environment_summary(self, results: List[Dict]) -> List[Dict]:
        """Generate environment-wise summary."""
        env_summary = []
        
        for env in ENVIRONMENTS.keys():
            env_results = [r for r in results if r["environment"] == env]
            total = len(env_results)
            passed = sum(1 for r in env_results if r["overall_status"] == "PASS")
            failed = total - passed
            
            env_summary.append({
                "Environment": env,
                "URL": ENVIRONMENTS[env],
                "Total Tests": total,
                "Passed": passed,
                "Failed": failed,
                "Success Rate": f"{(passed/total*100):.2f}%" if total > 0 else "0.00%",
                "Status": "✓ HEALTHY" if failed == 0 else "⚠ ISSUES DETECTED"
            })
        
        return env_summary


def main():
    parser = argparse.ArgumentParser(description='Daily Sanity Test Automation for ChannelBay')
    parser.add_argument('--path', '-p', default='.', help='Base path for test files (default: current directory)')
    parser.add_argument('--env', '-e', choices=list(ENVIRONMENTS.keys()), 
                       help='Run tests for specific environment only')
    parser.add_argument('--test', '-t', help='Run specific test file only (relative path)')
    parser.add_argument('--dry-run', action='store_true', help='Show what would be executed without running tests')
    
    args = parser.parse_args()
    
    if args.dry_run:
        print("DRY RUN - Following tests would be executed:")
        print("=" * 60)
        tc_id = 1
        for env, url in ENVIRONMENTS.items():
            print(f"\nEnvironment: {env} ({url})")
            for test_file in TEST_FILES:
                print(f"  TC_{tc_id:03d}: {test_file}")
                tc_id += 1
        print(f"\nTotal test cases: {tc_id - 1}")
        return
    
    runner = SanityTestRunner(args.path)
    
    try:
        if args.env and args.test:
            # Run single test on single environment
            url = ENVIRONMENTS[args.env]
            status, details = runner.run_robot_test(args.test, args.env, url)
            print(f"Test Result: {status}")
            if status != "PASS":
                print(f"Details: {details}")
        else:
            # Run all tests
            results = runner.run_all_tests()
            excel_report = runner.generate_excel_report(results)
            
            # Print summary
            total = len(results)
            passed = sum(1 for r in results if r["overall_status"] == "PASS")
            failed = total - passed
            
            print(f"\n{'='*60}")
            print(f"DAILY SANITY TEST SUMMARY")
            print(f"{'='*60}")
            print(f"Execution Time: {datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
            print(f"Total Test Cases: {total}")
            print(f"Passed: {passed}")
            print(f"Failed: {failed}")
            print(f"Success Rate: {(passed/total*100):.2f}%")
            print(f"Excel Report: {excel_report}")
            
            # Environment breakdown
            print(f"\nEnvironment Breakdown:")
            for env in ENVIRONMENTS.keys():
                env_results = [r for r in results if r["environment"] == env]
                env_passed = sum(1 for r in env_results if r["overall_status"] == "PASS")
                env_total = len(env_results)
                print(f"  {env}: {env_passed}/{env_total} passed")
            
            print(f"{'='*60}")
            
    except KeyboardInterrupt:
        print("\nTest execution interrupted by user")
        sys.exit(1)
    except Exception as e:
        print(f"Error: {str(e)}")
        sys.exit(1)


if __name__ == "__main__":
    main()
