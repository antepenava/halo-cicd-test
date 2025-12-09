create or replace force editionable view interface_datamart.vw_adr_linked_report (
    adr_linked_report_id,
    master_id,
    revision,
    seq_num,
    c_1_10_r,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_linked_report_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_10_r,
   --SRC.C_1_10_R_LOCAL,   -- B5   -- Dropped
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_1_10_r src;


-- sqlcl_snapshot {"hash":"0f42454e3524f2ad63ad483df8fdf25066d18d57","type":"VIEW","name":"VW_ADR_LINKED_REPORT","schemaName":"INTERFACE_DATAMART","sxml":""}