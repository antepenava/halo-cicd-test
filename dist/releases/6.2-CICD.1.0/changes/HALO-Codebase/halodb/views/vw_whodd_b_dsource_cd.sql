-- liquibase formatted sql
-- changeset HALODB:1764329942875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_dsource_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_dsource_cd.sql:null:bb005ed1925605c05f497f2088a354da5762c968:create

create or replace force editionable view halodb.vw_whodd_b_dsource_cd (
    whodd_b_dsource_cd_id,
    whodd_b_old_version_id,
    whodd_b_new_version_id,
    reference_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_dsource_cd_id,
        src.whodd_b_old_version_id,
        src.whodd_b_new_version_id,
        src.reference_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_dsource_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

