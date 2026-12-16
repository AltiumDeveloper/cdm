# Touch Sensing Method (sft_TouchSensingMethod)

- Name: `sft_TouchSensingMethod`
- IRI: `sft:TouchSensingMethod` (https://w3id.org/altium/cdm/software/TouchSensingMethod)
- Kind: enumeration
- HTML page: [enums/sft_TouchSensingMethod/](../../enums/sft_TouchSensingMethod/)

The capacitive sensing method used for a group of touch interfaces.

## Values

| Value | Description |
| --- | --- |
| `Self` | Self-capacitance sensing, which measures each electrode against ground. |
| `Mutual` | Mutual-capacitance sensing, which measures the capacitance between a transmit (TX) and a receive (RX) electrode. |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchGroupConfiguration](../classes/sft_TouchGroupConfiguration.md) | sensingMethod | 0..1 |  |
