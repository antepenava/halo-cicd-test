-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952897 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_primary_source.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_primary_source.sql:null:acd1ec0aa510db325974b48b52e37c01f01dbcd9:create

create or replace force editionable view interface_datamart.vw_adr_primary_source (
    adr_primary_source_id,
    master_id,
    revision,
    seq_num,
    c_2_r_1_1,
    c_2_r_1_1_local,
    c_2_r_1_2,
    c_2_r_1_2_local,
    c_2_r_1_3,
    c_2_r_1_3_local,
    c_2_r_1_4,
    c_2_r_1_4_local,
    c_2_r_2_1,
    c_2_r_2_1_local,
    c_2_r_2_2,
    c_2_r_2_2_local,
    c_2_r_2_3,
    c_2_r_2_4,
    c_2_r_2_4_local,
    c_2_r_2_5,
    c_2_r_2_6,
    c_2_r_2_6_local,
    c_2_r_2_7,
    c_2_r_2_7_local,
    c_2_r_3,
    c_2_r_3_decode,
    c_2_r_4,
    c_2_r_4_decode,
    c_2_r_4_kr_1,
    c_2_r_5,
    reporteremailaddress,
    reporteremailaddress_local,
    othercontact,
    reporter_fax,
    speciality,
    organization_number,
    intermediary_id,
    intermediary_type_id,
    is_reporter_contactable_flag,
    is_reporter_consent_flag,
    is_reporter_contact_fu_flag,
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
    ar_address,
    reporter_id,
    report_media,
    mfr_contacted_flag,
    reporter_institution,
    healthcare_facility_name,
    other_reporter_type_text,
    status_reporter,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_primary_source_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_2_r_1_1,
        src.c_2_r_1_1_local,   -- B5
        src.c_2_r_1_2,
        src.c_2_r_1_2_local,   -- B5
        src.c_2_r_1_3,
        src.c_2_r_1_3_local,   -- B5
        src.c_2_r_1_4,
        src.c_2_r_1_4_local,   -- B5
        src.c_2_r_2_1,
        src.c_2_r_2_1_local,   -- B5
        src.c_2_r_2_2,
        src.c_2_r_2_2_local,   -- B5
        src.c_2_r_2_3,
        src.c_2_r_2_4,
        src.c_2_r_2_4_local,   -- B5
        src.c_2_r_2_5,
        src.c_2_r_2_6,
        src.c_2_r_2_6_local,   -- B5
        src.c_2_r_2_7,
        src.c_2_r_2_7_local,   -- B5
        src.c_2_r_3,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                halo.view_territories vw   -- Exception: use View in HALO
            where
                vw.iso2char = src.c_2_r_3
        )         as c_2_r_3_decode,
        src.c_2_r_4,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 507
                and to_char(lk.lv_numval1) = src.c_2_r_4
        )         as c_2_r_4_decode,
        src.c_2_r_4_kr_1,
        src.c_2_r_5,
        src.reporteremailaddress,
        src.reporteremailaddress_local,   -- B5
        src.othercontact,
        src.reporter_fax,
        src.speciality,
        src.organization_number,
        src.intermediary_id,   -- B3
        src.intermediary_type_id,   -- B2
        src.is_reporter_contactable_flag,   -- B2
        src.is_reporter_consent_flag,   -- B5
        src.is_reporter_contact_fu_flag,   -- B5
        src.is_correspondence_contact_flag,   -- B3
        src.initr_role,   -- B5 ("Added 6.0 Combo")
        src.initr_role_other,   -- B5 ("Added 6.0 Combo")
        src.initr_fac_report_num,   -- B5 ("Added 6.0 Combo")
        src.initr_allow_contact,   -- B5 ("Added 6.0 Combo")
        src.initr_street_num,   -- B5 ("Added 6.0 Combo")
        src.initr_po_box,   -- B5 ("Added 6.0 Combo")
        src.initr_alt_fname,   -- B5 ("Added 6.0 Combo")
        src.initr_alt_lname,   -- B5 ("Added 6.0 Combo")
        src.initr_alt_email,   -- B5 ("Added 6.0 Combo")
        src.initr_alt_phone,   -- B5 ("Added 6.0 Combo")
        src.initr_alt_phone_ext,   -- B5 ("Added 6.0 Combo")
        src.initr_inform_mdso,   -- B5 ("Added 6.0 Combo")
        src.mfr_single_reg_num,   -- B5 ("Added 6.0 Combo")
        src.mfr_address,   -- B5 ("Added 6.0 Combo")
        src.mfr_building_num,   -- B5 ("Added 6.0 Combo")
        src.mfr_org_entity_id,   -- B5 ("Added 6.0 Combo")
        src.ar_single_reg_num,   -- B5 ("Added 6.0 Combo")
        src.ar_building_num,   -- B5 ("Added 6.0 Combo")
        src.ar_address,   -- B5 ("Added 6.0 Combo")
        src.reporter_id,   -- B4
        src.report_media,   -- B4
        src.mfr_contacted_flag,   -- B5
        src.reporter_institution,   -- B5
        src.healthcare_facility_name,   -- B5
        src.other_reporter_type_text,   -- B5
   --SRC.REPT_SENT_REG_AUTH_FLAG,   -- NOT B5???
        src.status_reporter,   -- B5
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_2_r src;

