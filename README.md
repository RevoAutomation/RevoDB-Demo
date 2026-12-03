# RevoDB Demo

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
