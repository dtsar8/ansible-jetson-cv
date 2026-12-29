export ANSIBLE_ROLES_PATH := $(CURDIR)/roles
export ANSIBLE_ALLOW_BROKEN_CONDITIONALS := 1

.PHONY: setup lint syntax molecule ci

setup:
	pip3 install -r requirements.txt

lint:
	yamllint roles inventories group_vars molecule site.yml
	ansible-lint site.yml roles molecule/default/converge.yml molecule/default/verify.yml

syntax:
	ansible-playbook --syntax-check -i inventories/dev/hosts.ini site.yml

molecule:
	molecule test

ci: lint syntax molecule
