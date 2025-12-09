-- liquibase formatted sql
-- changeset HALO:1764329019942 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_page_327_meddra_impact_report.sql
-- sqlcl_snapshot src/database/halo/views/gom_page_327_meddra_impact_report.sql:null:78f392f4676e2014fadb7d8d9f1395d854450536:create

create or replace force editionable view halo.gom_page_327_meddra_impact_report (
    collection_id,
    collection_name,
    collection_current_meddra_version,
    product_code,
    standard_label,
    collection_revision,
    term_name,
    term_code,
    term_level,
    free_floating_pts,
    pt_name,
    pt_code,
    llt_name,
    llt_code,
    s2_llt_shift_llt_name,
    s2_llt_shift_llt_code,
    s2_llt_shift_pt_name,
    s2_llt_shift_pt_code,
    s5_llt_name_change_llt_name,
    s5_llt_name_change_llt_code,
    s6_pt_name_change_pt_name,
    s6_pt_name_change_pt_code,
    s7_llt_added_to_pt_llt_name,
    s7_llt_added_to_pt_llt_code,
    s8_pt_replace_demoted_pt_name,
    s8_pt_replace_demoted_pt_code,
    s9_demoted_new_pt_name,
    s9_demoted_new_pt_code,
    s9_demoted_new_hlt_name,
    s9_demoted_new_hlt_code,
    s9_demoted_new_hlgt_name,
    s9_demoted_new_hlgt_code,
    s11_new_pt_added_to_hlt_name,
    s11_new_pt_added_to_hlt_code,
    s11_new_llt_added_to_hlt_name,
    s11_new_llt_added_to_hlt_code,
    s12_new_hlt_added_hlt_name,
    s12_new_hlt_added_hlt_code,
    s13_new_hlgt_added_hlgt_name,
    s13_new_hlgt_added_hlgt_code,
    s14_system_hlt_added_hlt_name,
    s14_system_hlt_added_hlt_code,
    s15_system_hlgt_added_hlgt_name,
    s15_system_hlgt_added_hlgt_code,
    s16_smqc_pt_demoted_new_pt_name,
    s16_smqc_pt_demoted_new_pt_code,
    s17_smqc_llt_moved_new_pt_name,
    s17_smqc_llt_moved_new_pt_code,
    s18_smqc_exist_pt_add_smq_name,
    s18_smqc_exist_pt_add_pt_name,
    s18_smqc_exist_pt_add_pt_code,
    s19_smqc_exist_llt_add_smq_name,
    s19_smqc_exist_llt_add_llt_name,
    s19_smqc_exist_llt_add_llt_code,
    s19_smqc_exist_llt_add_pt_name,
    s19_smqc_exist_llt_add_pt_code,
    s20_smqc_new_pt_add_pt_name,
    s20_smqc_new_pt_add_pt_code,
    s21_smqc_new_llt_add_llt_name,
    s21_smqc_new_llt_add_llt_code,
    s21_smqc_new_llt_add_pt_name,
    s21_smqc_new_llt_add_pt_code,
    s22_smqc_llt_promoted_to_pt,
    s23_smqc_scope_change_new_scope,
    s24_smqc_status_change_new_status,
    selection_type,
    last_modified_date,
    path,
    category,
    scope,
    weight,
    mq,
    languages
) as
    with meddra as (
        select
            nvl(
                v('P327_MEDDRA_VERSION'),
                26.1
            )                   as ver, 
			--NVL(V('P327_MEDDRA_VERSION'), halo.GOM_GET_COMMON_PROFILE_VALUE(parameter => 'Dictionaries', key => 'MedDRA version', flip => 0)) AS ver, 
            nvl(
                v('P327_LANGUAGE'),
                'EN'
            )                   as lang,
            v('P327_MASTER_ID') master_id,
            v('P327_REVISION')  revision
        from
            dual
    )
	-- Join lookup values as tables instead of scalar subqueries
    , lv_product_code as (
        select
            lv_numval1,
            lv_refid,
            lv_charval1
        from
            halo.gom_lv
        where
            lv_refid = 102845
    ), lv_standard_label as (
        select
            lv_numval1,
            lv_refid,
            lv_charval1
        from
            halo.gom_lv
        where
            lv_refid = 102841
    ), cte_smq_llt_changes as (
        select
            case
                when c.change_type = 'Scope Change'       then
                    c.scope
                when c.change_type = 'Status Change'      then
                    c.status
                when c.change_type = 'Promoted'           then
                    'Yes'
                when c.change_type = 'Existing LLT Added' then
                    c.smq
                when c.change_type = 'New LLT Added'      then
                    c.smq
            end       as val,
            term_code as code,
            c.term    llt_name,
            c.pt_code pt_code,
            c.pt      pt_name,
            c.smq_code,
            c.change_type
        from
                 halo.meddra_smq_llt_changes c
            join meddra on meddra.ver = c.meddra_version
                           and meddra.lang = c.language_code
        where
            c.change_type in ( 'Scope Change', 'Status Change', 'Promoted', 'Existing LLT Added', 'New LLT Added' )
    ), cte_pt as (
        select
            c.term_code pt_code,
            c.term      pt_name,
            c.smq_code,
            c.smq       smq_name,
            c.change_type
        from
                 halo.meddra_smq_pt_changes c
            join meddra on meddra.ver = c.meddra_version
                           and meddra.lang = c.language_code
        where
            c.change_type in ( 'Existing PT Added', 'New PT Added' )
    ), cte_meddra_full as (
        select
            llt_code,
            pt_code,
            pt_name,
            hlt_code,
            hlt_name,
            hlgt_code,
            hlgt_name,
            soc_code
        from
                 halo.meddra_full f
            join meddra on meddra.ver = f.meddra_version
                           and meddra.lang = f.language_code
    ), cte_seq_llt_combined as (
        select
            mseq.llt_code,
            mseq.llt_name,
            mseq.pt_code,                                                                                           /* New PT */
            mseq.language_code,
            mseq.meddra_version,
            mseq.llt_action_code,
            mseq.llt_mod_fld_num,
            (
                select
                    f.pt_name
                from
                    cte_meddra_full f
                where
                        f.pt_code = mseq.pt_code
                    and f.llt_code = mseq.llt_code
                fetch first 1 rows only
            )   pt_name,
            (
                select
                    f.hlt_code
                from
                    cte_meddra_full f
                where
                    f.llt_code = mseq.llt_code
                fetch first 1 rows only
            )   hlt_code,
			-- Flags for use in main query
            case
                when mseq.llt_action_code = 'M'                                                                     /* Move */
                     and 6                                                                                          /* PT Code */ in (
                    select
                        regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level) is not null
                ) then
                    1
                else
                    0
            end as is_move_to_new_pt,
            case
                when mseq.llt_action_code = 'M'                                                                     /* Move */
                     and 5                                                                                          /* Name changed */
                     in (
                    select
                        regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level) is not null
                ) then
                    1
                else
                    0
            end as is_name_change,
            case
                when mseq.llt_action_code = 'A'                                                                    /* Added */ then
                    1
                else
                    0
            end as is_added
        from
                 halo.meddra_seq_low_level_term mseq                                                                    /*MedDRA change table */
            join meddra on meddra.ver = mseq.meddra_version
                           and meddra.lang = mseq.language_code
        where
            mseq.llt_action_code in ( 'M', 'A' )
    ), cte_seq_pt_combined as (
        select
            mseq.pt_code,
            mseq.pt_name,
            mseq.pt_soc_code,
            mseq.meddra_version,
            mseq.language_code,
            mseq.pt_action_code,
            mseq.pt_mod_fld_num,

			-- Flag for PT name change
            case
                when mseq.pt_action_code = 'M'                                                                      /* Move */
                     and 5                                                                                          /* Name changed */
                     in (
                    select
                        regexp_substr(mseq.pt_mod_fld_num, '[^ ]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(mseq.pt_mod_fld_num, '[^ ]+', 1, level) is not null
                ) then
                    1
                else
                    0
            end as is_name_change,

			-- Flag for demotion
            case
                when mseq.pt_action_code = 'D' then
                    1
                else
                    0
            end as is_demoted,                                    /* Demotion */

			-- Flag for added PT
            case
                when mseq.pt_action_code = 'A' then
                    1
                else
                    0
            end as is_added                                       /* Added */
        from
                 halo.meddra_seq_pref_term mseq                                                                          /*MedDRA change table */
            join meddra on meddra.ver = mseq.meddra_version
                           and meddra.lang = mseq.language_code
        where
            mseq.pt_action_code in ( 'M', 'A', 'D' )
    )
    select
        m.master_id                            as collection_id,
			/* Meta-data */
        nvl(m.master_title, c.child_char255_2) as collection_name,
        c.child_num_6                          as collection_current_meddra_version,
        lv1.lv_charval1                        as product_code,
        lv2.lv_charval1                        as standard_label,
        m.revision                             as collection_revision,
        txc.term_name,
        txc.code                               term_code,
        txc.term_level,
        case
            when exists (
                select
                    1
                from
                    halo.term_level_x_collection
                where
                        collection_id = m.master_id
                    and collection_revision = m.revision
                    and term_level = 'PT'
            ) then
                'Yes'
            else
                'No'
        end                                    free_floating_pts,
        mxc.meddra_pt_name                     pt_name,
        mxc.meddra_pt_code                     pt_code,
        mxc.meddra_llt_name                    llt_name,
        mxc.meddra_llt_code                    llt_code,
			-- Scenarios
        s2.llt_name                            s2_llt_shift_llt_name,
        s2.llt_code                            s2_llt_shift_llt_code,
        s2.pt_name                             s2_llt_shift_pt_name,
        s2.pt_code                             s2_llt_shift_pt_code,
        s5.llt_name                            s5_llt_name_change_llt_name,
        s5.llt_code                            s5_llt_name_change_llt_code,
        s6.pt_name                             s6_pt_name_change_pt_name,
        s6.pt_code                             s6_pt_name_change_pt_code,
        s7.llt_name                            s7_llt_added_to_pt_llt_name,
        s7.llt_code                            s7_llt_added_to_pt_llt_code,
        s8.pt_name                             s8_pt_replace_demoted_pt_name,
        s8.pt_code                             s8_pt_replace_demoted_pt_code,
        s9.pt_name                             s9_demoted_new_pt_name,
        s9.pt_code                             s9_demoted_new_pt_code,
        s9.hlt_name                            s9_demoted_new_hlt_name,
        s9.hlt_code                            s9_demoted_new_hlt_code,
        s9.hlgt_name                           s9_demoted_new_hlgt_name,
        s9.hlgt_code                           s9_demoted_new_hlgt_code,
        s11pt.pt_name                          s11_new_pt_added_to_hlt_name,
        s11pt.pt_code                          s11_new_pt_added_to_hlt_code,
        s11llt.llt_name                        s11_new_llt_added_to_hlt_name,
        s11llt.llt_code                        s11_new_llt_added_to_hlt_code,
        s12.hlt_name                           s12_new_hlt_added_hlt_name,
        s12.hlt_code                           s12_new_hlt_added_hlt_code,
        s13.hlgt_name                          s13_new_hlgt_added_hlgt_name,
        s13.hlgt_code                          s13_new_hlgt_added_hlgt_code,
        s14.hlt_name                           s14_system_hlt_added_hlt_name,
        s14.hlt_code                           s14_system_hlt_added_hlt_code,
        s15.hlgt_name                          s15_system_hlgt_added_hlgt_name,
        s15.hlgt_code                          s15_system_hlgt_added_hlgt_code,
        s16.pt_name                            s16_smqc_pt_demoted_new_pt_name,
        s16.pt_code                            s16_smqc_pt_demoted_new_pt_code,
        s17.pt_name                            s17_smqc_llt_moved_new_pt_name,
        s17.pt_code                            s17_smqc_llt_moved_new_pt_code,
			-- Scenarios (SMQ)
        s18.smq_name                           s18_smqc_exist_pt_add_smq_name, -- flag existing rows (i.e. from other SMQs or individually added terms, which are now in an SMQ)
        null                                   s18_smqc_exist_pt_add_pt_name,
        null                                   s18_smqc_exist_pt_add_pt_code,
        s19.smq_name                           s19_smqc_exist_llt_add_smq_name, -- flag existing rows (i.e. from other SMQs or individually added terms, which are now in an SMQ)
        null                                   s19_smqc_exist_llt_add_llt_name,
        null                                   s19_smqc_exist_llt_add_llt_code,
        null                                   s19_smqc_exist_llt_add_pt_name,
        null                                   s19_smqc_exist_llt_add_pt_code,
        null                                   s20_smqc_new_pt_add_pt_name,
        null                                   s20_smqc_new_pt_add_pt_code,
        null                                   s21_smqc_new_llt_add_llt_name,
        null                                   s21_smqc_new_llt_add_llt_code,
        null                                   s21_smqc_new_llt_add_pt_name,
        null                                   s21_smqc_new_llt_add_pt_code,
        s22.val                                s22_smqc_llt_promoted_to_pt,
        s23llt.val || s23pt.val                s23_smqc_scope_change_new_scope,
        s24llt.val || s24pt.val                s24_smqc_status_change_new_status,
			-- End scenarios
        txc.selection_type,
        txc.last_modified_date,
        txc.path,
        txc.category,
        txc.scope,
        txc.weight,
        txc.mq,
        meddra.lang                            as languages
    from
             halo.gom_process_master m                                                                             /* Join on master to ensure we get all collections - all collections without any terms */
        join meddra on nvl(meddra.master_id, m.master_id) = m.master_id
                       and nvl(meddra.revision, m.revision) = m.revision
	/* This section builds one line per LLT inside the collection */

	/* MQ metadata */
        left join halo.gom_process_child       c on c.child_id = m.master_id
                                              and c.child_revision = m.revision
                                              and c.page_id = 291
        left join halo.term_level_x_collection txc /* Ensure we only show latest / current revision if no master_id is provided */ on
        m.master_id = txc.collection_id
                                                      and m.revision = txc.collection_revision
	/* Collection */
        left join halo.meddra_x_collection     mxc on mxc.collection_id = txc.collection_id
                                                  and mxc.collection_revision = txc.collection_revision
                                                  and mxc.orig_from_lvl = txc.term_level
                                                  and mxc.orig_from_code = txc.code
        left join lv_product_code              lv1 on lv1.lv_numval1 = c.child_num_10
        left join lv_standard_label            lv2 on lv2.lv_numval1 = c.child_num_8
	---------------------------------------------------------
	-- 2 - LLT shifts of existing PT/LLTs in the term collection
        left join cte_seq_llt_combined         s2 on s2.is_move_to_new_pt = 1
                                             and s2.llt_code = mxc.meddra_llt_code
                                             and s2.pt_code in                                                                                                                       /* Check that the new PT is in the collection */
                                             (
            select
                x.meddra_pt_code
            from
                halo.meddra_x_collection x
            where
                    x.collection_id = m.master_id
                and x.collection_revision = m.revision
                and x.orig_from_lvl != 'LLT'                                 /* From PT or higher */
        )

	---------------------------------------------------------
	-- 5 - Term name changes (LLT)  -- LLTs modified for a any PT in collection
        left join cte_seq_llt_combined         s5 on s5.is_name_change = 1
                                             and s5.llt_code = mxc.meddra_llt_code
                                             and mxc.orig_from_lvl != 'LLT'                                                                 /* From PT or higher */

	---------------------------------------------------------
	-- 6 - Term name changes (PT)
        left join cte_seq_pt_combined          s6 on s6.is_name_change = 1
                                            and s6.pt_code = mxc.meddra_pt_code
                                            and mxc.orig_from_lvl != 'LLT'                                                                 /* From PT or higher */

	---------------------------------------------------------
	-- 7 - New LLT added to PT
	-- LLT added (PT or HLT context)
        left join cte_seq_llt_combined         s7 on s7.is_added = 1
                                             and s7.pt_code = mxc.meddra_pt_code
                                             and mxc.orig_from_lvl != 'LLT'                                                                           /* From PT or higher */

	---------------------------------------------------------
	-- 8 - System Inserted PT to Replace PT demoted to LLT
        left join (
            select
                s.pt_code as old_pt_code,
                s.pt_name as old_pt_name,
                s.pt_soc_code,
                s.meddra_version,
                s.language_code,
                s.pt_action_code,
                s.pt_mod_fld_num,
                (
                    select
                        pt_code
                    from
                        halo.meddra_full f
                    where
                            f.llt_code = s.pt_code
                        and f.soc_code = s.pt_soc_code
                        and f.meddra_version = s.meddra_version
                        and f.language_code = s.language_code
                    fetch first 1 rows only
                )         as pt_code,                                                                                                          /* New PT code */
                (
                    select
                        pt_name
                    from
                        halo.meddra_full f
                    where
                            f.llt_code = s.pt_code
                        and f.soc_code = s.pt_soc_code
                        and f.meddra_version = s.meddra_version
                        and f.language_code = s.language_code
                    fetch first 1 rows only
                )         as pt_name                                                                                                           /* New PT name */
            from
                cte_seq_pt_combined s
            where
                s.is_demoted = 1                                                                                                                                    /* Demotion */
        )                            s8 on s8.old_pt_code = mxc.meddra_pt_code
                and mxc.meddra_soc_code = s8.pt_soc_code
                and mxc.orig_from_lvl != 'LLT'                                                                                                                    /* From PT or higher */
                and (
            select
                pt_code
            from
                halo.meddra_full
            where
                    llt_code = s8.pt_code
                and meddra_version = meddra.ver
                and language_code = meddra.lang
                and soc_code = s8.pt_soc_code
            fetch first 1 rows only
        ) not in                                                                                               /* Check that the new PT is not in the collection */
        (
            select
                x.meddra_pt_code
            from
                halo.meddra_x_collection x
            where
                    x.collection_id = m.master_id
                and x.collection_revision = m.revision
                and x.orig_from_lvl != 'LLT'
        )                 /* From PT or higher */

	---------------------------------------------------------
	-- 9 - Demotions
        left join (
            select
                mseq.pt_code old_pt_code,
                mseq.pt_soc_code,
                mf.pt_code,                                                                                                                   /* New PT code */
                mf.pt_name,                                                                                                                   /* New PT name */
                mf.hlt_name,                                                                                                                 /* New hlt name */
                mf.hlt_code,                                                                                                                 /* New hlt code */
                mf.hlgt_name,                                                                                                               /* New HLGT name */
                mf.hlgt_code                                                                                                                /* New HLGT code */
            from
                cte_seq_pt_combined mseq                                                                                                                       /*MedDRA change table */
                left join (
                    select
                        llt_code,
                        soc_code,
                        pt_code,
                        pt_name,
                        hlt_name,
                        hlt_code,
                        hlgt_name,
                        hlgt_code,
                        row_number()
                        over(partition by llt_code, soc_code
                             order by
                                 pt_code
                        ) as rn
                    from
                        cte_meddra_full
                )                   mf on mseq.pt_code = mf.llt_code
                        and mseq.pt_soc_code = mf.soc_code
                        and mf.rn = 1
            where
                mseq.is_demoted = 1                                                                                                                                     /* Demotion */
        )                            s9 on s9.old_pt_code = mxc.meddra_pt_code
                and mxc.meddra_soc_code = s9.pt_soc_code
                and mxc.orig_from_lvl != 'LLT'                                                                                                                                   /* From PT or higher */
                and (
            select
                pt_code
            from
                halo.meddra_full
            where
                    llt_code = s9.pt_code
                and meddra_version = meddra.ver
                and language_code = meddra.lang
                and soc_code = s9.pt_soc_code
            fetch first 1 rows only
        ) in                                                                                                       /* Check that the new PT IS in the collection */
        (
            select
                x.meddra_pt_code
            from
                halo.meddra_x_collection x
            where
                    x.collection_id = m.master_id
                and x.collection_revision = m.revision
                and x.orig_from_lvl != 'LLT'
        )                     /* From PT or higher */
	---------------------------------------------------------
	-- 11 - New PT added to HLT
        left join (
            select
                mseq.pt_name,
                mseq.pt_code,
                mseq.pt_soc_code,
                (
                    select
                        hlt_code
                    from
                        cte_meddra_full
                    where
                            pt_code = mseq.pt_code
                        and soc_code = mseq.pt_soc_code
                    fetch first 1 rows only
                ) hlt_code
            from
                cte_seq_pt_combined mseq                                                                                                                       /*MedDRA change table */
            where
                mseq.is_added = 1                                                                                                                                     /* Added */
        )                            s11pt on s11pt.hlt_code = mxc.meddra_hlt_code
                   and s11pt.pt_soc_code = mxc.meddra_soc_code
                   and mxc.orig_from_lvl = 'HLT'
	---------------------------------------------------------
	-- 11 - New LLT added to HLT
        left join (
            select
                s.*
            from
                cte_seq_llt_combined s
            where
                s.is_added = 1                                                                                                                                          /* Added */
        )                            s11llt on s11llt.hlt_code = mxc.meddra_hlt_code
                    and mxc.orig_from_lvl = 'HLT'

	---------------------------------------------------------
	-- 12 - New HLT added to HLGT
        left join (
            select
                (
                    select
                        f.hlt_name
                    from
                        halo.meddra_hlt_pref_term f
                    where
                            hlt_code = mseq.hlt_code
                        and meddra.ver = meddra_version
                        and meddra.lang = language_code
                ) hlt_name,
                mseq.hlt_code,
                mseq.hlgt_code
            from
                     halo.meddra_seq_hlgt_hlt_comp mseq                                                                                                                   /*MedDRA change table */
                join meddra on meddra.ver = meddra_version
                               and meddra.lang = language_code
            where
                mseq.h_h_action_code = 'A'                                                                                                                                    /* Added */
        )                            s12 on s12.hlgt_code = mxc.meddra_hlgt_code
                 and mxc.orig_from_lvl = 'HLGT'
	---------------------------------------------------------
	-- 13 - New HLGT added to SOC
        left join (
            select
                (
                    select
                        f.hlgt_name
                    from
                        halo.meddra_hlgt_pref_term f
                    where
                            hlgt_code = mseq.hlgt_code
                        and meddra.ver = meddra_version
                        and meddra.lang = language_code
                ) hlgt_name,
                mseq.hlgt_code,
                mseq.soc_code
            from
                     halo.meddra_seq_soc_hlgt_comp mseq                                                                                                                   /*MedDRA change table */
                join meddra on meddra.ver = meddra_version
                               and meddra.lang = language_code
            where
                mseq.s_h_action_code = 'A'                                                                                                                                    /* Added */
        )                            s13 on s13.soc_code = mxc.meddra_soc_code
                 and mxc.orig_from_lvl = 'SOC'
	---------------------------------------------------------
	-- 14 - System inserted HLT to replace complex change
        left join (
            select
                (
                    select
                        f.hlt_name
                    from
                        halo.meddra_hlt_pref_term f
                    where
                            hlt_code = nm.hlt_code
                        and meddra.ver = meddra_version
                        and meddra.lang = language_code
                )             hlt_name,
                nm.hlt_code,
                mseq.hlt_code old_hlt_code,
                c.pt_code     old_pt_code
            from
                     halo.meddra_seq_hlt_pref_term mseq                                                                                                                             /*MedDRA change table */
                join meddra on meddra.ver = mseq.meddra_version
                               and meddra.lang = mseq.language_code
                join halo.meddra_seq_hlt_pref_term nm                                                                                                                             /* New / Added HLTs */
                join halo.meddra_hlt_pref_comp c on c.hlt_code = nm.hlt_code
                                                    and c.language_code = nm.language_code
                                                    and c.meddra_version = nm.meddra_version on nm.language_code = mseq.language_code
                                                                                                and nm.meddra_version = mseq.meddra_version
                                                                                                and nm.hlt_action_code = 'A'                                                    /* Added */
            where
                mseq.hlt_action_code = 'D'                                                                                                                                            /* Deleted */
        )                            s14 on s14.old_hlt_code = mxc.meddra_hlt_code
                 and mxc.orig_from_lvl = 'HLT'
                 and mxc.meddra_pt_code = s14.old_pt_code
	---------------------------------------------------------
	-- 15 - System inserted HLGT to replace complex change
        left join (
            select
                (
                    select
                        f.hlgt_name
                    from
                        halo.meddra_hlgt_pref_term f
                    where
                            hlgt_code = nm.hlgt_code
                        and meddra.ver = meddra_version
                        and meddra.lang = language_code
                )              hlgt_name,
                nm.hlgt_code,
                mseq.hlgt_code old_hlgt_code,
                c.hlt_code     old_hlt_code
            from
                     halo.meddra_seq_hlgt_pref_term mseq                                                                                                                            /*MedDRA change table */
                join meddra on meddra.ver = mseq.meddra_version
                               and meddra.lang = mseq.language_code
                join halo.meddra_seq_hlgt_pref_term nm                                                                                                                           /* New / Added HLGTs */
                join halo.meddra_seq_hlgt_hlt_comp c on c.hlgt_code = nm.hlgt_code
                                                        and c.language_code = nm.language_code
                                                        and c.meddra_version = nm.meddra_version on nm.language_code = mseq.language_code
                                                                                                    and nm.meddra_version = mseq.meddra_version
                                                                                                    and nm.hlgt_action_code = 'A'                                                   /* Added */
            where
                mseq.hlgt_action_code = 'D'                                                                                                                                           /* Deleted */
        )                            s15 on s15.old_hlgt_code = mxc.meddra_hlgt_code
                 and mxc.orig_from_lvl = 'HLGT'
                 and mxc.meddra_hlt_code = s15.old_hlt_code
	---------------------------------------------------------
	-- 16 -  PT that is part of an SMQ has been demoted to LLT
        left join (
            select
                mseq.pt_code old_pt_code,
                mseq.pt_soc_code,
                (
                    select
                        pt_code
                    from
                        cte_meddra_full
                    where
                            llt_code = mseq.pt_code
                        and soc_code = mseq.pt_soc_code
                    fetch first 1 rows only
                )            pt_code,                                                                                                                   /* New PT code */
                (
                    select
                        pt_name
                    from
                        cte_meddra_full
                    where
                            llt_code = mseq.pt_code
                        and soc_code = mseq.pt_soc_code
                    fetch first 1 rows only
                )            pt_name                                                                                                                    /* New PT name */
            from
                cte_seq_pt_combined mseq                                                                                                                       /*MedDRA change table */
            where
                mseq.is_demoted = 1                                                                                                                                  /* Demotion */
        )                            s16 on s16.old_pt_code = mxc.meddra_pt_code
                 and mxc.meddra_soc_code = s16.pt_soc_code
                 and mxc.orig_from_lvl = 'SMQ'                                                           /* From SMQ */
	---------------------------------------------------------
	-- 17 -  LLT linked to a SMQ has moved to different PT
        left join cte_seq_llt_combined         s17 on s17.is_move_to_new_pt = 1
                                              and s17.llt_code = mxc.meddra_llt_code
                                              and mxc.orig_from_lvl = 'SMQ'                                                           /* From SMQ */

	-----------------------------------------------------------
	-- 18 -  PT added to SMQ (from a previous MedDRA version)
        left join (
            select
                c.pt_code,
                c.smq_name
            from
                cte_pt c
            where
                c.change_type = 'Existing PT Added'
        )                            s18 on s18.pt_code = mxc.meddra_pt_code
	-----------------------------------------------------------
	-- 19 -  LLT added to SMQ (from a previous MedDRA version)
        left join (
            select
                c.code llt_code,
                c.val  smq_name
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Existing LLT Added'
        )                            s19 on s19.llt_code = mxc.meddra_llt_code
	-----------------------------------------------------------
	-- 22 -  LLT in SMQ Promoted
        left join (
            select
                c.code llt_code,
                c.val
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Promoted'
        )                            s22 on s22.llt_code = mxc.meddra_llt_code
	-----------------------------------------------------------
	-- 23 -  LLT or PT Scope change (SMQ)
        left join (
            select
                c.code            code,
                c.val || ' (LLT)' val
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Scope Change'
        )                            s23llt on s23llt.code = mxc.meddra_llt_code
        left join (
            select
                c.code           code,
                c.val || ' (PT)' val
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Scope Change'
        )                            s23pt on s23pt.code = mxc.meddra_pt_code
	-----------------------------------------------------------
	-- 24 -  LLT or PT Status change (SMQ)
        left join (
            select
                c.code,
                c.val || ' (LLT)' val
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Status Change'
        )                            s24llt on s24llt.code = mxc.meddra_llt_code
        left join (
            select
                c.code,
                c.val || ' (PT)' val
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Status Change'
        )                            s24pt on s24pt.code = mxc.meddra_pt_code
    where
            m.current_revision = 1
        and m.master_deactivated = 0
        and m.master_coreprocess = 20                                                                                                           /* limit to collection module to improve performance */
        and txc.term_level != 'LLT'                                                                                                                 -- LLTs can technically be selected, but should not
		-- Only show impacted items - the 2nd block will pull all terms irrespectively of whether they are impacted or not

        and ( nvl(s2.llt_code, 0) != 0
              or nvl(s2.pt_code, 0) != 0
              or nvl(s5.llt_code, 0) != 0
              or nvl(s6.pt_code, 0) != 0
              or nvl(s7.llt_code, 0) != 0
              or nvl(s8.pt_code, 0) != 0
              or nvl(s9.pt_code, 0) != 0
              or nvl(s9.hlt_code, 0) != 0
              or nvl(s9.hlgt_code, 0) != 0
              or nvl(s11pt.pt_code, 0) != 0
              or nvl(s11llt.llt_code, 0) != 0
              or nvl(s12.hlt_code, 0) != 0
              or nvl(s13.hlgt_code, 0) != 0
              or nvl(s14.hlt_code, 0) != 0
              or nvl(s15.hlgt_code, 0) != 0
              or nvl(s16.pt_code, 0) != 0
              or nvl(s17.pt_code, 0) != 0
              or nvl(s18.smq_name, '0') != '0'
              or nvl(s19.smq_name, '0') != '0'
              or nvl(s22.val, '0') != '0'
              or nvl(s23llt.val, '0') != '0'
              or nvl(s24llt.val, '0') != '0'
              or nvl(s23pt.val, '0') != '0'
              or nvl(s24pt.val, '0') != '0' )
    union all
    select
        m.master_id                            as collection_id,
		 /* Meta-data */
        nvl(m.master_title, c.child_char255_2) as colletion_name,
        c.child_num_6                          as collection_current_meddra_version,
        lv1.lv_charval1                        as product_code,
        lv2.lv_charval1                        as standard_label,
        m.revision                             as collection_revision,
        txc.term_name,
        txc.code                               term_code,
        txc.term_level,
        case
            when exists (
                select
                    1
                from
                    halo.term_level_x_collection
                where
                        collection_id = m.master_id
                    and collection_revision = m.revision
                    and term_level = 'PT'
            ) then
                'Yes'
            else
                'No'
        end                                    free_floating_pts,
        null                                   pt_name,
        null                                   pt_code,
        null                                   llt_name,
        null                                   llt_code,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null                                   s18_smqc_exist_pt_add_smq_name,
        s18.pt_name                            s18_smqc_exist_pt_add_pt_name,
        s18.pt_code                            s18_smqc_exist_pt_add_pt_code,
        null                                   s19_smqc_exist_llt_add_smq_name,
        s19.llt_name                           s19_smqc_exist_llt_add_llt_name,
        s19.llt_code                           s19_smqc_exist_llt_add_llt_code,
        s19.pt_name                            s19_smqc_exist_llt_add_pt_name,
        s19.pt_code                            s19_smqc_exist_llt_add_pt_code,
        s20.pt_name                            s20_smqc_new_pt_add_pt_name,
        s20.pt_code                            s20_smqc_new_pt_add_pt_code,
        s21.llt_name                           s21_smqc_new_llt_add_llt_name,
        s21.llt_code                           s21_smqc_new_llt_add_llt_code,
        s21.pt_name                            s21_smqc_new_llt_add_pt_name,
        s21.pt_code                            s21_smqc_new_llt_add_pt_code,
        null                                   s22_smqc_llt_promoted_to_pt,
        null                                   s23_smqc_scope_change_new_scope,
        null                                   s24_smqc_status_change_new_status,
		 -- End scenarios
        txc.selection_type,
        txc.last_modified_date,
        txc.path,
        txc.category,
        txc.scope,
        txc.weight,
        txc.mq,
        meddra.lang                            as languages
    from
             halo.gom_process_master m                                                                             /* Join on master to ensure we get all collections - all collections without any terms */
        join meddra on nvl(meddra.master_id, m.master_id) = m.master_id
                       and nvl(meddra.revision, m.revision) = m.revision

	/* This section builds one line per LLT inside the collection */

	/* MQ metadata */
        left join halo.gom_process_child       c on c.child_id = m.master_id
                                              and c.child_revision = m.revision
                                              and c.page_id = 291
	/* Collection */
        left join halo.term_level_x_collection txc                                                                       /* Ensure we only show latest / current revision if no master_id is provided */
        on m.master_id = txc.collection_id
                                                      and m.revision = txc.collection_revision
        left join lv_product_code              lv1 on lv1.lv_numval1 = c.child_num_10
        left join lv_standard_label            lv2 on lv2.lv_numval1 = c.child_num_8
        join halo.gom_process_master      smq
        left join (
            select
                c.pt_code,
                c.pt_name,
                c.smq_code
            from
                cte_pt c
            where
                c.change_type = 'Existing PT Added'
        )                            s18 on s18.smq_code = substr(smq.source_system_ref,
                                       instr(smq.source_system_ref, '-', -1) + 1)                                    -- Just list the new PT on a separate line in the report
	-----------------------------------------------------------
	-- 19 -  LLT added to SMQ (from a previous MedDRA version)
        left join (
            select
                c.code llt_code,
                c.llt_name,
                c.pt_code,
                c.pt_name,
                c.smq_code
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'Existing LLT Added'
        )                            s19 on s19.smq_code = substr(smq.source_system_ref,
                                       instr(smq.source_system_ref, '-', -1) + 1)                                   -- Just list the new LLT on a separate line in the report
	-----------------------------------------------------------
	-- 20 -  PT added to SMQ (from a existing (new) MedDRA version)
        left join (
            select
                c.pt_code,
                c.pt_name,
                c.smq_code
            from
                cte_pt c
            where
                c.change_type = 'New PT Added'
        )                            s20 on s20.smq_code = substr(smq.source_system_ref,
                                       instr(smq.source_system_ref, '-', -1) + 1)                                    -- Just list the new PT on a separate line in the report
	-----------------------------------------------------------
	-- 21 -  LLT added to SMQ (from a previous MedDRA version)
        left join (
            select
                c.code llt_code,
                c.llt_name,
                c.pt_name,
                c.pt_code,
                c.smq_code
            from
                cte_smq_llt_changes c
            where
                c.change_type = 'New LLT Added'
        )                            s21 on s21.smq_code = substr(smq.source_system_ref,
                                       instr(smq.source_system_ref, '-', -1) + 1)                                   -- Just list the new LLT on a separate line in the report
                                        on smq.master_id = txc.code
                                                                                     and term_level = 'SMQ'
    where
            m.current_revision = 1
        and m.master_deactivated = 0
        and m.master_coreprocess = 20                                                   /* limit to collection module to improve performance */
	
    /* Enable to show impacted rows only */
	/* 
        and (
               nvl(s18.pt_code, 0) != 0 or 
               nvl(s19.llt_code, 0) != 0 or 
               nvl(s19.pt_code, 0) != 0 or 
               nvl(s20.pt_code, 0) != 0 or 
               nvl(s21.llt_code, 0) != 0 or 
               nvl(s21.pt_code, 0) != 0

        ) */
        
    /* LLTs can technically be selected, but should not */
        and txc.term_level != 'LLT';

