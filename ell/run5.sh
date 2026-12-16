#!/bin/bash
cd "$(dirname "$0")"
for i in 0 1 2 3; do
  echo "read(\"refl5.gp\"); chunk($i, 2500); quit;" | gp -q -s 2G > /dev/null 2> err5_$i.log &
done
wait
