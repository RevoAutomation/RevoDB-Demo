# RevoDB 0.1 Demo

**The revolutionary BPMN workflow engine with integrated database. Magnitudes faster then other BPMN workflow engine** 

The Zero-Copy data architecture, what implements workflow orchestration and database in a single engine, with a world leading resource execution planner, sets a new standard. 
No Java, no Object Serialization, only a single transaction manager leads to execution speed unknown until now in the world of BPMN workflow engines. 
Fully ACID-compliant relational database integrated. PostgreSQL compatible protocol. 

- **dramatic reduction of CPU Cycles executed per process instance.**
- **dramatic reduction of RAM consumption per process instance.**
- **dramatic reduction of IOPs per process instance.**

## Benchmark highlights

![Benchmark results](throughput.svg) see details for [this benchmark](https://github.com/RevoAutomation/BPMN-complexBenchmark).

- **simple processes · 8× to 11x the throughput of simple Task.**
- **warehouse benchmark(IOP limited) · 10× to 15x the throughput.**
- **Broker benchmark · 10× to 30x the throughput.**
- **PDF EInvoice benchmark(complex) · 36x the throughput.**


## Why RevoDB is fast

- **Zero-copy handoff for native tasks.** Business records stay in the database, saving the transfer and serialization step between services.
- **One transaction manager.** Synchronous workflow steps can commit or roll back business changes, process state and execution history together.
- **Workflow and query planning in one engine.** The BPMN compiler prepares a native workflow plan at deployment. The database query planner optimizes the data operations that plan invokes.
- **No Java, no Objects, no Object Serialization.

## Simpler operations

- **One backup and restore.** Business data, process definitions, instance state and history can share a recovery point when stored in the same RevoDB database.
- **Familiar tools.** Support for the PostgreSQL wire protocol gives operators access to compatible clients and tools such as `psql`.

## In development

- **Full BPMN 2.0 compatibility** is planned.
- **AI-assisted runtime optimization.** The plan advisor pilot links expensive database operations to BPMN tasks and helps evaluate proposed improvements with before-and-after plans. Automatic runtime tuning is planned.

RevoDB Demo is available for non-production evaluation and reproducible benchmarking.

## Access and terms

Download the release assets without signing in to GitHub. Read the [evaluation agreement](EVALUATION-LICENSE.md) and explicitly accept it in the installer before installing. The evaluation lasts for 30 days from first acceptance of the agreement for this release. The installer stores the acceptance time, release, agreement version and archive checksum locally under `${XDG_STATE_HOME:-$HOME/.local/state}/revodb-demo/`. The installer sends no data to RevoDB. The 30-day limit is contractual and this build has no runtime expiry mechanism.

## Install for BPMN-complexBenchmark

Use Linux x86-64 or WSL2 x86-64. The benchmark runner provisions its Docker prerequisites. To run it, you need a separate BPMN-complexBenchmark checkout.

From the root of your BPMN-complexBenchmark checkout, run the following in a Linux shell.

~~~sh
release=https://github.com/RevoAutomation/RevoDB-Demo/releases/download/v0.1.0-demo.2
for asset in install-revodb-demo.sh revodb-demo-linux-amd64.tar.gz SHA256SUMS; do
  curl -fLO "$release/$asset" || exit 1
done
sha256sum -c SHA256SUMS || exit 1
bash ./install-revodb-demo.sh
~~~

For unattended installation, review the agreement with `bash ./install-revodb-demo.sh --show-license`. If you accept version 0.2, run `bash ./install-revodb-demo.sh --accept-license=0.2`.

Install from a clean checkout or with an empty `.rapidoris` directory. The existing runner expects this directory and the original internal filenames. You can install elsewhere by passing `--target=DIR`. The archive contains the evaluation agreement and the original third-party notices.

This demo repackages the original Linux x86-64 v0.1.0 benchmark binaries. It supports the existing packaged Simple-A, Simple-B, Warehouse and Broker runs. Its Docker setup uses PostgreSQL 17. See the [benchmark setup](https://github.com/RevoAutomation/BPMN-complexBenchmark#setup-and-first-run) and the [demo downloads](https://github.com/RevoAutomation/RevoDB-Demo/releases).

## Install RevoDB 0.1 for BPMN-PDF-INVOICE

The separate Linux x86-64 invoice demo uses the RevoDB runtime from the local timed benchmark stack. Install it on Linux or WSL2 and build the runtime image after accepting the evaluation agreement. Follow the [invoice benchmark setup](https://github.com/RevoAutomation/BPMN-complexBenchmark/tree/main/benchmarks/portable/pdf-invoice) for the model, fixtures and reference workload driver.

~~~sh
release=https://github.com/RevoAutomation/RevoDB-Demo/releases/download/v0.1.0-demo.3
for asset in install-revodb19-demo.sh revodb19-demo-linux-amd64.tar.gz SHA256SUMS; do
  curl -fLO "$release/$asset" || exit 1
done
sha256sum -c SHA256SUMS || exit 1
bash ./install-revodb19-demo.sh && docker build -t revodb:invoice-demo .revodb19
~~~

For automation, review the terms with `bash ./install-revodb19-demo.sh --show-license`. Use `--accept-license=0.2` if you accept them. Use a separate download directory for the two demo releases so each retains its own checksum file.
