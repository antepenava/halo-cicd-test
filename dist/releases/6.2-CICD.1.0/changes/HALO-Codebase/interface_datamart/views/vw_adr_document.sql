-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948648 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_document.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_document.sql:null:e099e85603acab31df0d1a26d4193a28688143bf:create

create or replace force editionable view interface_datamart.vw_adr_document (
    adr_document_id,
    master_id,
    revision,
    seq_num,
    c_1_6_1_r_1,
    c_1_6_1_r_2,
    c_1_6_1_r_2_doc_type,
    c_1_6_1_r_2_file_name,
    c_1_6_1_r_2_media_type,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_document_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_6_1_r_1,
        src.c_1_6_1_r_2,
        src.c_1_6_1_r_2_doc_type,
        src.c_1_6_1_r_2_file_name,
        src.c_1_6_1_r_2_media_type,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_1_6_1_r src;

