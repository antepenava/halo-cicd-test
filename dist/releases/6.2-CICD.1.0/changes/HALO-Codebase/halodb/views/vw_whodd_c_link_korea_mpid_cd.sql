-- liquibase formatted sql
-- changeset HALODB:1764329944535 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_link_korea_mpid_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_link_korea_mpid_cd.sql:null:23647077ddc519c459c5587794dbc8ee76e5e51e:create

create or replace force editionable view halodb.vw_whodd_c_link_korea_mpid_cd (
    whodd_c_link_korea_mpid_cd_id,
    whodd_c_link_korea_old_version_id,
    whodd_c_link_korea_new_version_id,
    med_prod_id,
    kr_std_prod_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_link_korea_mpid_cd_id,
        src.whodd_c_link_korea_old_version_id,
        src.whodd_c_link_korea_new_version_id,
        src.med_prod_id,
        src.kr_std_prod_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_link_korea_mpid_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

