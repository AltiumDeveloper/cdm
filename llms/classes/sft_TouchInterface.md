# Touch Interface (sft_TouchInterface)

- Name: `sft_TouchInterface`
- IRI: `sft:TouchInterface` (https://w3id.org/altium/cdm/software/TouchInterface)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchInterface/](../../classes/sft_TouchInterface/)

A touch input of a touch configuration, such as a button, slider or wheel, sensed through one or more pins of the device.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| id | string | 1 | Local unique identifier within a given context. |  |  |
| type | string | 0..1 | The kind of touch interface, for example button, slider or wheel. |  |  |
| pins | [sft_TouchInterfacePin](sft_TouchInterfacePin.md) | * | The device pins the touch interface is sensed through. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchConfiguration](sft_TouchConfiguration.md) | touchInterfaces | * |  |
| [sft_TouchGroupConfiguration](sft_TouchGroupConfiguration.md) | touchInterfaces | * |  |
| [sft_TouchTuningParameters](sft_TouchTuningParameters.md) | touchInterface | 0..1 |  |
