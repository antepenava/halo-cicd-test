-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955919 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_ct_x_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_ct_x_term_delete_log.sql:null:3a1a6526ad5976cb44311d091e1cddfac6f8b8a2:create

create or replace force editionable view interface_datamart.vw_gmdn_ct_x_term_delete_log (
    pk,
    gmdn_ct_x_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_x_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_ct_x_term_delete_log src;

