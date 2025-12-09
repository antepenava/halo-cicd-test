-- liquibase formatted sql
-- changeset HALODB:1764246654155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\meddra_collections_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/meddra_collections_root.sql:null:9c7b9cdf19e09aadac1bb79644599c858c2414e2:create

create or replace package body halodb.meddra_collections_root is
/******************************************************************************
   NAME:       MEDDRA_LOAD_ROOT
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2025/03/11  lomaxd     1. Created this package.
   1.1        2025/06/12  gorank     2. Updated the DO_ALL procedure
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** MAIN CODE ***************************************************

    procedure process_clusters (
        p_thread_id in number
    ) is
        v_count number;
    begin
        log_debug('PROCESS_CLUSTERS', 'BEGIN');

      -- Update Clusters
        log_debug('PROCESS_CLUSTERS',
                  'Calculating Similarities Thread '
                  || to_char(p_thread_id)
                  || '...');
        v_count := 0;
        for c_pair in (
            select /*+ NO_STATEMENT_QUEUING */
                c.master_id,
                c.revision,
                c.linked_master_id,
                c.linked_revision,
                c.rowid as rid
            from
                gom_meddra_query_clusters c
            where
                c.similarity is null
                and c.temporary_ind = 0
                and mod(c.gom_meddra_query_clusters_id, k_threads) = p_thread_id
        ) loop
            update /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING */ gom_meddra_query_clusters tgt
            set
                tgt.similarity = halo_db_util.sorensen_similarity_index(
                    p_sql1 => 'SELECT DISTINCT X.MEDDRA_PT_CODE AS INDEX_CODE FROM MEDDRA_X_COLLECTION X WHERE X.COLLECTION_ID = '
                              || to_char(tgt.master_id)
                              || ' AND X.COLLECTION_REVISION = '
                              || to_char(tgt.revision)
                              || ';',
                    p_sql2 => 'SELECT DISTINCT X.MEDDRA_PT_CODE AS INDEX_CODE FROM MEDDRA_X_COLLECTION X WHERE X.COLLECTION_ID = '
                              || to_char(tgt.linked_master_id)
                              || ' AND X.COLLECTION_REVISION = '
                              || to_char(tgt.linked_revision)
                              || ';'
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.rowid = c_pair.rid;

            commit;
            v_count := v_count + 1;
        end loop;

        log_info('PROCESS_CLUSTERS',
                 'Calculating Similarities Thread '
                 || to_char(p_thread_id)
                 || '...   ...updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

        log_debug('PROCESS_CLUSTERS', 'END');
    end process_clusters;

    procedure kill_all is
    begin
        log_debug('DO_ALL', 'BEGIN');
        for c_job in (
            select /*+ NO_STATEMENT_QUEUING */
                j.job_name
            from
                user_scheduler_jobs j
            where
                j.job_name like k_job_name || '_T%'
                and j.state = 'RUNNING'
        ) loop
            log_debug('DO_ALL', 'Stopping job thread: '
                                || c_job.job_name
                                || '...');
            halo_db_util.stop_scheduled_job(
                p_job_name => c_job.job_name,
                p_force    => false
            );
        end loop;

        log_info('DO_ALL', 'All job threads stopped!');
        log_debug('DO_ALL', 'END');
    end kill_all;

    procedure do_all is
        v_count       number;
        v_count_total number := 0;
    begin
        log_debug('DO_ALL', 'BEGIN');

      -- Augment GPC with PT list
        log_debug('DO_ALL', 'Augmenting GPC with PT list and counts...');
        merge into gom_process_child tgt
        using (
            select
                gpm.master_id,
                gpm.revision,
                gpm.entity_id,
                listagg(distinct x.meddra_pt_code
                                 || ':'
                                 || nvl(x.selection_type, 'I'),
                                 '; ' on overflow truncate '...') within group(
                order by
                    x.meddra_pt_code
                    || ':'
                    || nvl(x.selection_type, 'I')
                )                              as distinct_pts,
                count(distinct x.meddra_pt_code
                               || ':'
                               || nvl(x.selection_type, 'I')) as cnt_pts,
                count(1)                       as cnt_all
            from
                     gom_process_master gpm
                join gom_process_child   gpc on gpm.master_id = gpc.child_id
                                              and gpm.revision = gpc.child_revision
                                              and gpm.entity_id = gpc.entity_id
                                              and gpc.page_id = '291'
                join meddra_x_collection x on x.collection_id = gpm.master_id
                                              and x.collection_revision = gpm.revision
                                              and gpm.entity_id = x.entity_id
            where
                    gpm.master_coreprocess = 20
                and gpm.master_wf_id = 2586
                and gpm.master_deactivated = 0
                and gpm.current_revision = 1
                and gpm.master_workflow_complete = 1
                and gpc.child_num_22 is null
                and x.meddra_pt_code is not null
            group by
                gpm.master_id,
                gpm.revision,
                gpm.entity_id
        ) src on ( ( src.master_id = tgt.child_id )
                   and ( src.revision = tgt.child_revision )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.child_char4000_5 = src.distinct_pts,
            tgt.child_num_21 = src.cnt_pts,
            tgt.child_num_22 = src.cnt_all,
            tgt.last_modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('DO_ALL',
                 'Augmenting GPC with PT list and counts...   ...updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
        commit;

      -- Truncate and drop indexes
        halo_db_util.truncate_and_drop_indx(
            p_tablename    => 'GOM_MEDDRA_QUERY_CLUSTERS',
            p_drop_pk      => true,
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_MEDDRA_QUERY_CLUSTERS',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.enable_sequences_cache(p_seq_name_pattern => 'SEQ_GOM_MEDDRA_QUERY_CLUSTERS_PK');

      -- Insert combinations for current revisions
        log_debug('DO_ALL', 'Generating combinations...');
        v_count := 1;
        v_count_total := 0;
        while v_count > 0 loop
            insert /*+ APPEND */ into gom_meddra_query_clusters tgt (
                tgt.gom_meddra_query_clusters_id,
                tgt.master_id,
                tgt.revision,
                tgt.linked_master_id,
                tgt.linked_revision,
                tgt.last_modified_date,
                tgt.entity_id
            )
                with meta as (
                    select
                        gpm.master_id,
                        gpm.revision,
                        gpc.child_num_21 as cnt_pts,
                        gpm.entity_id
                    from
                             gom_process_master gpm
                        join gom_process_child gpc on gpm.master_id = gpc.child_id
                                                      and gpm.revision = gpc.child_revision
                                                      and gpc.page_id = '291'
                    where
                            gpm.master_coreprocess = 20
                        and gpm.master_wf_id = 2586
                        and gpm.master_deactivated = 0
                        and gpm.current_revision = 1
                        and gpm.master_workflow_complete = 1
                        and exists (
                 -- Must have PTs for comparison
                            select
                                1
                            from
                                meddra_x_collection x
                            where
                                    x.collection_id = gpm.master_id
                                and x.collection_revision = gpm.revision
                                and x.meddra_pt_code is not null
                        )
                )
                select
                    halo.seq_gom_meddra_query_clusters_pk.nextval as gom_meddra_query_clusters_id,
                    src.master_id,
                    src.revision,
                    src.linked_master_id,
                    src.linked_revision,
                    current_timestamp                             as last_modified_date,
                    src.entity_id
                from
                    (
                        select distinct
                            src_sq.master_id,
                            src_sq.revision,
                            src_sq.linked_master_id,
                            src_sq.linked_revision,
                            src_sq.entity_id
                        from
                            (
                                select
                                    a.master_id,
                                    a.revision,
                                    b.master_id as linked_master_id,
                                    b.revision  as linked_revision,
                                    c.gom_meddra_query_clusters_id,
                                    a.entity_id
                                from
                                         meta a
                                    join meta                      b on a.master_id < b.master_id
                                    left join gom_meddra_query_clusters c on c.master_id = a.master_id
                                                                             and c.revision = a.revision
                                                                             and c.linked_master_id = b.master_id
                                                                             and c.linked_revision = b.revision
                                                                             and c.temporary_ind = 0
                                where
                                    least(a.cnt_pts, b.cnt_pts) / greatest(a.cnt_pts, b.cnt_pts) >= k_pt_count_threshold
                            ) src_sq
                        where
                            src_sq.gom_meddra_query_clusters_id is null
                    ) src
                where
                    rownum <= 2000;

            v_count := sql%rowcount;
            v_count_total := v_count_total + v_count;
            commit;
        end loop;

        halo_db_util.disable_sequences_cache(p_seq_name_pattern => 'SEQ_GOM_MEDDRA_QUERY_CLUSTERS_PK');

      -- Prerequisite Indexes
        log_debug('DO_ALL', 'Recreating Prerequisiteindexes on MEDDRA_X_COLLECTION...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE INDEX IDX_MEDDRA_X_COLLECTION_MR_PT ON MEDDRA_X_COLLECTION (COLLECTION_ID, COLLECTION_REVISION, MEDDRA_PT_CODE)'
        );

        log_info('DO_ALL', 'Recreating Prerequisite indexes on MEDDRA_X_COLLECTION...');

      -- Process threads
        log_debug('DO_ALL',
                  'Launching '
                  || to_char(k_threads)
                  || ' threads...');
        for c_thread in 0..k_threads - 1 loop
            halo_db_util.do_background_job(
                p_job_name          => k_job_name
                              || '_T'
                              || to_char(c_thread),
                p_sql               => 'MEDDRA_COLLECTIONS_ROOT.PROCESS_CLUSTERS('
                         || to_char(c_thread)
                         || ')',
                p_disable_scheduler => 0
            );
        end loop;

        log_info('DO_ALL',
                 'Launching '
                 || to_char(k_threads)
                 || ' threads...   ...done!');

      -- Wait until all threads complete
        log_debug('DO_ALL', 'Waiting for threads to complete...');
        loop
         -- Requires Grant: GRANT EXECUTE ON SYS.DBMS_LOCK TO HALODB;
            dbms_lock.sleep(10);

         -- Check if there are any jobs running
            select
                count(1)
            into v_count
            from
                user_scheduler_jobs j
            where
                j.job_name like k_job_name || '_T%'
                and j.state = 'RUNNING';

            exit when v_count = 0;
        end loop;

        log_info('DO_ALL', 'Waiting for threads to complete...   ...done!');

      -- Reenable Constraints
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_MEDDRA_QUERY_CLUSTERS',
            p_raise_errors => false,
            p_validate     => true
        );

      -- Recreate Indexes
        log_debug('DO_ALL', 'Recreating indexes on GOM_MEDDRA_QUERY_CLUSTERS...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE UNIQUE INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_PK ON GOM_MEDDRA_QUERY_CLUSTERS (MASTER_ID, REVISION, LINKED_MASTER_ID, LINKED_REVISION, ENTITY_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_PK ON GOM_MEDDRA_QUERY_CLUSTERS (MASTER_ID, LINKED_MASTER_ID, ENTITY_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_M ON GOM_MEDDRA_QUERY_CLUSTERS (MASTER_ID, ENTITY_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_LM ON GOM_MEDDRA_QUERY_CLUSTERS (LINKED_MASTER_ID, ENTITY_ID)'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'CREATE INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_LMD ON GOM_MEDDRA_QUERY_CLUSTERS (LAST_MODIFIED_DATE, ENTITY_ID)'
        );

        log_info('DO_ALL', 'Recreating indexes on GOM_MEDDRA_QUERY_CLUSTERS...');

      -- Recreate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL',
            p_cmd         => 'ALTER TABLE GOM_MEDDRA_QUERY_CLUSTERS ADD CONSTRAINT GOM_MEDDRA_QUERY_CLUSTERS_PK PRIMARY KEY (MASTER_ID, REVISION, LINKED_MASTER_ID, LINKED_REVISION, ENTITY_ID) USING INDEX IDX_GOM_MEDDRA_QUERY_CLUSTERS_PK'
        );

      -- Analyze Table
        halo_db_util.analyze_table('GOM_MEDDRA_QUERY_CLUSTERS');
        log_debug('DO_ALL', 'END');
    end do_all;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        log_debug('DO_ALL_BACKGROUND', 'BEGIN');
        halo_db_util.enable_scheduler;
        job_schedule;
        start_scheduled_job;
        halo_db_util.disable_scheduler;
        log_debug('DO_ALL_BACKGROUND', 'END');
    end do_all_background;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

end meddra_collections_root;
/

