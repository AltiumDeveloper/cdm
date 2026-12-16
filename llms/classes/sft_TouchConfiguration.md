# Touch Configuration (sft_TouchConfiguration)

- Name: `sft_TouchConfiguration`
- IRI: `sft:TouchConfiguration` (https://w3id.org/altium/cdm/software/TouchConfiguration)
- Bounded context: [software](../software.md)
- Kind: Artifact
- Is a: [core_Artifact](core_Artifact.md)
- Maturity: EXPERIMENTAL
- HTML page: [classes/sft_TouchConfiguration/](../../classes/sft_TouchConfiguration/)

The capacitive touch setup of a device: its touch interfaces (such as buttons, sliders and wheels) with the pins they use, and the groups they are sensed in. Tuning results and monitoring logs are recorded against it.

## GRID

`grid:workspace:{workspace-id}:software:touch-configuration/{id}`

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| presetNumber | integer | 0..1 | The number of the preset the configuration uses. |  |  |
| locked | boolean | 0..1 | Whether the configuration is locked against changes. |  |  |
| touchInterfaces | [sft_TouchInterface](sft_TouchInterface.md) | * | The touch interfaces of the configuration. |  |  |
| groupConfigurations | [sft_TouchGroupConfiguration](sft_TouchGroupConfiguration.md) | * | The groups the touch interfaces are sensed in. |  |  |
| tuningResults | [sft_TouchTuningResult](sft_TouchTuningResult.md) | * | The tuning results recorded for the configuration. | core_hasPart |  |
| monitoringLogs | [sft_TouchMonitoringLog](sft_TouchMonitoringLog.md) | * | The monitoring logs recorded for the configuration. | core_hasPart |  |
| id | GRID | 1 | Globally unique identifier across the whole platform. |  | [core_Entity](core_Entity.md) |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_HidProject](sft_HidProject.md) | touchConfigurations | * | core_hasPart |
