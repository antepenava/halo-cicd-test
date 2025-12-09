-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985844 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_pmcfpmpf_id.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_pmcfpmpf_id.sql:null:35f17b0eb349cc29707aeb11ddbe27c5cabb8327:create

create or replace force editionable view interface_datamart.vw_mir_pmcfpmpf_id (
    mir_pmcfpmpf_id_id,
    mir_admin_info_id,
    pmcfpmpfid_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_pmcfpmpf_id_id,
        src.mir_admin_info_id,
        src.pmcfpmpfid_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_pmcfpmpf_id src;

