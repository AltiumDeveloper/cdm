# Touch Configuration (sft_TouchConfiguration)

- Name: `sft_TouchConfiguration`
- IRI: `sft:TouchConfiguration` (https://w3id.org/altium/cdm/software/TouchConfiguration)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchConfiguration/](../../classes/sft_TouchConfiguration/)

The capacitive touch setup of a device in a human interface device project: its touch interfaces (such as buttons, sliders and wheels) with the pins they use, the groups they are sensed in, and the tuning results and monitoring logs recorded for it.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| id | string | 1 | Local unique identifier within a given context. |  |  |
| presetNumber | integer | 0..1 | The number of the preset the configuration uses. |  |  |
| locked | boolean | 0..1 | Whether the configuration is locked against changes. |  |  |
| touchInterfaces | [sft_TouchInterface](sft_TouchInterface.md) | * | The touch interfaces of the configuration. |  |  |
| groupConfigurations | [sft_TouchGroupConfiguration](sft_TouchGroupConfiguration.md) | * | The groups the touch interfaces are sensed in. |  |  |
| tuningResults | [sft_TouchTuningResult](sft_TouchTuningResult.md) | * | The tuning results recorded for the configuration. |  |  |
| monitoringLogs | [sft_TouchMonitoringLog](sft_TouchMonitoringLog.md) | * | The monitoring logs recorded for the configuration. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_HidProject](sft_HidProject.md) | touchConfigurations | * |  |
