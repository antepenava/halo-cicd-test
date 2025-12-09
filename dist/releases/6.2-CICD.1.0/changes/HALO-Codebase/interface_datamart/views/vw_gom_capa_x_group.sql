-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957470 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_capa_x_group.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_capa_x_group.sql:null:d1640c107aad84a95884013de7d8b9e4f2cc15b1:create

create or replace force editionable view interface_datamart.vw_gom_capa_x_group (
    gom_capa_x_group_id,
    cxg_capaid,
    cxg_groupid,
    capa_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.cxg_id as gom_capa_x_group_id,
        src.cxg_capaid,
        src.cxg_groupid,
        src.capa_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_capa_x_group src;

