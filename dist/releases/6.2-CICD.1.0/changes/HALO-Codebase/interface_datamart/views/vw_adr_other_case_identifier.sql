-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951070 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_other_case_identifier.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_other_case_identifier.sql:null:a75fb3c4057c1ead66a2702ef4d7ca264194b709:create

create or replace force editionable view interface_datamart.vw_adr_other_case_identifier (
    adr_other_case_identifier_id,
    master_id,
    revision,
    seq_num,
    c_1_9_1_r_1,
    c_1_9_1_r_2,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_other_case_identifier_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_9_1_r_1,
   --SRC.C_1_9_1_R_1_LOCAL,   -- B5   -- Dropped
        src.c_1_9_1_r_2,
   --SRC.C_1_9_1_R_2_LOCAL,   -- B5   -- Dropped
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_1_9_1_r src;

