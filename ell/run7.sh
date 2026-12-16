#!/bin/bash
cd "$(dirname "$0")"
for i in 0 1 2 3; do
  echo "read(\"refl7.gp\"); chunk($i, 4, 3, 2000); quit;" | gp -q -s 4G > /dev/null 2> err7_$i.log &
done
wait
