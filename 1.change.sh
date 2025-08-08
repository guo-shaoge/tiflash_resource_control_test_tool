#!/bin/bash
sh ./1.sh &

sleep 900 && mysql -h 10.2.12.57 -P 32682 -Dtest -u root -e 'alter resource group rgs3 RU_PER_SEC=100000;' && \
	sleep 900 && mysql -h 10.2.12.57 -P 32682 -Dtest -u root -e 'alter resource group rgs3 RU_PER_SEC=1000000;' && \
	sleep 900 && mysql -h 10.2.12.57 -P 32682 -Dtest -u root -e 'alter resource group rgs3 RU_PER_SEC=5000;' && \
    sleep 900 && pkill -f 'sh ./1.sh'
