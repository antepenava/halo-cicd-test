-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983463 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_nb_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_nb_cert_num_delete_log.sql:null:8e8ff4f6a1554e93b8c7a1d8dfb1787d31b8fe9d:create

create or replace force editionable view interface_datamart.vw_mir_dev_nb_cert_num_delete_log (
    pk,
    mir_dev_nb_cert_num_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_cert_num_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_nb_cert_num_delete_log src;

