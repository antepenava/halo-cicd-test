-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968147 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_temp_lob_storage.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_temp_lob_storage.sql:null:0e3d07f160bf805001b1fac87dd7f2bafd1487af:create

create or replace force editionable view interface_datamart.vw_gom_temp_lob_storage (
    id,
    created,
    blobobj,
    filename,
    created_by,
    clobobj,
    source_rowid
) as
    select
        src.id,
        src.created,
        src.blobobj,
        src.filename,
        src.created_by,
        src.clobobj,
        src.rowid as source_rowid
    from
        halodb.vw_gom_temp_lob_storage src;

