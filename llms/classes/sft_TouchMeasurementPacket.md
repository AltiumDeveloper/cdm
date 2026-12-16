# Touch Measurement Packet (sft_TouchMeasurementPacket)

- Name: `sft_TouchMeasurementPacket`
- IRI: `sft:TouchMeasurementPacket` (https://w3id.org/altium/cdm/software/TouchMeasurementPacket)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchMeasurementPacket/](../../classes/sft_TouchMeasurementPacket/)

The measurement results a device reported at one point in time, with a header of metadata.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| timestamp | datetime | 0..1 | The time the measurements were taken. |  |  |
| header | string | 0..1 | The metadata header of the packet. |  |  |
| values | [sft_TouchMeasurementValue](sft_TouchMeasurementValue.md) | * | The measured values in the packet. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchMonitoringLog](sft_TouchMonitoringLog.md) | packets | * |  |
