-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964617 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_orgentity_x_orgentity.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_orgentity_x_orgentity.sql:null:f50566887dfd213273534502a81aecf09b08b027:create

create or replace force editionable view interface_datamart.vw_gom_orgentity_x_orgentity (
    gom_orgentity_x_orgentity_id,
    oxo_orgentity_id,
    oxo_orgentity_linked_id,
    oxo_orgentity_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.oxo_id as gom_orgentity_x_orgentity_id,
        src.oxo_orgentity_id,
        src.oxo_orgentity_linked_id,
        src.oxo_orgentity_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_orgentity_x_orgentity src;

