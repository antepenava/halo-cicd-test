-- liquibase formatted sql
-- changeset HALO:1764329028796 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_combination_product_line_listing.sql
-- sqlcl_snapshot src/database/halo/views/view_combination_product_line_listing.sql:null:fd1be1dfc169ba8509b943ccc85c183e033910c9:create

create or replace force editionable view halo.view_combination_product_line_listing (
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
    "Product Blinded",
    "FDA Device Codes",
    "Common device name",
    "Malfunction",
    "Expedite criteria"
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
        "Case Receipt date (latest)",
        soc,
        product_id,
        "Blinded",
        "FDA Device Codes",
        "Common device name",
        "Malfunction",
        "Expedite criteria"
    from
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
                view_gom_e2br3_e.e_i_9                                                                                                                    "Country"
                ,
                c_1_3                                                                                                                                     "Source"
                ,
                c_5_2                                                                                                                                     "Study ID"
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
                (
                    select
                        listagg(g_k_4_r_9_1, ', ')
                    from
                        view_gom_e2br3_g_k_4_r
                    where
                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                )                                                                                                                                         "Form"
                ,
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
                )                                                                                                                                         "Route"
                ,
                (
                    select
                        listagg(g_k_4_r_1a
                                || ' '
                                || g_k_4_r_1b
                                || ' '
                                || g_k_4_r_2
                                || ' '
                                || g_k_4_r_3, ', ')
                    from
                        view_gom_e2br3_g_k_4_r
                    where
                            view_gom_e2br3_g_k_4_r.master_id = gm.master_id
                        and view_gom_e2br3_g_k_4_r.revision = gm.revision
                        and view_gom_e2br3_g_k_4_r.product_id = view_gom_e2br3_g_k.id
                )                                                                                                                                         "Dose and Frequency"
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
                e_i_2_1b_pt                                                                                                                               "Event preferred term"
                ,
                trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                      || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                      || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,', '')
                                                      || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                      || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,', '') || decode
                                                      (e_i_3_2f, 'Yes', ' Other Medically Important Condition,', ''))) as "Event seriousness"
                                                      ,
                g_k_9_i_2_r_listedness                                                                                                                    "Listedness"
                ,
                g_k_9_i_2_r_3                                                                                                                             "Causality"
                ,
                e_i_7                                                                                                                                     "Outcome"
                ,
                c_1_4                                                                                                                                     "Case Receipt date (latest)"
                ,
                e_i_2_1b_soc                                                                                                                              soc
                ,
                view_gom_e2br3_g_k.product_id                                                                                                             product_id
                ,
                g_k_2_5                                                                                                                                   "Blinded"
                ,
                fda_codes.codes                                                                                                                           "FDA Device Codes"
                ,
                view_gom_e2bfda_b_4_k_20.b_4_k_20_fda_2                                                                                                   as
                "Common device name",
                view_gom_e2bfda_b_4_k_20.b_4_k_20_fda_17                                                                                                  as
                "Malfunction",
                view_gom_e2br3_c.c_1_7                                                                                                                    "Expedite criteria"
            from
                     gom_process_master gm
                join view_gom_e2br3_g_k_9_i
                left join view_gom_e2br3_g_k on view_gom_e2br3_g_k.master_id = view_gom_e2br3_g_k_9_i.master_id
                                                and view_gom_e2br3_g_k.revision = view_gom_e2br3_g_k_9_i.revision
                                                and view_gom_e2br3_g_k.id = view_gom_e2br3_g_k_9_i.product_id
                                                and view_gom_e2br3_g_k.g_k_1 = 'Suspect'
                left join view_gom_e2bfda_b_4_k_20 on view_gom_e2bfda_b_4_k_20.master_id = view_gom_e2br3_g_k.master_id
                                                      and view_gom_e2bfda_b_4_k_20.revision = view_gom_e2br3_g_k.revision
                                                      and view_gom_e2bfda_b_4_k_20.product_id = view_gom_e2br3_g_k.id
                left join (
                    select
                        listagg(b_4_k_20_fda_19_1b, ', ') codes,
                        master_id,
                        product_id,
                        revision
                    from
                        view_gom_e2bfda_b_4_k_20_fda_19_r
                    group by
                        master_id,
                        product_id,
                        revision
                ) fda_codes on fda_codes.master_id = view_gom_e2br3_g_k.master_id
                               and fda_codes.revision = view_gom_e2br3_g_k.revision
                               and fda_codes.product_id = view_gom_e2br3_g_k.id
                left join view_gom_e2br3_e on view_gom_e2br3_e.master_id = view_gom_e2br3_g_k_9_i.master_id
                                              and view_gom_e2br3_e.revision = view_gom_e2br3_g_k_9_i.revision
                                              and view_gom_e2br3_e.id = view_gom_e2br3_g_k_9_i.event_id on view_gom_e2br3_g_k_9_i.master_id = gm.master_id
                                                                                                           and view_gom_e2br3_g_k_9_i.revision = gm.revision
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

