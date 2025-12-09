-- liquibase formatted sql
-- changeset HALODB:1764329898033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_h_5_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_h_5_r.sql:null:f2744d990b1f305d8c25784de26035856cab3548:create

create or replace force editionable view halodb.vw_gom_e2br3_h_5_r (
    id,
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
    entity_id
) as
    select
        src.id,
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
        src.entity_id
    from
        halodb.gom_e2br3_h_5_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

