-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986239 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_psr_participating_country_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_psr_participating_country_delete_log.sql:null:ae4cea51867b1138b1e7706704acd5bfb0f31240:create

create or replace force editionable view interface_datamart.vw_mir_psr_participating_country_delete_log (
    pk,
    mir_psr_participating_country_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_participating_country_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_psr_participating_country_delete_log src;

