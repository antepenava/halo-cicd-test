-- liquibase formatted sql
-- changeset HALO:1764246514645 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_refresh_meddra_clusters.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_refresh_meddra_clusters.sql:null:87524024f877503d5aec89bd5033e0be50bd97e2:create

create or replace procedure halo.gom_refresh_meddra_clusters is

   -- *************************************************** UTILITY CODE ***************************************************

   -- Logging
    k_user_name          constant varchar2(50 char) := 'HALO';
    k_module_name        constant varchar2(50 char) := 'LABELLING';
    k_package_name       constant varchar2(50 char) := '';
    k_procedure_name     constant varchar2(50 char) := 'GOM_REFRESH_MEDDRA_CLUSTERS';

   -- Other
    k_pt_count_threshold constant number := 0.5;
    v_count              number;
    v_count_total        number := 0;

    procedure write_log (
        p_loglevel in number,
        p_text     in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, k_procedure_name, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** MAIN CODE ***************************************************
begin
    log_debug('BEGIN');

   -- Augment GPC with PT list
    log_debug('Augmenting GPC with PT list and counts...');
    merge into gom_process_child tgt
    using (
        select
            gpm.master_id,
            gpm.revision,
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
                                          and gpc.page_id = '291'
            join meddra_x_collection x on x.collection_id = gpm.master_id
                                          and x.collection_revision = gpm.revision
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
            gpm.revision
    ) src on ( ( src.master_id = tgt.child_id )
               and ( src.revision = tgt.child_revision ) )
    when matched then update
    set tgt.child_char4000_5 = src.distinct_pts,
        tgt.child_num_21 = src.cnt_pts,
        tgt.child_num_22 = src.cnt_all,
        tgt.last_modified_date = current_timestamp;

    v_count := sql%rowcount;
    log_info('Augmenting GPC with PT list and counts...   ...updated '
             || halo_db_util.format_number(v_count) || ' records!');
    commit;

   -- Insert combinations for current revisions
    log_debug('Generating combinations...');
    v_count := 1;
    v_count_total := 0;
    while v_count > 0 loop
        insert /*+ APPEND */ into gom_meddra_query_clusters tgt (
            tgt.gom_meddra_query_clusters_id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.linked_revision,
            tgt.last_modified_date
        )
            with meta as (
                select
                    gpm.master_id,
                    gpm.revision,
                    gpc.child_num_21 as cnt_pts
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
                current_timestamp                             as last_modified_date
            from
                (
                    select distinct
                        src_sq.master_id,
                        src_sq.revision,
                        src_sq.linked_master_id,
                        src_sq.linked_revision
                    from
                        (
                            select
                                a.master_id,
                                a.revision,
                                b.master_id as linked_master_id,
                                b.revision  as linked_revision,
                                c.gom_meddra_query_clusters_id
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

    log_info('Generating combinations...   ...inserted '
             || halo_db_util.format_number(v_count_total) || ' records!');
    log_debug('Calculating Similarities...');
    v_count := 1;
    v_count_total := 0;
    while v_count > 0 loop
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
            tgt.similarity is null
            and tgt.temporary_ind = 0
            and rownum <= 2000;

        v_count := sql%rowcount;
        v_count_total := v_count_total + v_count;
        commit;
    end loop;

    log_info('Calculating Similarities...   ...updated '
             || halo_db_util.format_number(v_count_total) || ' records!');
    log_debug('END');
end gom_refresh_meddra_clusters;
/

