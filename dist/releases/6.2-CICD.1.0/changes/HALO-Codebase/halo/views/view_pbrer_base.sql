-- liquibase formatted sql
-- changeset HALO:1764329069241 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_pbrer_base.sql
-- sqlcl_snapshot src/database/halo/views/view_pbrer_base.sql:null:32c91cadaefa7f4b5f90e0c568916906d7517e8b:create

create or replace force editionable view halo.view_pbrer_base (
    master_id,
    revision,
    c_1_1_case_number,
    c_1_3_source,
    c_1_5_case_receive_date,
    c_1_4_case_receipt_date,
    c_5_4_study_type,
    case_ser_calculated,
    e_i_2_1b_event_soc,
    e_i_2_1b_event_pt,
    product_id,
    g_k_2_5_product,
    g_k_2_5_blinded,
    g_k_2_5_blinding_status,
    e_i_3_2_event_seriousness,
    g_k_9_i_event_listedness,
    g_k_9_i_event_causality,
    g_k_9_i_event_causality_reported,
    g_k_9_i_event_causality_worst_case,
    g_k_9_i_2_r_3_eu_causality,
    g_k_9_i_2_r_3_eu_reported_causality,
    g_k_9_i_2_r_3_eu_worst_causality
) as
    select distinct
        master_id,
        revision,
        c_1_1_case_number,
        c_1_3_source,
        c_1_5_case_receive_date,
        c_1_4_case_receipt_date,
        c_5_4_study_type,
        case_ser_calculated,
        e_i_2_1b_event_soc,
        e_i_2_1b_event_pt,
        product_id,
        g_k_2_5_product,
        g_k_2_5_blinded,
        g_k_2_5_blinding_status,
        e_i_3_2_event_seriousness,
        g_k_9_i_event_listedness,
        g_k_9_i_event_causality,
        g_k_9_i_event_causality_reported,
        g_k_9_i_event_causality_worst_case,
        g_k_9_i_2_r_3_eu_causality,
        g_k_9_i_2_r_3_eu_reported_causality,
        g_k_9_i_2_r_3_eu_worst_causality
    from
        (
            select
                main.master_id,
                main.revision,
                main.c_1_1_case_number,
                main.c_1_3_source,
                main.c_5_3_study_id,
                main.c_1_5_case_receive_date,
                main.c_1_4_case_receipt_date,
                main.c_5_4_study_type,
                decode(main.e_i_3_2_event_seriousness, null, 'Non-serious', 'Serious') case_ser_calculated,
                main.e_i_2_1b_event_soc,
                main.e_i_2_1b_event_pt,
                main.product_id,
                main.g_k_2_5_product,
                main.g_k_2_5_blinded,
                main.g_k_2_5_blinding_status,
                main.e_i_3_2_event_seriousness,
                main.e_i_3_2a                                                          e_i_3_2a_serious_death,
                main.e_i_3_2b                                                          e_i_3_2b_serious_lt,
                main.e_i_3_2c                                                          e_i_3_2c_serious_hosp,
                main.e_i_3_2d                                                          e_i_3_2d_serious_disabling,
                main.e_i_3_2e                                                          e_i_3_2e_serious_congenital_anomaly,
                main.e_i_3_2f                                                          e_i_3_2f_other,
                main.pt_code                                                           event_pt_code,
                main.g_k_1_product_role,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_listedness                          g_k_9_i_event_listedness,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3                                   g_k_9_i_event_causality,
                view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3                          g_k_9_i_event_causality_reported,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                         or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                        'Reasonable possibility'
                    else
                        'No reasonable possibility'
                end                                                                    g_k_9_i_event_causality_worst_case,
                view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu                                g_k_9_i_2_r_3_eu_causality,
                view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu                       g_k_9_i_2_r_3_eu_reported_causality,
                case
                    when view_gom_e2br3_g_k_9_i_reported.g_k_9_i_2_r_3_eu = 1
                         or view_gom_e2br3_g_k_9_i.g_k_9_i_2_r_3_eu = 1 then
                        1
                    else
                        2
                end                                                                    g_k_9_i_2_r_3_eu_worst_causality,
                main.invalid_types,
                main.event_id,
                main.prod_id
            from 
/* MAIN SELECT */
                (
                    select
                        gm.master_id                                                                                                                              master_id
                        ,
                        gm.revision,
                        c_1_1                                                                                                                                     c_1_1_case_number
                        ,
                        c_1_3                                                                                                                                     c_1_3_source
                        ,
                        c_5_3                                                                                                                                     c_5_3_study_id
                        ,
                        c_1_5                                                                                                                                     c_1_5_case_receive_date
                        ,
                        case
                            when substr(c_1_4, 5, 2) in ( '/2', '-0', '-1' ) then
                                null
                            else
                                c_1_4
                        end                                                                                                                                       c_1_4_case_receipt_date
                        , 
--case when regexp_instr (C_1_4,'/|-|T')>0 then null else C_1_4 end "C_1_4_CASE_RECEIPT_DATE" , 
                        c_5_4                                                                                                                                     c_5_4_study_type
                        ,
                        view_gom_e2br3_e.e_i_2_1b_soc                                                                                                             e_i_2_1b_event_soc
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
                                and meddra_version = view_gom_e2br3_e.e_i_2_1a
                                and language_code = 'EN'
                        )                                                                                                                                         e_i_2_1b_event_pt
                        ,
                        view_gom_e2br3_g_k.product_id,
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
                        end                                                                                                                                       g_k_2_5_product
                        ,
                        g_k_2_5                                                                                                                                   g_k_2_5_blinded
                        ,
                        view_gom_e2br3_g_k.g_k_2_5                                                                                                                g_k_2_5_blinding_status
                        ,
                        trim(both ',' from trim(both ' ' from decode(e_i_3_2a, 'Yes', ' Results in Death,', '')
                                                              || decode(e_i_3_2b, 'Yes', ' Life Threatening,', '')
                                                              || decode(e_i_3_2c, 'Yes', ' Caused / Prolonged Hospitalisation,', '')
                                                              || decode(e_i_3_2d, 'Yes', ' Disabling / Incapacitating,', '')
                                                              || decode(e_i_3_2e, 'Yes', ' Congenital Anomaly / Birth Defect,', '') || decode
                                                              (e_i_3_2f, 'Yes', ' Other Medically Important Condition,', ''))) as e_i_3_2_event_seriousness
                                                              ,
                        view_gom_e2br3_e.e_i_3_2a,
                        view_gom_e2br3_e.e_i_3_2b,
                        view_gom_e2br3_e.e_i_3_2c,
                        view_gom_e2br3_e.e_i_3_2d,
                        view_gom_e2br3_e.e_i_3_2e,
                        view_gom_e2br3_e.e_i_3_2f,
                        view_gom_e2br3_e.pt_code,
                        view_gom_e2br3_g_k.g_k_1                                                                                                                  g_k_1_product_role
                        ,
                        view_gom_e2br3_e.id                                                                                                                       event_id
                        ,
                        view_gom_e2br3_g_k.id                                                                                                                     prod_id
                        ,
                        (
                            select
                                listagg(x.keyword, ', ')
                            from
                                gom_process_master_x_keywords x
                            where
                                    x.master_id = gm.master_id
                                and x.context = 'TAG'
                                and x.keyword = 'Invalid Case'
                        )                                                                                                                                         invalid_types
                    from
                             gom_process_master gm
                        join gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                            and dsur_conf.page_id = 143
                                                            and dsur_conf.child_id = 34175796
                                                            and child_current_revision = 1
                        left join view_gom_e2br3_g_k on view_gom_e2br3_g_k.master_id = gm.master_id
                                                        and view_gom_e2br3_g_k.revision = gm.revision
                                                        and g_k_1 in ( 'Suspect', 'Drug Not Administered', 'Interacting' )
                        left join view_gom_e2br3_e on view_gom_e2br3_e.master_id = gm.master_id
                                                      and view_gom_e2br3_e.revision = gm.revision
                        join view_gom_e2br3_c on view_gom_e2br3_c.master_id = gm.master_id
                                                 and view_gom_e2br3_c.revision = gm.revision
                    where
                            nvl(gm.master_deactivated, 0) = 0
                        and gm.current_revision = 1
                        and gm.master_wf_id = 901
                        and ( to_date(substr(
                            case
                                when substr(c_1_4, 5, 2) in('/2', '-0', '-1') then
                                    null
                                else
                                    c_1_4
                            end,
                            1,
                            8),
        'YYYYMMDD') <= dsur_conf.child_date_2
                              or dsur_conf.child_date_2 is null )
                        and ( to_date(substr(
                            case
                                when substr(c_1_4, 5, 2) in('/2', '-0', '-1') then
                                    null
                                else
                                    c_1_4
                            end,
                            1,
                            8),
        'YYYYMMDD') >= dsur_conf.child_date_3
                              or dsur_conf.child_date_3 is null )
                        and ( ( view_gom_e2br3_g_k.product_id in (
                            select
                                regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level) is not null
                        ) )
                              or dsur_conf.child_char4000_1 is null )
                ) main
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
        )
    where
        ( ( master_id ) in (
    
    /* Product selection */
            select
                c.master_id
            from
                     view_gom_e2br3_c c
                join gom_process_child  dsur_conf on dsur_conf.child_current_revision = 1
                                                    and dsur_conf.page_id = 143
                                                    and dsur_conf.child_id = 34175796
                                                    and child_current_revision = 1
                join gom_process_master gm on c.revision = gm.revision
                                              and c.master_id = gm.master_id
                                              and gm.current_revision = 1
                                              and nvl(gm.master_deactivated, 0) = 0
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
                and
        /* Blinding */ ( ( g_k_2_5_blinded = 'Yes'
                        and dsur_conf.child_char255_22 = 1 )
                      or ( nvl(g_k_2_5_blinded, 'No') != 'Yes' ) )
                and
        /* Report type */ ( dsur_conf.child_char255_21 is null
                      or c_1_3_source in (
                    select
                        regexp_substr(dsur_conf.child_char255_21, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(dsur_conf.child_char255_21, '[^:]+', 1, level) is not null
                ) )
                and (
        /* Product filter */ ( product_id in (
                    select
                        regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(dsur_conf.child_char4000_1, '[^:]+', 1, level) is not null
                ) )
                      or dsur_conf.child_char4000_1 is null )
        
        /* Date selection (IBD to DLP)*/
                and ( to_date(substr(c_1_4_case_receipt_date, 1, 8),
        'YYYYMMDD') <= dsur_conf.child_date_2
                      or dsur_conf.child_date_2 is null )
                and ( to_date(substr(c_1_4_case_receipt_date, 1, 8),
        'YYYYMMDD') >= dsur_conf.child_date_3
                      or dsur_conf.child_date_3 is null )
        /* Study selection */
                and ( ( c_5_3_study_id in (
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
                      or g_k_9_i_2_r_3_eu_reported_causality = dsur_conf.child_char255_6 )
         /* Determined causality */
                and ( dsur_conf.child_char255_8 is null
                      or g_k_9_i_2_r_3_eu_causality = dsur_conf.child_char255_8 )
         /* Causality worst */
                and ( dsur_conf.child_char255_9 is null
                      or g_k_9_i_2_r_3_eu_worst_causality = dsur_conf.child_char255_9 )
         /* Listedness */
                and ( dsur_conf.child_char255_10 is null
                      or g_k_9_i_event_listedness = dsur_conf.child_char255_10 )
                and 
        /* SMQ - Event*/ ( dsur_conf.child_char255_5 is null
                      or (
                    select
                        count(1)
                    from
                             meddra_smq_x_pt x
                        join meddra_smq_config c on c.id = x.smq_id
                    where
                            x.pt_code = event_pt_code
                        and c.id in (
                            select
                                regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char255_5, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and 
        /* SMQ - Med history */ ( dsur_conf.child_char255_7 is null
                      or (
                    select
                        count(1)
                    from
                             meddra_smq_x_pt x
                        join meddra_smq_config c on c.id = x.smq_id
                    where
                        x.pt_code in (
                            select
                                r.pt_code
                            from
                                view_gom_e2br3_d_7_1_r r
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )
                        and c.id in (
                            select
                                regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char255_7, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and 
        /* SMQ - Death cause - Reported */ ( dsur_conf.child_char255_23 is null
                      or (
                    select
                        count(1)
                    from
                             meddra_smq_x_pt x
                        join meddra_smq_config c on c.id = x.smq_id
                    where
                        x.pt_code in (
                            select
                                m.pt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_2_r r on r.d_9_2_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )
                        and c.id in (
                            select
                                regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char255_23, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and 
        /* SMQ - Death cause - Determined */ ( dsur_conf.child_char255_24 is null
                      or (
                    select
                        count(1)
                    from
                             meddra_smq_x_pt x
                        join meddra_smq_config c on c.id = x.smq_id
                    where
                        x.pt_code in (
                            select
                                m.pt_code
                            from
                                     meddra_low_level_term m
                                join gom_e2br3_d_9_4_r r on r.d_9_4_r_1b = m.llt_code
                            where
                                    r.master_id = gm.master_id
                                and r.revision = gm.revision
                        )
                        and c.id in (
                            select
                                regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char255_24, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and  
        /* Classifications */ ( dsur_conf.child_char4000_5 is null
                      or (
                    select
                        count(1)
                    from
                        gom_process_master_x_keywords x
                    where
                            x.master_id = gm.master_id
                        and context = 'CLASSIFICATION'
                        and x.keyword in (
                            select
                                regexp_substr(dsur_conf.child_char4000_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(dsur_conf.child_char4000_5, '[^:]+', 1, level) is not null
                        )
                ) > 0 )
                and (
         /* Event seriousness - Death */ ( e_i_3_2a_serious_death = dsur_conf.child_char255_11 )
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
                      or ( case_ser_calculated = dsur_conf.child_char255_17 ) )   
        -- Invalid cases
                and (
            -- Include invalid checked and case is invalid
                 ( nvl(dsur_conf.child_num_20, 0) = 1
                        and invalid_types is not null ) 
            -- Case is not invalid
                      or invalid_types is null )
        ) );

