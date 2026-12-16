"""The wizard's prefixes, parent classes and GRID defaults match the schema, and its output passes its own checks."""

from pathlib import Path

import pytest
import yaml
from linkml_runtime.utils.schemaview import SchemaView

from cdm_tools.reference import grid_templates
from cdm_tools.wizard import (
    ENTITY_TYPES,
    SUBSET_CLASS_PREFIX,
    SUBSET_GRID_PREFIX,
    SUBSET_URI_PREFIX,
    generate_entity_yaml,
    validate_yaml,
)

REPO = Path(__file__).resolve().parents[2]
SCHEMA = REPO / "src/common_data_model/schema/common_data_model.yaml"


@pytest.fixture(scope="module")
def view() -> SchemaView:
    return SchemaView(str(SCHEMA))


def _subset_classes(view: SchemaView, subset: str):
    return [(str(name), cls) for name, cls in view.all_classes().items() if subset in (cls.in_subset or [])]


def test_tables_cover_every_bounded_context(view):
    # A new bounded context must be added to the tables; the wizard doesn't guess its prefixes
    assert set(view.all_subsets()) - {"core"} == set(SUBSET_URI_PREFIX) == set(SUBSET_GRID_PREFIX)


@pytest.mark.parametrize("subset", sorted(SUBSET_URI_PREFIX))
def test_prefixes_match_the_schema(view, subset):
    classes = _subset_classes(view, subset)
    assert classes, f"no classes in subset {subset}"
    assert {name.split("_")[0] for name, _ in classes} == {SUBSET_CLASS_PREFIX[subset]}
    assert {str(cls.class_uri).split(":")[0] for _, cls in classes if cls.class_uri} == {SUBSET_URI_PREFIX[subset]}


@pytest.mark.parametrize("subset", sorted(SUBSET_GRID_PREFIX))
def test_grid_default_is_one_the_subset_uses(view, subset):
    used = {template.rsplit(":", 1)[0] for _, s, _, template in grid_templates(view) if s == subset}
    if not used:
        pytest.skip(f"no class in {subset} declares a GRID template yet")
    assert SUBSET_GRID_PREFIX[subset] in used


def test_entity_types_are_core_classes(view):
    assert all(view.get_class(name) for name in ENTITY_TYPES)


def test_generated_class_follows_the_file_conventions():
    generated = generate_entity_yaml(
        subset="requirements",
        entity_type="core_Activity",
        pascal_class="TestPlan",
        title="Test Plan",
        description="A plan for verifying requirements.",
        slots=[{"name": "owner", "range": "string", "required": False, "multivalued": False,
                "description": "The person responsible for the plan."}],
    )
    body = yaml.safe_load(generated)["req_TestPlan"]
    assert body["is_a"] == "core_Activity"
    assert body["class_uri"] == "req:TestPlan"
    assert body["annotations"]["grid"] == "grid:workspace:{workspace-id}:requirements:test-plan/{id}"
    slot = body["attributes"]["req_TestPlan_owner"]
    assert slot["slot_uri"] == "req:TestPlan_owner"
    assert slot["description"] == "The person responsible for the plan."
    assert validate_yaml(generated) == (True, "")


def test_grid_template_override():
    generated = generate_entity_yaml("system", "core_Artifact", "Thing", "Thing", "A thing.", [],
                                     grid_template="grid:global::system-design:thing/{id}")
    body = yaml.safe_load(generated)["system_Thing"]
    assert body["class_uri"] == "sys:Thing"
    assert body["annotations"]["grid"] == "grid:global::system-design:thing/{id}"
