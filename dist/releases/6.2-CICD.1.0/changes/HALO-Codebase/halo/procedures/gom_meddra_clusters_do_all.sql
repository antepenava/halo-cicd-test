-- liquibase formatted sql
-- changeset HALO:1764324940163 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_meddra_clusters_do_all.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_meddra_clusters_do_all.sql:null:a4b1f67075696382c8f8043b05ae52680c6278ba:create

create or replace procedure halo.gom_meddra_clusters_do_all as
/* 
------------------------------------------------  
Purpose:  Creates the clusters from scratch by deleting all previous records and populating anew the tables GOM_MEDDRA_CLUSTERS and GOM_MEDDRA_CLUSTER_MEMBERS
Changes:
   Version  Date of change      User: info
   1.0      2025-04-25          GK: Creation of the procedure
------------------------------------------------  
*/ 
    --l_master_type                   gom_LV.LV_CHARVAL1%TYPE;
    l_cluster_level           number;
    l_term_collection_count   number;
    l_gom_meddra_cluster_id   number;
    l_add_to_cluster_ind      number;
    l_added_clusters_count    number := 1;
    --
    type cluster_id_tab is
        table of gom_meddra_clusters.gom_meddra_cluster_id%type index by pls_integer;
    type cluster_thres_low_tab is
        table of gom_meddra_clusters.cluster_threshold_low%type index by pls_integer;
    type cluster_thres_high_tab is
        table of gom_meddra_clusters.cluster_threshold_high%type index by pls_integer;
    type mems_coll_id_tab is
        table of gom_meddra_cluster_members.term_collection_id%type index by pls_integer;
    type mems_coll_rev_tab is
        table of gom_meddra_cluster_members.term_collection_revision%type index by pls_integer;
    type upd_clust_contained_id_tab is
        table of gom_meddra_clusters.gom_meddra_cluster_id%type index by pls_integer;
    v_cluster_ids             cluster_id_tab;
    v_cluster_thres_low       cluster_thres_low_tab;
    v_cluster_thres_high      cluster_thres_high_tab;
    v_mems_cluster_ids        cluster_id_tab;
    v_mems_coll_ids           mems_coll_id_tab;
    v_mems_coll_revs          mems_coll_rev_tab;
    v_upd_clust_contained_ids upd_clust_contained_id_tab;
    l_c                       pls_integer := 0;
    l_m                       pls_integer := 0;
    l_u_c_c                   pls_integer := 0;
    l_bulk_limit              pls_integer := 10000;
    l_bulk_start              pls_integer := 1;
    l_bulk_end                pls_integer;

    procedure delete_duplicates is

        type delete_cluster_id_tab is
            table of gom_meddra_clusters.gom_meddra_cluster_id%type index by pls_integer;
        v_delete_cluster_ids delete_cluster_id_tab;
        l_d_c                pls_integer := 1;
        l_bulk_limit_inner   pls_integer := 2000;
    begin
        l_d_c := 1;
        while l_d_c > 0 loop
            l_d_c := 0;
            for del_cl in (
                select
                    src."Term Collection IDs",
                    max(src.gom_meddra_cluster_id) as gom_meddra_cluster_id,
                    count(src.gom_meddra_cluster_id)
                from
                    (
                        select
                            mems.gom_meddra_cluster_id,
                            listagg(mems.term_collection_id, ', ') within group(
                            order by
                                mems.term_collection_id
                            ) as "Term Collection IDs"
                        from
                            gom_meddra_cluster_members mems
                        group by
                            mems.gom_meddra_cluster_id
                    ) src
                group by
                    src."Term Collection IDs"
                having
                    count(src.gom_meddra_cluster_id) > 1
            ) loop
                l_d_c := l_d_c + 1;
                v_delete_cluster_ids(l_d_c) := del_cl.gom_meddra_cluster_id;
            end loop;

            while l_bulk_start <= v_delete_cluster_ids.count loop
                l_bulk_end := least(l_bulk_start + l_bulk_limit_inner - 1, v_delete_cluster_ids.count);
                forall idx in l_bulk_start..l_bulk_end
                    delete from gom_meddra_cluster_members
                    where
                        gom_meddra_cluster_id = v_delete_cluster_ids(idx);

                commit;
                forall idx in l_bulk_start..l_bulk_end
                    delete from gom_meddra_clusters
                    where
                        gom_meddra_cluster_id = v_delete_cluster_ids(idx);

                commit;
                l_bulk_start := l_bulk_end + 1;
            end loop;

            l_bulk_start := 1;
            v_delete_cluster_ids.delete;
        end loop;

        commit;
    end;

begin
    gom_write_log('DEBUG: GOM_MEDDRA_CLUSTERS_DO_ALL procedure started.');
    delete from gom_meddra_cluster_members;

    commit;
    delete from gom_meddra_clusters;

    commit;

    -- Creating starting clusters, created from pairing the master_id with each similar record
    for i in (
        select
            clust.gom_meddra_query_clusters_id,
            clust.master_id,
            clust.revision,
            clust.linked_master_id,
            clust.linked_revision,
            case
                    /*WHEN clust.similarity >= 0.6 AND clust.similarity < 0.8 
                    THEN 60 
                    WHEN clust.similarity >= 0.8 AND clust.similarity < 0.95  
                    THEN 80*/
                when clust.similarity >= 0.6
                     and clust.similarity < 0.95 then
                    60
                when clust.similarity >= 0.95
                     and clust.similarity < 0.9975 then
                    95
                when clust.similarity >= 0.9975
                     and clust.similarity < 1 then
                    99.75
                when clust.similarity = 1 then
                    100
            end cluster_threshold_low,
            case
                when clust.similarity >= 0.6
                     and /*clust.similarity < 0.8 
                    THEN 80 
                    WHEN clust.similarity >= 0.8 AND*/ clust.similarity < 0.95 then
                    95
                when clust.similarity >= 0.95
                     and clust.similarity < 0.9975 then
                    99.75
                when clust.similarity >= 0.9975
                     and clust.similarity < 1 then
                    100
                when clust.similarity = 1 then
                    100
            end cluster_threshold_high/*,
                 nvl(gom_LV.LV_CHARVAL1,'blank') master_type*/
        from
                 gom_meddra_query_clusters clust
            join gom_process_master gm on clust.master_id = gm.master_id
                                          and clust.revision = gm.revision
            join gom_process_master gm_l on clust.linked_master_id = gm_l.master_id
                                            and clust.linked_revision = gm_l.revision
            --JOIN gom_process_child meta on meta.child_id = clust.master_id AND meta.child_revision = clust.revision and meta.page_id = '291'
            --LEFT JOIN gom_LV ON LV_REFID = 102840 AND lv_numval1 = meta.CHILD_NUM_9
        where
            gm.api_nullified_date is null
            and gm_l.api_nullified_date is null
            and gm.master_workflow_complete = 1
            and gm_l.master_workflow_complete = 1
            and gm.current_revision = 1
            and gm_l.current_revision = 1
            and clust.similarity >= 0.6 --AND clust.similarity < 1
            and clust.temporary_ind = 0
        union
        select
            clust.gom_meddra_query_clusters_id,
            clust.linked_master_id as master_id,
            clust.linked_revision  as revision,
            clust.master_id        as linked_master_id,
            clust.revision         as linked_revision,
            case
                    /*WHEN clust.similarity >= 0.6 AND clust.similarity < 0.8 
                    THEN 60 
                    WHEN clust.similarity >= 0.8 AND clust.similarity < 0.95  
                    THEN 80*/
                when clust.similarity >= 0.6
                     and clust.similarity < 0.95 then
                    60
                when clust.similarity >= 0.95
                     and clust.similarity < 0.9975 then
                    95
                when clust.similarity >= 0.9975
                     and clust.similarity < 1 then
                    99.75
                when clust.similarity = 1 then
                    100
            end                    cluster_threshold_low,
            case
                when clust.similarity >= 0.6
                     and /*clust.similarity < 0.8 
                    THEN 80 
                    WHEN clust.similarity >= 0.8 AND */ clust.similarity < 0.95 then
                    95
                when clust.similarity >= 0.95
                     and clust.similarity < 0.9975 then
                    99.75
                when clust.similarity >= 0.9975
                     and clust.similarity < 1 then
                    100
                when clust.similarity = 1 then
                    100
            end                    cluster_threshold_high/*,
                 nvl(gom_LV.LV_CHARVAL1,'blank') master_type*/
        from
                 gom_meddra_query_clusters clust
            join gom_process_master gm on clust.master_id = gm.master_id
                                          and clust.revision = gm.revision
            join gom_process_master gm_l on clust.linked_master_id = gm_l.master_id
                                            and clust.linked_revision = gm_l.revision
            --JOIN gom_process_child meta on meta.child_id = clust.master_id AND meta.child_revision = clust.revision and meta.page_id = '291'
            --LEFT JOIN gom_LV ON LV_REFID = 102840 AND lv_numval1 = meta.CHILD_NUM_9
        where
            gm.api_nullified_date is null
            and gm_l.api_nullified_date is null
            and gm.master_workflow_complete = 1
            and gm_l.master_workflow_complete = 1
            and gm.current_revision = 1
            and gm_l.current_revision = 1
            and clust.similarity >= 0.6 --AND clust.similarity < 1
            and clust.temporary_ind = 0
    ) loop
        begin
            l_c := l_c + 1;
            v_cluster_ids(l_c) := halo.seq_gom_meddra_clusters_pk.nextval;
            v_cluster_thres_low(l_c) := i.cluster_threshold_low;
            v_cluster_thres_high(l_c) := i.cluster_threshold_high;
            l_m := l_m + 1;
            v_mems_cluster_ids(l_m) := v_cluster_ids(l_c);
            v_mems_coll_ids(l_m) := i.master_id;
            v_mems_coll_revs(l_m) := i.revision;
            l_m := l_m + 1;
            v_mems_cluster_ids(l_m) := v_cluster_ids(l_c);
            v_mems_coll_ids(l_m) := i.linked_master_id;
            v_mems_coll_revs(l_m) := i.linked_revision;
            commit;
        exception
            when others then
                gom_write_log('ERROR: GOM_MEDDRA_CLUSTERS_DO_ALL, GOM_MEDDRA_QUERY_CLUSTERS_ID: '
                              || to_char(i.gom_meddra_query_clusters_id)
                              || '. '
                              || dbms_utility.format_error_backtrace
                              || ', ' || sqlerrm);
        end;
    end loop;

    -- Bulk insert in GOM_MEDDRA_CLUSTERS
    while l_bulk_start <= v_cluster_ids.count loop
        l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_cluster_ids.count);
        forall idx in l_bulk_start..l_bulk_end
            insert into gom_meddra_clusters (
                gom_meddra_cluster_id,
                term_collection_count,
                cluster_threshold_low,
                cluster_threshold_high,
                temporary_ind
            ) values ( v_cluster_ids(idx),
                       2,
                       v_cluster_thres_low(idx),
                       v_cluster_thres_high(idx),
                       0 );

        l_bulk_start := l_bulk_end + 1;
    end loop;

    l_bulk_start := 1;
    commit;

    -- Bulk insert in GOM_MEDDRA_CLUSTER_MEMBERS
    while l_bulk_start <= v_mems_cluster_ids.count loop
        l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_mems_cluster_ids.count);
        forall idx in l_bulk_start..l_bulk_end
            insert into gom_meddra_cluster_members (
                gom_meddra_cluster_id,
                term_collection_id,
                term_collection_revision,
                temporary_ind
            ) values ( v_mems_cluster_ids(idx),
                       v_mems_coll_ids(idx),
                       v_mems_coll_revs(idx),
                       0 );

        l_bulk_start := l_bulk_end + 1;
    end loop;

    l_bulk_start := 1;
    commit;
    v_cluster_ids.delete;
    v_cluster_thres_low.delete;
    v_cluster_thres_high.delete;
    v_mems_cluster_ids.delete;
    v_mems_coll_ids.delete;
    v_mems_coll_revs.delete;
    l_c := 0;
    l_m := 0;
    commit;

    -- Cluster level is 2 after initial clusters have been maid (2 members in each cluster)
    -- This cluster level will get increased level by level as cluster-adding iterations will happen
    l_cluster_level := 2;

    -- Adding new members to the 60% cluster, enlarging them
    while nvl(l_added_clusters_count, 0) > 0 --  while some clusters were still added to during previous loop run
     loop
        l_added_clusters_count := 0;
        l_term_collection_count := l_cluster_level + 1;
        for threshold_low in (
            select
                60 as val,
                35 /*20    as increase from dual union
                              select 80    as val, 15*/ as increase
            from
                dual
            union
            select
                95   as val,
                4.75 as increase
            from
                dual
            union
            select
                99.75 as val,
                0.25  as increase
            from
                dual
            union
            select
                100  as val,
                null as increase
            from
                dual
        ) loop
            -- Go through the records from the GOM_MEDDRA_QUERY_CLUSTERS and see if some can still be added to one of the largest clusters
            for clust in (
                with member_sets as (
                    select
                        mems.gom_meddra_cluster_id,
                        listagg(mems.term_collection_id
                                || ':'
                                || mems.term_collection_revision, '|') within group(
                        order by
                            mems.term_collection_id, mems.term_collection_revision
                        ) as member_set
                    from
                        gom_meddra_cluster_members mems
                    where
                        mems.temporary_ind = 0
                    group by
                        mems.gom_meddra_cluster_id
                ), candidate_suggestions as (
                    select
                        clust.gom_meddra_cluster_id,
                        candidates.master_id,
                        candidates.revision,
                        (
                            select
                                listagg(members.member_key, '|') within group(
                                order by
                                    members.term_collection_id, members.term_collection_revision
                                )
                            from
                                (
                                    select
                                        mems_sq.term_collection_id,
                                        mems_sq.term_collection_revision,
                                        mems_sq.term_collection_id
                                        || ':'
                                        || mems_sq.term_collection_revision as member_key
                                    from
                                        gom_meddra_cluster_members mems_sq
                                    where
                                        mems_sq.gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                                    union
                                    select
                                        candidates.master_id,
                                        candidates.revision,
                                        candidates.master_id
                                        || ':'
                                        || candidates.revision as member_key
                                    from
                                        dual
                                ) members
                        ) as new_member_set
                    from
                             gom_meddra_clusters clust
                        join gom_meddra_cluster_members mems on mems.gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                        join (
                            select
                                clust.master_id,
                                clust.revision,
                                clust.linked_master_id,
                                clust.linked_revision
                            from
                                     gom_meddra_query_clusters clust
                                join gom_process_master gm on clust.master_id = gm.master_id
                                                              and clust.revision = gm.revision
                                join gom_process_master gm_l on clust.linked_master_id = gm_l.master_id
                                                                and clust.linked_revision = gm_l.revision
                            where
                                gm.api_nullified_date is null
                                and gm_l.api_nullified_date is null
                                and gm.master_workflow_complete = 1
                                and gm_l.master_workflow_complete = 1
                                and gm.current_revision = 1
                                and gm_l.current_revision = 1
                                and clust.similarity >= threshold_low.val / 100
                                and clust.similarity < ( threshold_low.val + nvl(threshold_low.increase, 0.01) ) / 100
                                and clust.temporary_ind = 0
                            union
                            select
                                clust.linked_master_id as master_id,
                                clust.linked_revision  as revision,
                                clust.master_id        as linked_master_id,
                                clust.revision         as linked_revision
                            from
                                     gom_meddra_query_clusters clust
                                join gom_process_master gm on clust.master_id = gm.master_id
                                                              and clust.revision = gm.revision
                                join gom_process_master gm_l on clust.linked_master_id = gm_l.master_id
                                                                and clust.linked_revision = gm_l.revision
                            where
                                gm.api_nullified_date is null
                                and gm_l.api_nullified_date is null
                                and gm.master_workflow_complete = 1
                                and gm_l.master_workflow_complete = 1
                                and gm.current_revision = 1
                                and gm_l.current_revision = 1
                                and clust.similarity >= threshold_low.val / 100
                                and clust.similarity < ( threshold_low.val + nvl(threshold_low.increase, 0.01) ) / 100
                                and clust.temporary_ind = 0
                        )                          candidates on candidates.linked_master_id = mems.term_collection_id
                                        and candidates.linked_revision = mems.term_collection_revision
                    where
                        not exists (
                            select
                                msq.term_collection_id,
                                msq.term_collection_revision
                            from
                                gom_meddra_cluster_members msq
                            where
                                    msq.gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                                and msq.term_collection_id = candidates.master_id
                                and msq.term_collection_revision = candidates.revision
                        )
                            and clust.term_collection_count = l_cluster_level
                            and clust.cluster_threshold_low = threshold_low.val
                            and clust.cluster_threshold_high = threshold_low.val + nvl(threshold_low.increase, 0)
                            and clust.temporary_ind = 0
                    group by
                        clust.gom_meddra_cluster_id,
                        candidates.master_id,
                        candidates.revision
                    having
                        count(distinct candidates.linked_master_id
                                       || ':'
                                       || candidates.linked_revision) = (
                            select
                                count(*)
                            from
                                gom_meddra_cluster_members mems_c
                            where
                                mems_c.gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                        )
                )
                select
                    cs.gom_meddra_cluster_id,
                    cs.master_id term_collection_id,
                    cs.revision  term_collection_revision
                from
                    candidate_suggestions cs
                    left join member_sets           tms on cs.new_member_set = tms.member_set
                where
                    tms.gom_meddra_cluster_id is null
            ) loop
                l_added_clusters_count := l_added_clusters_count + 1;

                /*INSERT INTO GOM_MEDDRA_CLUSTERS (term_collection_count, cluster_threshold_low, cluster_threshold_high)
                VALUES (l_cluster_level + 1, sr.cluster_threshold_low, sr.cluster_threshold_high)
                RETURNING gom_meddra_cluster_id into l_gom_meddra_cluster_id;

                INSERT INTO GOM_MEDDRA_CLUSTER_MEMBERS (gom_meddra_cluster_id, term_collection_id, term_collection_revision)
                SELECT l_gom_meddra_cluster_id, term_collection_id, term_collection_revision
                  FROM GOM_MEDDRA_CLUSTER_MEMBERS
                 WHERE gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                UNION
                SELECT l_gom_meddra_cluster_id, sr.term_collection_id, sr.term_collection_revision FROM dual;*/

                if threshold_low.val != 100 then
                    l_c := l_c + 1;
                    v_cluster_ids(l_c) := halo.seq_gom_meddra_clusters_pk.nextval;
                    for i in (
                        select
                            term_collection_id,
                            term_collection_revision
                        from
                            gom_meddra_cluster_members
                        where
                            gom_meddra_cluster_id = clust.gom_meddra_cluster_id
                        union
                        select
                            clust.term_collection_id       as term_collection_id,
                            clust.term_collection_revision as term_collection_revision
                        from
                            dual
                    ) loop
                        l_m := l_m + 1;
                        v_mems_cluster_ids(l_m) := v_cluster_ids(l_c);
                        v_mems_coll_ids(l_m) := i.term_collection_id;
                        v_mems_coll_revs(l_m) := i.term_collection_revision;
                        l_u_c_c := l_u_c_c + 1;
                        v_upd_clust_contained_ids(l_u_c_c) := clust.gom_meddra_cluster_id;
                    end loop;

                else -- threshold_low.val = 100
                    l_m := l_m + 1;
                    v_mems_cluster_ids(l_m) := clust.gom_meddra_cluster_id;
                    v_mems_coll_ids(l_m) := clust.term_collection_id;
                    v_mems_coll_revs(l_m) := clust.term_collection_revision;
                end if;

            end loop;

            gom_write_log('INFO: GOM_MEDDRA_CLUSTERS_DO_ALL, added altogether '
                          || l_c
                          || ' of '
                          || to_char(threshold_low.val)
                          || '% clusters of cluster level '
                          || to_char(l_cluster_level + 1) || ' to the associative array.'); 

            -- Bulk insert in GOM_MEDDRA_CLUSTERS
            while l_bulk_start <= v_cluster_ids.count loop
                l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_cluster_ids.count);
                forall idx in l_bulk_start..l_bulk_end
                    insert into gom_meddra_clusters (
                        gom_meddra_cluster_id,
                        term_collection_count,
                        cluster_threshold_low,
                        cluster_threshold_high,
                        temporary_ind
                    ) values ( v_cluster_ids(idx),
                               l_term_collection_count,
                               threshold_low.val,
                               threshold_low.val + nvl(threshold_low.increase, 0),
                               0 );

                l_bulk_start := l_bulk_end + 1;
            end loop;

            l_bulk_start := 1;
            commit;

            -- Bulk insert in GOM_MEDDRA_CLUSTER_MEMBERS
            while l_bulk_start <= v_mems_cluster_ids.count loop
                l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_mems_cluster_ids.count);
                forall idx in l_bulk_start..l_bulk_end
                    insert into gom_meddra_cluster_members (
                        gom_meddra_cluster_id,
                        term_collection_id,
                        term_collection_revision,
                        temporary_ind
                    ) values ( v_mems_cluster_ids(idx),
                               v_mems_coll_ids(idx),
                               v_mems_coll_revs(idx),
                               0 );

                l_bulk_start := l_bulk_end + 1;
            end loop;

            l_bulk_start := 1;
            commit;
            
            -- Bulk update of GOM_MEDDRA_CLUSTERS
            while l_bulk_start <= v_upd_clust_contained_ids.count loop
                l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_upd_clust_contained_ids.count);
                forall idx in l_bulk_start..l_bulk_end
                    update gom_meddra_clusters
                    set
                        contained_clusters_ind = 1
                    where
                        gom_meddra_cluster_id = v_upd_clust_contained_ids(idx);

                l_bulk_start := l_bulk_end + 1;
            end loop;

            l_bulk_start := 1;
            commit;
            gom_write_log('INFO: GOM_MEDDRA_CLUSTERS_DO_ALL, finished FORALL bulk inserts for '
                          || to_char(threshold_low.val) || '% record members');
            v_cluster_ids.delete;
            v_mems_cluster_ids.delete;
            v_mems_coll_ids.delete;
            v_mems_coll_revs.delete;
            v_upd_clust_contained_ids.delete;
            l_c := 0;
            l_m := 0;
            l_u_c_c := 0;
            delete_duplicates;
        end loop;

        gom_write_log('INFO: GOM_MEDDRA_CLUSTERS_DO_ALL, added altogether '
                      || l_added_clusters_count
                      || ' of clusters of cluster level ' || to_char(l_cluster_level + 1));

        l_cluster_level := l_cluster_level + 1;
    end loop;

    commit;
    delete_duplicates;
    gom_write_log('DEBUG: GOM_MEDDRA_CLUSTERS_DO_ALL cleaning of the excess clusters (natural to exist due to FORALL inserts happening only after the collection of data and checking the conditions of cluster existance) began.'
    );
    
    -- Updating the term collection count on the 100% clusters
    update gom_meddra_clusters clust
    set
        clust.term_collection_count = (
            select
                count(1)
            from
                gom_meddra_cluster_members mems
            where
                mems.gom_meddra_cluster_id = clust.gom_meddra_cluster_id
        )
    where
        clust.cluster_threshold_low = 100;

    commit;
    gom_write_log('INFO: GOM_MEDDRA_CLUSTERS_DO_ALL finished.');
exception
    when others then
        rollback;
        gom_write_log('ERROR: GOM_MEDDRA_CLUSTERS_DO_ALL, '
                      || dbms_utility.format_error_backtrace
                      || ', ' || sqlerrm);
end gom_meddra_clusters_do_all;
/

