-- liquibase formatted sql
-- changeset HALODB:1764329686421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\map_who_unit.sql
-- sqlcl_snapshot src/database/halodb/tables/map_who_unit.sql:null:bc14bc5d43066ed8acdf8734d7cf1c8d57684812:create

create table halodb.map_who_unit (
    who_unit_id    number,
    gom_lv_numval1 number,
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    parallel;

