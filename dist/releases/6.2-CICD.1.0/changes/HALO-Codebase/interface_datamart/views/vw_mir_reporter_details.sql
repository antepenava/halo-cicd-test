-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986334 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_reporter_details.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_reporter_details.sql:null:8b010e02687d0ef425c38a6119d884ce7e480d6d:create

create or replace force editionable view interface_datamart.vw_mir_reporter_details (
    mir_reporter_details_id,
    mir_reporter_details_type_id,
    map_org_entities_id,
    org_name,
    parent_org_name,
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
    phone_extension,
    alt_contact_first_name,
    alt_contact_last_name,
    alt_phone,
    alt_phone_extension,
    alt_email,
    allow_contact_flag,
    inform_mdso_flag,
    inform_mdso_flag_decode,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_reporter_details_id,
        src.mir_reporter_details_type_id,
        src.map_org_entities_id,
        src.org_name,
        src.parent_org_name,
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
        src.phone_extension,
        src.alt_contact_first_name,
        src.alt_contact_last_name,
        src.alt_phone,
        src.alt_phone_extension,
        src.alt_email,
        src.allow_contact_flag,
        src.inform_mdso_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.inform_mdso_flag = lk_flg.yesno_type_id
        )         as inform_mdso_flag_decode,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_reporter_details src;

