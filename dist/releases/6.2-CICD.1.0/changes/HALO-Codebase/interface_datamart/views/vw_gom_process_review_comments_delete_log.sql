-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966495 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_review_comments_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_review_comments_delete_log.sql:null:81d07d8181c7ae457df710f11d138384d01a2015:create

create or replace force editionable view interface_datamart.vw_gom_process_review_comments_delete_log (
    pk,
    gom_process_review_comments_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_review_comments_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_review_comments_delete_log src;

