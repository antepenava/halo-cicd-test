-- liquibase formatted sql
-- changeset HALODB:1764329946115 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_thg_grp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_thg_grp.sql:null:95825c1045837573943c41a142ac817d4fc06ef9:create

create or replace force editionable view halodb.vw_whodd_c_thg_grp (
    whodd_c_thg_grp_id,
    whodd_c_version_id,
    thg_grp_id,
    atc_code,
    create_date,
    off_atc_code,
    med_prod_id,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_thg_grp_id,
        src.whodd_c_version_id,
        src.thg_grp_id,
        src.atc_code,
        src.create_date,
        src.off_atc_code,
        src.med_prod_id,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_thg_grp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

