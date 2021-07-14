#!/bin/bash

HOSTNAME="${COLLECTD_HOSTNAME:-x1}"
INTERVAL=10

#TODO: Process list will be read from the file in future for easy updates during run time.
declare -a Process_List=(
"/usr/bin/WPEFramework" "/usr/bin/WPEWebProcess" "/usr/bin/WPENetworkProcess" "WPEProcess -l libWPEFrameworkOCDM.so -c OCDMImplementation -C OCDM"
"WPEProcess -l libWPEFrameworkCobalt.so -c CobaltImplementation -C Cobalt" )



function collectStats {
  mainPID=$1
  process_name=$2
  stats=$((top -b -n2 -d0.2 -p $mainPID | tail -3 | awk '{memory=$6;cpu=$9,SHR=$7} END {print cpu; print memory; print SHR}') 2>/dev/null);
  USED_CPU=$(echo $stats | awk '{print $1}')
  USED_RES=$(echo $stats | awk '{print $2}')
  USED_SHR=$(echo $stats | awk '{print $3}')

  echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_UsedRES\" interval=$INTERVAL N:$USED_RES"
  echo "PUTVAL \"$HOSTNAME/exec-$process_name/gauge-${process_name}_UsedCPU\" interval=$INTERVAL N:$USED_CPU"
  echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_UsedSHR\" interval=$INTERVAL N:$USED_SHR"
}


# Get length of an array
arraylength=${#Process_List[@]}


while sleep "$INTERVAL"; do
 for (( i=0; i<${arraylength}; i++ ));
 do
  if [ "${Process_List[$i]}" = "/usr/bin/WPEFramework" ]; then
    process_name="WPEFramework"
  elif [ "${Process_List[$i]}" = "/usr/bin/WPENetworkProcess" ]; then
    process_name="WPENetworkProcess"
  elif [ "${Process_List[$i]}" = "WPEProcess -l libWPEFrameworkOCDM.so -c OCDMImplementation -C OCDM" ]; then
    process_name="OCDM"
  elif [ "${Process_List[$i]}" = "WPEProcess -l libWPEFrameworkCobalt.so -c CobaltImplementation -C Cobalt" ]; then
    process_name="Cobalt"
  elif [ "${Process_List[$i]}" = "/usr/bin/WPEWebProcess" ]; then
    process_name="WPEWebProcess"
  fi
 
  #Get PID of the process
  mainPID=$(ps aux | grep "${Process_List[$i]}" | grep -v "grep" | awk {'print $2'} | head -n 1 | tr -d "\n")

  #Continue the loop if the process is not running while querying
  if [ -z "$mainPID" ]
  then
    continue
  fi

  collectStats $mainPID $process_name
 done
done
