-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966443 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_review_comments.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_review_comments.sql:null:03bd47d75e482beb53339f4291fbaeec8d73ee4b:create

create or replace force editionable view interface_datamart.vw_gom_process_review_comments (
    id,
    user_login_id,
    master_id,
    revision,
    old,
    new,
    chapter,
    reason,
    conclusion,
    comments,
    time,
    responsible,
    no_change_required,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.user_login_id,
        src.master_id,
        src.revision,
        src.old,
        src.new,
        src.chapter,
        src.reason,
        src.conclusion,
        src.comments,
        src.time,
        src.responsible,
        src.no_change_required,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_review_comments src;

