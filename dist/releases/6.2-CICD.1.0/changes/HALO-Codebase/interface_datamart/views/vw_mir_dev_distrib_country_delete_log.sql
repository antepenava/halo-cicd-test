-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983316 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_distrib_country_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_distrib_country_delete_log.sql:null:08718065a2bd1c2ff285bca5f8ce073da1eebfa7:create

create or replace force editionable view interface_datamart.vw_mir_dev_distrib_country_delete_log (
    pk,
    mir_dev_distrib_country_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_distrib_country_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_distrib_country_delete_log src;

