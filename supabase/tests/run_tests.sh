#!/bin/bash
set -e
cd "$(dirname "$0")/.."
./tests/load.sh printflow_test >/dev/null
su postgres -c "psql -d printflow_test -f tests/workflow_test.sql" 2>&1
su postgres -c "psql -d printflow_test -f tests/ui_paths_test.sql" 2>&1
