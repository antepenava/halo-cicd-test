-- liquibase formatted sql
-- changeset HALODB:1764329944465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_link_korea_mpid.sql:null:cdd5fb830d8d2208729379ffaedb2552c1e3d491:create

create or replace force editionable view halodb.vw_whodd_c_link_korea_mpid (
    whodd_c_link_korea_mpid_id,
    whodd_c_link_korea_version_id,
    med_prod_id,
    kr_std_prod_code,
    marketing_auth_holder,
    pharm_form,
    strength_text,
    last_modified_date
) as
    select
        src.whodd_c_link_korea_mpid_id,
        src.whodd_c_link_korea_version_id,
        src.med_prod_id,
        src.kr_std_prod_code,
        src.marketing_auth_holder,
        src.pharm_form,
        src.strength_text,
        src.last_modified_date
    from
        halodb.whodd_c_link_korea_mpid src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

