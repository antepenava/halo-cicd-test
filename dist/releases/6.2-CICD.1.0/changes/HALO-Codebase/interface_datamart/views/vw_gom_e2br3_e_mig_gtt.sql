-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961149 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_e2br3_e_mig_gtt.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_e2br3_e_mig_gtt.sql:null:df9f4a914e33f18e73ed7b7cb489263b7a5fd062:create

create or replace force editionable view interface_datamart.vw_gom_e2br3_e_mig_gtt (
    event_id,
    master_id,
    revision,
    e_i_2_1b,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    source_rowid
) as
    select
        src.event_id,
        src.master_id,
        src.revision,
        src.e_i_2_1b,
        src.g_k_9_i_3_1a,
        src.g_k_9_i_3_1b,
        src.g_k_9_i_3_2a,
        src.g_k_9_i_3_2b,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_e_mig_gtt src;

