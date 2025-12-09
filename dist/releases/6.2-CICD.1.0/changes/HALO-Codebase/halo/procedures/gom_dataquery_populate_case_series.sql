-- liquibase formatted sql
-- changeset HALO:1764246471710 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dataquery_populate_case_series.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dataquery_populate_case_series.sql:null:0645d34eff14b6569c3f2d94e24bc68ab98b2864:create

create or replace procedure halo.gom_dataquery_populate_case_series (
    p_wf_task_instance_id in number
) is
   ------------------------------------------------
   -- Purpose:            This procedure populates the data query case series based on the filters setup on page 143
   -- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation
   -- Version:            1.0, 2023-01-11
   -- Changes:            1.0, Created (PSP, https://insife.atlassian.net/browse/HLP-3342)
   --

   --------------------------------------------------------------------------------------------------------------
   --                     OBS - warning!!:    This procedure is no longer current and should not be used going forward
   --------------------------------------------------------------------------------------------------------------

   ------------------------------------------------
    l_master_id     number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision      number := gom_current_prec_revision(l_master_id);
    l_meddraversion varchar2(10) := gom_get_common_profile_value('Dictionaries', 'MedDRA version');
begin
   -- Clear existing series (current revision only)
    delete from mart_dataquery_case_series
    where
            run_master_id = l_master_id
        and run_revision = l_revision;

   -- Generate new case series
    insert into mart_dataquery_case_series (
        run_master_id,
        run_revision,
        case_master_id,
        case_revision,
        comments,
        category
    )
        select distinct
            l_master_id,
            l_revision,
            master_id,
            revision,
            null,
            null
        from
            (
                select
                    main.master_id,
                    main.c_1_3_source,
                    main.c_1_4_case_receipt_date,
                    to_date(main.c_1_4_case_receipt_date, 'YYYYMMDD')                      c_1_4_case_receipt_date_dt_format,
                    main.c_5_3_study_id,
                    main.case_ser_calculated,
                    decode(main.e_i_3_2_event_seriousness, null, 'Non-serious', 'Serious') evt_ser_calculated,
                    main.product_id,
                    main.g_k_2_5_product,
                    main.g_k_2_5_blinded,
                    view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu                                g_k_9_i_2_r_3_eu_causality,
                    view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu                       g_k_9_i_2_r_3_eu_reported_causality,
                    case
                        when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                             or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                            1
                        else
                            2
                    end                                                                    g_k_9_i_2_r_3_eu_worst_causality,
                    main.e_i_3_2a                                                          e_i_3_2a_serious_death,
                    main.e_i_3_2b                                                          e_i_3_2b_serious_lt,
                    main.e_i_3_2c                                                          e_i_3_2c_serious_hosp,
                    main.e_i_3_2d                                                          e_i_3_2d_serious_disabling,
                    main.e_i_3_2e                                                          e_i_3_2e_serious_congenital_anomaly,
                    main.e_i_3_2f                                                          e_i_3_2f_other,
                    main.pt_code                                                           event_pt_code,
                    main.llt_code                                                          event_llt_code,
                    main.revision,
                    main.g_k_1_product_role,
                    main.event_id,
                    main.substance_id
                from   /* MAIN SELECT */
                    (
                        select
                            gm.master_id                                                                                                                              master_id
                            ,
                            case_ser_calculated                                                                                                                       case_ser_calculated
                            ,
                            nvl(e.e_i_9, '-')                                                                                                                         e_i_9_country
                            ,
                            c_1_3                                                                                                                                     c_1_3_source
                            ,
                            c_5_3                                                                                                                                     c_5_3_study_id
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
                                            product_id = g.id
                                    )  --product_id)
                            end                                                                                                                                       g_k_2_5_product
                            ,
                            trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                                  || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                                  || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,', ''
                                                                  )
                                                                  || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                                  || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,', ''
                                                                  ) || decode(e_i_3_2f, 'Yes', ' Other Medically Important Condition,'
                                                                  , ''))) as e_i_3_2_event_seriousness,
                            c_1_4                                                                                                                                     c_1_4_case_receipt_date
                            ,
                            g.id                                                                                                                                      product_id
                            ,
                            g_k_2_5                                                                                                                                   g_k_2_5_blinded
                            ,
                            e.e_i_3_2a,
                            e.e_i_3_2b,
                            e.e_i_3_2c,
                            e.e_i_3_2d,
                            e.e_i_3_2e,
                            e.e_i_3_2f,
                            e.llt_code,
                            e.pt_code,
                            gm.revision,
                            e.id                                                                                                                                      event_id
                            ,
                            g.id                                                                                                                                      prod_id
                            ,
                            g.g_k_1                                                                                                                                   g_k_1_product_role
                            ,
                            (
                                select
                                    listagg(x.keyword, ', ' on overflow truncate)
                                from
                                    gom_process_master_x_keywords x
                                where
                                        x.master_id = gm.master_id
                                    and x.context = 'CLASSIFICATION'
                            )                                                                                                                                         classifications
                            ,
                            (
                                select
                                    ing.mpd_substance_id substance_id
                                from
                                         view_products p
                                    join mpd_mp        mp on mp.master_id = p.product_id
                                                      and mp.revision = p.revision
                                    join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                                    join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                where
                                    p.product_id = g.id
                            )                                                                                                                                         substance_id
                        from
                            gom_process_master gm
                            left join gom_e2br3_c_5_1_r on gom_e2br3_c_5_1_r.master_id = gm.master_id
                                                           and gom_e2br3_c_5_1_r.revision = gm.revision
                                                           and c_5_1_r_2 = 'EU'
                            left join gom_e2br3_g_k      g on g.master_id = gm.master_id
                                                         and g.revision = gm.revision
                                                         and g_k_1 in ( 'Suspect', 'Drug Not Administered', 'Interacting' )
                            left join view_gom_e2br3_e   e on e.master_id = gm.master_id
                                                            and e.revision = gm.revision
                            left join gom_e2br3_d        d on d.master_id = gm.master_id
                                                       and d.revision = gm.revision
                            join gom_e2br3_c        c on c.master_id = gm.master_id
                                                  and c.revision = gm.revision
                            left join gom_e2br3_h        h on h.master_id = gm.master_id
                                                       and h.revision = gm.revision
                        where
                                nvl(gm.master_deactivated, 0) = 0
                            and gm.master_wf_id = 901/* No current revision join - instead we find the LATEST revision matching the data criteria */
                    ) main
                     /* If multiple causality assessments, then take max - that will result in worst case (Reasaonable possibility > Not Reasonable possibility) */
                     /* Determined causality - Default to determined if no causality source is defined */
                    left join (
                        select
                            g_k_9_i_3_1a,
                            g_k_9_i_2_r_3,
                            g_k_9_i_2_r_listedness,
                            g_k_9_i_2_r_3_eu,
                            master_id,
                            revision,
                            product_id,
                            event_id,
                            ae_rechallenge,
                            ae_dechallenge
                        from
                            view_gom_e2br3_g_k_9_i
                        where
                            nvl(as_reported, 0) = 0
                    ) view_gom_e2br3_g_k_9_i on main.prod_id = view_gom_e2br3_g_k_9_i.product_id
                                                and main.event_id = view_gom_e2br3_g_k_9_i.event_id
                                                and main.master_id = view_gom_e2br3_g_k_9_i.master_id
                                                and main.revision = view_gom_e2br3_g_k_9_i.revision
                     /* Reported causality */
                    left join (
                        select
                            g_k_9_i_3_1a,
                            g_k_9_i_2_r_3,
                            g_k_9_i_2_r_listedness,
                            g_k_9_i_2_r_3_eu,
                            master_id,
                            revision,
                            product_id,
                            event_id
                        from
                            view_gom_e2br3_g_k_9_i
                        where
                            as_reported = 1
                    ) view_gom_e2br3_g_k_9_i_reported on main.prod_id = view_gom_e2br3_g_k_9_i_reported.product_id
                                                         and main.event_id = view_gom_e2br3_g_k_9_i_reported.event_id
                                                         and main.master_id = view_gom_e2br3_g_k_9_i_reported.master_id
                                                         and main.revision = view_gom_e2br3_g_k_9_i_reported.revision
            ) outermain
        where
            ( ( outermain.master_id, outermain.revision ) in (
                select
                    c.master_id, c.revision
                from
                         view_gom_e2br3_c c
                    join gom_process_child  dsur_conf on dsur_conf.child_current_revision = 1
                                                        and dsur_conf.page_id = 143
                                                        and dsur_conf.child_id = l_master_id
                                                        and child_revision = l_revision
                    join gom_process_master gm on c.revision = gm.revision
                                                  and c.master_id = gm.master_id
                                                  and nvl(gm.master_deactivated, 0) = 0
                                                  and gm.revision = (
                        select
                            max(revision)
                        from
                            gom_e2br3_c l
                        where
                                l.master_id = gm.master_id
                                /* Date selection */
                            and to_date(c_1_4, 'YYYYMMDD') >= dsur_conf.child_date_1
                            and to_date(c_1_4, 'YYYYMMDD') <= dsur_conf.child_date_2
                            and ( to_date(c_1_4, 'YYYYMMDD') >= dsur_conf.child_date_3
                                  or dsur_conf.child_date_3 is null )
                    )
                            -- DLP filter
                                                  and ( nvl(gm.master_approved_revision, 0) = 1
                                                        or nvl(dsur_conf.child_num_30, 0) = 0 )
                where
                    ( dsur_conf.child_char255_20 is null
                      or g_k_1_product_role in (
                        select
                            regexp_substr(dsur_conf.child_char255_20, '[^:]+', 1, level)
                        from
                            dual
                        connect by
                            regexp_substr(dsur_conf.child_char255_20, '[^:]+', 1, level) is not null
                    ) )
                    and    /* Blinding */ ( ( outermain.g_k_2_5_blinded = 'Yes'
                            and dsur_conf.child_char255_22 = 1 )
                          or ( nvl(outermain.g_k_2_5_blinded, 'No') != 'Yes' ) )
                    and    /* Report type */ ( dsur_conf.child_char255_21 is null
                          or c_1_3_source in (
                        select
                            regexp_substr(dsur_conf.child_char255_21, '[^:]+', 1, level)
                        from
                            dual
                        connect by
                            regexp_substr(dsur_conf.child_char255_21, '[^:]+', 1, level) is not null
                    ) )
                    and ( ( substance_id in (/* Substance filters */
                        select
                            regexp_substr(dsur_conf.child_char4000_6, '[^:]+', 1, level)
                        from
                            dual
                        connect by
                            regexp_substr(dsur_conf.child_char4000_6, '[^:]+', 1, level) is not null
                    ) )
                          or dsur_conf.child_char4000_6 is null )
                    and (/* Product filter */ ( product_id in (
                        select
                            regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level)
                        from
                            dual
                        connect by
                            regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level) is not null
                    ) )
                          or dsur_conf.child_char4000_1 is null )
                  /* Study selection */
                    and ( ( outermain.c_5_3_study_id in (
                        select
                            regexp_substr(dsur_conf.child_char255_1, '[^:]+', 1, level)
                        from
                            dual
                        connect by
                            regexp_substr(dsur_conf.child_char255_1, '[^:]+', 1, level) is not null
                    ) )
                          or dsur_conf.child_char255_1 is null )
                  /* Reported causality */
                    and ( dsur_conf.child_char255_6 is null
                          or outermain.g_k_9_i_2_r_3_eu_reported_causality = dsur_conf.child_char255_6 )
                  /* Determined causality */
                    and ( dsur_conf.child_char255_8 is null
                          or outermain.g_k_9_i_2_r_3_eu_causality = dsur_conf.child_char255_8 )
                  /* Causality worst */
                    and ( dsur_conf.child_char255_9 is null
                          or outermain.g_k_9_i_2_r_3_eu_worst_causality = dsur_conf.child_char255_9 )
                  /* Listedness */
                    and ( dsur_conf.child_char255_10 is null
                          or exists (
                        select
                            1
                        from
                            gom_event_listedness l
                        where
                                l.master_id = c.master_id
                            and l.revision = c.revision
                            and ( l.assessment = to_number(dsur_conf.child_char255_10)
                                  and l.event_id = to_number(outermain.event_id)
                                  and l.product_id = to_number(outermain.product_id) )
                            and l.datasheet_name = nvl(dsur_conf.child_char255_18, l.datasheet_name)
                    ) )
                    and    /* MedDRA - Event*/ ( dsur_conf.child_char255_5 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'I'                            /* Include */
                        where
                                x.current_revision = 1
                            and nvl(master_deactivated, 0) = 0
                            and c.meddra_llt_code = nvl(event_llt_code, -1)
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level) is not null
                            )
                    ) > 0 )
                    and    /* MedDRA - Event Exclude */ ( dsur_conf.child_char255_5 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'E'                            /* Include */
                        where
                                x.current_revision = 1
                            and nvl(master_deactivated, 0) = 0
                            and c.meddra_llt_code = nvl(event_llt_code, -1)
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level) is not null
                            )
                    ) = 0 )
                    and    /* MedDRA query - Med history */ ( dsur_conf.child_char255_7 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'I'                            /* Include */
                        where
                            c.meddra_llt_code in (
                                select
                                    r.llt_code
                                from
                                    view_gom_e2br3_d_7_1_r r
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level) is not null
                            )
                    ) > 0 )
                    and    /* MedDRA query - Med history Exclude */ ( dsur_conf.child_char255_7 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'E'                            /* Exclude */
                        where
                            c.meddra_llt_code in (
                                select
                                    r.llt_code
                                from
                                    view_gom_e2br3_d_7_1_r r
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level) is not null
                            )
                    ) = 0 )
                    and    /* MedDRA query - Death cause - Reported */ ( dsur_conf.child_char255_23 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'I'                            /* Include */
                        where
                            c.meddra_llt_code in (
                                select
                                    m.llt_code
                                from
                                         meddra_low_level_term m
                                    join gom_e2br3_d_9_2_r r on r.d_9_2_r_1b = m.llt_code
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                                    and m.meddra_version = l_meddraversion
                                    and m.language_code = 'EN'
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level) is not null
                            )
                    ) > 0 )
                    and    /* MedDRA query - Death cause - Reported Exclude */ ( dsur_conf.child_char255_23 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'E'                            /* Exclude */
                        where
                            c.meddra_llt_code in (
                                select
                                    m.llt_code
                                from
                                         meddra_low_level_term m
                                    join gom_e2br3_d_9_2_r r on r.d_9_2_r_1b = m.llt_code
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                                    and m.meddra_version = l_meddraversion
                                    and m.language_code = 'EN'
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level) is not null
                            )
                    ) = 0 )
                    and    /* MedDRA query - Death cause - Determined */ ( dsur_conf.child_char255_24 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'I'                            /* Include */
                        where
                            c.meddra_llt_code in (
                                select
                                    m.llt_code
                                from
                                         meddra_low_level_term m
                                    join gom_e2br3_d_9_4_r r on r.d_9_4_r_1b = m.llt_code
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                                    and m.meddra_version = l_meddraversion
                                    and m.language_code = 'EN'
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level) is not null
                            )
                    ) > 0 )
                    and    /* MedDRA query - Death cause - Determined Exclude */ ( dsur_conf.child_char255_24 is null
                          or (
                        select
                            count(1)
                        from
                                 gom_process_master x
                            join meddra_x_collection c on c.collection_id = x.master_id
                                                          and c.collection_revision = x.revision
                                                          and c.selection_type = 'E'                            /* Exclude */
                        where
                            c.meddra_llt_code in (
                                select
                                    m.llt_code
                                from
                                         meddra_low_level_term m
                                    join gom_e2br3_d_9_4_r r on r.d_9_4_r_1b = m.llt_code
                                where
                                        r.master_id = gm.master_id
                                    and r.revision = gm.revision
                                    and m.meddra_version = l_meddraversion
                                    and m.language_code = 'EN'
                            )
                            and x.master_id in (
                                select
                                    regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level) is not null
                            )
                    ) = 0 )
                    and    /* Classifications - include */ ( dsur_conf.child_char4000_5 is null
                          or (
                        select
                            count(1)
                        from
                            gom_process_master_x_keywords x
                        where
                                x.master_id = gm.master_id
                            and ( context = 'CLASSIFICATION'
                                  or context = 'TAGS' )
                            and x.keyword in (
                                select
                                    regexp_substr(dsur_conf.child_char4000_5, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char4000_5, '[^:]+', 1, level) is not null
                            )
                    ) > 0 )
                    and    /* Classifications - exclude */ ( dsur_conf.child_char4000_7 is null
                          or (
                        select
                            count(1)
                        from
                            gom_process_master_x_keywords x
                        where
                                x.master_id = gm.master_id
                            and ( context = 'CLASSIFICATION'
                                  or context = 'TAGS' )
                            and x.keyword in (
                                select
                                    regexp_substr(dsur_conf.child_char4000_7, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(dsur_conf.child_char4000_7, '[^:]+', 1, level) is not null
                            )
                    ) = 0 )
                    and (/* Event seriousness - Death */ ( e_i_3_2a_serious_death = dsur_conf.child_char255_11 )
                  /* Event seriousness - LT */
                          or ( e_i_3_2b_serious_lt = dsur_conf.child_char255_12 )
                  /* Event seriousness - Hosp */
                          or ( e_i_3_2c_serious_hosp = dsur_conf.child_char255_13 )
                  /* Event seriousness - Disable */
                          or ( e_i_3_2d_serious_disabling = dsur_conf.child_char255_14 )
                  /* Event seriousness - Congenital */
                          or ( e_i_3_2e_serious_congenital_anomaly = dsur_conf.child_char255_15 )
                  /* Event seriousness - Other */
                          or ( e_i_3_2f_other = dsur_conf.child_char255_16 )
                  /* Nonserious */
                  /* Nonserious */
                          or ( evt_ser_calculated = dsur_conf.child_char255_17 ) )
                  -- Invalid cases
                    and (-- Include invalid checked
                     nvl(dsur_conf.child_num_20, 0) = 1
                  -- Case is not invalid
                          or not exists (
                        select
                            1
                        from
                            gom_process_master_x_keywords x
                        where
                                x.master_id = gm.master_id
                            and x.context = 'CLASSIFICATION'
                            and x.keyword = 'Non-valid'
                    ) )
            ) );

   -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'Case series updated',
        p_pending_jobs => 0
    );

   -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to update case series ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/

