-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968833 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_user_other_organizations.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_user_other_organizations.sql:null:7d06794fd75f14b726184bb36a3406b593185c45:create

create or replace force editionable view interface_datamart.vw_gom_user_other_organizations (
    id,
    orgentity_id,
    user_id,
    readonly_ind,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.orgentity_id,
        src.user_id,
        src.readonly_ind,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_other_organizations src;

