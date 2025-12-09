-- liquibase formatted sql
-- changeset HALODB:1764329931139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_reporter_details.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_reporter_details.sql:null:e7e200d321881c5fa1b095988e400bd3c652c7a9:create

create or replace force editionable view halodb.vw_mir_reporter_details (
    mir_reporter_details_id,
    org_name,
    single_reg_num,
    contact_first_name,
    contact_last_name,
    address,
    street,
    street_num,
    city,
    country,
    po_box,
    postcode,
    phone,
    fax,
    email_address,
    mir_reporter_details_type_id,
    map_org_entities_id,
    parent_org_name,
    phone_extension,
    alt_phone,
    alt_email,
    alt_phone_extension,
    created_date,
    allow_contact_flag,
    last_modified_date,
    alt_contact_first_name,
    alt_contact_last_name,
    inform_mdso_flag
) as
    select
        src.mir_reporter_details_id,
        src.org_name,
        src.single_reg_num,
        src.contact_first_name,
        src.contact_last_name,
        src.address,
        src.street,
        src.street_num,
        src.city,
        src.country,
        src.po_box,
        src.postcode,
        src.phone,
        src.fax,
        src.email_address,
        src.mir_reporter_details_type_id,
        src.map_org_entities_id,
        src.parent_org_name,
        src.phone_extension,
        src.alt_phone,
        src.alt_email,
        src.alt_phone_extension,
        src.created_date,
        src.allow_contact_flag,
        src.last_modified_date,
        src.alt_contact_first_name,
        src.alt_contact_last_name,
        src.inform_mdso_flag
    from
        halodb.mir_reporter_details src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

