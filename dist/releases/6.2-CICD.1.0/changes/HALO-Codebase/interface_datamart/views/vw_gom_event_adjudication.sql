-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961290 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_event_adjudication.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_event_adjudication.sql:null:2003eba0651c16715dcfbd577d04747a5205be26:create

create or replace force editionable view interface_datamart.vw_gom_event_adjudication (
    gom_event_adjudication_id,
    master_id,
    revision,
    seq_num,
    adjudication_scale,
    event_adjudication_result,
    event_pt,
    grade,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_event_adjudication_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.adjudication_scale,
        src.event_adjudication_result,
        src.event_pt,
        src.grade,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_event_adjudication src;

