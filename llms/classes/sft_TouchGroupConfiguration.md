# Touch Group Configuration (sft_TouchGroupConfiguration)

- Name: `sft_TouchGroupConfiguration`
- IRI: `sft:TouchGroupConfiguration` (https://w3id.org/altium/cdm/software/TouchGroupConfiguration)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchGroupConfiguration/](../../classes/sft_TouchGroupConfiguration/)

A group of touch interfaces of a touch configuration that share one sensing method (self or mutual capacitance) and its settings.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| id | string | 1 | Local unique identifier within a given context. |  |  |
| touchInterfaces | [sft_TouchInterface](sft_TouchInterface.md) | * | The touch interfaces in the group, referenced by their IDs. |  |  |
| sensingMethod | [sft_TouchSensingMethod](../enums/sft_TouchSensingMethod.md) | 0..1 | Whether the group uses self-capacitance or mutual-capacitance sensing. |  |  |
| enable1 | boolean | 0..1 | The first enable flag of the group. |  |  |
| enable2 | boolean | 0..1 | The second enable flag of the group. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchConfiguration](sft_TouchConfiguration.md) | groupConfigurations | * |  |
| [sft_TouchTuningParameters](sft_TouchTuningParameters.md) | group | 0..1 |  |
