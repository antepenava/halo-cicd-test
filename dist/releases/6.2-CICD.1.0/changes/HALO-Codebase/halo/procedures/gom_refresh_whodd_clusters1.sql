-- liquibase formatted sql
-- changeset HALO:1764246515193 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_refresh_whodd_clusters1.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_refresh_whodd_clusters1.sql:null:95fc21333adbe49bff6dd3da42ad471eba3353d5:create

create or replace procedure halo.gom_refresh_whodd_clusters1 (
    p_master_id in number,
    p_revision  in number,
    p_temp      in number default 0
) is

   -- *************************************************** UTILITY CODE ***************************************************

   -- Logging
    k_user_name            constant varchar2(50 char) := 'HALO';
    k_module_name          constant varchar2(50 char) := 'LABELLING';
    k_package_name         constant varchar2(50 char) := '';
    k_procedure_name       constant varchar2(50 char) := 'GOM_REFRESH_WHODD_CLUSTERS1';

   -- Other
    k_drug_count_threshold constant number := 0.5;
    v_count                number;
    v_count_total          number := 0;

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

   -- Augment GPC with Drug codes list
    log_debug('Augmenting GPC with Drug codes list and counts...');
    merge into gom_process_child tgt
    using (
        select
            gpm.master_id,
            gpm.revision,
            listagg(distinct x.who_drug_code
                             || ':'
                             || nvl(x.selection_type, 'I'),
                             '; ' on overflow truncate '...') within group(
            order by
                x.who_drug_code
                || ':'
                || nvl(x.selection_type, 'I')
            )                              as distinct_drugs,
            count(distinct x.who_drug_code
                           || ':'
                           || nvl(x.selection_type, 'I')) as cnt_drugs,
            count(1)                       as cnt_all
        from
                 gom_process_master gpm
            join gom_process_child         gpc on gpm.master_id = gpc.child_id
                                          and gpm.revision = gpc.child_revision
                                          and gpc.page_id = '299'
            join gom_collection_x_prd_flat x on x.master_id = gpm.master_id
                                                and x.revision = gpm.revision
        where
                gpm.master_coreprocess = 20
            and gpm.master_wf_id = 3716
            and gpm.master_deactivated = 0
      --AND    GPM.MASTER_WORKFLOW_COMPLETE = 1 at the point of calling, it's not yet complete
      --AND    GPM.CURRENT_REVISION = 1
            and x.who_drug_code is not null
            and gpm.master_id = p_master_id
            and gpm.revision = p_revision
        group by
            gpm.master_id,
            gpm.revision
    ) src on ( ( src.master_id = tgt.child_id )
               and ( src.revision = tgt.child_revision ) )
    when matched then update
    set tgt.child_char4000_5 = src.distinct_drugs,
        tgt.child_num_21 = src.cnt_drugs,
        tgt.child_num_22 = src.cnt_all,
        tgt.last_modified_date = current_timestamp;

    v_count := sql%rowcount;
    log_info('Augmenting GPC with Drug codes list and counts...   ...updated '
             || halo_db_util.format_number(v_count) || ' records!');
    commit;
   
   --Delete existing entries, part 1
    delete from gom_whodd_cluster_pairs
    where
            master_id = p_master_id
        and revision = p_revision;

    commit;
   
   --Delete existing entries, part 2
    delete from gom_whodd_cluster_pairs
    where
            linked_master_id = p_master_id
        and linked_revision = p_revision;

    commit;

   -- Insert combinations
    log_debug('Generating combinations...');
    merge into gom_whodd_cluster_pairs tgt
    using (
        with meta as (
            select
                gpm.master_id,
                gpm.revision,
                gpc.child_num_21 as cnt_drugs,
                gpm.master_workflow_complete
            from
                     gom_process_master gpm
                join gom_process_child gpc on gpm.master_id = gpc.child_id
                                              and gpm.revision = gpc.child_revision
                                              and gpc.page_id = '299'
            where
                    gpm.master_coreprocess = 20
                and gpm.master_wf_id = 3716
                and gpm.master_deactivated = 0
		 --AND    GPM.MASTER_WORKFLOW_COMPLETE = 1 at the point of calling, it's not yet complete
                and gpm.current_revision = 1
                and exists (
            -- Must have drugs for comparison
                    select
                        1
                    from
                        gom_collection_x_prd_flat x
                    where
                            x.master_id = gpm.master_id
                        and x.revision = gpm.revision
                        and x.who_drug_code is not null
                )
        )
        select
         -- MASTER_ID must be the lowest (and REVISION must match)
         -- LINKED_MASTER_ID must be the highest (and LINKED_REVISION must match)
            case
                when a.master_id < b.master_id then
                    a.master_id
                else
                    b.master_id
            end as master_id,
            case
                when a.master_id < b.master_id then
                    a.revision
                else
                    b.revision
            end as revision,
            case
                when a.master_id < b.master_id then
                    b.master_id
                else
                    a.master_id
            end as linked_master_id,
            case
                when a.master_id < b.master_id then
                    b.revision
                else
                    a.revision
            end as linked_revision
        from
                 meta a                                 -- This Collection
            join meta b on a.master_id <> b.master_id   -- All other Collections
        where
                least(a.cnt_drugs, b.cnt_drugs) / greatest(a.cnt_drugs, b.cnt_drugs) >= k_drug_count_threshold
            and a.master_id = p_master_id
            and a.revision = p_revision
            and b.master_workflow_complete = 1
    ) src on ( ( src.master_id = tgt.master_id )
               and ( src.revision = tgt.revision )
               and ( src.linked_master_id = tgt.linked_master_id )
               and ( src.linked_revision = tgt.linked_revision ) )
    when not matched then
    insert (
        tgt.gom_whodd_cluster_pairs_id,
        tgt.master_id,
        tgt.revision,
        tgt.linked_master_id,
        tgt.linked_revision,
        tgt.last_modified_date,
        tgt.temporary_ind )
    values
        ( halo.seq_gom_whodd_cluster_pairs_pk.nextval,
          src.master_id,
          src.revision,
          src.linked_master_id,
          src.linked_revision,
          current_timestamp,
          p_temp );

    v_count := sql%rowcount;
    log_info('Generating combinations...   ...inserted '
             || halo_db_util.format_number(v_count) || ' records!');
    commit;

   -- Calculate similarities (1/2)
    log_debug('Calculating Similarities 1/2...');
    v_count := 1;
    v_count_total := 0;
    while v_count > 0 loop
        update /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING */ gom_whodd_cluster_pairs tgt
        set
            tgt.similarity = halo_db_util.sorensen_similarity_index(
                p_sql1 => 'SELECT DISTINCT X.WHO_DRUG_CODE AS INDEX_CODE FROM GOM_COLLECTION_X_PRD_FLAT X WHERE X.MASTER_ID = '
                          || to_char(tgt.master_id)
                          || ' AND X.REVISION = '
                          || to_char(tgt.revision)
                          || ';',
                p_sql2 => 'SELECT DISTINCT X.WHO_DRUG_CODE AS INDEX_CODE FROM GOM_COLLECTION_X_PRD_FLAT X WHERE X.MASTER_ID = '
                          || to_char(tgt.linked_master_id)
                          || ' AND X.REVISION = '
                          || to_char(tgt.linked_revision)
                          || ';'
            ),
            tgt.last_modified_date = current_timestamp
        where
            tgt.similarity is null
            and tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and rownum <= 2000;

        v_count := sql%rowcount;
        v_count_total := v_count_total + v_count;
        commit;
    end loop;

    log_info('Calculating Similarities 1/2...   ...updated '
             || halo_db_util.format_number(v_count_total) || ' records!');

   -- Calculate similarities (2/2)
    log_debug('Calculating Similarities 2/2...');
    v_count := 1;
    v_count_total := 0;
    while v_count > 0 loop
        update /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING */ gom_whodd_cluster_pairs tgt
        set
            tgt.similarity = halo_db_util.sorensen_similarity_index(
                p_sql1 => 'SELECT DISTINCT X.WHO_DRUG_CODE AS INDEX_CODE FROM GOM_COLLECTION_X_PRD_FLAT X WHERE X.MASTER_ID = '
                          || to_char(tgt.master_id)
                          || ' AND X.REVISION = '
                          || to_char(tgt.revision)
                          || ';',
                p_sql2 => 'SELECT DISTINCT X.WHO_DRUG_CODE AS INDEX_CODE FROM GOM_COLLECTION_X_PRD_FLAT X WHERE X.MASTER_ID = '
                          || to_char(tgt.linked_master_id)
                          || ' AND X.REVISION = '
                          || to_char(tgt.linked_revision)
                          || ';'
            ),
            tgt.last_modified_date = current_timestamp
        where
            tgt.similarity is null
            and tgt.linked_master_id = p_master_id
            and tgt.linked_revision = p_revision
            and rownum <= 2000;

        v_count := sql%rowcount;
        v_count_total := v_count_total + v_count;
        commit;
    end loop;

    log_info('Calculating Similarities 2/2...   ...updated '
             || halo_db_util.format_number(v_count_total) || ' records!');
    log_debug('END');
end gom_refresh_whodd_clusters1;
/

