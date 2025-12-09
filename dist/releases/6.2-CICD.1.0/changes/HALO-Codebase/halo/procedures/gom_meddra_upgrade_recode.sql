-- liquibase formatted sql
-- changeset HALO:1764246499906 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_meddra_upgrade_recode.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_meddra_upgrade_recode.sql:null:0e97974fd660358161daf1bc140bba95b1e7475d:create

create or replace procedure halo.gom_meddra_upgrade_recode (
    p_meddra_version in number,
    p_language_code  in varchar2,
    p_master_id      in number,
    p_new_revision   out number
) as ------------------------------------------------ 
-- Purpose:            Recodes existing data after MedDRA upgrade. The preview the upgrade, refer to the impact assessment report (Page 327). ANY UPDATES MADE IN THIS PROC. may need updates if changing the current proc.
-- Input/Output:       p_meddra_version: Target version, p_language_code: Target language, p_master_id: Id of the collection to be recoded. To bulk record, you must make a wrapper that calls the procedure iteratively.
-- Changes:            1.0, 20-03-2024 PSP, NVS-806 Created
--                     2.0, 11-04-2024 PSP, Updated revision logic according to business logic. 
--                     3.0, 23-05-2024 PSP, NVS-1202, Updated to make sure the proc. will not try to upgrade non-Term collection records even if trigger on those. 
--                     4.0, 29-08-2024 PSP, HLP-10241, Updated workflow logic:
                        -- MQ Revision 1 In progress  -> MQ Revision 1 upgrades to new MedDRA version and MQ remains in progress (Revision 1)
                        -- MQ Revision N Completed -> MQ Revision N Completed upgrades to new MedDRA version and MQ Revision is incremented to N+1 and status is completed.
                        -- MQ Revision 2 or above In progress -> MQ Revision  upgrades to new MedDRA version and status is completed (e,g. Revision 2 is in progress, after upgrade MQ Revision 2 is completed.)
--                     5.0, 05-09-2024 PSP, HLP-10308 Updated scenario 8 to remove demoted PTs and to recalculate the flat LLts both before and after (if PTs are added / removed)                         
--                     6.0, 27-10-2024 PSP, NVS-1590 - moved the update of the child form / metadata up to before flattening, as flattening requires the metadata to be updated
--					   7.0, 11-09-2025 GK,  NVS-1759 - fixed the error in Scenario 14 and Scenario 15 regarding the additions of the new HLTs / HLGTs. I also added deletion of old HLTs (Scenario 14) and old HLGTs (Scenario 15).
------------------------------------------------  
    l_revision                  number := gom_current_prec_revision(p_master_id);
    l_new_revision              number := l_revision;
    l_status                    varchar2(1000) := ''; -- We use this to track a verbatim for the location of the error
    l_workflow                  number;
    l_workflow_note             varchar2(100) := 'Automatically closed due to automatic MedDRA recoding to version ' || p_meddra_version
    ;
    l_current_workflow_instance number := gom_wf_current_task_inst_id(p_master_id);
    l_current_workflow_task     number := gom_wf_current_task_id(p_master_id); -- No longer used (HLP-10241)
    l_new_workflow_instance     number;
    l_current_meddra_version    number;
    k_ll_trace                  constant number := 0;
    k_ll_debug                  constant number := 1;
    k_ll_info                   constant number := 2;
    k_ll_warn                   constant number := 3;
    k_ll_error                  constant number := 4;
begin
    l_status := 'Initialize for master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;
    -- Workflow logic / revisioning
    begin
        select
            master_wf_id
        into l_workflow
        from
                 gom_process_master
            join gom_process_child on child_id = master_id
                                      and child_revision = revision
                                      and page_id = 291 /* Make sure the master record is actually a term collection */
                                      and child_num_6 != p_meddra_version -- Make sure collection is not already up-versioned.
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when others then -- Not valid term collection
            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_MEDDRA_UPGRADE_RECODE', k_ll_error,
                                     p_master_id || ' is not a valid term collection or is already upversioned. Skipping upgrade.');

            return;
    end;

    if l_current_workflow_instance is null then -- Record is complete  > Restart the workflow (and create new rev.)
        l_status := 'Restarting workflow for master_id: '
                    || p_master_id
                    || ', version: '
                    || p_meddra_version
                    || ', language: '
                    || p_language_code;
        -- Restart the worfklow if complete
        gom_restart_workflow(
            p_master_wf_id => l_workflow,
            p_master_id    => p_master_id,
            p_new_revision => l_new_revision
        );
    else
        l_new_revision := l_revision; -- Keep revision
    end if;

    l_status := 'Enter loop for master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;
----------------------------------------------------------------------------
    -- "Scenario 8" (PT demoted outside current collection > Add new PT to collection)
    l_status := 'Scenario 8: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    merge into term_level_x_collection tc
    using (
        select distinct
            (
                select distinct
                    pt_code
                from
                    meddra_full
                where
                        llt_code = mseq.pt_code
                    and meddra_version = p_meddra_version
                    and language_code = p_language_code
                    and soc_code = mseq.pt_soc_code
            )                term_code,
            'PT'             term_level,
            txc.selection_type,
            (
                select distinct
                    pt_name
                from
                    meddra_full
                where
                        llt_code = mseq.pt_code
                    and meddra_version = p_meddra_version
                    and language_code = p_language_code
                    and soc_code = mseq.pt_soc_code
            )                term_name,
            mseq.pt_soc_code as "path",
            txc.category,
            txc.scope,
            txc.weight,
            txc.mq
        from
            meddra_seq_pref_term    mseq /*MedDRA change table */
            left join term_level_x_collection txc on p_master_id = txc.collection_id
                                                     and l_new_revision = txc.collection_revision
        where
                mseq.language_code = p_language_code
            and mseq.meddra_version = p_meddra_version
            and mseq.pt_code in /* PT is in the collection  */ (
                select
                    x.meddra_pt_code
                from
                    meddra_x_collection x
                where
                        x.collection_id = p_master_id
                    and x.collection_revision = l_new_revision
                    and x.orig_from_lvl != 'LLT' /* From PT or higher */            
                                /* Link to current row / term */
                    and ( x.meddra_pt_code = txc.code
                          or x.meddra_hlt_code = txc.code
                          or x.meddra_hlgt_code = txc.code
                          or x.meddra_soc_code = txc.code )
            )
            and (
                select
                    pt_code
                from
                    meddra_full
                where
                        llt_code = mseq.pt_code
                    and meddra_version = p_meddra_version
                    and language_code = p_language_code
                    and soc_code = mseq.pt_soc_code
            ) not in /* Check that the new PT is not in the collection */ (
                select
                    x.meddra_pt_code
                from
                    meddra_x_collection x
                where
                        x.collection_id = p_master_id
                    and x.collection_revision = l_new_revision
                    and x.orig_from_lvl != 'LLT'
            ) /* From PT or higher */
            and mseq.pt_action_code = 'D' /* Demotion */
    ) d on ( tc.collection_id = p_master_id
             and tc.collection_revision = l_revision
             and tc.code = d.term_code
             and tc.term_level = d.term_level
             and nvl(tc.path, '0') = nvl(d."path", '0') )
    when not matched then
    insert (
        collection_id,
        collection_revision,
        term_name,
        code,
        term_level,
        selection_type,
        last_modified_date,
        path,
        category,
        scope,
        weight,
        mq,
        meddra_version,
        language_code )
    values
        ( p_master_id,
          l_new_revision,
          d.term_name,
          d.term_code,
          d.term_level,
          d.selection_type,
          current_date,
          d."path",
          d.category,
          d.scope,
          d.weight,
          d.mq,
          p_meddra_version,
          p_language_code );        
    ----------------------------------------------------------------------------
    -- "Scenario 14" (System inserted HLT to replace complex change)
    l_status := 'Scenario 14: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    merge into term_level_x_collection tc
    using (
        select
            (
                select
                    f.hlt_code
                from
                    meddra_full f
                where
                        f.hlt_code = nm.hlt_code
                    and language_code = p_language_code
                    and meddra_version = p_meddra_version
                fetch first 1 rows only
            )     term_code,
            'HLT' term_level,
            txc.selection_type,
            (
                select
                    f.hlt_name
                from
                    meddra_full f
                where
                        f.hlt_code = nm.hlt_code
                    and language_code = p_language_code
                    and meddra_version = p_meddra_version
                fetch first 1 rows only
            )     term_name,
            null  "path",
            txc.category,
            txc.scope,
            txc.weight,
            txc.mq
        from
                 meddra_seq_hlt_pref_term mseq /*MedDRA change table */
            join term_level_x_collection  txc on p_master_id = txc.collection_id
                                                and l_new_revision = txc.collection_revision
            join meddra_seq_hlt_pref_term nm /* New / Added HLTs */ on nm.language_code = p_language_code
                                                and nm.meddra_version = p_meddra_version
                                                and nm.hlt_action_code = 'A' /* Added */
                                                and exists ( /* The added HLT shares at least one PT with the deleted HLT */
                select
                    pt_code
                from
                    meddra_full /* PTs in deleted HLT */
                where
                        language_code = (
                            select
                                child_char255_10
                            from
                                gom_process_child
                            where
                                    child_id = p_master_id
                                and child_revision = l_new_revision
                                and page_id = 291
                        )
                    and meddra_version = (
                        select
                            child_num_6
                        from
                            gom_process_child
                        where
                                child_id = p_master_id
                            and child_revision = l_new_revision
                            and page_id = 291
                    )
                    and hlt_code = mseq.hlt_code
                    and pt_code in (
                        select
                            pt_code
                        from
                            meddra_full
                        where
                                language_code = p_language_code
                            and meddra_version = p_meddra_version
                            and hlt_code = nm.hlt_code/* PTs in new HLT */
                    )
            )
        where
                mseq.language_code = p_language_code
            and mseq.meddra_version = p_meddra_version
            and mseq.hlt_code = txc.code
            and txc.term_level = 'HLT'
            and mseq.hlt_action_code = 'D' /* Deleted */
    ) d on ( tc.collection_id = p_master_id
             and tc.collection_revision = l_revision
             and tc.code = d.term_code
             and tc.term_level = d.term_level
             and nvl(tc.path, '0') = nvl(d."path", '0') )
    when not matched then
    insert (
        collection_id,
        collection_revision,
        term_name,
        code,
        term_level,
        selection_type,
        last_modified_date,
        path,
        category,
        scope,
        weight,
        mq,
        meddra_version,
        language_code )
    values
        ( p_master_id,
          l_new_revision,
          d.term_name,
          d.term_code,
          d.term_level,
          d.selection_type,
          current_date,
          d."path",
          d.category,
          d.scope,
          d.weight,
          d.mq,
          p_meddra_version,
          p_language_code );
        
    /*Delete the old HLT*/
    delete from term_level_x_collection tc
    where
            tc.collection_id = p_master_id
        and tc.collection_revision = l_new_revision
        and tc.term_level = 'HLT'
        and tc.path is not null
        and tc.code in (
            select
                (
                    select
                        f.hlt_code
                    from
                        meddra_full f
                    where
                            f.hlt_code = mseq.hlt_code
                        and language_code = p_language_code
                        and meddra_version != mseq.meddra_version
                    fetch first 1 rows only
                ) term_code
            from
                     meddra_seq_hlt_pref_term mseq /*MedDRA change table */
                join term_level_x_collection  txc on p_master_id = txc.collection_id
                                                    and l_new_revision = txc.collection_revision
                                                    and txc.meddra_version != p_meddra_version
                join meddra_seq_hlt_pref_term nm /* New / Added HLTs */ on nm.language_code = p_language_code
                                                    and nm.meddra_version = p_meddra_version
                                                    and nm.hlt_action_code = 'A' /* Added */
                                                    and exists ( /* The added HLT shares at least one PT with the deleted HLT */
                    select
                        pt_code
                    from
                        meddra_full /* PTs in deleted HLT */
                    where
                            language_code = (
                                select
                                    child_char255_10
                                from
                                    gom_process_child
                                where
                                        child_id = p_master_id
                                    and child_revision = l_new_revision
                                    and page_id = 291
                            )
                        and meddra_version != (
                            select
                                child_num_6
                            from
                                gom_process_child
                            where
                                    child_id = p_master_id
                                and child_revision = l_new_revision
                                and page_id = 291
                        )
                        and hlt_code = mseq.hlt_code
                        and pt_code in (
                            select
                                pt_code
                            from
                                meddra_full
                            where
                                    language_code = p_language_code
                                and meddra_version = p_meddra_version
                                and hlt_code = nm.hlt_code/* PTs in new HLT */
                        )
                )
            where
                    mseq.language_code = p_language_code
                and mseq.meddra_version = p_meddra_version
                and mseq.hlt_code = txc.code
                and txc.term_level = 'HLT'
                and mseq.hlt_action_code = 'D' /* Deleted */
        )
        and meddra_version != p_meddra_version;
    ----------------------------------------------------------------------------
    -- "Scenario 15" (System inserted HLGT to replace complex change)
    l_status := 'Scenario 15: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    merge into term_level_x_collection tc
    using (
        select
            (
                select
                    f.hlgt_code
                from
                    meddra_full f
                where
                        f.hlgt_code = nm.hlgt_code
                    and language_code = p_language_code
                    and meddra_version = p_meddra_version
                fetch first 1 rows only
            )      term_code,
            'HLGT' term_level,
            txc.selection_type,
            (
                select
                    f.hlgt_name
                from
                    meddra_full f
                where
                        f.hlgt_code = nm.hlgt_code
                    and language_code = p_language_code
                    and meddra_version = p_meddra_version
                fetch first 1 rows only
            )      term_name,
            null   "path",
            txc.category,
            txc.scope,
            txc.weight,
            txc.mq
        from
                 meddra_seq_hlgt_pref_term mseq /*MedDRA change table */
            join term_level_x_collection   txc on p_master_id = txc.collection_id
                                                and l_new_revision = txc.collection_revision
            join meddra_seq_hlgt_pref_term nm /* New / Added HLTs */ on nm.language_code = p_language_code
                                                 and nm.meddra_version = p_meddra_version
                                                 and nm.hlgt_action_code = 'A' /* Added */
                                                 and exists ( /* The added HLGT shares at least one HLT with the deleted HLGT */
                select
                    hlt_code
                from
                    meddra_full /* HLTs in deleted HLGT */
                where
                        language_code = (
                            select
                                child_char255_10
                            from
                                gom_process_child
                            where
                                    child_id = p_master_id
                                and child_revision = l_new_revision
                                and page_id = 291
                        )
                    and meddra_version = (
                        select
                            child_num_6
                        from
                            gom_process_child
                        where
                                child_id = p_master_id
                            and child_revision = l_new_revision
                            and page_id = 291
                    )
                    and hlgt_code = mseq.hlgt_code
                    and hlt_code in (
                        select
                            hlt_code
                        from
                            meddra_full
                        where
                                language_code = p_language_code
                            and meddra_version = p_meddra_version
                            and hlgt_code = nm.hlgt_code/* HLTs in new HLGT */
                    )
            )
        where
                mseq.language_code = p_language_code
            and mseq.meddra_version = p_meddra_version
            and mseq.hlgt_code = txc.code
            and txc.term_level = 'HLGT'
            and mseq.hlgt_action_code = 'D' /* Deleted */
    ) d on ( tc.collection_id = p_master_id
             and tc.collection_revision = l_revision
             and tc.code = d.term_code
             and tc.term_level = d.term_level
             and nvl(tc.path, '0') = nvl(d."path", '0') )
    when not matched then
    insert (
        collection_id,
        collection_revision,
        term_name,
        code,
        term_level,
        selection_type,
        last_modified_date,
        path,
        category,
        scope,
        weight,
        mq,
        meddra_version,
        language_code )
    values
        ( p_master_id,
          l_new_revision,
          d.term_name,
          d.term_code,
          d.term_level,
          d.selection_type,
          current_date,
          d."path",
          d.category,
          d.scope,
          d.weight,
          d.mq,
          p_meddra_version,
          p_language_code );
        
    /*Delete the old HLGT*/
    delete from term_level_x_collection tc
    where
            tc.collection_id = p_master_id
        and tc.collection_revision = l_new_revision
        and tc.term_level = 'HLGT'
        and tc.path is not null
        and tc.code in (
            select
                (
                    select
                        f.hlgt_code
                    from
                        meddra_full f
                    where
                            f.hlgt_code = mseq.hlgt_code
                        and language_code = p_language_code
                        and meddra_version != mseq.meddra_version
                    fetch first 1 rows only
                ) term_code
            from
                     meddra_seq_hlgt_pref_term mseq /*MedDRA change table */
                join term_level_x_collection   txc on p_master_id = txc.collection_id
                                                    and l_new_revision = txc.collection_revision
                                                    and txc.meddra_version != p_meddra_version
                join meddra_seq_hlgt_pref_term nm /* New / Added HLTs */ on nm.language_code = p_language_code
                                                     and nm.meddra_version = p_meddra_version
                                                     and nm.hlgt_action_code = 'A' /* Added */
                                                     and exists ( /* The added HLGT shares at least one HLT with the deleted HLGT */
                    select
                        hlt_code
                    from
                        meddra_full /* HLTs in deleted HLGT */
                    where
                            language_code = (
                                select
                                    child_char255_10
                                from
                                    gom_process_child
                                where
                                        child_id = p_master_id
                                    and child_revision = l_new_revision
                                    and page_id = 291
                            )
                        and meddra_version != (
                            select
                                child_num_6
                            from
                                gom_process_child
                            where
                                    child_id = p_master_id
                                and child_revision = l_new_revision
                                and page_id = 291
                        )
                        and hlgt_code = mseq.hlgt_code
                        and hlt_code in (
                            select
                                hlt_code
                            from
                                meddra_full
                            where
                                    language_code = p_language_code
                                and meddra_version = p_meddra_version
                                and hlgt_code = nm.hlgt_code/* HLTs in new HLGT */
                        )
                )
            where
                    mseq.language_code = p_language_code
                and mseq.meddra_version = p_meddra_version
                and mseq.hlgt_code = txc.code
                and txc.term_level = 'HLGT'
                and mseq.hlgt_action_code = 'D' /* Deleted */
        )
        and meddra_version != p_meddra_version;
    
    ----------------------------------------------------------------------------
    -- Flip all to latest version
    l_status := 'Flip collection to latest version. Master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    update term_level_x_collection
    set
        meddra_version = p_meddra_version,
        language_code = p_language_code
    where
            collection_id = p_master_id
        and collection_revision = l_new_revision;
    
    -- Flip collection meta-data
    l_status := 'Update collection metadata, Master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    update gom_process_child
    set
        child_num_6 = p_meddra_version,
        child_char255_10 = p_language_code
    where
            child_id = p_master_id
        and child_revision = l_new_revision
        and page_id = 291;

    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_MEDDRA_UPGRADE_RECODE', k_ll_error,
                             'Updated version of collection - PSP for revision '
                             || l_new_revision
                             || ' '
                             || l_status
                             || '. Details: '
                             || sqlerrm);
      
    -- Flatten LLTs
    l_status := 'Flatten collection to LLTs. Master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;

    gom_sync_meddra_smqs_and_flat.gom_sync_llts_from_meddra_collection(
        p_master_id      => p_master_id,
        p_meddra_version => p_meddra_version,
        p_language_code  => p_language_code
    );

    l_status := 'Complete for master_id: '
                || p_master_id
                || ', version: '
                || p_meddra_version
                || ', language: '
                || p_language_code;
    
    
      -- Remove the replacement PT (scenario 8) - if now part of the higher level terms (this runs last as it may be impacted by the other scenarios + the flattening)
    delete from term_level_x_collection
    where
        ( code ) in (
            select
                f.pt_code
            from
                     meddra_seq_pref_term m  /*MedDRA change table */
                join meddra_full f on f.llt_code = m.pt_code
                                      and f.meddra_version = m.meddra_version
                                      and f.language_code = m.language_code
                                      and soc_code = m.pt_soc_code
            where
                    m.language_code = p_language_code
                and m.meddra_version = p_meddra_version
                and m.pt_action_code = 'D'
        )
        and code in (
            select
                x.meddra_pt_code
            from
                meddra_x_collection x
            where
                    x.collection_revision = l_new_revision
                and x.collection_id = p_master_id
                and x.orig_from_lvl not in ( 'LLT', 'PT' )
        )
        and term_level = 'PT'
        and p_master_id = collection_id
        and l_new_revision = collection_revision;
      
    -- Remove the demoted PT (scenario 8)
    delete from term_level_x_collection
    where
        ( code ) in (
            select
                pt_code
            from
                meddra_seq_pref_term /*MedDRA change table */
            where
                    language_code = p_language_code
                and meddra_version = p_meddra_version
                and pt_action_code = 'D'
        )
        and term_level = 'PT' -- PT is demoted - should no longer be present as a free-floating PT.
        and p_master_id = collection_id
        and l_new_revision = collection_revision;
    -- Collection was in progress and was revision 1 (leave open)
    if
        l_current_workflow_instance is not null
        and l_revision = 1
    then
        p_new_revision := l_new_revision;
    -- Collection was complete or above rev. 1 --> Complete again
    else
        gom_update_task_notes(
            p_instance_id  => gom_wf_current_task_inst_id(p_master_id),
            p_flag         => 0,
            p_notes        => l_workflow_note,
            p_pending_jobs => 0
        );

        gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(p_master_id));
        p_new_revision := l_new_revision;
    end if;
    -- Done!
    -- Do not catch errors - we want them surfaced.
end;
/

