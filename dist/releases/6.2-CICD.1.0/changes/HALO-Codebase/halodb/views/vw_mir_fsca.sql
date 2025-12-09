-- liquibase formatted sql
-- changeset HALODB:1764329928920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_fsca.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_fsca.sql:null:18bd11c7acb77ee55eb34072c335b502a02044a1:create

create or replace force editionable view halodb.vw_mir_fsca (
    mir_fsca_id,
    att_fsn_english_flag,
    att_fsn_nat_flag,
    att_fsn_other_flag,
    att_fsn_other_text,
    att_status,
    description,
    progress,
    background,
    master_id,
    revision,
    created_date,
    advice,
    time_schedule,
    comments,
    last_modified_date
) as
    select
        mir_fsca_id,
        att_fsn_english_flag,
        att_fsn_nat_flag,
        att_fsn_other_flag,
        att_fsn_other_text,
        att_status,
        description,
        progress,
        background,
        master_id,
        revision,
        created_date,
        advice,
        time_schedule,
        comments,
        last_modified_date
    from
        halodb.mir_fsca src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

