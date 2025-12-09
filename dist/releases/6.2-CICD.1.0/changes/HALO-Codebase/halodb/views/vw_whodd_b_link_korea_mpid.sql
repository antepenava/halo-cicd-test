-- liquibase formatted sql
-- changeset HALODB:1764329943205 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_link_korea_mpid.sql:null:35bdcfbdf539d863e4c94078df274d2c316ca3aa:create

create or replace force editionable view halodb.vw_whodd_b_link_korea_mpid (
    whodd_b_link_korea_mpid_id,
    whodd_b_link_korea_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    kr_std_prod_code,
    marketing_auth_holder,
    pharm_form,
    strength_text,
    last_modified_date
) as
    select
        src.whodd_b_link_korea_mpid_id,
        src.whodd_b_link_korea_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.kr_std_prod_code,
        src.marketing_auth_holder,
        src.pharm_form,
        src.strength_text,
        src.last_modified_date
    from
        halodb.whodd_b_link_korea_mpid src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

