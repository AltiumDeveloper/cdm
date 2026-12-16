# Fleet (ota_Fleet)

- Name: `ota_Fleet`
- IRI: `ota:Fleet` (https://w3id.org/altium/cdm/ota/Fleet)
- Bounded context: [ota](../ota.md)
- Kind: Artifact
- Is a: [core_Artifact](core_Artifact.md)
- Maturity: EXPERIMENTAL
- HTML page: [classes/ota_Fleet/](../../classes/ota_Fleet/)

Fleet represents a named group of devices managed and updated together.

## In the API

- Platform API type: `OtaFleet` (object)

## GRID

`grid:workspace:{workspace-id}:ota:fleet/{id}`

## Attributes

| Field | Range | Cardinality | Description | Relation | Inherited from |
| --- | --- | --- | --- | --- | --- |
| name | string | 1 | The fleet name. |  |  |
| createdAt | datetime | 0..1 | The date and time the fleet was created, in UTC. |  |  |
| devices | [ota_Device](ota_Device.md) | * | The devices that are members of this fleet. |  |  |
| id | GRID | 1 | Globally unique identifier across the whole platform. |  | [core_Entity](core_Entity.md) |

## Referenced by

| From | Field | Cardinality | Relation |
| --- | --- | --- | --- |
| [ota_Deployment](ota_Deployment.md) | targetFleet | 0..1 | core_occursIn |
