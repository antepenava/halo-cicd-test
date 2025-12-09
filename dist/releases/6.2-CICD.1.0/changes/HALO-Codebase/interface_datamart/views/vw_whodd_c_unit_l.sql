-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997442 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_unit_l.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_unit_l.sql:null:882c3866851aac433e9824232757149c480f614b:create

create or replace force editionable view interface_datamart.vw_whodd_c_unit_l (
    whodd_c_unit_l_id,
    whodd_c_version_id,
    unit_id,
    unit_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_unit_l_id,
        src.whodd_c_version_id,
        src.unit_id,
        src.unit_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_unit_l src;

