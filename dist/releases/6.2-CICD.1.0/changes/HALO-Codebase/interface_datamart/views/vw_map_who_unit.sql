-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329977252 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_map_who_unit.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_map_who_unit.sql:null:a809d43e69ad457765e346900ce18b7b96f8fd8b:create

create or replace force editionable view interface_datamart.vw_map_who_unit (
    who_unit_id,
    gom_lv_numval1,
    source_rowid
) as
    select
        src.who_unit_id,
        src.gom_lv_numval1,
        src.rowid as source_rowid
    from
        halodb.vw_map_who_unit src;

