#!/bin/bash

get_test_status() 
{
   ltp_result_file=$(ls $LTP_RESULT_PATH)
   total_tests=$(awk   '/Total Tests/ {print $0}'         $LTP_RESULT_PATH/$ltp_result_file | sed 's/ //g' | cut -d ":" -f 2)
   tests_failed=$(awk  '/Total Failures/ {print $0}'      $LTP_RESULT_PATH/$ltp_result_file | sed 's/ //g' | cut -d ":" -f 2)
   tests_skipped=$(awk '/Total Skipped Tests/ {print $0}' $LTP_RESULT_PATH/$ltp_result_file | sed 's/ //g' | cut -d ":" -f 2)
   tests_passed=`expr $total_tests - $tests_failed - $tests_skipped`
   if [ $tests_failed -eq 0 ]; then
       echo -e  "Total_tests:$total_tests\nPassed:$tests_passed\nFailed:$tests_failed\nSkipped:$tests_skipped\nStatus:PASSED\n"
   else
       echo -e  "Total_tests:$total_tests\nPassed:$tests_passed\nFailed:$tests_failed\nSkipped:$tests_skipped\nStatus:FAILED\n"
       Failed_Case=$(awk   '/FAIL/ {print $0}'         $LTP_RESULT_PATH/$ltp_result_file | sed 's/2/ /g' | sed 's/FAIL/ /g' | xargs | sed 's/ /,/g')
       echo "Failed_Tests : [$Failed_Case]"
   fi
   $LTP_RESULT_PATH/$ltp_result_file 2>/dev/null
   $LTP_RESULT_PATH/$ltp_result_file >> $LTP_LOG_FILE 2>/dev/null
}

arg_count=$#

LTP_BIN_PATH=""
LTP_TEST_STATUS=""

if [ $arg_count -eq 0 ];
then
   echo "[ERRORR]: $0 needs some arguments"
   exit 0
fi

LTP_BIN_PATH="/opt/ltp"

LTP_RESULT_PATH=$LTP_BIN_PATH/results
LTP_LOG_PATH=$LTP_BIN_PATH/logs
LTP_LOG_FILE=$LTP_LOG_PATH/ltp_execution.txt

chmod 777 -R ${LTP_BIN_PATH}/*

if [ ! -d $LTP_LOG_PATH ]; then
    mkdir $LTP_LOG_PATH
    if [ $? -ne 0 ]; then
        echo "[ERROR]: Unable to create log path $LTP_LOG_PATH"
        exit 0
    fi
fi

[ -f $LTP_LOG_FILE ] && rm -rf $LTP_LOG_FILE
rm -rf $LTP_BIN_PATH/results/* 2>/dev/nll

if [ "$2" = "" ];
then
	REPEAT_TEST=1
else
	REPEAT_TEST=$2
fi

count=0

while [ $REPEAT_TEST -gt 0 ];

do
    if [ -f $LTP_BIN_PATH/runltp ];
    then
	count=$(( $count+1))
	echo "Iteration_$count"
	echo "Executing_TestSuite_$1"
        echo "***********************************"
        $LTP_BIN_PATH/runltp -f $1 >> $LTP_LOG_FILE
        LTP_TEST_STATUS=`get_test_status`	
        echo "$LTP_TEST_STATUS"
        rm -rf $LTP_BIN_PATH/results/* 2>/dev/null
	echo -e "\n"
	REPEAT_TEST=$(( $REPEAT_TEST-1))
    else
        echo "[ERROR]: LTP binary not found"
    fi
done

