.PHONY: help serve provision deploy check

help:
	@echo "make serve       see the page at http://localhost:8765/"
	@echo "make provision   DNS record at the edge box, then deploy"
	@echo "make deploy      copy the committed page to the edge box"
	@echo "make check       syntax-check the playbooks"

serve:
	python3 -m http.server --directory public --bind 127.0.0.1 8765

# Run these two through with-do-church. A dry run: make deploy ARGS="--check --diff"
provision:
	cd deploy/ansible && ansible-playbook provision.yml $(ARGS)

deploy:
	cd deploy/ansible && ansible-playbook deploy.yml $(ARGS)

check:
	cd deploy/ansible && for p in provision.yml deploy.yml; do ansible-playbook --syntax-check $$p || exit 1; done
