-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961653 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_form_master_config.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_form_master_config.sql:null:54ded993477b786627b079a634e7271e143f57ff:create

create or replace force editionable view interface_datamart.vw_gom_form_master_config (
    gom_form_master_config_id,
    parent_form_id,
    created_by,
    created_date,
    form_classification_keys,
    form_deactivated,
    form_description,
    form_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_form_master_config_id,
        src.parent_form_id,
        src.created_by,
        src.created_date,
        src.form_classification_keys,
        src.form_deactivated,
        src.form_description,
        src.form_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_form_master_config src;

