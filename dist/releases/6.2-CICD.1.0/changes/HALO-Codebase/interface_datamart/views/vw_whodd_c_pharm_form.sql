-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996945 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_pharm_form.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_pharm_form.sql:null:5433326c754e303c6f4efc2df3aa7f82013feea4:create

create or replace force editionable view interface_datamart.vw_whodd_c_pharm_form (
    whodd_c_pharm_form_id,
    whodd_c_version_id,
    pharma_form_id,
    form_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_pharm_form_id,
        src.whodd_c_version_id,
        src.pharma_form_id,
        src.form_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_pharm_form src;

