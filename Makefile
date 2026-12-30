PYTHON ?= python3
MDTEXPDF ?= mdtexpdf
PAPER_PDF := antipodal-hatano-nelson-parity-all-real-window.pdf

.PHONY: all check c99 figures pdf lean sums verify-sums clean

all: check c99 figures pdf

check: results/verify.txt

results/verify.txt: code/verify.py
	@mkdir -p results
	$(PYTHON) -B $< > $@
	@tail -n 1 $@

c99: results/c99_cert.txt

results/c99_cert.txt: code/certify_antipodal_hn.c code/run_c99_cert.sh
	@mkdir -p results
	bash code/run_c99_cert.sh

figures:
	$(PYTHON) -B code/generate_figures.py

pdf: $(PAPER_PDF) intro/intro.pdf

$(PAPER_PDF): paper.md $(wildcard figures/*.png)
	$(MDTEXPDF) convert --read-metadata $< $@

intro/intro.pdf: intro/intro.md $(wildcard figures/*.png)
	cd intro && $(MDTEXPDF) convert --read-metadata intro.md intro.pdf

lean:
	cd lean && lake exe cache get && lake build && lake env lean AntipodalHatanoNelson/AxiomAudit.lean && for m in Defs ChebyshevSecular ReciprocalConvex RealBlockade LobeAndEndpoint WitnessM3; do lake env leanchecker AntipodalHatanoNelson.$$m || exit 1; done && lean-challenge-check Challenge.lean

sums:
	find README.md paper.md $(PAPER_PDF) intro code figures lean/AntipodalHatanoNelson lean/AntipodalHatanoNelson.lean lean/Challenge.lean lean/lakefile.lean lean/lean-toolchain lean/lake-manifest.json lean/README.md results PROVENANCE.md CITATION.cff LICENSE LICENSE-paper.md Makefile -maxdepth 2 -type f ! -name SHA256SUMS ! -name '*.pyc' | LC_ALL=C sort | xargs sha256sum > results/SHA256SUMS

verify-sums:
	sha256sum -c --quiet results/SHA256SUMS

clean:
	rm -f $(PAPER_PDF) intro/intro.pdf
