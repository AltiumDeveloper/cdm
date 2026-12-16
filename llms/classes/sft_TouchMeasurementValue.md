# Touch Measurement Value (sft_TouchMeasurementValue)

- Name: `sft_TouchMeasurementValue`
- IRI: `sft:TouchMeasurementValue` (https://w3id.org/altium/cdm/software/TouchMeasurementValue)
- Bounded context: [software](../software.md)
- Kind: Resource
- Is a: [core_Resource](core_Resource.md)
- HTML page: [classes/sft_TouchMeasurementValue/](../../classes/sft_TouchMeasurementValue/)

One named value in a measurement packet, such as the measurement of a button or the threshold of a slider.

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| name | string | 1 | What the value measures, for example Button1 or Slider Threshold. |  |  |
| value | float | 1 | The measured value. |  |  |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchMeasurementPacket](sft_TouchMeasurementPacket.md) | values | * |  |
