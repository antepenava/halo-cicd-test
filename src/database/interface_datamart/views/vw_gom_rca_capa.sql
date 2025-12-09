create or replace force editionable view interface_datamart.vw_gom_rca_capa (
    id,
    master_id,
    revision,
    capa_narrative,
    rca_conducted_flag,
    rca_narrative,
    reviewed_flag,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.capa_narrative,
        src.rca_conducted_flag,
        src.rca_narrative,
        src.reviewed_flag,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_rca_capa src;


-- sqlcl_snapshot {"hash":"57c1f90202eee114760f274fbb00cf7d32837e73","type":"VIEW","name":"VW_GOM_RCA_CAPA","schemaName":"INTERFACE_DATAMART","sxml":""}