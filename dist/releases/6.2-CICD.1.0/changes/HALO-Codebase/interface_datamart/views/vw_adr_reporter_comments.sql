-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953418 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_reporter_comments.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_reporter_comments.sql:null:32a1eb095705e47064c9724233236aa2be17d82c:create

create or replace force editionable view interface_datamart.vw_adr_reporter_comments (
    adr_reporter_comments_id,
    master_id,
    revision,
    seq_num,
    h_5_r_1a,
    h_5_r_1a_narrative,
    h_5_r_1a_sender_comment,
    h_5_r_1a_reporter_comment,
    h_5_r_1b,
    additional_comment_narrative,
    additional_comment_narrative_local,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_reporter_comments_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.h_5_r_1a,
        src.h_5_r_1a_narrative,
        src.h_5_r_1a_sender_comment,
        src.h_5_r_1a_reporter_comment,
        src.h_5_r_1b,
        src.additional_comment_narrative,   -- B5
        src.additional_comment_narrative_local,   -- B8
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_h_5_r src;

