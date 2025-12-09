-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997044 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_prod_group.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_prod_group.sql:null:0a18c6aed8e63a4da1df28f90da1d55d9dfdfc25:create

create or replace force editionable view interface_datamart.vw_whodd_c_prod_group (
    whodd_c_prod_group_id,
    whodd_c_version_id,
    prd_grp_id,
    prd_grp_name,
    date_recorded,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_prod_group_id,
        src.whodd_c_version_id,
        src.prd_grp_id,
        src.prd_grp_name,
        src.date_recorded,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_prod_group src;

