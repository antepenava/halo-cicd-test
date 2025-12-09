-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956659 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_agreement_x_org_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_agreement_x_org_delete_log.sql:null:faff09d18a85d5d897809ab9ea96085796d6979f:create

create or replace force editionable view interface_datamart.vw_gom_agreement_x_org_delete_log (
    pk,
    gom_agreement_x_org_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreement_x_org_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_agreement_x_org_delete_log src;

