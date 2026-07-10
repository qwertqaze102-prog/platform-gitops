.PHONY: validate
validate:
	kustomize build environments/dev >/dev/null
	kustomize build environments/stage >/dev/null
	kustomize build environments/prod >/dev/null
	@echo kustomize build OK
