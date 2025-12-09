-- liquibase formatted sql
-- changeset HALODB:1764329942365 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_atc_text.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_atc_text.sql:null:21b850018c070a7b1b2b1fca2a51a657bbdc523c:create

create or replace force editionable view halodb.vw_whodd_b_atc_text (
    whodd_b_atc_text_id,
    whodd_b_version_id,
    atc_code,
    atc_level,
    atc_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_b_atc_text_id,
        src.whodd_b_version_id,
        src.atc_code,
        src.atc_level,
        src.atc_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_atc_text src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

