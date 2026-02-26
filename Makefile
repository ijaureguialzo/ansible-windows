#!make

help: _header
	${info }
	@echo Opciones:
	@echo -----------------------
	@echo apply
	@echo -----------------------

_header:
	@echo ------------------
	@echo Ansible en Windows
	@echo ------------------

apply-command:
	@ANSIBLE_HOST_KEY_CHECKING=False ANSIBLE_FORCE_COLOR=True gtime -f "Tiempo total: %E" ansible-playbook -i inventory/hosts.ini playbook.yml

apply: apply-command
