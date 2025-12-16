#!/bin/sh

cd $(dirname $0)
cd ../
ProjectPath=$(pwd)
ProjectName=$(echo $ProjectPath | tr "/" "\n" | tail -n 1)
echo "ProjectPath: $ProjectPath"
echo "ProjectName: $ProjectName"

cd $ProjectPath

export PYTHONPATH="$PYTHONPATH:$ProjectPath/lib"
LOG=$ProjectPath/log/startup.log

echo "Starting Iottalk services..."

./bin/csm python3 &

echo "Sleep 20 seconds for waiting CSM bootup."
sleep 20

./bin/ecsim python3 &
./bin/ccm python3 &
./bin/esm python3 &
python3 ./da/web.py &

echo "Sleep 10 seconds for waiting ESM bootup."
sleep 10
python3 ./csm_state_restore.py

echo "All services started in background. Keeping container alive."
sleep infinity
