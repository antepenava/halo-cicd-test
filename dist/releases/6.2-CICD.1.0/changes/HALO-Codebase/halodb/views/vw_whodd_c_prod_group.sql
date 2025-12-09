-- liquibase formatted sql
-- changeset HALODB:1764329945378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_prod_group.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_prod_group.sql:null:55086909bf346668b7fbce28c3b02aab9e40210f:create

create or replace force editionable view halodb.vw_whodd_c_prod_group (
    whodd_c_prod_group_id,
    whodd_c_version_id,
    prd_grp_id,
    prd_grp_name,
    date_recorded,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_prod_group_id,
        src.whodd_c_version_id,
        src.prd_grp_id,
        src.prd_grp_name,
        src.date_recorded,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_prod_group src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

