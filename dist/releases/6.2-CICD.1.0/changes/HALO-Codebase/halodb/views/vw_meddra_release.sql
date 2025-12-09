-- liquibase formatted sql
-- changeset HALODB:1764329924024 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_release.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_release.sql:null:c9b68db63e744ef910806c3f82827ab17cd7e7d2:create

create or replace force editionable view halodb.vw_meddra_release (
    meddra_release_id,
    meddra_version,
    language_code,
    language_name,
    filler1,
    filler2,
    filler3,
    success_load_date,
    comment_release,
    last_modified_date
) as
    select
        src.meddra_release_id,
        src.meddra_version,
        src.language_code,
        src.language_name,
        src.filler1,
        src.filler2,
        src.filler3,
        src.success_load_date,
        src.comment_release,
        src.last_modified_date
    from
        halodb.meddra_release src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

