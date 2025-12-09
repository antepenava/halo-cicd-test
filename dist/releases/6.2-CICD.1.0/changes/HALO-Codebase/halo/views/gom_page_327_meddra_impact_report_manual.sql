-- liquibase formatted sql
-- changeset HALO:1764329020335 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_page_327_meddra_impact_report_manual.sql
-- sqlcl_snapshot src/database/halo/views/gom_page_327_meddra_impact_report_manual.sql:null:15d4e98a1f9911a93a9d3772174ef0663abe035a:create

create or replace force editionable view halo.gom_page_327_meddra_impact_report_manual (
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
    s1_llt_under_diff_pt_pt_name,
    s1_llt_under_diff_pt_pt_code,
    s3_promoted_to_pt_outside_pt_name,
    s3_promoted_to_pt_outside_pt_code,
    s4_llt_non_current_llt_name,
    s4_llt_non_current_llt_code,
    s10_new_pt_by_hlt_pt_name,
    s10_new_pt_by_hlt_pt_code,
    s10_new_pt_by_hlt_hlt_name,
    s10_new_pt_by_hlt_primary,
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
			/* NVL(V('P327_MEDDRA_VERSION'), halo.GOM_GET_COMMON_PROFILE_VALUE(parameter => 'Dictionaries', key => 'MedDRA version', flip => 0)) AS ver,  */
            nvl(
                v('P327_LANGUAGE'),
                'EN'
            )                   as lang,
            v('P327_MASTER_ID') master_id,
            v('P327_REVISION')  revision
        from
            dual
    )
	/* Join lookup values as tables instead of scalar subqueries */, lv_product_code as (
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
    )

	/* S1 + S3 scenario terms (free floating PTs and LLTs promoted to PTs) */, s1s3 as (
        select
            mseq.llt_code,
            mseq.llt_name,
            mseq.pt_code,                                           /* New PT */
            case
                when mseq.llt_code = mseq.pt_code then
                    'S3'         /* Promotion */
                else
                    'S1'                                           /* exclude promotions */
            end as scenario_type,
            (
                select
                    f.pt_name
                from
                         halo.meddra_full f
                    join meddra on meddra.ver = f.meddra_version
                                   and meddra.lang = f.language_code
                where
                        f.pt_code = mseq.pt_code
                    and f.llt_code = mseq.llt_code
                fetch first 1 rows only
            )   as pt_name
        from
                 halo.meddra_seq_low_level_term mseq
            join meddra on meddra.ver = mseq.meddra_version
                           and meddra.lang = mseq.language_code
        where
                mseq.llt_action_code = 'M'                            /* Move */
            and ( 6                                                                                                                                                              /* PT Code */
            in /* Split string on blank space - faster than like-search */ (
                select
                    regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level)
                from
                    dual
                connect by
                    regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level) is not null
            ) ) /* PT Code */
    )

	/* S4 scenario: Non-current LLTs */, s4 as (
        select
            mseq.llt_code,
            mseq.llt_name
        from
                 halo.meddra_seq_low_level_term mseq
            join meddra on meddra.ver = mseq.meddra_version
                           and meddra.lang = mseq.language_code
        where
                mseq.llt_action_code = 'M'
            and mseq.llt_currency = 'N'
            and ( 13                                                                                                                                                  /* Change in currency */
            in /* Split string on blank space - faster than like-search */ (
                select
                    regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level)
                from
                    dual
                connect by
                    regexp_substr(mseq.llt_mod_fld_num, '[^ ]+', 1, level) is not null
            ) )
    )
	/* S10 scenario: New PTs by HLT --- PTs also added to an HLT that is a parent to the free-floating PT from the collection OK */, s10
    as (
        select distinct
            mseq.pt_name,
            mseq.pt_code,
            f.hlt_code                                  /* Multiple LLT codes can be present */
        from
                 halo.meddra_seq_pref_term mseq                                                     /* MedDRA change table */
            join meddra on meddra.lang = mseq.language_code
                           and meddra.ver = mseq.meddra_version
            join halo.meddra_full f on f.meddra_version = mseq.meddra_version
                                       and f.language_code = mseq.language_code
                                       and f.pt_code = mseq.pt_code                                                        /* Find all links - both primary and non-primary */
        where
            mseq.pt_action_code = 'A'
    )
    select /*+ FIRST_ROWS(100) */ distinct
        m.master_id                            as collection_id,
		   /* Meta-data */
        nvl(m.master_title, c.child_char255_2) as collection_name,
        c.child_num_6                          as collection_current_meddra_version,
        lv1.lv_charval1                        as product_code,
        lv2.lv_charval1                        as standard_label,
        m.revision                             as collection_revision,
        txc.term_name,
        txc.code                               as term_code,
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
        end                                    as free_floating_pts,
        mxc.meddra_pt_name                     as pt_name,
        mxc.meddra_pt_code                     as pt_code,
        mxc.meddra_llt_name                    as llt_name,
        mxc.meddra_llt_code                    as llt_code,
        case
            when s1s3.scenario_type = 'S1' then
                s1s3.pt_name
        end                                    as s1_llt_under_diff_pt_pt_name,
        case
            when s1s3.scenario_type = 'S1' then
                s1s3.pt_code
        end                                    as s1_llt_under_diff_pt_pt_code,
        case
            when s1s3.scenario_type = 'S3' then
                s1s3.pt_name
        end                                    as s3_promoted_to_pt_outside_pt_name,
        case
            when s1s3.scenario_type = 'S3' then
                s1s3.pt_code
        end                                    as s3_promoted_to_pt_outside_pt_code,
        s4.llt_name                            as s4_llt_non_current_llt_name,
        s4.llt_code                            as s4_llt_non_current_llt_code,
        s10.pt_name                            as s10_new_pt_by_hlt_pt_name,
        s10.pt_code                            as s10_new_pt_by_hlt_pt_code,
        case
            when s10.pt_code is not null then
                mxc.meddra_hlt_name
            else
                null
        end                                    as s10_new_pt_by_hlt_hlt_name,
        (
            select
                decode(f.primary_soc_flag, 1, 'Yes', 0, 'No',
                       null)
            from
                     halo.meddra_full f
                join meddra on f.meddra_version = meddra.ver
                               and f.language_code = meddra.lang               /* Is existing PT added as primary path to the HLT where the new PT is introduced? */
            where
                    to_char(f.pt_code) = txc.code
                and f.hlt_code = s10.hlt_code
            fetch first 1 rows only
        )                                      as s10_new_pt_by_hlt_primary,
        txc.selection_type,
        txc.last_modified_date,
        txc.path,
        txc.category,
        txc.scope,
        txc.weight,
        txc.mq,
        meddra.lang                            as languages
    from
             halo.gom_process_master m                                                                                              /* Join on master to ensure we get all collections - all collections without any terms */
        join meddra on nvl(meddra.master_id, m.master_id) = m.master_id
                       and nvl(meddra.revision, m.revision) = m.revision
	/* Collection */
        join halo.term_level_x_collection txc on m.master_id = txc.collection_id
                                                 and m.revision = txc.collection_revision           /* Ensure we only show latest / current revision if no master_id is provided */
	/* This section builds one line per LLT inside the collection */
	/* MQ metadata */
        left join halo.gom_process_child       c on c.child_id = m.master_id
                                              and c.child_revision = m.revision
                                              and c.page_id = 291
        left join lv_product_code              lv1 on lv1.lv_numval1 = c.child_num_10
        left join lv_standard_label            lv2 on lv2.lv_numval1 = c.child_num_8
        left join halo.meddra_x_collection     mxc on mxc.collection_id = txc.collection_id
                                                  and mxc.collection_revision = txc.collection_revision
                                                  and mxc.orig_from_lvl = txc.term_level
                                                  and mxc.orig_from_code = txc.code
	/* 1 - LLT under different PT */
	/* 3 - Promotions */
        left join s1s3 on s1s3.llt_code = mxc.meddra_llt_code
                          and mxc.orig_from_lvl = 'PT'
                          and not exists (
            select
                1
            from
                halo.meddra_x_collection x
            where
                    x.collection_id = m.master_id
                and x.collection_revision = m.revision
                and x.orig_from_lvl != 'LLT'                  /* From PT or higher */
                and x.meddra_pt_code = s1s3.pt_code           /* Check that the new PT is NOT in the collection */
        )
	/* 4 - Non-Current LLT */
        left join s4 on s4.llt_code = mxc.meddra_llt_code
                        and mxc.orig_from_lvl = 'PT'
	/* 10 - New PT by HLT --- PTs also added to an HLT that is a parent to the free-floating PT from the collection OK */
        left join s10 on s10.hlt_code in (
            select
                c2.hlt_code
            from
                halo.meddra_hlt_pref_comp c2
            where
                    c2.pt_code = mxc.meddra_pt_code
                and c2.meddra_version = mxc.meddra_version
                and c2.language_code = mxc.language_code
        )
                         and mxc.orig_from_lvl = 'PT'                        /* Free floating only */
    where
            m.current_revision = 1
        and m.master_deactivated = 0
        and m.master_coreprocess = 20                         /* limit to collection module to improve performance */
	  
      /* Enable the lines below to show impacted rows only  */
	    /* and (
			nvl(s1.pt_code,0) != 0 or
			nvl(s3.pt_code,0) != 0 or
			nvl(s4.llt_code,0) != 0 or
			nvl(s10.pt_code,0) != 0 
			) */

      /* LLTs can technically be selected, but should not */
        and txc.term_level != 'LLT';

