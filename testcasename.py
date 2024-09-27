import os
from robot.api import TestSuiteBuilder

# Define the path to the directory containing the .robot files
test_dir = '/home/seveen/PycharmProjects/qa-robot-automation/Tests/'

# Loop through all files in the directory
for file_name in os.listdir(test_dir):
    # Check if the file is a .robot file
    if file_name.endswith(".robot"):
        # Build the test suite from the file
        suite = TestSuiteBuilder().build(os.path.join(test_dir, file_name))

        # Print the full test case titles
        for test_case in suite.tests:
            print(f"{file_name}: {test_case.name}")
