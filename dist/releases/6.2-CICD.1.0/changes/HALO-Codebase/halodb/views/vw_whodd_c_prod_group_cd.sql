-- liquibase formatted sql
-- changeset HALODB:1764329945442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_prod_group_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_prod_group_cd.sql:null:0fc7072229fecad286c1f8e16b40083a4dd28c23:create

create or replace force editionable view halodb.vw_whodd_c_prod_group_cd (
    whodd_c_prod_group_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    prd_grp_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_prod_group_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.prd_grp_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_prod_group_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

