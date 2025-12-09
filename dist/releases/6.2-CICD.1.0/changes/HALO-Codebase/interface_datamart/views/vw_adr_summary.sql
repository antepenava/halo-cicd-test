-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954519 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_summary.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_summary.sql:null:7b432bfee30031b3d304e6b256786155cc1f5d5b:create

create or replace force editionable view interface_datamart.vw_adr_summary (
    adr_summary_id,
    master_id,
    revision,
    seq_num,
    h_1,
    h_1_comprehend,
    h_2,
    h_4,
    case_ser_calculated,
    additional_notes,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_summary_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.h_1,
   --SRC.H_1_LOCAL,   -- B5 - Removed in Batch 8
        src.h_1_comprehend,
        src.h_2,
   --SRC.H_2_LOCAL,   -- B5 - Removed in Batch 8
        src.h_4,
   --SRC.H_4_LOCAL,   -- B5 - Removed in Batch 8
        src.case_ser_calculated,
        src.additional_notes,   -- B2
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_h src;

