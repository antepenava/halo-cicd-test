-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997089 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_prod_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_prod_type.sql:null:b863677acb093ebcaf35109aabb4dc699be7b4f3:create

create or replace force editionable view interface_datamart.vw_whodd_c_prod_type (
    whodd_c_prod_type_id,
    whodd_c_version_id,
    prd_type_id,
    prd_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_prod_type_id,
        src.whodd_c_version_id,
        src.prd_type_id,
        src.prd_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_prod_type src;

