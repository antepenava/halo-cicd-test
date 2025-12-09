-- liquibase formatted sql
-- changeset HALODB:1764329947932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_content_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_content_cd.sql:null:e0d6d7f524af5bea84d0b01836e9bb34ef3bc611:create

create or replace force editionable view halodb.vw_whodd_sdg_content_cd (
    whodd_sdg_content_cd_id,
    whodd_sdg_old_version_id,
    whodd_sdg_new_version_id,
    group_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_sdg_content_cd_id,
        src.whodd_sdg_old_version_id,
        src.whodd_sdg_new_version_id,
        src.group_id,
        src.drug_record_num,
        src.seq_num1,
        src.seq_num2,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_sdg_content_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

