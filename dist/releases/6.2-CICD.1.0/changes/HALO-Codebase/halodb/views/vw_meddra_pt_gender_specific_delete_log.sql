-- liquibase formatted sql
-- changeset HALODB:1764329923962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_pt_gender_specific_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_pt_gender_specific_delete_log.sql:null:c5dfaecc66ab34b2ecc46e8023d13b075bac0eee:create

create or replace force editionable view halodb.vw_meddra_pt_gender_specific_delete_log (
    pk,
    meddra_pt_gender_specific_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_pt_gender_specific_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_pt_gender_specific_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

