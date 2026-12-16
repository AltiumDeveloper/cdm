# Touch Monitoring Log (sft_TouchMonitoringLog)

- Name: `sft_TouchMonitoringLog`
- IRI: `sft:TouchMonitoringLog` (https://w3id.org/altium/cdm/software/TouchMonitoringLog)
- Bounded context: [software](../software.md)
- Kind: Artifact
- Is a: [core_Artifact](core_Artifact.md)
- Maturity: EXPERIMENTAL
- HTML page: [classes/sft_TouchMonitoringLog/](../../classes/sft_TouchMonitoringLog/)

A record of the capacitive touch measurements a device reported while running a touch configuration, as a series of measurement packets over time.

## GRID

`grid:workspace:{workspace-id}:software:touch-monitoring-log/{id}`

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| packets | [sft_TouchMeasurementPacket](sft_TouchMeasurementPacket.md) | * | The measurement packets of the log, in time order. |  |  |
| id | GRID | 1 | Globally unique identifier across the whole platform. |  | [core_Entity](core_Entity.md) |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchConfiguration](sft_TouchConfiguration.md) | monitoringLogs | * | core_hasPart |
