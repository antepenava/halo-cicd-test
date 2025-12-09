-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956598 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_agreement_x_org.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_agreement_x_org.sql:null:d03d63a781efb2f453cd0df793128ac40b9a3bd8:create

create or replace force editionable view interface_datamart.vw_gom_agreement_x_org (
    gom_agreement_x_org_id,
    agreement_master_id,
    orgentity_id,
    agreement_revision,
    relation,
    last_modified_date,
    source_rowid
) as
    select
        src.axo_id as gom_agreement_x_org_id,
        src.agreement_master_id,
        src.orgentity_id,
        src.agreement_revision,
        src.relation,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_agreement_x_org src;

