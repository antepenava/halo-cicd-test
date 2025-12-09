-- liquibase formatted sql
-- changeset HALODB:1764329897782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_h.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_h.sql:null:97e87e769ec7110ea9d7e1190d4d9e2b343393fa:create

create or replace force editionable view halodb.vw_gom_e2br3_h (
    id,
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
    entity_id
) as
    select
        src.id,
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
        src.entity_id
    from
        halodb.gom_e2br3_h src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

