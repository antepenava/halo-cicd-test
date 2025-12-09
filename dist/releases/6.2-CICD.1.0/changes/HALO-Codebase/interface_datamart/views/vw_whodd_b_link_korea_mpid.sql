-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995975 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_link_korea_mpid.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_link_korea_mpid.sql:null:3d2f5e086818dd347c046bf4902b6bf85cbb9593:create

create or replace force editionable view interface_datamart.vw_whodd_b_link_korea_mpid (
    whodd_b_link_korea_mpid_id,
    whodd_b_link_korea_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    kr_std_prod_code,
    marketing_auth_holder,
    pharm_form,
    strength_text,
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_link_korea_mpid src;

