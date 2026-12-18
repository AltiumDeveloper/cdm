# Touch Monitoring Log (sft_TouchMonitoringLog)

- Name: `sft_TouchMonitoringLog`
- IRI: `sft:TouchMonitoringLog` (https://w3id.org/altium/cdm/software/TouchMonitoringLog)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchMonitoringLog/](../../classes/sft_TouchMonitoringLog/)

A record of the capacitive touch measurements a device reported while running a touch configuration, as a series of measurement packets over time.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| packets | [sft_TouchMeasurementPacket](sft_TouchMeasurementPacket.md) | * | The measurement packets of the log, in time order. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchConfiguration](sft_TouchConfiguration.md) | monitoringLogs | * |  |
