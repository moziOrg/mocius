#!/bin/bash
set -e

MOCIUS_CONFIG=${MOCIUS_HOME}/config/config.toml
MOCIUS_GENESIS=${MOCIUS_HOME}/config/genesis.json

# Init genesis state if geth not exist
DATA_DIR=$(cat ${MOCIUS_CONFIG} | grep -A1 '\[Node\]' | grep -oP '\"\K.*?(?=\")')

GETH_DIR=${DATA_DIR}/geth
if [ ! -d "$GETH_DIR" ]; then
  geth --datadir ${DATA_DIR} init ${MOCIUS_GENESIS}
fi

exec "geth" "--config" ${MOCIUS_CONFIG} "$@"
