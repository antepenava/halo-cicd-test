-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964743 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_orgentity_x_study.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_orgentity_x_study.sql:null:e066c34079c3ec05b3fe613bc414ce702fa1c7b2:create

create or replace force editionable view interface_datamart.vw_gom_orgentity_x_study (
    gom_orgentity_x_study_id,
    oxs_orgentityid,
    oxs_studyid,
    org_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.oxs_id as gom_orgentity_x_study_id,
        src.oxs_orgentityid,
        src.oxs_studyid,
        src.org_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_orgentity_x_study src;

