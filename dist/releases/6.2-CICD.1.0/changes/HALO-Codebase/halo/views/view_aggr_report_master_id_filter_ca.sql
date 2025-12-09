-- liquibase formatted sql
-- changeset HALO:1764329025383 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_aggr_report_master_id_filter_ca.sql
-- sqlcl_snapshot src/database/halo/views/view_aggr_report_master_id_filter_ca.sql:null:440808062b480959ea373eb9e6a18a6c30f65c39:create

create or replace force editionable view halo.view_aggr_report_master_id_filter_ca (
    master_id,
    revision,
    prod_id,
    event_id
) as
    with staticvalues as (
        select /*+ materialize */
            case
                when (
                    select
                        child_num_25
                    from
                             gom_process_master
                        join gom_process_child on child_revision = revision
                                                  and child_id = master_id
                                                  and master_id = 34173866  --  v('P119_MASTER_ID')
                                                  and current_revision = 1
                                                  and page_id = 143
                ) = 1 then  
            /* Used config of linked record */
                    (
                        select
                            ( max(m.master_id) )
                        from
                                 gom_process_master m
                            join gom_process_child                 c on c.child_revision = m.revision
                                                        and c.child_id = m.master_id
                                                        and c.page_id = 143 /* Report config record */
                            join gom_process_master_linked_records x on m.master_id = x.master_id
                                                                        and m.revision = x.revision
                                                                        and x.linked_master_id = 34173866  --  v('P119_MASTER_ID')
                                                                        and link_type_id = 4 /* linked record */
                        where
                                m.current_revision = 1
                            and nvl(m.master_deactivated, 0) = 0
                    )  
            /* Use config of current record */
                else
                    34173866 -- TO_NUMBER(v('P119_MASTER_ID'))
            end                                                            val,
            gom_get_common_profile_value('Dictionaries', 'MedDRA version') meddraversion
        from
            dual
    )
    select distinct
        master_id,
        revision,
        prod_id,
        event_id
    from
        (
            select
                main.master_id,
                main.c_1_3_source,
                main.c_1_4_case_receipt_date,
                main.c_5_3_study_id,
                main.c_5_4_study_type,
                main.product_id,
                main.g_k_2_5_blinded,
                view_gom_e2br3_g_k_9_i_ca.g_k_9_i_2_r_3_eu       g_k_9_i_2_r_3_eu_causality,
                main.e_i_3_2_event_seriousness,
                view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu g_k_9_i_2_r_3_eu_reported_causality,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                         or view_gom_e2br3_g_k_9_i_ca.g_k_9_i_2_r_3_eu = 1 then
                        1
                    else
                        2
                end                                              g_k_9_i_2_r_3_eu_worst_causality,
                main.e_i_3_2a                                    e_i_3_2a_serious_death,
                main.e_i_3_2b                                    e_i_3_2b_serious_lt,
                main.e_i_3_2c                                    e_i_3_2c_serious_hosp,
                main.e_i_3_2d                                    e_i_3_2d_serious_disabling,
                main.e_i_3_2e                                    e_i_3_2e_serious_congenital_anomaly,
                main.e_i_3_2f                                    e_i_3_2f_other,
                main.pt_code                                     event_pt_code,
                main.revision,
                main.g_k_1_product_role,
                main.event_id,
                main.e_i_3_2_event_seriousness                   evt_ser_calculated,
                main.d_5_patient_sex,
                main.d_2_3_patient_age_group,
                main.substance_id,
                main.event_llt_code,
                main.drug_name_override,
                main.product_group_id,
                main.prod_id,
                sgm.master_id                                    substance_group_id /* HLP-7422 */

    /* MAIN SELECT */
            from
                (
                    select
                        gm.master_id                            master_id,
                        c_1_3                                   c_1_3_source,
                        c_5_3                                   c_5_3_study_id,
                        view_gom_e2br3_e.e_i_4                  e_i_4_event_onset_date,
                        c_1_4                                   c_1_4_case_receipt_date,
                        view_gom_e2br3_g_k.product_id           product_id,
                        view_gom_e2br3_g_k.map_reported_term_id map_reported_term_id,
                        g_k_2_5                                 g_k_2_5_blinded,
                        c_5_4                                   c_5_4_study_type,
                        view_gom_e2br3_e.e_i_3_2a,
                        view_gom_e2br3_e.e_i_3_2b,
                        view_gom_e2br3_e.e_i_3_2c,
                        view_gom_e2br3_e.e_i_3_2d,
                        view_gom_e2br3_e.e_i_3_2e,
                        view_gom_e2br3_e.e_i_3_2f,
                        view_gom_e2br3_e.llt_code               event_llt_code,
                        case
                            when e_i_3_2a = 'Yes'
                                 or e_i_3_2b = 'Yes'
                                 or e_i_3_2c = 'Yes'
                                 or e_i_3_2d = 'Yes'
                                 or e_i_3_2e = 'Yes'
                                 or e_i_3_2f = 'Yes' then
                                'Serious'
                            else
                                'Non-serious'
                        end                                     e_i_3_2_event_seriousness,
                        view_gom_e2br3_e.llt_code,
                        view_gom_e2br3_e.pt_code,
                        gm.revision,
                        view_gom_e2br3_e.id                     event_id,
                        view_gom_e2br3_g_k.id                   prod_id,
                        view_gom_e2br3_g_k.g_k_1                g_k_1_product_role,
                        view_gom_e2br3_d.d_5                    as d_5_patient_sex,
                        view_gom_e2br3_d.d_2_3                  as d_2_3_patient_age_group,
                        (
                            select
                                listagg(ing.mpd_substance_id, ':') substance_id
                            from
                                     view_products p
                                join mpd_mp        mp on mp.master_id = p.product_id
                                                  and mp.revision = p.revision
                                join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                                join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                            where
                                p.product_id = view_gom_e2br3_g_k.product_id
                        )                                       substance_id,
                        drug_name_override,
        /* Only expected one product group per row */
                        (
                            select
                                max(x.master_id)
                            from
                                     gom_process_master_linked_records x
                                join gom_process_master m on m.master_id = x.master_id
                                                             and m.master_deactivated = 0
                            where
                                x.linked_master_id = view_gom_e2br3_g_k.product_id
                        )                                       product_group_id
                    from
                        gom_process_master gm
                        left join gom_e2br3_c_5_1_r on gom_e2br3_c_5_1_r.master_id = gm.master_id
                                                       and gom_e2br3_c_5_1_r.revision = gm.revision
                                                       and c_5_1_r_2 = 'EU'
                        left join view_gom_e2br3_g_k on view_gom_e2br3_g_k.master_id = gm.master_id
                                                        and view_gom_e2br3_g_k.revision = gm.revision
                                                        and g_k_1 in ( 'Suspect', 'Drug Not Administered', 'Interacting' )
                        left join view_gom_e2br3_e on view_gom_e2br3_e.master_id = gm.master_id
                                                      and view_gom_e2br3_e.revision = gm.revision
                        left join view_gom_e2br3_d on view_gom_e2br3_d.master_id = gm.master_id
                                                      and view_gom_e2br3_d.revision = gm.revision
                        join view_gom_e2br3_c on view_gom_e2br3_c.master_id = gm.master_id
                                                 and view_gom_e2br3_c.revision = gm.revision
                        left join view_gom_e2br3_h on view_gom_e2br3_h.master_id = gm.master_id
                                                      and view_gom_e2br3_h.revision = gm.revision
                    where
                            nvl(gm.master_deactivated, 0) = 0
                        and gm.master_wf_id = 901
                )                             main 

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
                        view_gom_e2br3_g_k_9_i_ca
                    where
                        nvl(as_reported, 0) = 0
                )                             view_gom_e2br3_g_k_9_i_ca on main.prod_id = view_gom_e2br3_g_k_9_i_ca.product_id
                                               and main.event_id = view_gom_e2br3_g_k_9_i_ca.event_id
                                               and main.master_id = view_gom_e2br3_g_k_9_i_ca.master_id
                                               and main.revision = view_gom_e2br3_g_k_9_i_ca.revision  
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
                        view_gom_e2br3_g_k_9_i_ca
                    where
                        as_reported = 1
                )                             view_gom_e2br3_g_k_9_i_reported on main.prod_id = view_gom_e2br3_g_k_9_i_reported.product_id
                                                     and main.event_id = view_gom_e2br3_g_k_9_i_reported.event_id
                                                     and main.master_id = view_gom_e2br3_g_k_9_i_reported.master_id
                                                     and main.revision = view_gom_e2br3_g_k_9_i_reported.revision  

        /* Substance groups */
        /* HLP-7422 */
		/* Correction through HLP-8936 */
                left join map_reported_term map
                join mpd_pi_link_mp                l on l.mpd_pi_id = map.mpd_pi_id
                                         and l.nullified_date is null
                join mpd_mp mp
                join gom_process_master            mpm on mpm.master_id = mp.master_id
                                               and mpm.revision = mp.revision
                                               and mpm.current_revision = 1
                                               and mpm.master_deactivated = 0 on mp.mpd_mp_id = l.mpd_mp_id
                join mpd_mp_pp                     pp on pp.mpd_mp_id = mp.mpd_mp_id
                join mpd_mp_pp_ing                 ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                join mpd_substance                 s on s.mpd_substance_id = ing.mpd_substance_id
                join mpd_substance_group_substance sgs on sgs.mpd_substance_id = s.mpd_substance_id
                join mpd_substance_group           sg on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                join gom_process_master            sgm on sgm.master_id = sg.master_id
                                               and sgm.revision = sg.revision
                                               and sgm.master_deactivated = 0 on map.map_reported_term_id = main.map_reported_term_id -- Prod. map            
        ) outermain
    where
        ( ( outermain.master_id, outermain.revision ) in (

    /* Product selection */
            select
                c.master_id, c.revision
            from
                     view_gom_e2br3_c c
                join staticvalues on 1 = 1
                join gom_process_child  data_conf on data_conf.child_current_revision = 1
                                                    and data_conf.page_id = 143
                                                    and data_conf.child_id = 34173866    -- staticvalues.val
                                                    and child_current_revision = 1
                join gom_process_master gm on c.revision = gm.revision
                                              and c.master_id = gm.master_id
                                              and gm.current_revision = 1                   -- CA HLP-7935 
                                              and nvl(gm.master_deactivated, 0) = 0
            where

            -- Record state  -- OK
                ( ( data_conf.child_num_21 = 1 -- All completed revisions
                    and nvl(gm.master_workflow_complete, 0) = 1 )
                  or nvl(data_conf.child_num_21, 0) = 0 -- All revisions, incl. current
                  or ( data_conf.child_num_21 = 2 -- Current revision
                       and gm.current_revision = 1 ) )

            /* HLP-7935 Check if specific cases where where specified    */
                and (
                    select
                        (
                            case
                                when data_conf.child_char4000_10 is null then
                                    '1'
                                when exists (
                                    select
                                        '1'
                                    from
                                        (
                                            select
                                                regexp_substr(data_conf.child_char4000_10, '[^:]+', 1, level) temp_val
                                            from
                                                dual
                                            connect by
                                                regexp_substr(data_conf.child_char4000_10, '[^:]+', 1, level) is not null
                                        ) tp
                                    where
                                        tp.temp_val = gm.master_id
                                ) then
                                    '1'
                                else
                                    '0'
                            end
                        )
                    from
                        dual
                ) = '1' 

              /* HLP-7935 Selection by country     */
                and ( ( (
                    select    /* HLP-7935 Check if reporter country  matches   */
                        (
                            case
                                when data_conf.child_char255_36 is null then
                                    '1'
                                when exists (
                                    select
                                        '1'
                                    from
                                        (
                                            select
                                                regexp_substr(data_conf.child_char255_36, '[^:]+', 1, level) temp_val
                                            from
                                                dual
                                            connect by
                                                regexp_substr(data_conf.child_char255_36, '[^:]+', 1, level) is not null
                                        )               tp, gom_e2br3_c_2_r c2r
                                    where
                                            c2r.master_id = gm.master_id
                                        and c2r.revision = gm.revision
                                        and c2r.c_2_r_3 = tp.temp_val
                                ) then
                                    '1'
                                else
                                    '0'
                            end
                        )
                    from
                        dual
                ) = '1' )
                      or ( (
                    select  /* HLP-7935 Check if event occurrence country matches   */
                        (
                            case
                                when data_conf.child_char255_36 is null then
                                    '1'
                                when exists (
                                    select
                                        '1'
                                    from
                                        (
                                            select
                                                regexp_substr(data_conf.child_char255_36, '[^:]+', 1, level) temp_val
                                            from
                                                dual
                                            connect by
                                                regexp_substr(data_conf.child_char255_36, '[^:]+', 1, level) is not null
                                        )                tp, view_gom_e2br3_e e
                                    where
                                            e.master_id = gm.master_id
                                        and e.revision = gm.revision
                                        and e.e_i_9 = tp.temp_val
                                ) then
                                    '1'
                                else
                                    '0'
                            end
                        )
                    from
                        dual
                ) = '1' ) )
                and (
                        -- Filter on initial receipt date (c.1.4)
                 ( ( nvl(data_conf.child_num_30, 0) = 0
                          and gm.revision = (
                    select
                        max(revision)
                    from
                        gom_e2br3_c l
                    where
                            l.master_id = gm.master_id  
                                        /* Date selection */
                        and ( c_1_4 is null
                              or to_date(substr(c_1_4, 1, 8),
        'YYYYMMDD') >= nvl(data_conf.child_date_1, to_date('00010101', 'YYYYMMDD')) )
                        and ( c_1_4 is null
                              or to_date(substr(c_1_4, 1, 8),
        'YYYYMMDD') <= nvl(data_conf.child_date_2, sysdate) )
                        and ( to_date(substr(c_1_4, 1, 8),
        'YYYYMMDD') >= data_conf.child_date_3
                              or data_conf.child_date_3 is null )
                ) )
                        or 
                        -- Filter on latest receipt date (c.1.5)
                         ( nvl(data_conf.child_num_30, 0) = 2
                             and gm.revision = (
                    select
                        max(revision)
                    from
                        gom_e2br3_c l
                    where
                            l.master_id = gm.master_id  
                                        /* Date selection */
                        and ( c_1_5 is null
                              or to_date(substr(c_1_5, 1, 8),
        'YYYYMMDD') >= nvl(data_conf.child_date_1, to_date('00010101', 'YYYYMMDD')) )
                        and ( c_1_5 is null
                              or to_date(substr(c_1_5, 1, 8),
        'YYYYMMDD') <= nvl(data_conf.child_date_2, sysdate) )
                        and ( to_date(substr(c_1_5, 1, 8),
        'YYYYMMDD') >= data_conf.child_date_3
                              or data_conf.child_date_3 is null )
                ) ) )
                      or 

                            -- DLP filter 
                       data_conf.child_num_30 = 1
                      and gm.revision = (
                    select
                        max(process_record_revision)
                    from
                        gom_wf_task_instance gi
                    where
                            gi.wf_task_processrecordid = gm.master_id
                        and gi.wf_task_instance_completed = 1
                        and gi.wf_task_instance_wfcomplete = 1

                                        /* Date selection */
                        and ( to_date(to_char(gi.wf_task_instance_completedtime, 'YYYYMMDD'),
        'YYYYMMDD') is null
                              or to_date(to_char(gi.wf_task_instance_completedtime, 'YYYYMMDD'),
        'YYYYMMDD') >= nvl(data_conf.child_date_1, to_date('00010101', 'YYYYMMDD'))
                              and ( to_date(to_char(gi.wf_task_instance_completedtime, 'YYYYMMDD'),
        'YYYYMMDD') is null
                                    or to_date(to_char(gi.wf_task_instance_completedtime, 'YYYYMMDD'),
        'YYYYMMDD') <= nvl(data_conf.child_date_2, sysdate) )
                              and ( to_date(to_char(gi.wf_task_instance_completedtime, 'YYYYMMDD'),
        'YYYYMMDD') >= data_conf.child_date_3
                                    or data_conf.child_date_3 is null ) )
                ) )

                --- End date criteria    

                and ( data_conf.child_char255_20 is null
                      or g_k_1_product_role in (
                    select
                        regexp_substr(data_conf.child_char255_20, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char255_20, '[^:]+', 1, level) is not null
                ) )
                and
         /* Blinding */ (
                    select
                        case
                            when ( outermain.g_k_2_5_blinded = 'Yes'
                                   and nvl(data_conf.child_char255_22, 0) = 1 ) then
                                1
                            when ( outermain.g_k_2_5_blinded = 'Yes' )
                                 and ( nvl(data_conf.child_char255_22, 0) = 0 ) then
                                0
                            else
                                1
                        end
                    from
                        dual
                ) = 1
                and
        /* Report type */ ( data_conf.child_char255_21 is null
                      or c_1_3_source in (
                    select
                        regexp_substr(data_conf.child_char255_21, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char255_21, '[^:]+', 1, level) is not null
                ) )
                and (
                 /* study Report type */ 
				 -- Ignore if not study type
                 c_1_3_source != 'Report from study'
                      or ( data_conf.child_char255_35 is null
                           or c_5_4_study_type in (
                    select
                        regexp_substr(data_conf.child_char255_35, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char255_35, '[^:]+', 1, level) is not null
                ) ) )

            /* Product substance group name filter  */ 
             /* HLP-7422 */

                and ( data_conf.child_char4000_8 is null
                      or substance_group_id in (
                    select
                        regexp_substr(data_conf.child_char4000_8, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char4000_8, '[^:]+', 1, level) is not null
                ) )

        /* Substance filters */
                and ( exists (
                    select
                        1
                    from
                        (
                            select
                                regexp_substr(substance_id, '[^:]+', 1, level) substance_id
                            from
                                dual
                            connect by
                                regexp_substr(substance_id, '[^:]+', 1, level) is not null
                        ) s, (
                            select
                                regexp_substr(data_conf.child_char4000_6, '[^:]+', 1, level) substance_id
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char4000_6, '[^:]+', 1, level) is not null
                        ) c
                    where
                        s.substance_id = c.substance_id
                )
                      or data_conf.child_char4000_6 is null )
                and 
                /* Product coded name */ ( drug_name_override in (
                    select
                        regexp_substr(data_conf.child_char255_19, '[^:]+', 1, level) as l
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char255_19, '[^:]+', 1, level) is not null
                )
                      or data_conf.child_char255_19 is null )
                and (
        /* Product filter */ ( product_id in (
                    select
                        regexp_substr(data_conf.child_char4000_1, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char4000_1, '[^:]+', 1, level) is not null
                ) )
                      or data_conf.child_char4000_1 is null )

            /* Product group filters */
                and ( product_group_id in (
                    select
                        regexp_substr(data_conf.child_char4000_9, '[^:]+', 1, level) as l
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char4000_9, '[^:]+', 1, level) is not null
                )
                      or data_conf.child_char4000_9 is null )       

        /* Study - Study Arm selection */
                and (  /* Study selection */ ( ( outermain.c_5_3_study_id in (
                    select
                        regexp_substr(data_conf.child_char255_1, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(data_conf.child_char255_1, '[^:]+', 1, level) is not null
                ) )
                        or data_conf.child_char255_1 is null )
                      and  /*  HLP-7935 Study Arm selection */ (
                    select
                        (
                            case
                                when data_conf.child_char255_37 is null then
                                    '1'
                                when exists (
                                    select
                                        '1'
                                    from
                                        gom_process_master           gpm, (
                                            select
                                                regexp_substr(data_conf.child_char255_37, '[^:]+', 1, level) temp_val
                                            from
                                                dual
                                            connect by
                                                regexp_substr(data_conf.child_char255_37, '[^:]+', 1, level) is not null
                                        )                            tp, gom_lv                       glv, gom_process_master_x_product p
                                    where
                                            glv.lv_refid = 102573
                                        and gpm.master_id = p.gxp_master_id
                                        and gpm.revision = p.gxp_revision
                                        and gpm.current_revision = 1
                                        and upper(gpm.master_title) = upper(outermain.c_5_3_study_id)
                                        and tp.temp_val = glv.lv_charval1
                                ) then
                                    '1'
                                else
                                    '0'
                            end
                        )
                    from
                        dual
                ) = '1' )
        /*  CA was already excluded 
            select gpm.master_title || ' (' || arm.a || ')', arm.a from GOM_PROCESS_MASTER_X_PRODUCT p,
            gom_process_master gpm, (SELECT LV_CHARVAL1 a, LV_NUMVAL1 b 
             FROM GOM_LV WHERE LV_REFID = 102573) arm
                WHERE gpm.master_id = p.GXP_MASTER_ID
                     and gpm.revision = p.GXP_revision
                    and gpm.current_revision = 1
                    and gpm.master_title in (
                 SELECT regexp_substr( :P143_STUDY, '[^:]+', 1, level )  from dual
                 CONNECT BY regexp_substr( :P143_STUDY, '[^:]+', 1, level  ) IS NOT NULL 
                )
                and arm.b = p.study_arm
                group by gpm.master_title, arm.a ; 
        */

         /* Reported causality */
                and ( data_conf.child_char255_6 is null
                      or outermain.g_k_9_i_2_r_3_eu_reported_causality = data_conf.child_char255_6 )
         /* Determined causality */
                and ( data_conf.child_char255_8 is null
                      or outermain.g_k_9_i_2_r_3_eu_causality = data_conf.child_char255_8 )
         /* Causality worst */
                and ( data_conf.child_char255_9 is null
                      or outermain.g_k_9_i_2_r_3_eu_worst_causality = data_conf.child_char255_9 )
         /* Listedness */
                and ( data_conf.child_char255_10 is null
                      or exists (
                    select
                        1
                    from
                        gom_event_listedness l
                    where
                            l.master_id = c.master_id
                        and l.revision = c.revision

                         /* HLP-7935 multiple values for assessment TO_NUMBER(data_conf.child_char255_10)  */

                        and ( exists (
                            select
                                'X'
                            from
                                (
                                    select
                                        regexp_substr(data_conf.child_char255_10, '[^:]+', 1, level) temp_val
                                    from
                                        dual
                                    connect by
                                        regexp_substr(data_conf.child_char255_10, '[^:]+', 1, level) is not null
                                )      rv, gom_lv xlv
                            where
                                    upper(xlv.lv_charval1) = upper(rv.temp_val)
                                and xlv.lv_refid = 520
                                and xlv.lv_numval1 = l.assessment
                        )
                              and l.event_id = to_number(outermain.event_id)
                              and l.product_id = to_number(outermain.prod_id) )

                              /* HLP-7935 multiple values for datasheets*/
                        and -- l.datasheet_name = nvl(data_conf.child_char255_18, l.datasheet_name) 
                         (
                            select
                                (
                                    case
                                        when data_conf.child_char255_1 is null then
                                            '1'
                                        when exists (
                                            select
                                                '1'
                                            from
                                                (
                                                    select
                                                        regexp_substr(data_conf.child_char255_18, '[^:]+', 1, level) temp_val
                                                    from
                                                        dual
                                                    connect by
                                                        regexp_substr(data_conf.child_char255_18, '[^:]+', 1, level) is not null
                                                ) tp
                                            where
                                                tp.temp_val = l.datasheet_name
                                        ) then
                                            '1'
                                        else
                                            '0'
                                    end
                                )
                            from
                                dual
                        ) = '1'
                ) )
                and  
			/* MedDRA - Event*/ ( data_conf.child_char255_5 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and nvl(c.selection_type, 'I') = 'I' /* Include */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code = nvl(event_llt_code, -1)
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_5, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
			/* MedDRA - Event Exclude */ ( data_conf.child_char255_5 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and c.selection_type = 'E' /* Exclude */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code = nvl(event_llt_code, -1)
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_5, '[^:]+', 1, level) is not null
                        )
                ) = 0 )
                and  
            /* MedDRA query - Med history */ ( data_conf.child_char255_7 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and nvl(c.selection_type, 'I') = 'I' /* Include */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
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
                                regexp_substr(data_conf.child_char255_7, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_7, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
            /* MedDRA query - Med history Exclude */ ( data_conf.child_char255_7 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and c.selection_type = 'E' /* Exclude */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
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
                                regexp_substr(data_conf.child_char255_7, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_7, '[^:]+', 1, level) is not null
                        )
                ) = 0 )
                and  
            /* MedDRA query - Death cause - Reported */ ( data_conf.child_char255_23 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and nvl(c.selection_type, 'I') = 'I' /* Include */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
                            select
                                m.llt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_2_r r on r.d_9_2_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                                and m.meddra_version = staticvalues.meddraversion
                                and m.language_code = 'EN'
                        )
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_23, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_23, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
            /* MedDRA query - Death cause - Reported Exclude */ ( data_conf.child_char255_23 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and c.selection_type = 'E' /* Exclude */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
                            select
                                m.llt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_2_r r on r.d_9_2_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                                and m.meddra_version = staticvalues.meddraversion
                                and m.language_code = 'EN'
                        )
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_23, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_23, '[^:]+', 1, level) is not null
                        )
                ) = 0 )
                and  
            /* MedDRA query - Death cause - Determined */ ( data_conf.child_char255_24 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and nvl(c.selection_type, 'I') = 'I' /* Include */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
                            select
                                m.llt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_4_r r on r.d_9_4_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                                and m.meddra_version = staticvalues.meddraversion
                                and m.language_code = 'EN'
                        )
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_24, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_24, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
            /* MedDRA query - Death cause - Determined Exclude */ ( data_conf.child_char255_24 is null
                      or (
                    select
                        count(1)
                    from
                             gom_process_master x
                        join meddra_x_collection c on c.collection_id = x.master_id
                                                      and c.collection_revision = x.revision
                                                      and c.selection_type = 'E' /* Exclude */
                    where
                            x.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and c.meddra_llt_code in (
                            select
                                m.llt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_4_r r on r.d_9_4_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                                and m.meddra_version = staticvalues.meddraversion
                                and m.language_code = 'EN'
                        )
                        and x.master_id in (
                            select
                                regexp_substr(data_conf.child_char255_24, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char255_24, '[^:]+', 1, level) is not null
                        )
                ) = 0 )
                and  
       /* Classifications - include */ ( data_conf.child_char4000_5 is null
                      or (
                    select
                        count(1)
                    from
                        gom_process_master_x_keywords x
                    where
                            x.master_id = gm.master_id
                        and ( context = 'CLASSIFICATION'
                              or context = 'TAG' )
                        and x.keyword in (
                            select
                                regexp_substr(data_conf.child_char4000_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char4000_5, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
        /* Classifications - exclude */ ( data_conf.child_char4000_7 is null
                      or (
                    select
                        count(1)
                    from
                        gom_process_master_x_keywords x
                    where
                            x.master_id = gm.master_id
                        and ( context = 'CLASSIFICATION'
                              or context = 'TAG' )
                        and x.keyword in (
                            select
                                regexp_substr(data_conf.child_char4000_7, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(data_conf.child_char4000_7, '[^:]+', 1, level) is not null
                        )
                ) = 0 )
                and /* Patient sex */ ( d_5_patient_sex = data_conf.child_char255_28
                      or data_conf.child_char255_28 is null )
                and /* Patient age group */ ( d_2_3_patient_age_group = data_conf.child_char255_29
                      or data_conf.child_char255_29 is null )
                and (
         /* Event seriousness - Death */ ( e_i_3_2a_serious_death = data_conf.child_char255_11 )
        /* Event seriousness - LT */
                      or ( e_i_3_2b_serious_lt = data_conf.child_char255_12 )
        /* Event seriousness - Hosp */
                      or ( e_i_3_2c_serious_hosp = data_conf.child_char255_13 )
        /* Event seriousness - Disable */
                      or ( e_i_3_2d_serious_disabling = data_conf.child_char255_14 )
        /* Event seriousness - Congenital */
                      or ( e_i_3_2e_serious_congenital_anomaly = data_conf.child_char255_15 )
        /* Event seriousness - Other */
                      or ( e_i_3_2f_other = data_conf.child_char255_16 )
          /* Nonserious */
                      or ( evt_ser_calculated = data_conf.child_char255_17 ) 
         /*CA  No event serious criteria was selected 
                     OR ( (NVL(data_conf.child_char255_11,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_12,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_13,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_14,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_15,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_16,0) <= 0 ) AND
                          (NVL(data_conf.child_char255_17,0) <= 0 ))  */ )
        ) );

