-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997989 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_sdg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_sdg.sql:null:196029899e42acc1901fcee291736f2d03c61dfc:create

create or replace force editionable view interface_datamart.vw_whodd_sdg (
    whodd_sdg_id,
    whodd_sdg_version_id,
    group_id,
    parent_group_id,
    group_name,
    description,
    notes,
    version_first_entered,
    version_changed,
    count_mp,
    count_mp_cum,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_id,
        src.whodd_sdg_version_id,
        src.group_id,
        src.parent_group_id,
        src.group_name,
        src.description,
        src.notes,
        src.version_first_entered,
        src.version_changed,
        src.count_mp,
        src.count_mp_cum,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg src;

