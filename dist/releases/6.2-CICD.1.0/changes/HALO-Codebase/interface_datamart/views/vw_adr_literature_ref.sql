-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950880 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_literature_ref.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_literature_ref.sql:null:275fb86e8c9896f3f689012f6d27528c06efbb91:create

create or replace force editionable view interface_datamart.vw_adr_literature_ref (
    adr_literature_ref_id,
    attachment_id,
    master_id,
    revision,
    seq_num,
    c_4_r_1,
    c_4_r_2,
    c_4_r_2_file_name,
    c_4_r_2_media_type,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_literature_ref_id,
        src.attachment_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_4_r_1,
        src.c_4_r_2,
        src.c_4_r_2_file_name,
        src.c_4_r_2_media_type,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_4_r src;

