-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996313 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_atc.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_atc.sql:null:dc379943af0e64d72e106a014392419cf36fc013:create

create or replace force editionable view interface_datamart.vw_whodd_c_atc (
    whodd_c_atc_id,
    whodd_c_version_id,
    atc_code,
    parent_atc_code,
    atc_level,
    atc_text,
    count_mp,
    count_mp_cum,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_atc_id,
        src.whodd_c_version_id,
        src.atc_code,
        src.parent_atc_code,
        src.atc_level,
        src.atc_text,
        src.count_mp,
        src.count_mp_cum,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_atc src;

