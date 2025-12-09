-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997380 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_unit.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_unit.sql:null:dfc2205f484b7fecfcbd32f5db8ea19305659940:create

create or replace force editionable view interface_datamart.vw_whodd_c_unit (
    whodd_c_unit_id,
    whodd_c_version_id,
    unit_id,
    unit_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_unit_id,
        src.whodd_c_version_id,
        src.unit_id,
        src.unit_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_unit src;

