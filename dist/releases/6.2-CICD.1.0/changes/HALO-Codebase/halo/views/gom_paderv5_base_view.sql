-- liquibase formatted sql
-- changeset HALO:1764329016892 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_base_view.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_base_view.sql:null:506b49b1279d9029c4e66084c08ba37e256f6190:create

create or replace force editionable view halo.gom_paderv5_base_view (
    master_id,
    initials,
    followups,
    pt,
    p116_pt,
    p116_soc,
    devcode,
    mf_checked,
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
    with expcrt as (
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
    ),
--(Changes) add this cte table for meddra version
     latest_meddra_version as (
        select
            to_number(lv_charval2) meddra_version
        from
            gom_lv
        where
                lv_refid = 45
            and lower(lv_charval1) = 'dictionaries'
            and lower(lv_charval3) = 'meddra version'
    ), latest_subm as (
        select
            gm2.master_parent_id as icsr_id,
            max(cs2.child_id)    latest_subm_rec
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
            and nvl(gm2.master_workflow_complete, 0) = 1 --change for HLP-12768
            and gm2.current_revision = 1
            and cs2.child_char255_10 is not null
            and cs2.child_date_1 is not null
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) >= trunc(dsur_conf2.child_date_1)
                  or dsur_conf2.child_date_1 is null )
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) <= trunc(dsur_conf2.child_date_2)
                  or dsur_conf2.child_date_2 is null )
        group by
            gm2.master_parent_id
    ), concat_dates as (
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
            and nvl(gm2.master_workflow_complete, 0) = 1 -- change for HLP-12768
            and gm2.master_orgentity_dest_id = dsur_conf2.child_char255_3 -- change add this check
            and gm2.current_revision = 1
            and cs2.child_char255_10 is not null
            and cs2.child_date_1 is not null
            and nvl(cs2.child_num_19, 0) <> 1
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) >= trunc(dsur_conf2.child_date_1)
                  or dsur_conf2.child_date_1 is null )
            and ( trunc(decode(dsur_conf2.child_num_1, 2, cs2.child_date_3, cs2.child_date_1)) <= trunc(dsur_conf2.child_date_2)
                  or dsur_conf2.child_date_2 is null )
        group by
            gm2.master_parent_id
    ), events as (
        select
            m.master_id,
            listagg(pt.pt_name, ', ') within group(
            order by
                e.seq_num
            ) as pt
        from
                 gom_process_master m
            join gom_e2br3_e           e on m.master_id = e.master_id
                                  and m.revision = e.revision
            join meddra_low_level_term llt on e.e_i_2_1b = llt.llt_code
                                              and llt.language_code = 'EN'
            join meddra_pref_term      pt on nvl(e.e_i_2_1b_pt_code, llt.pt_code) = pt.pt_code
            join latest_meddra_version gll on gll.meddra_version = llt.meddra_version -- Changes (add new join) we can add cross join here also
                                              and gll.meddra_version = pt.meddra_version
                                              and pt.language_code = 'EN'
        where
            m.current_revision = 1
        group by
            m.master_id
    )
    select
        gm.master_id               as master_id,
        cd.initials,
        cd.followups,
        e.pt,
        pt.pt_name                 p116_pt,
        soc.soc_name               p116_soc,
        (
            select
                listagg(lv_charval1
                        || ' > '
                        || lv_charval2
                        || ' > '
                        || lv_charval3, ',')
            from
                (               -- Change( add table instead of view )
                    select
                        r.master_id,
                        r.id,
                        r.product_id,
                        r.revision,
                        lv1.lv_charval2 as b_4_k_20_fda_19_1a,
                        lv2.lv_charval1,
                        lv2.lv_charval2,
                        lv2.lv_charval3
                    from
                             gom_e2bfda_b_4_k_20_fda_19_r r
                        join gom_lv lv1 on lv1.lv_refid = 604
                                           and lv1.lv_charval1 = r.b_4_k_20_fda_19_1a
                                           and lv1.lv_charval2 = 'Device Problem'
                        left join gom_lv lv2 on lv2.lv_refid = 605
                                                and lv2.lv_numval1 = r.b_4_k_20_fda_19_1b
                ) e
            where
                    e.master_id = gm.master_parent_id
                and e.revision = gom_current_prec_revision(gm.master_parent_id)
                and exists (    --update
                    select
                        1
                    from
                             gom_e2br3_g_k prod       -- Change( add table instead of view)
                        join gom_lv             lv on lv.lv_refid = 514
                                          and lv.lv_numval1 = prod.g_k_1
                                          and lv.lv_charval1 = 'Suspect'
                        join mpd_mp             p on p.halo_code = prod.mpid_target_override
                        join gom_process_master pm on pm.master_id = p.master_id
                                                      and pm.revision = p.revision
                                                      and pm.current_revision = 1
                                                      and pm.master_id = cs.child_num_23
                    where
                            prod.master_id = gm.master_parent_id
                        and prod.revision = gom_current_prec_revision(gm.master_parent_id)
                        and prod.id = e.product_id
                )
        )                          devcode,
        (
            select
                listagg(e.b_4_k_20_fda_17, ',')
            from
                gom_e2bfda_b_4_k_20 e   -- Change( add table instead of view)
            where
                    gm.master_parent_id = e.master_id
                and gom_current_prec_revision(gm.master_parent_id) = e.revision
                and e.b_4_k_20_fda_17 = 1
                and exists (        -- Change
                    select
                        1
                    from
                             gom_e2br3_g_k prod        -- Change( add table instead of view)
                        join gom_lv             lv on lv.lv_refid = 514
                                          and lv.lv_numval1 = prod.g_k_1
                                          and lv.lv_charval1 = 'Suspect'
                        join mpd_mp             p on p.halo_code = prod.mpid_target_override
                        join gom_process_master pm on pm.master_id = p.master_id
                                                      and pm.revision = p.revision
                                                      and pm.current_revision = 1
                                                      and pm.master_id = cs.child_num_23
                    where
                            prod.master_id = gm.master_parent_id
                        and prod.revision = gom_current_prec_revision(gm.master_parent_id)
                        and prod.id = e.product_id
                )
        )                          mf_checked,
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
            when exists (
                select
                    1
                from
                    gom_orgentities go
                where
                        to_char(go.orgentities_id) = to_char(dsur_conf.child_char255_3)
                    and go.current_revision = 1
                    and go.orgentities_country = cs.child_num_15                    --change new logic is added
            ) then
                'Domestic'
            else
                'Foreign'
        end                        as dom_foreign,
        exp.lv_charval2            as p116_exp_criteria,
        case
            when exp.lv_charval2 in ( '5-days', '30-days' ) then
                'Yes'
            else
                'No'
        end                        is_mf,
        nvl(cs.child_num_17, 0)    as p116_version,
        case
            when dsur_conf.child_char255_4 is null then
                null
            when (
                select
                    gom_check_multi_val_lov(dsur_conf.child_char255_4,
                                            to_char(lic.master_id))
                from
                         gom_process_master lic
                    join mpd_mp_license                    lic_details on lic_details.master_id = lic.master_id
                                                       and nvl(auth_num, application_num) = to_char(cs.child_char255_15)
                                                       and lic.current_revision = 1
                    join gom_process_master_linked_records prod on prod.linked_master_id = lic.master_id
                                                                   and prod.linked_revision = lic.revision
                                                                   and nvl(lic.master_deactivated, 0) = 0
                    join gom_process_master                p on p.master_id = prod.master_id
                                                 and p.revision = prod.revision
                                                 and p.current_revision = 1
                                                 and nvl(p.master_deactivated, 0) = 0
            ) = 1 then
                'Yes'
            else
                'No'
        end                        as most_susp,  -- Change( Changed this whole logic )
        case
            when exists (
                select
                    1
                from
                         gom_e2br3_g_k prod   -- Change( add table instead of view)
                    join gom_lv             lv on lv.lv_refid = 514
                                      and lv.lv_numval1 = prod.g_k_1
                                      and lv.lv_charval1 = 'Suspect'
                    join mpd_mp             p on p.halo_code = prod.mpid_target_override
                    join gom_process_master pm on p.master_id = pm.master_id
                                                  and p.revision = pm.revision
                                                  and pm.current_revision = 1
                where
                        prod.master_id = gm.master_parent_id
                    and prod.revision = gom_current_prec_revision(gm.master_parent_id)
                    and ( dsur_conf.child_char4000_1 is null
                          or gom_check_multi_val_lov(dsur_conf.child_char4000_1, pm.master_id) = 1 )
            ) then
                'Yes'
            else
                'No'
        end                        as icsr_has_selected_prod,
        (
            select
                master_title
            from
                gom_process_master gpm
            where
                    master_wf_id = 721 -- products
                and master_id = cs.child_num_23
                and master_deactivated = 0
                and current_revision = 1
        )                          p116_product
    from
             gom_process_master gm
        join latest_subm           ls on gm.master_parent_id = ls.icsr_id
                               and gm.master_id = ls.latest_subm_rec -- Change( add this direct from where clause to join condition)
        inner join concat_dates          cd on gm.master_parent_id = cd.icsr_id
                                      and gm.current_revision = 1
        join gom_process_child     cs on gm.master_id = cs.child_id
                                     and cs.page_id = 116
                                     and cs.child_revision = gm.revision
        join gom_process_master    icsr on gm.master_parent_id = icsr.master_id
                                        and icsr.current_revision = 1
                                        and nvl(icsr.master_deactivated, 0) = 0
        left join expcrt                exp on exp.lv_charval1 = cs.child_char255_11 -- Change( add this)
        join gom_process_child     dsur_conf on dsur_conf.child_current_revision = 1
                                            and dsur_conf.page_id = 143
                                            and dsur_conf.child_id = v('P119_MASTER_ID')
        left join events                e on gm.master_parent_id = e.master_id
        cross join latest_meddra_version lm -- Change( add this join )
        left join meddra_low_level_term llt on cs.child_num_7 = llt.llt_code
                                               and llt.meddra_version = lm.meddra_version
                                               and llt.language_code = 'EN' -- Checked
        left join meddra_pref_term      pt on llt.pt_code = pt.pt_code
                                         and pt.meddra_version = lm.meddra_version
                                         and pt.language_code = 'EN' -- Checked
        left join meddra_soc_term       soc on pt.pt_soc_code = soc.soc_code
                                         and soc.meddra_version = lm.meddra_version
                                         and soc.language_code = 'EN';

