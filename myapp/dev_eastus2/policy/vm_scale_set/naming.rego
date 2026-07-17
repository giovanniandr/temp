package main

# Pull the naming-convention module's computed catalog from the plan output.
catalog := object.get(input.output_changes.naming_convention_catalog, "after", {})

deny contains msg if {
    resource := input.resource_changes[_]
    actual_name := object.get(resource.change.after, "name", "")
    actual_name != ""

    resource_key := trim_prefix(resource.type, "azurerm_")
    expected_name := object.get(object.get(catalog, resource_key, {}), "name", "")
    expected_name != ""

    actual_name != expected_name

    msg := sprintf(
        "The resource '%s' has name '%s' but the naming convention module expects '%s'.",
        [resource.type, actual_name, expected_name],
    )
}
