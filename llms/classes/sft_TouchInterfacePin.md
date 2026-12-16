# Touch Interface Pin (sft_TouchInterfacePin)

- Name: `sft_TouchInterfacePin`
- IRI: `sft:TouchInterfacePin` (https://w3id.org/altium/cdm/software/TouchInterfacePin)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchInterfacePin/](../../classes/sft_TouchInterfacePin/)

A device pin that a touch interface is sensed through, with the resistance on its sensor line.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| pinNumber | string | 1 | The number of the device pin. |  |  |
| resistance | float | 0..1 | The resistance on the sensor line connected to the pin. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchInterface](sft_TouchInterface.md) | pins | * |  |
