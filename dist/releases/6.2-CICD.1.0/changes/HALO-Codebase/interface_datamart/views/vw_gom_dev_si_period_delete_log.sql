-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959915 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_si_period_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_si_period_delete_log.sql:null:278a46644f91f82f9267085fc950711937674261:create

create or replace force editionable view interface_datamart.vw_gom_dev_si_period_delete_log (
    pk,
    gom_dev_si_period_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_si_period_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_dev_si_period_delete_log src;

