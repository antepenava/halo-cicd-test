-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950573 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_event_x_refs.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_event_x_refs.sql:null:9cfc11110f1859f2c1ce85752022bb7cd4ef37cc:create

create or replace force editionable view interface_datamart.vw_adr_event_x_refs (
    adr_event_x_refs_id,
    master_id,
    revision,
    ref_type,
    ref_value,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_e2br3_e_x_references_id as adr_event_x_refs_id,
        src.master_id,
        src.revision,
        src.ref_type,
        src.ref_value,
        src.last_modified_date,
        src.rowid                       as source_rowid
    from
        halodb.vw_gom_e2br3_e_x_references src;

