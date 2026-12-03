# RevoDB Demo

RevoDB Demo is a private distribution for authorized evaluation and reproducible benchmarking.

## Access and terms

Read the [draft evaluation agreement](EVALUATION-LICENSE.md). Access to this repository does not activate an evaluation. Before first use, obtain the licensor's written approval and agree on the start and end dates. The draft proposes a 30-day term. This release has no runtime expiry mechanism.

## Install for BPMN-complexBenchmark

Use Linux x86-64 or WSL2 x86-64. The benchmark runner provisions its Docker prerequisites. You need read access to both private repositories.

From the root of your BPMN-complexBenchmark checkout, run the following in a Linux shell.

~~~sh
gh release download v0.1.0-demo.1 --repo RevoAutomation/RevoDB-Demo \
  --pattern revodb-demo-linux-amd64.tar.gz --pattern SHA256SUMS
sha256sum -c SHA256SUMS
mkdir -p .rapidoris
tar -xzf revodb-demo-linux-amd64.tar.gz -C .rapidoris
~~~

Use a clean checkout or an empty .rapidoris directory for installation. The existing runner expects this directory and the original internal filenames. The downloaded archive includes the evaluation agreement and the original third-party notices.

This first demo prerelease repackages the original Linux x86-64 v0.1.0 benchmark binaries. It supports the existing packaged Simple-A, Simple-B, Warehouse and Broker runs. Its Docker setup uses PostgreSQL 17. See the [benchmark setup](https://github.com/RevoAutomation/BPMN-complexBenchmark#setup-and-first-run) and the [demo downloads](https://github.com/RevoAutomation/RevoDB-Demo/releases).
