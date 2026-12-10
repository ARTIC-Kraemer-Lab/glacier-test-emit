#!/usr/bin/env nextflow
nextflow.enable.dsl=2

params.message = params.message ?: 'hello'
params.outdir = params.outdir ?: './results'
params.sleep_seconds = params.sleep_seconds ?: 0
params.fail = params.fail ?: false

process EMIT {
    publishDir "${params.outdir}", mode: 'copy'

    input:
    val message
    val sleepSeconds
    val shouldFail

    output:
    path "output.txt"

    script:
    """
    set -euo pipefail
    sleep ${sleepSeconds}
    if [ "${shouldFail}" = "true" ]; then
        echo "intentional emit failure"
        exit 1
    fi
    echo "${message}" > output.txt
    """
}

workflow {
    EMIT(params.message, params.sleep_seconds as int, params.fail.toString())
}
