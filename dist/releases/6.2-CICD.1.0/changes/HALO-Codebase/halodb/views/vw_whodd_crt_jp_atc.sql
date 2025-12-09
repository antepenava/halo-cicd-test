-- liquibase formatted sql
-- changeset HALODB:1764329946799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_atc.sql:null:fa93faf196578eca32a65d84c873133e301fe621:create

create or replace force editionable view halodb.vw_whodd_crt_jp_atc (
    whodd_crt_jp_atc_id,
    whodd_crt_jp_version_id,
    drug_code,
    atc_code,
    atc_text,
    official,
    official_description,
    language_code,
    last_modified_date
) as
    select
        src.whodd_crt_jp_atc_id,
        src.whodd_crt_jp_version_id,
        src.drug_code,
        src.atc_code,
        src.atc_text,
        src.official,
        src.official_description,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_crt_jp_atc src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

