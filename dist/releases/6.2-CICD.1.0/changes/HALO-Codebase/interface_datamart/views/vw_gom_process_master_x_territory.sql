-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966315 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_x_territory.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_x_territory.sql:null:676297cd485faacc349c3f35a619cc8512b50bcf:create

create or replace force editionable view interface_datamart.vw_gom_process_master_x_territory (
    gom_process_master_x_territory_id,
    gxt_master_id,
    gxt_territory_id,
    gxt_revision,
    is_primary,
    last_modified_date,
    source_rowid
) as
    select
        src.gxt_id as gom_process_master_x_territory_id,
        src.gxt_master_id,
        src.gxt_territory_id,
        src.gxt_revision,
        src.is_primary,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_process_master_x_territory src;

