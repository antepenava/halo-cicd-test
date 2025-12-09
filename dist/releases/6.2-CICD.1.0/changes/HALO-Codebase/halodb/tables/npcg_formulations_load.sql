-- liquibase formatted sql
-- changeset HALODB:1764329714490 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\npcg_formulations_load.sql
-- sqlcl_snapshot src/database/halodb/tables/npcg_formulations_load.sql:null:1966ffe9df110154695ca2ecd8fdd383239b34b5:create

create table halodb.npcg_formulations_load (
    npcg_formulation_id    number,
    npcg_id                number,
    formulation_id         number,
    npcg_formulation_group number,
    created_date           date default current_timestamp,
    last_updated_date      date,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

