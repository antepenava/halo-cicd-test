-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983581 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_nb_id_num_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_nb_id_num_delete_log.sql:null:d8c386f6650506e063c327e9b2429e0480d0d1f9:create

create or replace force editionable view interface_datamart.vw_mir_dev_nb_id_num_delete_log (
    pk,
    mir_dev_nb_id_num_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_id_num_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_nb_id_num_delete_log src;

