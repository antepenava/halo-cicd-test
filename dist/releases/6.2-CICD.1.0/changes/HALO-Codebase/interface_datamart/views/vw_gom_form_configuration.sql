-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961575 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_form_configuration.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_form_configuration.sql:null:7af646f0e19155893f6aacd5ecfb7c224516aa6f:create

create or replace force editionable view interface_datamart.vw_gom_form_configuration (
    id,
    form_id,
    coordinates,
    created_by,
    created_date,
    dataelement,
    end_with,
    height,
    ich_field,
    label,
    logic,
    parent_ich_field,
    start_with,
    transformation,
    width,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.form_id,
        src.coordinates,
        src.created_by,
        src.created_date,
        src.dataelement,
        src.end_with,
        src.height,
        src.ich_field,
        src.label,
        src.logic,
        src.parent_ich_field,
        src.start_with,
        src.transformation,
        src.width,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_form_configuration src;

