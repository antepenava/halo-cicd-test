-- liquibase formatted sql
-- changeset HALODB:1764329893895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_c_x_references.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_c_x_references.sql:null:20713c13542fcffc8bbdbc58eaecc4f1b6ce7239:create

create or replace force editionable view halodb.vw_gom_e2br3_c_x_references (
    gom_e2br3_c_x_references_id,
    master_id,
    revision,
    ref_type,
    ref_value,
    last_modified_date,
    entity_id
) as
    select
        src.gom_e2br3_c_x_references_id,
        src.master_id,
        src.revision,
        src.ref_type,
        src.ref_value,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_x_references src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

