-- liquibase formatted sql
-- changeset HALODB:1764329945590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_prod_type_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_prod_type_cd.sql:null:7c0b17dfda199e53404bd4b2b0c2f969a752297f:create

create or replace force editionable view halodb.vw_whodd_c_prod_type_cd (
    whodd_c_prod_type_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    prd_type_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_prod_type_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.prd_type_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_prod_type_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

