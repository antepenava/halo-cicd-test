-- liquibase formatted sql
-- changeset HALODB:1764329946868 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_atc_cd.sql:null:e5179c28645ee55da15917a4e6d6b28b1465aefb:create

create or replace force editionable view halodb.vw_whodd_crt_jp_atc_cd (
    whodd_crt_jp_atc_cd_id,
    whodd_crt_jp_old_version_id,
    whodd_crt_jp_new_version_id,
    drug_code,
    atc_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_crt_jp_atc_cd_id,
        src.whodd_crt_jp_old_version_id,
        src.whodd_crt_jp_new_version_id,
        src.drug_code,
        src.atc_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_crt_jp_atc_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

