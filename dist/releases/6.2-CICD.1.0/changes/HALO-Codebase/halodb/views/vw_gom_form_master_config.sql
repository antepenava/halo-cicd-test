-- liquibase formatted sql
-- changeset HALODB:1764329898806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_form_master_config.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_form_master_config.sql:null:a7c59969bb72b20ff1cd0a58f3e087ff5d7b2b13:create

create or replace force editionable view halodb.vw_gom_form_master_config (
    gom_form_master_config_id,
    form_description,
    form_classification_keys,
    language_code,
    created_by,
    form_name,
    created_date,
    last_modified_date,
    parent_form_id,
    form_deactivated,
    entity_id
) as
    select
        src.gom_form_master_config_id,
        src.form_description,
        src.form_classification_keys,
        src.language_code,
        src.created_by,
        src.form_name,
        src.created_date,
        src.last_modified_date,
   --SRC.FORM_ID,
        src.parent_form_id,
        src.form_deactivated,
        src.entity_id
    from
        halodb.gom_form_master_config src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

