-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966613 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rca_capa_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rca_capa_delete_log.sql:null:b151f12b1aa03845187f8c2ce757adc77940ee3b:create

create or replace force editionable view interface_datamart.vw_gom_rca_capa_delete_log (
    pk,
    gom_rca_capa_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rca_capa_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rca_capa_delete_log src;

