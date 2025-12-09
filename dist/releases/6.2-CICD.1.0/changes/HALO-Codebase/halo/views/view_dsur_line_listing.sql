-- liquibase formatted sql
-- changeset HALO:1764329049377 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_dsur_line_listing.sql
-- sqlcl_snapshot src/database/halo/views/view_dsur_line_listing.sql:null:2d6b7f5bd1a186010f29e5a983286cff67c03034:create

create or replace force editionable view halo.view_dsur_line_listing (
    "Master ID",
    "Case number",
    "Case seriousness",
    "Blinding status",
    "Country",
    "Source",
    "Study ID",
    "Age",
    "Sex",
    "Subject number",
    "Product",
    "Form",
    "Route",
    "Dose and Frequency",
    "Dates of treatment",
    "Duration",
    "Event onset date",
    "Event preferred term",
    "Event seriousness",
    "Listedness",
    "Causality",
    "Outcome",
    "Case Receipt date",
    soc,
    product_id,
    "Blinded",
    "Date of Birth",
    "Action taken",
    "AE Verbatim (reported)",
    "Event stop date",
    "Event LLT term",
    "Age group",
    "Case Receive date",
    "Study type",
    "Intensity",
    eudract_no,
    drug_adm_to_event_interval,
    susar,
    company_comment,
    "Causality (Reporter)",
    "Causality (Worst case)"
) as
    select
        "Master ID",
        "Case number",
        "Case seriousness",
        "Blinding status",
        "Country",
        "Source",
        "Study ID",
        "Age",
        "Sex",
        "Subject number",
        "Product",
        "Form",
        "Route",
        "Dose and Frequency",
        "Dates of treatment",
        "Duration",
        "Event onset date",
        "Event preferred term",
        "Event seriousness",
        "Listedness",
        "Causality",
        "Outcome",
        "Case Receipt date",
        soc,
        product_id,
        "Blinded",
        "Date of Birth",
        "Action taken",
        "AE Verbatim (reported)",
        "Event stop date",
        "Event LLT term",
        "Age group",
        "Case Receive date",
        "Study type",
        "Intensity",
        eudract_no,
        drug_adm_to_event_interval,
        case
            when "Event seriousness" is not null
                 and ( "Causality" = 'Reasonable possibility'
                       or "Causality (Reporter)" = 'Reasonable possibility' )
                 and "Listedness" = 'Unlisted' then
                '*'
            else
                ' '
        end susar,
        company_comment,
        "Causality (Reporter)",
        case
            when "Causality (Reporter)" = 'Reasonable possibility'
                 or "Causality" = 'Reasonable possibility' then
                'Reasonable possibility'
            else
                'No reasonable possibility'
        end "Causality (Worst case)"
    from  
/* MAIN SELECT */
        (
            select
                gm.master_id                                                                                                                              "Master ID"
                ,
                c_1_1                                                                                                                                     "Case number"
                ,
                case_ser_calculated                                                                                                                       "Case seriousness"
                ,
                view_gom_e2br3_g_k.g_k_2_5                                                                                                                "Blinding status"
                ,
                nvl(view_gom_e2br3_e.e_i_9, '-')                                                                                                          "Country"
                ,
                c_1_3                                                                                                                                     "Source"
                ,
                c_5_3                                                                                                                                     "Study ID"
                ,
                case
                    when d_2_2a is not null then -- Age  
                        d_2_2a
                        || ' '
                        || d_2_2b
                    when d_2_2_1a is not null then -- Gestation period  
                        d_2_2_1a
                        || ' '
                        || d_2_2_1b
                    when d_2_3 is not null then -- Age group  
                        d_2_3
                end                                                                                                                                       "Age"
                ,
                d_5                                                                                                                                       "Sex"
                ,
                d_1_1_4                                                                                                                                   "Subject number"
                ,
                case
                    when g_k_2_5 = 'Yes' then
                        'BLINDED'
                    else
                        (
                            select
                                product
                            from
                                view_products
                            where
                                product_id = view_gom_e2br3_g_k.product_id
                        )
                end                                                                                                                                       "Product"
                ,
                case
                    when g_k_2_5 = 'Yes' then
                        'BLINDED'
                    else
                        (
                            select
                                listagg(g_k_4_r_9_1, ', ')
                            from
                                view_gom_e2br3_g_k_4_r
                            where
                                    view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                        )
                end                                                                                                                                       "Form"
                ,
                case
                    when g_k_2_5 = 'Yes' then
                        'BLINDED'
                    else
                        (
                            select
                                listagg(nvl(g_k_4_r_10_1_codelist, g_k_4_r_10_1),
                                        ', ')
                            from
                                view_gom_e2br3_g_k_4_r
                            where
                                    view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                        )
                end                                                                                                                                       "Route"
                ,
                case
                    when g_k_2_5 = 'Yes' then
                        'BLINDED'
                    else
                        (
                            select
                                listagg(g_k_4_r_1a
                                        || decode(g_k_4_r_1b, null, null, ' ')
                                        || g_k_4_r_1b
                                        || decode(g_k_4_r_2, null, null, ' ')
                                        || g_k_4_r_2
                                        || decode(g_k_4_r_3, null, null, ' ')
                                        || g_k_4_r_3,
                                        ', ')
                            from
                                view_gom_e2br3_g_k_4_r
                            where
                                    view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                                and view_gom_e2br3_g_k_4_r.revision = gm.revision
                                and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                        )
                end                                                                                                                                       "Dose and Frequency"
                ,
                (
                    select
                        listagg(g_k_4_r_4
                                || decode(g_k_4_r_5, null, null, ' to ' || g_k_4_r_5),
                                ', ')
                    from
                        view_gom_e2br3_g_k_4_r
                    where
                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                )                                                                                                                                         "Dates of treatment"
                ,
                (
                    select
                        listagg(g_k_4_r_6a
                                || decode(g_k_4_r_6b, null, null, ' ' || g_k_4_r_6b),
                                ', ')
                    from
                        view_gom_e2br3_g_k_4_r
                    where
                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                )                                                                                                                                         "Duration"
                ,
                view_gom_e2br3_e.e_i_4                                                                                                                    "Event onset date"
                ,
                (
                    select
                        pt_name
                        || ' ('
                        || pt_code
                        || ')'
                    from
                        meddra_pref_term
                    where
                        pt_code = view_gom_e2br3_e.pt_code
                )                                                                                                                                         "Event preferred term"
                ,
                trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                      || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                      || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,', '')
                                                      || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                      || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,', '') || decode
                                                      (e_i_3_2f, 'Yes', ' Other Medically Important Condition,', ''))) as "Event seriousness"
                                                      ,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness                                                                                             "Listedness"
                ,
                case
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                        'Reasonable possibility'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 2 then
                        'No reasonable possibility'
                    else
                        'Unknown'
                end                                                                                                                                       "Causality"
                ,
                e_i_7                                                                                                                                     "Outcome"
                ,
                c_1_4                                                                                                                                     "Case Receipt date"
                ,
                (
                    select
                        soc_name
                        || ' ('
                        || soc_code
                        || ')'
                    from
                        meddra_soc_term
                    where
                        soc_code = view_gom_e2br3_e.soc_code
                )                                                                                                                                         soc
                ,
                view_gom_e2br3_g_k.product_id                                                                                                             product_id
                ,
                g_k_2_5                                                                                                                                   "Blinded"
                ,
                d_2_1                                                                                                                                     "Date of Birth"
                ,
                g_k_8                                                                                                                                     "Action taken"
                ,
                view_gom_e2br3_e.e_i_1_2                                                                                                                  "AE Verbatim (reported)"
                ,
                e_i_5                                                                                                                                     "Event stop date"
                ,
                e_i_2_1b                                                                                                                                  "Event LLT term"
                ,
                d_2_3                                                                                                                                     "Age group"
                ,
                c_1_5                                                                                                                                     "Case Receive date"
                ,
                c_5_4                                                                                                                                     "Study type"
                ,
                e_i_intensity                                                                                                                             "Intensity"
                ,
                c_5_1_r_1                                                                                                                                 eudract_no
                ,
                case
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a is null then
                        '-'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 60    then
                        view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a || ' seconds'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 3600  then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 60), 1)
                        || ' minutes'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 86400 then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 3600), 1)
                        || ' hours'
                    when view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a < 86400 then
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 3600), 1)
                        || ' hours'
                    else
                        round((view_gom_e2br3_g_k_9_i.g_k_9_i_3_1a / 86400), 1)
                        || ' days'
                end                                                                                                                                       drug_adm_to_event_interval
                ,
                h_4                                                                                                                                       company_comment
                ,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1 then
                        'Reasonable possibility'
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 2 then
                        'No reasonable possibility'
                    else
                        'Unknown'
                end                                                                                                                                       "Causality (Reporter)"
            from
                gom_process_master gm
                left join gom_e2br3_c_5_1_r on gom_e2br3_c_5_1_r.master_id = gm.master_id
                                               and gom_e2br3_c_5_1_r.revision = gm.revision
                                               and c_5_1_r_2 = 'EU' 
      /* If multiple causality assessments, then take max - that will result in worst case (Reasaonable possibility > Not Reasonable possibility) */
                join (
                    select
                        g_k_9_i_3_1a,
                        g_k_9_i_2_r_3_eu,
                        g_k_9_i_2_r_listedness,
                        master_id,
                        revision,
                        product_id,
                        event_id
                    from
                        view_gom_e2br3_g_k_9_i
                    where
                        as_determined = 1
                )                  view_gom_e2br3_g_k_9_i /* Determined causality */
                left join view_gom_e2br3_g_k on view_gom_e2br3_g_k.master_id = view_gom_e2br3_g_k_9_i.master_id
                                                and view_gom_e2br3_g_k.revision = view_gom_e2br3_g_k_9_i.revision
                                                and view_gom_e2br3_g_k.id = view_gom_e2br3_g_k_9_i.product_id
                                                and view_gom_e2br3_g_k.g_k_1 = 'Suspect'
                left join view_gom_e2br3_e on view_gom_e2br3_e.master_id = view_gom_e2br3_g_k_9_i.master_id
                                              and view_gom_e2br3_e.revision = view_gom_e2br3_g_k_9_i.revision
                                              and view_gom_e2br3_e.id = view_gom_e2br3_g_k_9_i.event_id
                left join (
                    select
                        g_k_9_i_3_1a,
                        g_k_9_i_2_r_3_eu,
                        g_k_9_i_2_r_listedness,
                        master_id,
                        revision,
                        product_id,
                        event_id
                    from
                        view_gom_e2br3_g_k_9_i
                    where
                        as_reported = 1
                )                  view_gom_e2br3_g_k_9_i_reported /* Reported causality */ on view_gom_e2br3_g_k_9_i_reported.master_id = view_gom_e2br3_g_k_9_i.master_id
                                                     and view_gom_e2br3_g_k_9_i_reported.revision = view_gom_e2br3_g_k_9_i.revision
                                                     and view_gom_e2br3_g_k_9_i_reported.event_id = view_gom_e2br3_g_k_9_i.event_id
                                                     and view_gom_e2br3_g_k_9_i_reported.product_id = view_gom_e2br3_g_k_9_i.product_id
                                                     on view_gom_e2br3_g_k_9_i.master_id = gm.master_id
                                                                                                                                        and
                                                                                                                                        view_gom_e2br3_g_k_9_i.revision = gm.revision
                left join view_gom_e2br3_d on view_gom_e2br3_d.master_id = gm.master_id
                                              and view_gom_e2br3_d.revision = gm.revision
                join view_gom_e2br3_c on view_gom_e2br3_c.master_id = gm.master_id
                                         and view_gom_e2br3_c.revision = gm.revision
                left join view_gom_e2br3_h on view_gom_e2br3_h.master_id = gm.master_id
                                              and view_gom_e2br3_h.revision = gm.revision
            where
                    nvl(gm.master_deactivated, 0) = 0
                and gm.current_revision = 1
                and gm.master_wf_id = 901
        );

