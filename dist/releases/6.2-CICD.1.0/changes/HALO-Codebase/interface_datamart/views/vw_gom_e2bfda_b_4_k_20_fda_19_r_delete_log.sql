-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329960774 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql:null:0c7ba4413b691844865aee3a9c3477c34f9dd17a:create

create or replace force editionable view interface_datamart.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
    pk,
    gom_e2bfda_b_4_k_20_fda_19_r_id,
    session_id,
    master_id,
    revision,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2bfda_b_4_k_20_fda_19_r_id,
        src.session_id,
        src.master_id,
        src.revision,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r_delete_log src;

