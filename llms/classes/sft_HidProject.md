# Human Interface Device Project (sft_HidProject)

- Name: `sft_HidProject`
- IRI: `sft:HidProject` (https://w3id.org/altium/cdm/software/HidProject)
- Bounded context: [software](../software.md)
- Kind: Activity
- Is a: [core_Activity](core_Activity.md)
- Mixins: [plt_SolutionItem](plt_SolutionItem.md)
- Maturity: EXPERIMENTAL
- HTML page: [classes/sft_HidProject/](../../classes/sft_HidProject/)

A human interface device (HID) project of a Renesas 365 solution: the setup of the capacitive touch inputs, such as buttons, sliders and wheels, of a device. It holds the touch configurations that set up and tune the capacitive touch sensing.

## GRID

`grid:workspace:{workspace-id}:software:hid-project/{id}`

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| touchConfigurations | [sft_TouchConfiguration](sft_TouchConfiguration.md) | * | The touch configurations of the project. | core_hasPart |  |
| partOfSolution | [plt_Solution](plt_Solution.md) | * |  | core_partOf | [plt_SolutionItem](plt_SolutionItem.md) |
| id | GRID | 1 | Globally unique identifier across the whole platform. |  | [core_Entity](core_Entity.md) |
