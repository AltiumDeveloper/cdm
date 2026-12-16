# Touch Tuning Parameters (sft_TouchTuningParameters)

- Name: `sft_TouchTuningParameters`
- IRI: `sft:TouchTuningParameters` (https://w3id.org/altium/cdm/software/TouchTuningParameters)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchTuningParameters/](../../classes/sft_TouchTuningParameters/)

The tuned sensing parameters of one touch interface in one group: detection settings (threshold, hysteresis and offset), parasitic capacitances, drive and measurement timing, and the settings of the device's capacitive touch sensing unit (CTSU).

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| group | [sft_TouchGroupConfiguration](sft_TouchGroupConfiguration.md) | 0..1 | The group the parameters apply to, referenced by its ID. |  |  |
| touchInterface | [sft_TouchInterface](sft_TouchInterface.md) | 0..1 | The touch interface the parameters apply to, referenced by its ID. |  |  |
| interfaceKind | string | 0..1 | The kind of the tuned touch interface, for example button, slider or wheel. |  |  |
| parasiticCapacitance | float | 0..1 | The parasitic capacitance of the sensor electrode. |  |  |
| txParasiticCapacitance | float | 0..1 | The parasitic capacitance of the transmit (TX) electrode, for mutual-capacitance sensing. |  |  |
| rxParasiticCapacitance | float | 0..1 | The parasitic capacitance of the receive (RX) electrode, for mutual-capacitance sensing. |  |  |
| drivePulse | float | 0..1 | The drive pulse setting used to charge the sensor electrode. |  |  |
| threshold | integer | 0..1 | The measurement change above which a touch is detected. |  |  |
| offsetValue | integer | 0..1 | The offset value applied to the measurement. |  |  |
| hysteresis | integer | 0..1 | The hysteresis applied to the threshold, so that a touch is not released on small changes. |  |  |
| measurementTime | float | 0..1 | The time one measurement takes. |  |  |
| ctsuDiv | integer | 0..1 | The value of the CTSUDIV setting of the CTSU. |  |  |
| ctsuSnum | integer | 0..1 | The value of the CTSUSNUM setting of the CTSU. |  |  |
| ctsuSo | integer | 0..1 | The value of the CTSUSO setting of the CTSU. |  |  |
| ctsuSdpa | integer | 0..1 | The value of the CTSUSDPA setting of the CTSU. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchTuningResult](sft_TouchTuningResult.md) | parameters | * |  |
