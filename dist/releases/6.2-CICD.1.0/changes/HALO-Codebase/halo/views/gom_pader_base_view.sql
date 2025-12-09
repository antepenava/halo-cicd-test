-- liquibase formatted sql
-- changeset HALO:1764329013653 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_pader_base_view.sql
-- sqlcl_snapshot src/database/halo/views/gom_pader_base_view.sql:null:7556a50f8fa36bd578e4f8cb49a3e7578b02cce1:create

create or replace force editionable view halo.gom_pader_base_view (
    master_id,
    initials,
    followups,
    all_pts,
    pt,
    soc,
    devcode,
    p116_product_id,
    icsr_c_1_1,
    revision,
    master_title,
    icsr_id,
    serious_icsr,
    p116_listedness,
    p116_device_problem_code,
    p116_submission_date,
    dom_foreign,
    p116_exp_criteria,
    is_mf,
    p116_version,
    most_susp,
    icsr_has_selected_prod,
    p116_product
) as
    with concat_dates as (
        select
            gm2.master_parent_id as icsr_id,
            listagg(to_char(
                case
                    when nvl(cs2.child_num_17, 0) = 0 then
                        cs2.child_date_1
                end,
                'DD-Mon-YYYY'),
                    ', ') within group(
            order by
                cs2.child_date_1
            )                    as initials,
            listagg(to_char(
                case
                    when nvl(cs2.child_num_17, 0) <> 0 then
                        cs2.child_date_1
                end,
                'DD-Mon-YYYY'),
                    ', ') within group(
            order by
                cs2.child_date_1
            )                    as followups
        from
                 gom_process_master gm2
            join gom_process_child cs2 on gm2.master_id = cs2.child_id
                                          and cs2.page_id = 116
                                          and cs2.child_revision = gm2.revision
            join gom_process_child dsur_conf2 on dsur_conf2.child_current_revision = 1
                                                 and dsur_conf2.page_id = 143
                                                 and dsur_conf2.child_id = v('P119_MASTER_ID')
        where
                nvl(gm2.master_deactivated, 0) = 0
            and gm2.current_revision = 1
            and gm2.master_workflow_complete = 1   /*SUBM completed*/
            and cs2.child_char255_10 is not null /*ICSR_C_1_1 not null*/
            and nvl(cs2.child_num_21, 0) = 0 /*exclude downgrades*/
            and nvl(cs2.child_num_19, 0) <> 1 /*exclude nullification*/
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) >= trunc(dsur_conf2.child_date_1)
                  or dsur_conf2.child_date_1 is null )
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) <= trunc(dsur_conf2.child_date_2)
                  or dsur_conf2.child_date_2 is null )
            and ( gom_check_multi_val_lov(dsur_conf2.child_char255_3, gm2.master_orgentity_dest_id) = 1
                  or dsur_conf2.child_char255_3 is null )
        group by
            gm2.master_parent_id
    ), events as (
        select
            m.master_id,
            max(e.e_i_2_1a) as e_i_2_1a,
            listagg(pt.pt_name, ', ') within group(
            order by
                e.seq_num desc
            )               as pt_names
        from
                 gom_process_master m
            join gom_e2br3_e           e on m.master_id = e.master_id
                                  and m.revision = e.revision
            join meddra_low_level_term llt on e.e_i_2_1b = llt.llt_code
                                              and nvl(
                trim(e.e_i_2_1a),
                to_char(global_config.get_value_number(
                                p_parameter => 'MedDRA',
                                p_key       => 'MEDDRA_CURRENT_VERSION'
                            ))
            ) = to_char(llt.meddra_version)
                                              and llt.language_code = 'EN'   -- Checked
            join meddra_pref_term      pt on nvl(e.e_i_2_1b_pt_code, llt.pt_code) = pt.pt_code
                                        and nvl(
                trim(e.e_i_2_1a),
                to_char(global_config.get_value_number(
                                p_parameter => 'MedDRA',
                                p_key       => 'MEDDRA_CURRENT_VERSION'
                            ))
            ) = to_char(pt.meddra_version)
                                        and pt.language_code = 'EN'   -- Checked
        where
            m.current_revision = 1
        group by
            m.master_id
    )
/*
23-06-2022 JD
combp as (
select 
m.master_id,
listagg(nvl(e.B_4_K_20_FDA_19_1B,e.B_4_K_20_FDA_19_1A||' (not coded)'),',') WITHIN GROUP (ORDER BY e.id desc) DEVCODE
from gom_process_master m
join VIEW_GOM_E2BFDA_B_4_K_20_FDA_19_R e on m.master_id=e.master_id and m.revision = e.revision
WHERE
m.current_revision = 1
AND B_4_K_20_FDA_19_1A='Device Problem'
and e.product_id in (select id from GOM_E2BR3_G_K prd
join MPD_PI_LINK_MP l on prd.MPID_TARGET_OVERRIDE = l.HALO_CODE_PI 
join mpd_mp mp on HALO_CODE_MP = ('PRD'||mp.master_id)
where  prd.master_id = m.master_id and prd.revision = GOM_CURRENT_PREC_REVISION(m.master_id) and prd.g_k_1 = 1
and mp.master_id in (select product_id from VIEW_PRODUCT_LICENSE_NUMBERS where GOM_CHECK_MULTI_VAL_LOV(
                            (select substr(REGEXP_REPLACE(DSUR_CONF3.CHILD_CHAR255_4,':(.*?)###',':') , instr(REGEXP_REPLACE(DSUR_CONF3.CHILD_CHAR255_4,':(.*?)###',':') ,'###')+3) 
                            from GOM_PROCESS_CHILD DSUR_CONF3 
                            where DSUR_CONF3.CHILD_CURRENT_REVISION = 1 AND DSUR_CONF3.PAGE_ID = 143 AND DSUR_CONF3.CHILD_ID =  V('P119_MASTER_ID')
                            )
                            ,license_number)=1)
                  )
group by 
m.master_id
)
*/
    select
        gm.master_id               as master_id,
        cd.initials,
        cd.followups,
        e.pt_names                 all_pts,
        pt.pt_name                 pt,
        soc.soc_name               soc,
        (
            select
                listagg(nvl(e.b_4_k_20_fda_19_1b, e.b_4_k_20_fda_19_1a || ' (not coded)'),
                        ',')
            from
                view_gom_e2bfda_b_4_k_20_fda_19_r e
            where
                    gm.master_parent_id = e.master_id
                and gom_current_prec_revision(gm.master_parent_id) = e.revision
                and e.b_4_k_20_fda_19_1a = 'Device Problem'
                and e.product_id in (
                    select
                        id
                    from
                        view_gom_e2br3_g_k
                    where
                            product_id = cs.child_num_23
                        and master_id = gm.master_parent_id
                        and revision = gom_current_prec_revision(gm.master_parent_id)
                        and g_k_1 = 'Suspect'
                )
        )                          devcode,
        cs.child_num_23            as p116_product_id,
        cs.child_char255_10        as icsr_c_1_1,
        gm.revision                revision,
        gm.master_title            as master_title,
        gm.master_parent_id        as icsr_id,
        case
            when cs.child_num_12 = 1
                 or cs.child_num_13 = 1
                 or cs.child_num_14 = 1 then
                'Yes'
            else
                'No'
        end                        serious_icsr,
        decode(cs.child_num_9, 1, 'Listed', 2, 'Unlisted',
               3, 'Unknown', null) as p116_listedness,
        cs.child_num_11            as p116_device_problem_code,
        cs.child_date_1            as p116_submission_date,
        case
            when (
                select
                    count(1)
                from
                    gom_process_master_x_territory subm_terr
                where
                        subm_terr.gxt_revision = gm.revision
                    and subm_terr.gxt_master_id = gm.master_id
                    and subm_terr.gxt_territory_id = cs.child_num_15
            ) > 0 then
                'Domestic'
            else
                'Foreign'
        end                        dom_foreign,
        (
            select
                lv_charval2
            from
                (
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 607
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 502
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 501
                        and lv_charval1 = 'NI'
                ) expcrt
            where
                expcrt.lv_charval1 = cs.child_char255_11
        )                          as p116_exp_criteria,
        case
            when (
                select
                    lv_charval2
                from
                    (
                        select
                            lv_charval2, lv_charval1
                        from
                            gom_lv
                        where
                            lv_refid = 607
                        union all
                        select
                            lv_charval2, lv_charval1
                        from
                            gom_lv
                        where
                            lv_refid = 502
                        union all
                        select
                            lv_charval2, lv_charval1
                        from
                            gom_lv
                        where
                                lv_refid = 501
                            and lv_charval1 = 'NI'
                    ) expcrt
                where
                    expcrt.lv_charval1 = cs.child_char255_11
            ) in ( '5-days', '30-days' ) then
                'Yes'
            else
                'No'
        end                        is_mf,
        nvl(cs.child_num_17, 0)    as p116_version,
        decode(
            gom_check_multi_val_lov(
                substr(
                    regexp_replace(dsur_conf.child_char255_4, ':(.*?)###', ':'),
                    instr(
                        regexp_replace(dsur_conf.child_char255_4, ':(.*?)###', ':'),
                        '###'
                    ) + 3
                ),
                cs.child_char255_15
            ),
            1,
            'Yes',
            'No'
        )                          most_susp,
   /* 
   23-06-2022 JD
   case when exists(select 1 from GOM_E2BR3_G_K prd
   join MPD_PI_LINK_MP l on prd.MPID_TARGET_OVERRIDE = l.HALO_CODE_PI 
   join mpd_mp mp on HALO_CODE_MP = ('PRD'||mp.master_id)
   where  prd.master_id = gm.master_parent_id and prd.revision = GOM_CURRENT_PREC_REVISION(gm.master_parent_id) and prd.g_k_1 = 1
   and mp.master_id in (select product_id from VIEW_PRODUCT_LICENSE_NUMBERS where GOM_CHECK_MULTI_VAL_LOV(substr(REGEXP_REPLACE(DSUR_CONF.CHILD_CHAR255_4,':(.*?)###',':') , instr(REGEXP_REPLACE(DSUR_CONF.CHILD_CHAR255_4,':(.*?)###',':') ,'###')+3),license_number)=1)
   ) then 'Yes'
   else 'No' end ICSR_HAS_SELECTED_PROD,
   */
        case
            when exists (
                select
                    1
                from
                    view_gom_e2br3_g_k prd
                where
                        prd.master_id = gm.master_parent_id
                    and prd.revision = gom_current_prec_revision(gm.master_parent_id)
                    and prd.g_k_1 = 'Suspect'
                    and prd.product_id = dsur_conf.child_char4000_1
            ) then
                'Yes'
            else
                'No'
        end                        icsr_has_selected_prod,
   /* 
   09-06-2022 PSP
   nvl(
       (select nvl(GPM_L.master_title,d.DRUG_NAME_OVERRIDE) from 
       gom_e2br3_g_k d
       JOIN HALO.MAP_REPORTED_TERM M ON D.MAP_REPORTED_TERM_ID = M.MAP_REPORTED_TERM_ID
       JOIN HALO.MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
       JOIN HALO.MPD_MP MP ON MP.MPD_MP_ID = L.MPD_MP_ID 
       JOIN HALO.GOM_PROCESS_MASTER GPM_L ON MP.MASTER_ID = GPM_L.MASTER_ID AND MP.REVISION = GPM_L.REVISION 
       where d.id = cs.CHILD_NUM_23)
    ,  
       (select DRUG_NAME_OVERRIDE from 
       gom_e2br3_g_k where id = cs.CHILD_NUM_23
       ) 
   ) */
        (
            select
                product
            from
                view_products
            where
                product_id = cs.child_num_23
        )                          p116_product
    from
             gom_process_master gm  
--JOIN GOM_PROCESS_MASTER ICSR ON GM.MASTER_PARENT_ID = ICSR.MASTER_ID AND ICSR.CURRENT_REVISION = 1 AND NVL(ICSR.MASTER_DEACTIVATED, 0) = 0
        join concat_dates          cd on gm.master_parent_id = cd.icsr_id
        join gom_process_child     cs on gm.master_id = cs.child_id
                                     and cs.page_id = 116
                                     and cs.child_revision = gm.revision
        join gom_process_child     dsur_conf on dsur_conf.child_current_revision = 1
                                            and dsur_conf.page_id = 143
                                            and dsur_conf.child_id = v('P119_MASTER_ID')
        left join events                e on gm.master_parent_id = e.master_id
        left join meddra_low_level_term llt on llt.llt_code = cs.child_num_7
                                               and nvl(
            trim(e.e_i_2_1a),
            to_char(global_config.get_value_number(
                        p_parameter => 'MedDRA',
                        p_key       => 'MEDDRA_CURRENT_VERSION'
                    ))
        ) = to_char(llt.meddra_version)
                                               and llt.language_code = 'EN'   -- Checked
        left join meddra_pref_term      pt on pt.pt_code = llt.pt_code
                                         and nvl(
            trim(e.e_i_2_1a),
            to_char(global_config.get_value_number(
                        p_parameter => 'MedDRA',
                        p_key       => 'MEDDRA_CURRENT_VERSION'
                    ))
        ) = to_char(pt.meddra_version)
                                         and pt.language_code = 'EN'   -- Checked
        left join meddra_soc_term       soc on soc.soc_code = pt.pt_soc_code
                                         and nvl(
            trim(e.e_i_2_1a),
            to_char(global_config.get_value_number(
                        p_parameter => 'MedDRA',
                        p_key       => 'MEDDRA_CURRENT_VERSION'
                    ))
        ) = to_char(soc.meddra_version)
                                         and soc.language_code = 'EN'   -- Checked
/* 
23-06-2022 JD
left join combp cp on gm.master_parent_id = cp.master_id 
 */
    where
            nvl(gm.master_deactivated, 0) = 0
        and gm.current_revision = 1
        and gm.master_workflow_complete = 1   /*SUBM completed*/
        and cs.child_char255_10 is not null /*ICSR_C_1_1 not null*/
        and nvl(cs.child_num_21, 0) = 0 /*exclude downgrades*/
        and nvl(cs.child_num_19, 0) <> 1 /*exclude nullification*/
        and ( trunc(decode(dsur_conf.child_num_1, 2, cs.child_date_3, cs.child_date_1)) >= trunc(dsur_conf.child_date_1)
              or dsur_conf.child_date_1 is null )
        and ( trunc(decode(dsur_conf.child_num_1, 2, cs.child_date_3, cs.child_date_1)) <= trunc(dsur_conf.child_date_2)
              or dsur_conf.child_date_2 is null )
        and ( gom_check_multi_val_lov(dsur_conf.child_char255_3, gm.master_orgentity_dest_id) = 1
              or dsur_conf.child_char255_3 is null );

