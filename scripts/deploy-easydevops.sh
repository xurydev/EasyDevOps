#!/bin/bash
# Gebruik: deploy-easydevops.sh <test|productie> <buildnummer>
set -e
OMGEVING=$1
VERSIE=$2
if [ "$OMGEVING" = "test" ]; then POORT=5051; else POORT=5050; fi
cd ~/EasyDevOps
# Eén keer bouwen bij test, daarna precies hetzelfde image naar productie
if [ "$OMGEVING" = "test" ]; then
  docker build -t easydevops:$VERSIE frontend
fi
docker rm -f easydevops-$OMGEVING 2>/dev/null || true
docker run -d --name easydevops-$OMGEVING --restart unless-stopped -p $POORT:8080 easydevops:$VERSIE
echo "EasyDevOps build $VERSIE draait nu in $OMGEVING op poort $POORT"
