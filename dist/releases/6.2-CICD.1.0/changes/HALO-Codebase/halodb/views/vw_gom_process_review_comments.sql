-- liquibase formatted sql
-- changeset HALODB:1764329905510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_review_comments.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_review_comments.sql:null:2135a8add365023937424fc9289138404b4b102f:create

create or replace force editionable view halodb.vw_gom_process_review_comments (
    id,
    master_id,
    revision,
    user_login_id,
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
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.user_login_id,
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
        src.entity_id
    from
        halodb.gom_process_review_comments src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

