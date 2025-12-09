-- liquibase formatted sql
-- changeset HALODB:1764329898452 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_event_adjudication.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_event_adjudication.sql:null:35b3e9d937697824ce4aa0c2d68c077adecf9872:create

create or replace force editionable view halodb.vw_gom_event_adjudication (
    gom_event_adjudication_id,
    master_id,
    revision,
    seq_num,
    event_adjudication_result,
    grade,
    event_pt,
    adjudication_scale,
    last_modified_date,
    entity_id
) as
    select
        gom_event_adjudication_id,
        master_id,
        revision,
        seq_num,
        event_adjudication_result,
        grade,
        event_pt,
        adjudication_scale,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_event_adjudication src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

