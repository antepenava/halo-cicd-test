-- liquibase formatted sql
-- changeset HALO:1764246179872 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_sync_meddra_smqs_and_flat.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_sync_meddra_smqs_and_flat.sql:null:3e0a2170340d9e10a1397be92ff579891c3f2a16:create

create or replace package body halo.gom_sync_meddra_smqs_and_flat as

    procedure recursive_mq_flatten_mq_sync (
        p_parent_master_id number,
        p_parent_revision  number,
        p_workflow_id      in number,
        p_scope            in number,
        p_depth            in number
    ) is
--/******************************************************************************************************
----  Purpose              : Recursive Flattening Procedure
----  Input                : p_parent_master_id: Master_id of the Parent MQ to be flatten
----                         p_parent_revision: Revision of the Parent MQ to be flatten
----  Changes:             : Created, Nikhil Jain 18-JAN-2024
--                           HLP-8693 PSP, 12-04-2024, Updated to respect the p_include_LLT tag
--
--******************************************************************************************************/
        v_is_mq_already_flat            number := 0;
        v_mq_has_child_mq               number := 1;
        v_is_any_child_mq_not_flattened number := 1;
        v_is_mq_not_flat_yet            number := 1; --Initialized as 1 to enter while loop
        l_smq_workflow_id               number := p_workflow_id; -- Term collection Workflow ID
        l_smq_prefix                    varchar2(20) := 'SMQ-'; -- Prefix added to record name + used in source_system_ref
        l_smq_process_id                number;
    begin
        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                 'Recurring Flattening Proc for master_id: '
                                 || p_parent_master_id
                                 || '. Revision: '
                                 || p_parent_revision);

        if p_depth >= 11 then
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'FLATTEN_ALL_CHILD_MQ', 1,
                                     'INFO: Emergency Break');
            return;
        end if;

        begin
            select
                wf_coreprocess
            into l_smq_process_id
            from
                gom_wf
            where
                wf_id = l_smq_workflow_id;

        exception
            when others then
                raise; --  exception 
                return;
        end;

        if p_scope = 2 then
            l_smq_prefix := l_smq_prefix || 'NARROW-';
        else
            l_smq_prefix := l_smq_prefix || 'BROAD-';
        end if;

        select
            count(*)
        into v_is_mq_already_flat
        from
            meddra_x_collection mxc
        where
                mxc.collection_id = p_parent_master_id
            and mxc.collection_revision = p_parent_revision;

        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                 'INFO: V_IS_MQ_ALREADY_FLAT: ' || v_is_mq_already_flat);
        -- If this is a child MQ to any parent MQ this would have already been flattened, so need to skip this 
        if ( v_is_mq_already_flat > 0 ) then
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                     'INFO: V_IS_MQ_ALREADY_FLAT > 0 ');
            -- If already flattened, exit
            return;
        else
            while ( v_is_mq_not_flat_yet > 0 ) loop
                v_is_mq_not_flat_yet := 0;
                select
                    count(*)
                into v_mq_has_child_mq
                from
                    term_level_x_collection tlxc
                where
                        tlxc.collection_id = p_parent_master_id
                    and tlxc.collection_revision = p_parent_revision
                    and tlxc.term_level like '%MQ%';

                halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                         'INFO: V_MQ_HAS_CHILD_MQ: ' || v_mq_has_child_mq);
                -- Checking that is MQ cointains any child MQ that has not been flattened
                select
                    count(*)
                into v_is_any_child_mq_not_flattened
                from
                         term_level_x_collection tlxc_parent
                    inner join (
                        select
                            master_id,
                            revision
                        from
                            gom_process_master
                        where
                            source_system_ref like '%'
                                                   || l_smq_prefix
                                                   || '%'
                            and current_revision = 1
                            and master_coreprocess = l_smq_process_id
                    )                   gpm_child on ( tlxc_parent.code = gpm_child.master_id
                                     and tlxc_parent.collection_id = p_parent_master_id
                                     and tlxc_parent.collection_revision = p_parent_revision )
                    left join meddra_x_collection mxc on ( gpm_child.master_id = mxc.collection_id
                                                           and gpm_child.revision = mxc.collection_revision )
                where
                    mxc.collection_id is null;

                halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                         'INFO: V_IS_ANY_CHILD_MQ_NOT_FLATTENED: ' || v_is_any_child_mq_not_flattened);
                -- If either MQ has no child MQ or all child MQs are flattened then flat the MQ
                if ( v_mq_has_child_mq = 0
                or v_is_any_child_mq_not_flattened = 0 ) then
                    begin
                        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1
                        ,
                                                 'INFO: Calling Flattening Procedure for MASTER_ID: ' || p_parent_master_id);
                        -- Flatten the MQ
                        gom_sync_llts_from_meddra_collection(p_master_id => p_parent_master_id);
                        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1
                        ,
                                                 'INFO: Flattening Procedure called successfully.');
                    exception
                        when others then
                            halo_db_logger.write_log('MQ_SYNC',
                                                     'HALO',
                                                     'GOM_SYNC_MEDDRA_SMQS_AND_FLAT',
                                                     'RECURSIVE_MQ_FLATTEN_MQ_SYNC',
                                                     4,
                                                     'ERROR In calling Flattening Proc: '
                                                     || substr(sqlerrm, 1, 1000)
                                                     || '. '
                                                     || dbms_utility.format_error_backtrace());
                    end;
                else
                    halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'RECURSIVE_MQ_FLATTEN_MQ_SYNC', 1,
                                             'INFO: Need to flatten the child MQs First');
                    flatten_all_child_mq(p_parent_master_id, p_parent_revision, p_workflow_id, p_scope, p_depth + 1);
                    v_is_mq_not_flat_yet := 1;
                end if;

            end loop;
        end if;

    end recursive_mq_flatten_mq_sync;

    procedure flatten_all_child_mq (
        p_parent_master_id number,
        p_parent_revision  number,
        p_workflow_id      in number,
        p_scope            in number,
        p_depth            in number
    ) is
--/******************************************************************************************************
----  Purpose              : Flatten all the child MQs
----  Input                : p_parent_master_id: Master_id of the Parent MQ to be flatten
----                         p_parent_revision: Revision of the Parent MQ to be flatten
----  Changes:             : Created, Nikhil Jain 18-JAN-2024
--
--******************************************************************************************************/
        l_smq_workflow_id number := p_workflow_id; -- Term collection Workflow ID
        l_smq_prefix      varchar2(20) := 'SMQ-'; -- Prefix added to record name + used in source_system_ref
        l_smq_process_id  number;
        cursor all_unflattened_child is
        select
            gpm_child.master_id,
            gpm_child.revision
        from
                 halo.term_level_x_collection tlxc_parent
            inner join (
                select
                    master_id,
                    revision
                from
                    halo.gom_process_master gpm
                where
                    source_system_ref like '%'
                                           ||
                                           case
                                               when p_scope = 2 then
                                                   l_smq_prefix || 'NARROW-'
                                               else
                                                   l_smq_prefix || 'BROAD-'
                                           end
                                           || '%'
                    and current_revision = 1
                    and master_wf_id = l_smq_workflow_id
                    and master_coreprocess = (
                        select
                            wf_coreprocess
                        from
                            gom_wf
                        where
                            wf_id = l_smq_workflow_id
                    )
            ) gpm_child on ( tlxc_parent.code = gpm_child.master_id
                             and tlxc_parent.collection_id = p_parent_master_id
                             and tlxc_parent.collection_revision = p_parent_revision )
        where
            ( gpm_child.master_id, gpm_child.revision ) not in (
                select distinct
                    collection_id, collection_revision
                from
                    halo.meddra_x_collection mxc
                where
                        mxc.collection_id = gpm_child.master_id
                    and mxc.collection_revision = gpm_child.revision
            );

    begin
        if p_depth >= 11 then
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'FLATTEN_ALL_CHILD_MQ', 1,
                                     'INFO: Emergency Break');
            return;
        end if;

        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'FLATTEN_ALL_CHILD_MQ', 1,
                                 'INFO: Flattening child MQS Proc Started for master_id: '
                                 || p_parent_master_id
                                 || '. Revision: '
                                 || p_parent_revision);

        for each_unflattened_child_mq in all_unflattened_child loop
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'FLATTEN_ALL_CHILD_MQ', 1,
                                     'INFO: Flattening child MASTER_ID: '
                                     || each_unflattened_child_mq.master_id
                                     || ' '
                                     || 'REVISION: '
                                     || each_unflattened_child_mq.revision);

            if (
                each_unflattened_child_mq.master_id = p_parent_master_id
                and each_unflattened_child_mq.revision = p_parent_revision
            ) then
                halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'FLATTEN_ALL_CHILD_MQ', 1,
                                         'INFO: Parent = Child, Break');
                return;
            end if;

            begin
                recursive_mq_flatten_mq_sync(each_unflattened_child_mq.master_id, each_unflattened_child_mq.revision, p_workflow_id, p_scope
                , p_depth + 1);
            exception
                when others then
                    halo_db_logger.write_log('MQ_SYNC',
                                             'HALO',
                                             'GOM_SYNC_MEDDRA_SMQS_AND_FLAT',
                                             'FLATTEN_ALL_CHILD_MQ',
                                             4,
                                             'ERROR: Calling RECURSIVE_FLATTEN_MQ_SYNC'
                                             || substr(sqlerrm, 1, 1000)
                                             || '. '
                                             || dbms_utility.format_error_backtrace());
            end;

        end loop;

    exception
        when others then
            halo_db_logger.write_log('MQ_SYNC',
                                     'HALO',
                                     'GOM_SYNC_MEDDRA_SMQS_AND_FLAT',
                                     'FLATTEN_ALL_CHILD_MQ',
                                     4,
                                     'ERROR: Flattening child'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());
    end flatten_all_child_mq;

    procedure migrated_mq_flattening_script (
        p_meddra_version in number, /* MedDRA version - i.e. 26.1*/
        p_smq_code       in number default null, /* Optional filter to run only for a specific SMQ - blank for all */
        p_active_only    in number default 1, /* Set to 1 to include active (status/term_status = A) items only */
        p_workflow_id    in number,/* target workflow */
        p_scope          in number /* 1 - broad, 2 - narrow */
    ) is
--/******************************************************************************************************
----  Purpose              : Call Flattening Procedure for all MQs
----  Input                : N/A (all SOURCE are transferred)
----  Changes:             : Created, Nikhil Jain 18-JAN-2024
--
--******************************************************************************************************/
        l_language_code   varchar2(3) := 'EN';
        l_meddra_version  number := p_meddra_version;
        l_smq_workflow_id number := p_workflow_id; -- Term collection Workflow ID
        l_smq_process_id  number;
        l_smq_master_id   number;
        l_smq_revision    number;
        l_smq_prefix      varchar2(20) := 'SMQ-'; -- Prefix added to record name + used in source_system_ref
    begin
        halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'MIGRATED_MQ_FLATTENING_SCRIPT', 1,
                                 'INFO: Flattening Started.');
        begin
            select
                wf_coreprocess
            into l_smq_process_id
            from
                gom_wf
            where
                wf_id = l_smq_workflow_id;

        exception
            when others then
                raise; --  exception 
                return;
        end;

        if p_scope = 2 then
            l_smq_prefix := l_smq_prefix || 'NARROW-';
        else
            l_smq_prefix := l_smq_prefix || 'BROAD-';
        end if;

        for smq in (
            select
                smq_code
            from
                meddra_smq_list l
            where
                    l.meddra_version = l_meddra_version
                and l.language_code = l_language_code
                and ( l.status = 'A'
                      or p_active_only = 0 )
                and ( l.smq_code = p_smq_code
                      or p_smq_code is null )
        ) loop
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'MIGRATED_MQ_FLATTENING_SCRIPT', 1,
                                     'Flattening started for: SMQ_CODE:' || smq.smq_code);

            l_smq_master_id := null;
            begin
                select
                    m.master_id,
                    m.revision
                into
                    l_smq_master_id,
                    l_smq_revision
                from
                    gom_process_master m
                where
                    m.source_system_ref like '%'
                                             || l_smq_prefix
                                             || smq.smq_code
                                             || '%'
                    and m.current_revision = 1
                    and m.master_coreprocess = l_smq_process_id
                    and master_deactivated = 0
                    and master_wf_id = p_workflow_id;

            exception
                when no_data_found then
                    null; -- Handled in the IF statement below
            end;

            if l_smq_master_id is not null then 
                 -- Sync. LLTs
                recursive_mq_flatten_mq_sync(l_smq_master_id, l_smq_revision, p_workflow_id, p_scope, 0);
            end if;

            commit;
            halo_db_logger.write_log('MQ_SYNC', 'HALO', 'GOM_SYNC_MEDDRA_SMQS_AND_FLAT', 'MIGRATED_MQ_FLATTENING_SCRIPT', 1,
                                     'Flattening ended for: SMQ_CODE:' || smq.smq_code);

        end loop; -- End flattening   
    end migrated_mq_flattening_script;

    procedure gom_sync_llts_from_meddra_collection (
        p_master_id      in number,
        p_meddra_version in varchar2 default gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
        p_language_code  in varchar2 default 'EN'
    ) is 
/******************************************************************************
   NAME:           GOM_SYNC_LLTS_FROM_MEDDRA_COLLECTION
   PURPOSE:        "Flattens" MedDRA collections in the LLTs
   Input/Output:   p_master_id: ID of the collection. The procedure do not accept update of non-current revisions.
                   p_meddra_version - Optional meddra version. Defaults to latest
                   p_language_code - Optional meddra language. Defaults to "EN" 
   AUTHOR:         PSP
 
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023-12-28  PSP       JIRA NVS-399 Created
   2.0        2024-05-28  PSP       HLP-9277 - Updated scope logic (skip Broad items if collection is added as child-narrow) 
   3.0        2024-23-10  Hitesh	(change log entry added by PSP) NVS-1552 - Updated current revision logic to avoid use of function.
                                    Updated LIKE statement to search for '%MQ' rather than '%MQ%' (faster and same outcome)                        
******************************************************************************/
        l_master_id number := p_master_id;
        l_revision  number := gom_current_prec_revision(p_master_id);
    begin
  -- Modified: delete only rows no longer existing in TERM_LEVEL_X_COLLECTION
        delete from meddra_x_collection m
        where
                m.collection_id = l_master_id
            and m.collection_revision = l_revision
            and not exists (
                select
                    1
                from
                    term_level_x_collection x
                where
                        x.collection_id = l_master_id
                    and x.collection_revision = l_revision
                    and x.selection_type = 'I'
                    and ( ( x.term_level = 'LLT'
                            and x.code = m.meddra_llt_code )
                          or ( x.term_level = 'PT'
                               and x.code = m.meddra_pt_code )
                          or ( x.term_level = 'HLT'
                               and x.code = m.meddra_hlt_code )
                          or ( x.term_level = 'HLGT'
                               and x.code = m.meddra_hlgt_code )
                          or ( x.term_level = 'SOC'
                               and x.code = m.meddra_soc_code ) )
                union
                select
                    1
                from
                    term_level_x_collection x
                where
                        x.collection_id = m.collection_id
                    and x.term_level like '%MQ'
                    and x.collection_revision = m.collection_revision
                    and x.selection_type = 'I'
                    and x.term_level = m.orig_from_lvl
                    and x.code = m.orig_from_code
            );

        merge into meddra_x_collection tgt
        using (
  -- First source: from MEDDRA_FULL + TERM_LEVEL_X_COLLECTION
            select
                l_master_id             as collection_id,
                l_revision              as collection_revision,
                f.soc_code,
                f.soc_name,
                f.hlgt_code,
                f.hlgt_name,
                f.hlt_code,
                f.hlt_name,
                f.pt_code,
                f.pt_name,
                f.llt_code,
                f.llt_name,
                null                    as selection_type,
                current_timestamp       as last_modified_date,
                cast(x.scope as number) as indiv_scope,
                x.term_level,
                x.code,
                x.category,
                x.weight,
                x.meddra_version,
                x.language_code
            from
                     meddra_full f
                join term_level_x_collection x on ( x.code = f.llt_code
                                                    and x.term_level = 'LLT' )
                                                  or ( x.code = f.pt_code
                                                       and x.term_level = 'PT' )
                                                  or ( x.code = f.hlt_code
                                                       and x.term_level = 'HLT' )
                                                  or ( x.code = f.hlgt_code
                                                       and x.term_level = 'HLGT' )
                                                  or ( x.code = f.soc_code
                                                       and x.term_level = 'SOC' )
            where
                    x.collection_id = l_master_id
                and x.collection_revision = l_revision
                and f.meddra_version = p_meddra_version
                and f.language_code = p_language_code
                and x.selection_type = 'I'
            union

  -- Second source: from GOM_PROCESS_MASTER + MEDDRA_X_COLLECTION + TERM_LEVEL_X_COLLECTION 
            select
                l_master_id       as collection_id,
                l_revision        as collection_revision,
                f.meddra_soc_code,
                f.meddra_soc_name,
                f.meddra_hlgt_code,
                f.meddra_hlgt_name,
                f.meddra_hlt_code,
                f.meddra_hlt_name,
                f.meddra_pt_code,
                f.meddra_pt_name,
                f.meddra_llt_code,
                f.meddra_llt_name,
                f.selection_type,
                current_timestamp as last_modified_date,
                case
                    when x.scope = 3 then
                        2
                    when x.scope = 0 then
                        f.indiv_scope
                    else
                        f.indiv_scope
                end               as indiv_scope,
                x.term_level,
                x.code,
                x.category,
                x.weight,
                x.meddra_version,
                x.language_code
            from
                     gom_process_master gpm
                join meddra_x_collection     f on gpm.master_id = f.collection_id
                                              and f.collection_revision = gpm.revision
                join term_level_x_collection x on x.code = f.collection_id
                                                  and x.term_level like '%MQ'
            where
                    x.collection_id = l_master_id
                and x.collection_revision = l_revision
                and gpm.master_coreprocess = 20
                and gpm.current_revision = 1
                and nvl(gpm.master_deactivated, 0) = 0
                and x.selection_type = 'I'
                and f.indiv_scope != decode(to_number(x.scope), 3, 1, -1)
        ) src on ( tgt.collection_id = src.collection_id
                   and tgt.collection_revision = src.collection_revision
                   and tgt.meddra_version = src.meddra_version
                   and tgt.language_code = src.language_code
                   and tgt.meddra_llt_code = src.llt_code
                   and tgt.meddra_pt_code = src.pt_code
                   and tgt.meddra_hlt_code = src.hlt_code
                   and tgt.meddra_hlgt_code = src.hlgt_code
                   and tgt.meddra_soc_code = src.soc_code )
        when not matched then
        insert (
            collection_id,
            collection_revision,
            meddra_soc_code,
            meddra_soc_name,
            meddra_hlgt_code,
            meddra_hlgt_name,
            meddra_hlt_code,
            meddra_hlt_name,
            meddra_pt_code,
            meddra_pt_name,
            meddra_llt_code,
            meddra_llt_name,
            selection_type,
            last_modified_date,
            indiv_scope,
            orig_from_lvl,
            orig_from_code,
            orig_from_category,
            orig_from_weight,
            meddra_version,
            language_code )
        values
            ( src.collection_id,
              src.collection_revision,
              src.soc_code,
              src.soc_name,
              src.hlgt_code,
              src.hlgt_name,
              src.hlt_code,
              src.hlt_name,
              src.pt_code,
              src.pt_name,
              src.llt_code,
              src.llt_name,
              src.selection_type,
              src.last_modified_date,
              src.indiv_scope,
              src.term_level,
              src.code,
              src.category,
              src.weight,
              src.meddra_version,
              src.language_code );

-- Delete excluded terms
        delete from meddra_x_collection m
        where
                m.collection_id = l_master_id
            and m.collection_revision = l_revision
            and exists (
                select
                    1
                from
                    term_level_x_collection x
                where
                        x.collection_id = m.collection_id
                    and x.collection_revision = m.collection_revision
                    and x.selection_type = 'E'
                    and ( ( x.term_level = 'LLT'
                            and x.code = m.meddra_llt_code )
                          or ( x.term_level = 'PT'
                               and x.code = m.meddra_pt_code )
                          or ( x.term_level = 'HLT'
                               and x.code = m.meddra_hlt_code )
                          or ( x.term_level = 'HLGT'
                               and x.code = m.meddra_hlgt_code )
                          or ( x.term_level = 'SOC'
                               and x.code = m.meddra_soc_code ) )
            );

        commit;
    exception
        when others then
        -- All errors are surfaced.. 
            raise;
    end;

    procedure gom_sync_meddra_smqs (
        p_meddra_version        in number, /* MedDRA version - i.e. 26.1*/
        p_smq_code              in number default null, /* Optional filter to run only for a specific SMQ - blank for all */
        p_include_llt           in number default 1, /* set to 0 to exclude LLTs in the created / updated HALO collections */
        p_upversion_if_complete in number default 1, /* set to 1 to up-revision the target records (if existing record workflow is complete) */
        p_include_smq_content   in number default 1, /* set to 0 to load the SMQ list without any content */
        p_active_only           in number default 1, /* Set to 1 to include active (status/term_status = A) items only */
        p_workflow_id           in number, /* target workflow */
        p_scope                 in number /* 1 - broad, 2 - narrow */
    ) is
   ------------------------------------------------
   -- Purpose:           This procedure synchronizes halo term collections with the standard MedDRA queries (SMQs) from the "raw" MedDRA tables
   -- Input/Output:      
   -- Changes:            1.0, 2024-01-25, Created (PSP) https://insife.atlassian.net/browse/NVS-399                    
   --                     2.0, 2024-03-09, Corrected broad / narrow determination logic  
   --                     3.0, 2024-03-10, PSP, Added meddra_version and language_code  
   --                     4.0, 2024-11-07, PSP, NVS-1562, updated to add the Query description in CHILD_CHAR4000_1 (in addition to the standard Master_description field)  
   ------------------------------------------------ 

        l_language_code   varchar2(3) := 'EN';
        l_meddra_version  number := p_meddra_version;
        l_smq_workflow_id number := p_workflow_id; -- Term collection Workflow ID
        l_smq_process_id  number;
        l_smq_master_id   number;
        l_smq_revision    number;
        l_smq_prefix      varchar2(20) := 'SMQ-'; -- Prefix added to record name + used in source_system_ref
        l_approved        number;
        l_mq_type         number := 1; -- SMQ
    begin
        if p_scope = 2 then
            l_smq_prefix := l_smq_prefix || 'NARROW-';
        else
            l_smq_prefix := l_smq_prefix || 'BROAD-';
        end if;

        begin
            select
                wf_coreprocess
            into l_smq_process_id
            from
                gom_wf
            where
                wf_id = l_smq_workflow_id;

        exception
            when others then
                raise; --  exception 
                return;
        end;
    -------------------------------------------
    -- #1 Build / update the list of SMQs (master cases)
    -------------------------------------------      
    -- MedDRA SMQ metadata cursor (SMQ list)
        for smq in (
            select
                smq_code,
                smq_level,
                smq_name
                ||
                case
                    when p_scope = 2 then
                            ' (NARROW)'
                    else
                        ' (BROAD)'
                end
                smq_name,
                smq_description,
                smq_note,
                smq_source,
                smq_algorithm,  
        -- Derive the algorithm field in halo (1 = Yes (with weights), 2 = Yes (without weights))
                case
                    when smq_algorithm = 'N' then
                        0
                    when (
                        select
                            count(1)
                        from
                            meddra_smq_content c
                        where
                                c.smq_code = l.smq_code
                            and term_weight > 0
                            and term_status = 'A'
                            and c.meddra_version = l_meddra_version
                            and c.language_code = l_language_code
                    ) > 0               then
                        1
                    else
                        2
                end     as algorithm_num_12
            from
                meddra_smq_list l
            where
                    l.meddra_version = l_meddra_version
                and l.language_code = l_language_code
                and ( p_scope = 1 /* broad */
                      or ( p_scope = 2
                           and exists (
                    select
                        1
                    from
                        meddra_smq_content c
                    where
                            c.smq_code = l.smq_code
                        and c.term_scope = 2 /* narrow*/
                        and c.meddra_version = l_meddra_version
                        and c.language_code = l_language_code
                ) ) )
                and ( l.smq_code = p_smq_code
                      or p_smq_code is null )
        ) loop
 
        -- Check if this already exists
            l_smq_master_id := null;
            begin
                select
                    m.master_id,
                    m.master_approved_revision,
                    m.revision
                into
                    l_smq_master_id,
                    l_approved,
                    l_smq_revision
                from
                    gom_process_master m
                where
                        m.source_system_ref = l_smq_prefix || smq.smq_code
                    and m.current_revision = 1
                    and m.master_wf_id = l_smq_workflow_id;

            exception
                when no_data_found then
                    l_smq_master_id := null;
            end;

            if l_smq_master_id is null then
                l_smq_revision := 1;
 
            -- Create new SMQ    
                gom_create_new_record(
                    p_wf_coreprocess => l_smq_process_id,
                    p_title          => smq.smq_name,
                    p_wf_id          => l_smq_workflow_id,
                    p_description    => smq.smq_description,
                    p_type           => null,
                    p_new_record     => l_smq_master_id,
                    p_source_id      => l_smq_prefix || smq.smq_code,
                    p_tag            => ''
                );  
            -- Create metadata form details
                gom_create_child_record(
                    p_child_id         => l_smq_master_id,
                    p_child_num_3      => smq.smq_level,
                    p_child_char4000_3 => smq.smq_note,
                    p_child_char4000_2 => smq.smq_source,
                    p_child_char255_15 => smq.smq_algorithm,
                    p_child_char255_2  => substr(smq.smq_name, 1, 255),
                    p_child_num_6      => p_meddra_version,
                    p_child_num_9      => l_mq_type,
                    p_child_num_5      => smq.smq_code,
                    p_child_char4000_1 => smq.smq_description,
                    p_page_id          => 291
                );

            elsif
                l_approved = 1
                and p_upversion_if_complete = 1
            then  -- Case is already present and approved > Upversion the case to prepare for the load

                gom_restart_workflow(
                    p_master_id    => l_smq_master_id,
                    p_new_revision => l_smq_revision
                );
                update gom_process_child
                set
                    child_num_3 = smq.smq_level,
                    child_char4000_3 = smq.smq_note,
                    child_char4000_2 = smq.smq_source,
                    child_char255_15 = smq.smq_algorithm,
                    child_char255_2 = substr(smq.smq_name, 1, 255),
                    child_num_6 = p_meddra_version,
                    child_num_9 = l_mq_type,
                    child_num_5 = smq.smq_code
                where
                        child_id = l_smq_master_id
                    and child_revision = l_smq_revision
                    and page_id = 291;

            else -- Case is already present and active (workflow not completed)            
                update gom_process_child
                set
                    child_num_3 = smq.smq_level,
                    child_char4000_3 = smq.smq_note,
                    child_char4000_2 = smq.smq_source,
                    child_char255_15 = smq.smq_algorithm,
                    child_char255_2 = substr(smq.smq_name, 1, 255),
                    child_num_6 = p_meddra_version,
                    child_num_9 = l_mq_type,
                    child_num_5 = smq.smq_code,
                    child_char4000_1 = smq.smq_description
                where
                        child_id = l_smq_master_id
                    and child_revision = l_smq_revision
                    and page_id = 291;

            end if; -- master_id does not already exist
        -- Complete workflow 
        -- ### TODO ####
        end loop;   
    -- Retire non-Active SMQs
    -- ### TODO ####

        commit; -- Store list of SMQs  
    -------------------------------------------
    -- #2 Add SMQ content (this has to be done once all SMQs master records are available, as the SMQs refer to each other)
    -------------------------------------------
        if p_include_smq_content = 1 then
 
        -- MedDRA SMQ metadata cursor (SMQ list)
            for smq in (
                select
                    smq_code
                from
                    meddra_smq_list l
                where
                        l.meddra_version = l_meddra_version
                    and l.language_code = l_language_code 
                            -- and (l.status = 'A' or p_active_only = 0)
                    and ( l.smq_code = p_smq_code
                          or p_smq_code is null )
                    and ( p_scope = 1 /* broad */
                          or ( p_scope = 2
                               and exists (
                        select
                            1
                        from
                            meddra_smq_content c
                        where
                                c.smq_code = l.smq_code
                            and c.term_scope = 2 /* narrow*/
                            and c.meddra_version = l_meddra_version
                            and c.language_code = l_language_code
                    ) ) )
            ) loop
                l_smq_master_id := null;
                begin
                    select
                        m.master_id,
                        m.revision
                    into
                        l_smq_master_id,
                        l_smq_revision
                    from
                        gom_process_master m
                    where
                            m.source_system_ref = l_smq_prefix || smq.smq_code
                        and m.current_revision = 1
                        and m.master_coreprocess = l_smq_process_id
                        and m.master_deactivated = 0
                        and m.master_wf_id = p_workflow_id;

                exception
                    when no_data_found then
                        null; -- Handled in the IF statement below
                end;

                if l_smq_master_id is not null then 
 
                -- Sync. SMQ content
                -- Clear existing data - if any
                    delete from term_level_x_collection
                    where
                            collection_id = l_smq_master_id
                        and collection_revision = l_smq_revision;

                    delete from meddra_x_collection
                    where
                            collection_id = l_smq_master_id
                        and collection_revision = l_smq_revision;

                    delete from gom_process_child
                    where
                            child_id = l_smq_master_id
                        and child_revision = l_smq_revision
                        and page_id = 223; /* XML structured collection data - delete to make sure they are refreshed when a user enters the browser */
 
                -- Add current revision
                    insert into term_level_x_collection (
                        collection_id,
                        collection_revision,
                        term_name,
                        code,
                        term_level,
                        selection_type,
                        path,
                        category,
                        scope,
                        weight,
                        meddra_version,
                        language_code
                    )
                        (
                            select
                                l_smq_master_id,
                                l_smq_revision,
                                case c.term_level
                                    when 4 -- PT 
                                     then
                                        (
                                            select
                                                f.pt_name
                                            from
                                                meddra_pref_term f
                                            where
                                                    f.pt_code = c.term_code
                                                and rownum = 1 /* SMQs do not provide the SOC path - for now just pick first */
                                                and f.meddra_version = l_meddra_version
                                                and f.language_code = l_language_code
                                        )
                                    when 5 -- LLT
                                     then
                                        (
                                            select
                                                f.llt_name
                                            from
                                                meddra_low_level_term f
                                            where
                                                    f.llt_code = c.term_code
                                                and rownum = 1 /* SMQs do not provide the SOC path - for now just pick first */
                                                and f.meddra_version = l_meddra_version
                                                and f.language_code = l_language_code
                                        )
                                    else
                                        (
                                            select
                                                master_title
                                            from
                                                gom_process_master
                                            where
                                                    master_coreprocess = l_smq_process_id
                                                and current_revision = 1
                                                and source_system_ref = l_smq_prefix || c.term_code
                                                and master_deactivated = 0
                                                and master_wf_id = p_workflow_id
                                        )
                                end,
                                case c.term_level
                                    when 0 then
                                        (
                                            select
                                                master_id
                                            from
                                                gom_process_master
                                            where
                                                    master_coreprocess = l_smq_process_id
                                                and current_revision = 1
                                                and source_system_ref = l_smq_prefix || c.term_code
                                                and master_deactivated = 0
                                                and master_wf_id = p_workflow_id
                                        )
                                    else
                                        c.term_code
                                end,
                                decode(c.term_level, 0, 'SMQ', 4, 'PT',
                                       5, 'LLT', c.term_level),
                                'I', -- Always include 
                                null, -- Path
                                c.term_category,
                                c.term_scope,
                                c.term_weight weight,
                                p_meddra_version,
                                l_language_code
                            from
                                meddra_smq_content c
                            where
                                    meddra_version = l_meddra_version
                                and language_code = 'EN'
                                and ( c.term_status = 'A'
                                      or p_active_only = 0 )
                                and c.smq_code = smq.smq_code -- Ref. to outer cursor
                                and ( p_include_llt = 1
                                      or term_level != 5 ) -- Include LLT?
                                and ( ( p_scope = 1 /* broad */
                                        or ( c.term_scope = 2 /* Narrow */ )
                                        and p_scope = 2 ) )
                        );

                else
                    rollback;
                    raise_application_error(-20001, 'Parent record is missing for SMQ ' || smq.smq_code);
                end if; -- master_id does not exist (unexpected)
 
            -- Complete workflow (if not already)
                if gom_wf_current_task_inst_id(l_smq_master_id) is not null then
                    gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(l_smq_master_id));
                end if;

                commit; -- Store the SMQ content
            end loop;
        end if; -- Include content
    ---------------------------------------
    -- #3 Flatten into LLT table
    ---------------------------------------
        migrated_mq_flattening_script(p_meddra_version, p_smq_code, p_active_only, p_workflow_id, p_scope); -- End flattening  
    end;

end;
/

