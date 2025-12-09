-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954815 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_x_refs.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_x_refs.sql:null:98bd6c45d2b845a32b4f3469777c4801a6c321ee:create

create or replace force editionable view interface_datamart.vw_adr_x_refs (
    adr_x_refs_id,
    master_id,
    revision,
    ref_type,
    ref_value,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_e2br3_c_x_references_id as adr_x_refs_id,
        src.master_id,
        src.revision,
        src.ref_type,
        src.ref_value,
        src.last_modified_date,
        src.rowid                       as source_rowid
    from
        halodb.vw_gom_e2br3_c_x_references src;

