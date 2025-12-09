-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968236 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_template_parameters.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_template_parameters.sql:null:db089f1cccf143ec5b451a07aa7d1fdcaf89929e:create

create or replace force editionable view interface_datamart.vw_gom_template_parameters (
    gom_template_parameters_id,
    template_id,
    placeholder_ir_region_id,
    placeholder_ir_page_id,
    template_placeholder,
    placeholder_type,
    placeholder_data,
    placeholder_ir_saved_report,
    placeholder_ir_parameters,
    placeholder_level,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_template_parameters_id,
        src.template_id,
        src.placeholder_ir_region_id,
        src.placeholder_ir_page_id,
        src.template_placeholder,
        src.placeholder_type,
        src.placeholder_data,
        src.placeholder_ir_saved_report,
        src.placeholder_ir_parameters,
        src.placeholder_level,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_template_parameters src;

