#!/bin/bash

#***To run single suite***
#TestToRun="Tests/LoginTestSuite.robot"

#***To run Full suite***
TestToRun="Tests"

#***To run suite based on tags***
#TestToRun="-i Add-Event Tests"

#***To run suite headless***
#TestToRun="-i Add-Event -v HEADLESS:True Tests"

TIMESTAMP=$(date +"%Y_%m_%d_%H_%M_%S")
#TIMESTAMP=1
OUTPUT_DIR="Test_Reports"
EXECDIR=$(dirname "$0")

# Check if an argument is provided for the environment
if [ "$1" = "uat" ] || [ "$1" = "production" ]; then
    ENVIRONMENT="$1"
    echo "Taking environment as $1"
else
    echo "Taking environment as uat, to run on production stops the execution and run 'sh ./RunTests.sh production' "
    ENVIRONMENT="uat"
fi

#Uncomment below command to remove Test_Reports folder before test execution
rm -rf Test_Reports

echo "Running Test Suites..."
python3 -m robot --nostatusrc  --variable env:$ENVIRONMENT  -v USE_PYGTK:True -d ${OUTPUT_DIR}/1strun ${TestToRun}

# Rerun only failed test cases
if [ -e ${OUTPUT_DIR}/1strun/output.xml ]; then
    # Run the rerun only if there are failed tests
    if ! grep -q 'fail="0" skip="0">All Tests' ${OUTPUT_DIR}/1strun/output.xml; then
        echo "Rerunning failed test cases..."
        python3 -m robot --rerunfailed ${OUTPUT_DIR}/1strun/output.xml --variable env:$ENVIRONMENT -v USE_PYGTK:True -d ${OUTPUT_DIR}/2ndrun ${TestToRun}
        # Combine all output files into one
        echo "Merging all test suite reports..."
        python3 -m robot.rebot  --merge  --outputdir ${OUTPUT_DIR}/Final_Report --output output.xml  ${OUTPUT_DIR}/1strun/output.xml ${OUTPUT_DIR}/2ndrun/output.xml
        echo "Reports are located in ${OUTPUT_DIR}/Final_Report folder "
    else
        echo "No failed tests to rerun."
        mkdir -p  "${EXECDIR}/${OUTPUT_DIR}"/Final_Report
        cp  "${EXECDIR}/${OUTPUT_DIR}/1strun/"*.html   "${EXECDIR}/${OUTPUT_DIR}"/Final_Report
        cp  "${EXECDIR}/${OUTPUT_DIR}/1strun/"*.xml   "${EXECDIR}/${OUTPUT_DIR}"/Final_Report
        echo "Reports are located in "${OUTPUT_DIR}/Final_Report" folder "
    fi
else
    echo "No initial test run output found."
fi


echo "Tests completed."
