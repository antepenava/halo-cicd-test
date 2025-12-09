-- liquibase formatted sql
-- changeset HALO:1764329063073 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_128_organizational_entities.sql
-- sqlcl_snapshot src/database/halo/views/view_page_128_organizational_entities.sql:null:72b65061c5921dc1ee9a9fe8c409a223e2bfaf71:create

create or replace force editionable view halo.view_page_128_organizational_entities (
    master_id,
    revision,
    current_revision,
    no_sdea_required,
    no_sdea_required_provide_rationale,
    agreement_owned_by,
    agreement_owner,
    reporting_destination,
    address,
    post#,
    city,
    state,
    country,
    office_phone,
    "24_HOUR_CONTACT",
    fax,
    main_contact_name,
    mailbox_marketed,
    mailbox_clinical,
    mailbox_other,
    other_contacts_notes,
    url_organiztional_webpage,
    e2b_identifier,
    e2b_type,
    e2b_organization,
    e2b_department,
    e2b_title,
    e2b_givenname,
    e2b_middlename,
    e2b_familyname,
    e2b_street_address,
    e2b_state,
    e2b_city,
    e2b_postcode,
    e2b_countrycode,
    e2b_telephone,
    e2b_telephone_extension,
    e2b_telephone_countrycode,
    e2b_fax,
    e2b_fax_extension,
    e2b_fax_countrycode,
    e2b_emailaddress,
    outb_file_prefix
) as
    select
        go.orgentities_id                                as master_id,
        go.revision                                      as revision,
        go.current_revision                              as current_revision,
        gom_decode_yesno(go.orgentities_no_agreement)    as no_sdea_required,
        go.orgentities_no_agreement_desc                 as no_sdea_required_provide_rationale,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval1 = go.orgentities_agreement_owner_ty
        )                                                as agreement_owned_by,
        (
            select
                master_title
            from
                view_gom_orgentities
            where
                master_id = go.orgentities_agreement_owner
        )                                                as agreement_owner,
        gom_decode_yesno(go.orgentities_rep_destination) as reporting_destination,
        go.orgentities_address                           as address,
        go.orgentities_postal                            as post#,
        go.orgentities_city                              as city,
        go.orgentities_state                             as state,
        (
            select
                territory
            from
                view_territories
            where
                territory_id = go.orgentities_country
        )                                                as country,
        go.orgentities_phone                             as office_phone,
        go.orgentities_24h                               as "24_HOUR_CONTACT",
        go.orgentities_fax                               as fax,
        go.orgentities_name                              as main_contact_name,
        go.orgentities_email                             as mailbox_marketed,
        go.orgentities_email_clin                        as mailbox_clinical,
        go.orgentities_email_other                       as mailbox_other,
        go.orgentities_other_contacts                    as other_contacts_notes,
        go.orgentities_url                               as url_organiztional_webpage,
        go.e2b_identifier                                as e2b_identifier,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 505
                and lv_numval1 = go.e2b_type
        )                                                as e2b_type,
        go.e2b_organization                              as e2b_organization,
        go.e2b_department                                as e2b_department,
        go.e2b_title                                     as e2b_title,
        go.e2b_givenname                                 as e2b_givenname,
        go.e2b_middlename                                as e2b_middlename,
        go.e2b_familyname                                as e2b_familyname,
        go.e2b_streetaddress                             as e2b_street_address,
        go.e2b_state                                     as e2b_state,
        go.e2b_city                                      as e2b_city,
        go.e2b_postcode                                  as e2b_postcode,
        (
            select
                territory
            from
                view_territories
            where
                iso2char = go.e2b_countrycode
        )                                                as e2b_countrycode,
        go.e2b_tel                                       as e2b_telephone,
        go.e2b_telextension                              as e2b_telephone_extension,
        go.e2b_telcountrycode                            as e2b_telephone_countrycode,
        go.e2b_fax                                       as e2b_fax,
        go.e2b_faxextension                              as e2b_fax_extension,
        go.e2b_faxcountrycode                            as e2b_fax_countrycode,
        go.e2b_emailaddress                              as e2b_emailaddress,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 100128
                and lv_numval1 = go.outb_file_prefix_id
        )                                                as outb_file_prefix
    from
        gom_orgentities go;

