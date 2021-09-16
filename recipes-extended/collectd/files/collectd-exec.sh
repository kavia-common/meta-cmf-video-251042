#!/bin/bash
#
# If not stated otherwise in this file or this component's LICENSE file the
# following copyright and licenses apply:
#
# Copyright 2020 RDK Management
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#


HOSTNAME="${COLLECTD_HOSTNAME:-rdk}"
INTERVAL=10
index=0
config_file="/tmp/process.config"
check_md5sum=""

#TODO: Process list will be read from the file in future for easy updates during run time.
declare -a Process_List=( "WPEFramework:/usr/bin/WPEFramework" "WPEWebProcess:/usr/bin/WPEWebProcess" "WPENetworkProcess:/usr/bin/WPENetworkProcess" "OCDM:WPEProcess -l libWPEFrameworkOCDM.so -c OCDMImplementation -C OCDM" "Cobalt:WPEProcess -l libWPEFrameworkCobalt.so -c CobaltImplementation -C Cobalt" "tr69hostif:/usr/bin/tr69hostif" )
declare -a Custom_Process_List


function clearAndUpdateCustomProcessList {
  index=0
  Custom_Process_List=()
  for process_info in "${Process_List[@]}"; do
    Custom_Process_List[$index]=$process_info
    index=`expr $index + 1`
  done
}


function collectStats {
  mainPID=$1
  process_name=$2
  stats=$((top -b -n2 -d0.2 -p $mainPID | tail -3 | awk '{memory=$6;cpu=$9,SHR=$7} END {print cpu; print memory; print SHR}') 2>/dev/null);
  USED_CPU=$(echo $stats | awk '{print $1}')
  USED_RES=$(echo $stats | awk '{print $2}')
  USED_SHR=$(echo $stats | awk '{print $3}')
  PS_RSS=$(grep "VmRSS" /proc/$mainPID/status   | tr -cd '[:digit:]')
  PS_VMSIZE=$(grep "VmSize" /proc/$mainPID/status | tr -cd '[:digit:]')

  echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_UsedRES\" interval=$INTERVAL N:$USED_RES"
  echo "PUTVAL \"$HOSTNAME/exec-$process_name/gauge-${process_name}_UsedCPU\" interval=$INTERVAL N:$USED_CPU"
  echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_UsedSHR\" interval=$INTERVAL N:$USED_SHR"
  echo "PUTVAL \"$HOSTNAME/processes-$process_name/ps_rss\" interval=$INTERVAL N:$PS_RSS"
  echo "PUTVAL \"$HOSTNAME/processes-$process_name/ps_vm\" interval=$INTERVAL N:$PS_VMSIZE"
  #TODO: Process PID has to be sent
  #echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_ps_rss\" interval=$INTERVAL N:$PS_RSS"
  #echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_ps_vm\" interval=$INTERVAL N:$PS_VMSIZE"
  #echo "PUTVAL \"$HOSTNAME/exec-$process_name/counter-${process_name}_ps_pid\" interval=$INTERVAL N:$mainPID"
}


while sleep "$INTERVAL"; do
    if [[ ! -f $config_file || ! -s $config_file ]]; then
        check_md5sum=""
        clearAndUpdateCustomProcessList
    elif [[ -f $config_file && -s $config_file ]]; then
        config_md5sum=`md5sum $config_file`
        if [[ $config_md5sum != $check_md5sum ]]; then
            check_md5sum=$config_md5sum
            clearAndUpdateCustomProcessList
            while IFS= read -r line; do
               if [[ ! -z $line && ! $line =~ ^#.* ]]; then
                   Custom_Process_List[$index]=$line
                   index=`expr $index + 1`
               fi
            done < $config_file
        fi
    fi
    for info in "${Custom_Process_List[@]}"; do
        process_name=$(echo $info    | cut -d ":" -f 1)
        process_command=$(echo $info | cut -d ":" -f 2)

        #Get PID of the process
        mainPID=$(ps aux | grep "${process_command}" | grep -v "grep" | awk {'print $2'} | head -n 1 | tr -d "\n")

        #Continue the loop if the process is not running while querying
        if [ -z "$mainPID" ]
        then
          continue
        fi
        collectStats $mainPID $process_name
     done
done
