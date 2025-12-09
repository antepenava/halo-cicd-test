-- liquibase formatted sql
-- changeset HALO:1764329051198 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c_2_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c_2_r.sql:null:1307972940b35b0322df558bbb92273340ff2b74:create

create or replace force editionable view halo.view_gom_e2br3_c_2_r (
    id,
    master_id,
    revision,
    c_2_r_1_1,
    c_2_r_1_2,
    c_2_r_1_3,
    c_2_r_1_4,
    c_2_r_2_1,
    c_2_r_2_2,
    c_2_r_2_3,
    c_2_r_2_4,
    c_2_r_2_5,
    c_2_r_2_6,
    c_2_r_2_7,
    c_2_r_3,
    c_2_r_4,
    c_2_r_5,
    reporteremailaddress,
    othercontact,
    reporter_fax,
    speciality,
    organization_number,
    intermediary_id,
    intermediary_type_id,
    is_reporter_contactable_flag,
    is_correspondence_contact_flag,
    initr_role,
    initr_role_other,
    initr_fac_report_num,
    initr_allow_contact,
    initr_street_num,
    initr_po_box,
    initr_alt_fname,
    initr_alt_lname,
    initr_alt_email,
    initr_alt_phone,
    initr_alt_phone_ext,
    initr_inform_mdso,
    mfr_single_reg_num,
    mfr_address,
    mfr_building_num,
    mfr_org_entity_id,
    ar_single_reg_num,
    ar_building_num,
    ar_address
) as
    select
        id,
        master_id,
        revision,
        c_2_r_1_1,
        c_2_r_1_2,
        c_2_r_1_3,
        c_2_r_1_4,
        c_2_r_2_1,
        c_2_r_2_2,
        c_2_r_2_3,
        c_2_r_2_4,
        c_2_r_2_5,
        c_2_r_2_6,
        c_2_r_2_7,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = c_2_r_3
        )                                      c_2_r_3,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 507
                and to_char(lv_numval1) = c_2_r_4
        ),
            c_2_r_4)                           c_2_r_4,
        decode(c_2_r_5, 1, 'Primary', c_2_r_5) c_2_r_5,
        reporteremailaddress,
        othercontact,
        reporter_fax,
        speciality,
        organization_number,
        intermediary_id,
        intermediary_type_id,
        is_reporter_contactable_flag,
        is_correspondence_contact_flag,
        initr_role,
        initr_role_other,
        initr_fac_report_num,
        initr_allow_contact,
        initr_street_num,
        initr_po_box,
        initr_alt_fname,
        initr_alt_lname,
        initr_alt_email,
        initr_alt_phone,
        initr_alt_phone_ext,
        initr_inform_mdso,
        mfr_single_reg_num,
        mfr_address,
        mfr_building_num,
        mfr_org_entity_id,
        ar_single_reg_num,
        ar_building_num,
        ar_address
    from
        gom_e2br3_c_2_r;

