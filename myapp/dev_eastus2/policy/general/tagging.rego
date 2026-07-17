package general.tagging

deny[msg] {
	resource := input.resource_changes[_]
	not resource.change.after.tags.environment
	msg := sprintf("resource %q is missing the required 'environment' tag", [resource.address])
}
