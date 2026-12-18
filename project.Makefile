## Add your own custom Makefile targets here

DOCKERIMAGE=ontology-kit:latest
DOCKER=docker run --rm -v $(PWD):/workspace -w /workspace $(DOCKERIMAGE)
ONTOLOGY=${DEST}/owl/${SCHEMA_NAME}.owl.ttl
DIST=widoco-dist
DOCS=widoco-docs

# all: clean build verify serialize docs test

# clean:
#  @rm -rf $(DIST) $(DOCS); mkdir -p $(DIST)

widoco-docker:	
	docker build -t $(DOCKERIMAGE) tools/docker

# verify:
#  $(DOCKER) -lc "tools/scripts/reason_and_report.sh"

# serialize:
#  $(DOCKER) -lc "tools/scripts/build_serializations.sh"

widoco-docs:
	rm -rf $(DOCS)
	$(DOCKER) -lc "mkdir -p $(DOCS) && java -jar /opt/widoco.jar -ontFile $(ONTOLOGY) -outFolder $(DOCS) -rewriteAll -getOntologyMetadata -oops -webVowl"

# test: shacl sparql

# shacl:
#  $(DOCKER) tools/scripts/validate_shacl.sh

# sparql:
#  $(DOCKER) tools/scripts/run_sparql_tests.sh

###
### Full JSON output for downstream processing
###

gen-schema: 
	$(RUN) gen-linkml --useuris --metadata --format json --output google-sheet-schema.json --no-materialize-attributes $(SOURCE_SCHEMA_PATH)
	$(RUN) cdm-sheet-export $(SOURCE_SCHEMA_PATH) google-sheet-schema.json

###
### JSON schema generation
###

JSON_SCHEMA_DIR = $(DEST)/jsonschema
JSON_SCHEMA_PATH = $(JSON_SCHEMA_DIR)/$(SCHEMA_NAME).schema.json

.PHONY: gen-sdm-schema

$(DEST)/jsonschema:
	mkdir -p $@
	mkdir -p tmp

gen-sdm-schema:
	python3 prune-schema.py \
		"$(JSON_SCHEMA_PATH)" \
		"$(JSON_SCHEMA_DIR)/system_data_model.schema.json" \
		"SystemSdmSystemModelVersion" \
		"System Data Model"

gen-esd-schema:
	python3 prune-schema.py \
		"$(JSON_SCHEMA_PATH)" \
		"$(JSON_SCHEMA_DIR)/esd_compiled_model.schema.json" \
		"SystemESDDocument" \
		"ESD Compiled Model"

gen-hid-schema:
	python3 prune-schema.py \
		"$(JSON_SCHEMA_PATH)" \
		"$(JSON_SCHEMA_DIR)/hid_compiled_model.schema.json" \
		"SftHidProject" \
		"Human Interface Device Project"

###
### CI targets
###

ci-generate: clean install gen-project gen-schema gen-sdm-schema gen-esd-schema gen-hid-schema
ci-test: lint test

lint:
	$(RUN) linkml-lint -c .linkml-lint.yaml $(SOURCE_SCHEMA_PATH)
	$(RUN) cdm-lint $(SOURCE_SCHEMA_PATH)

wizard:
	$(RUN) cdm-wizard

# Doc generation with CDM hub helpers (overrides the template-provided gendoc)
# Note: cdm-gendoc does not forward GEN_DOC_ARGS; it hard-codes --subfolder-type-separation --preserve-names (the current LINKML_GENERATORS_DOC_ARGS).
# cdm-gendoc writes the schema index as bounded-contexts.md, so the hand-written index.md copied from files/ is kept.
gendoc: $(DOCDIR)
	cp -rf $(SRC)/docs/files/* $(DOCDIR) && \
	$(RUN) cdm-gendoc --template-directory $(DOCTEMPLATES) --api-dir $(SRC)/docs/api -d $(DOCDIR) $(SOURCE_SCHEMA_PATH) && \
	$(RUN) cdm-hub-export --api-dir $(SRC)/docs/api --registry $(SRC)/docs/links/registry.yaml -o $(DOCDIR)/hub.json $(SOURCE_SCHEMA_PATH) && \
	$(RUN) cdm-gen-reference --api-dir $(SRC)/docs/api --registry $(SRC)/docs/links/registry.yaml --findings MODEL-FINDINGS.md -o $(DOCDIR) $(SOURCE_SCHEMA_PATH) && \
	cp $(SRC)/docs/hub.schema.json $(DOCDIR)/hub.schema.json

# Refresh checked-in Platform API and Nexar schema snapshots (network)
refresh-api-snapshot:
	$(RUN) cdm-api-snapshot --out-dir src/docs/api

# Verify every registry URL against the live page (network); --update records last_verified
verify-links:
	$(RUN) cdm-verify-links --registry src/docs/links/registry.yaml
