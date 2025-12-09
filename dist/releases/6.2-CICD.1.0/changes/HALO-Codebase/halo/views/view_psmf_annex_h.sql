-- liquibase formatted sql
-- changeset HALO:1764329072602 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_psmf_annex_h.sql
-- sqlcl_snapshot src/database/halo/views/view_psmf_annex_h.sql:null:033a75cf46b25f8d3dcc14af890c9f6fb217ad76:create

create or replace force editionable view halo.view_psmf_annex_h (
    record_id,
    record_title,
    record_type,
    active_ingredients,
    trade_name,
    auth_procedure_details,
    auth_procedure_selected,
    auth_status,
    auth_country_code,
    auth_country_name,
    authorization_number,
    application_number,
    mah,
    sender_local_code,
    parent_product_title,
    parent_family_title,
    license_legal_basis,
    license_application_types,
    auth_jurisdiction,
    license_marketing_status,
    risk_of_supply_shortage_flag,
    risk_of_supply_shortage_comments,
    mpd_mp_license_id,
    whodrug_mpid,
    international_birth_date,
    application_date,
    auth_procedure_start_date,
    auth_procedure_end_date,
    validity_period_start_date,
    validity_period_end_date,
    exclusivity_start_date,
    exclusivity_end_date,
    auth_date,
    first_authorised_date,
    marketing_start_date,
    marketing_stop_date,
    withdrawal_date
) as
    select
        gml.master_id         record_id,
        gml.master_title      record_title,
        (
            select
                type
            from
                view_master_types
            where
                    type_id = gml.master_type
                and wf_id = gml.master_wf_id
        )                     record_type,
        (
            select
                listagg(mpd_s.substance_preferred_name, ', ')
            from
                gom_process_master_linked_records llp,
                gom_process_master                gmp,
                mpd_mp                            mp,
                mpd_mp_pp                         mp_pp,
                mpd_mp_pp_ing                     mp_pp_ing,
                mpd_substance                     mpd_s
            where
                    llp.linked_master_id = gml.master_id
                and llp.master_id = gmp.master_id
                and llp.revision = gmp.revision
                and gmp.current_revision = 1
                and nvl(gmp.master_deactivated, 0) = 0
                and gmp.master_wf_id = 721
                and mp.master_id = gmp.master_id
                and mp.revision = gmp.revision
                and mp_pp.mpd_mp_id = mp.mpd_mp_id
                and mp_pp_ing.mpd_mp_pp_id = mp_pp.mpd_mp_pp_id
                and mp_pp_ing.ingredient_role_id = 1 --Active Ingredient
                and mpd_s.mpd_substance_id = mp_pp_ing.mpd_substance_id
        )                     active_ingredients,
        mpl.trade_name,
        mpl.auth_procedure    auth_procedure_details,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 200
                and lv_numval1 = mpl.auth_procedure_id
        )                     auth_procedure_selected,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 201
                and lv_numval1 = mpl.auth_status_id
        )                     auth_status,
        mpl.auth_country_code auth_country_code,
        (
            select
                territory
            from
                view_territories
            where
                    iso2char = mpl.auth_country_code
                and rownum <= 1
        )                     auth_country_name,
        mpl.auth_num          authorization_number,
        mpl.application_num   application_number,
        (
            select
                orgentity
            from
                view_orgentities_all
            where
                orgentity_id = mpl.mah_org_id
        )                     mah,
        mpl.sender_local_code,
        (
            select
                listagg(gmp.master_title, ', ')
            from
                gom_process_master_linked_records llp,
                gom_process_master                gmp
            where
                    llp.linked_master_id = gml.master_id
                and llp.master_id = gmp.master_id
                and llp.revision = gmp.revision
                and gmp.current_revision = 1
                and nvl(gmp.master_deactivated, 0) = 0
                and gmp.master_wf_id = 721
        )                     parent_product_title,
        (
            select
                listagg(gmf.master_title, ', ')
            from
                gom_process_master_linked_records llp,
                gom_process_master                gmp,
                gom_process_master_linked_records lpf,
                gom_process_master                gmf
            where
                    llp.linked_master_id = gml.master_id
                and llp.master_id = gmp.master_id
                and llp.revision = gmp.revision
                and gmp.current_revision = 1
                and nvl(gmp.master_deactivated, 0) = 0
                and gmp.master_wf_id = 721
                and lpf.linked_master_id = gmp.master_id
                and lpf.master_id = gmf.master_id
                and lpf.revision = gmf.revision
                and gmf.current_revision = 1
                and nvl(gmf.master_deactivated, 0) = 0
                and gmf.master_wf_id = 841
        )                     parent_family_title,
        mpl.legal_basis_id,
        mpl.application_type_id,
        mpl.auth_jurisdiction,
        mpl.marketing_status_id,
        mpl.risk_of_supply_shortage_flag,
        mpl.risk_of_supply_shortage_comments,
        mpl.mpd_mp_license_id,
        mpl.whodrug_mpid,
        mpl.international_birth_date,
        mpl.application_date,
        mpl.auth_procedure_start_date,
        mpl.auth_procedure_end_date,
        mpl.validity_period_start_date,
        mpl.validity_period_end_date,
        mpl.exclusivity_start_date,
        mpl.exclusivity_end_date,
        mpl.auth_date,
        mpl.first_authorised_date,
        mpl.marketing_start_date,
        mpl.marketing_stop_date,
        mpl.withdrawal_date
    from
        gom_process_master gml,
        mpd_mp_license     mpl
    where
            gml.current_revision = 1
        and nvl(gml.master_deactivated, 0) = 0
        and gml.master_wf_id = 801
        and gml.master_id = mpl.master_id (+)
        and gml.revision = mpl.revision (+);

