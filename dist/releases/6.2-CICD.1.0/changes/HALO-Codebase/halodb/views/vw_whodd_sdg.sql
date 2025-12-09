-- liquibase formatted sql
-- changeset HALODB:1764329947553 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg.sql:null:22c268f447a50f4c90232a8ae2ec3aa1f860cae0:create

create or replace force editionable view halodb.vw_whodd_sdg (
    whodd_sdg_id,
    whodd_sdg_version_id,
    group_id,
    group_name,
    description,
    notes,
    parent_group_id,
    version_first_entered,
    version_changed,
    count_mp,
    count_mp_cum,
    language_code,
    last_modified_date
) as
    select
        src.whodd_sdg_id,
        src.whodd_sdg_version_id,
        src.group_id,
        src.group_name,
        src.description,
        src.notes,
        src.parent_group_id,
        src.version_first_entered,
        src.version_changed,
        src.count_mp,
        src.count_mp_cum,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_sdg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

