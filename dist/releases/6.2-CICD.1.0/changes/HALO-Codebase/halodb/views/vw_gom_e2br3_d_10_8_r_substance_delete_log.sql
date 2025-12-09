-- liquibase formatted sql
-- changeset HALODB:1764329894611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_10_8_r_substance_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_10_8_r_substance_delete_log.sql:null:71f8dc21cf6a1ead4c4c4dd499dc7013e338bca6:create

create or replace force editionable view halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log (
    pk,
    gom_e2br3_d_10_8_r_substance_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_8_r_substance_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_d_10_8_r_substance_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

