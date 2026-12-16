# Touch Tuning Result (sft_TouchTuningResult)

- Name: `sft_TouchTuningResult`
- IRI: `sft:TouchTuningResult` (https://w3id.org/altium/cdm/software/TouchTuningResult)
- Bounded context: [software](../software.md)
- Kind: Artifact
- Is a: [core_Artifact](core_Artifact.md)
- Maturity: EXPERIMENTAL
- HTML page: [classes/sft_TouchTuningResult/](../../classes/sft_TouchTuningResult/)

The outcome of tuning a touch configuration: the sensing parameters determined for its touch interfaces and groups.

## GRID

`grid:workspace:{workspace-id}:software:touch-tuning-result/{id}`

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| parameters | [sft_TouchTuningParameters](sft_TouchTuningParameters.md) | * | The tuning parameters, one set per touch interface and group. |  |  |
| id | GRID | 1 | Globally unique identifier across the whole platform. |  | [core_Entity](core_Entity.md) |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [sft_TouchConfiguration](sft_TouchConfiguration.md) | tuningResults | * | core_hasPart |
