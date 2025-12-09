-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985885 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_pmcfpmpf_id_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_pmcfpmpf_id_delete_log.sql:null:7f73b3cb60766218ef7ba0170a97cb572d2af698:create

create or replace force editionable view interface_datamart.vw_mir_pmcfpmpf_id_delete_log (
    pk,
    mir_pmcfpmpf_id_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_pmcfpmpf_id_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_pmcfpmpf_id_delete_log src;

