-- liquibase formatted sql
-- changeset HALO:1764324908702 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\add_to_gom_whodd_clusters.sql
-- sqlcl_snapshot src/database/halo/procedures/add_to_gom_whodd_clusters.sql:null:90b253a90e04825948f694615960239744daf225:create

create or replace procedure halo.add_to_gom_whodd_clusters (
    p_master_id     in number,
    p_revision      in number,
    p_temp          in number default 0,
    p_error_message out varchar2
) as
/* 
------------------------------------------------  
Purpose:  Creates the clusters involving entry record by populating the tables GOM_WHODD_CLUSTERS and GOM_WHODD_CLUSTER_MEMBERS
Changes:
   Version  Date of change      User: info
   1.0      2025-04-25          GK: Creation of the procedure
------------------------------------------------  
*/
    l_added_to_cluster_count     pls_integer := 0;
    l_gom_whodd_cluster_id       number;
    l_cluster_pairs_populated    pls_integer := 0;
    l_collection_pairs_exist_ind pls_integer := 0;
    --
    k_drug_count_threshold       constant number := 0.5;
    --
    type cluster_id_tab is
        table of gom_whodd_clusters.gom_whodd_cluster_id%type index by pls_integer;
    type cluster_level_tab is
        table of gom_whodd_clusters.term_collection_count%type index by pls_integer;
    type cluster_thres_low_tab is
        table of gom_whodd_clusters.cluster_threshold_low%type index by pls_integer;
    type cluster_thres_high_tab is
        table of gom_whodd_clusters.cluster_threshold_high%type index by pls_integer;
    type mems_coll_id_tab is
        table of gom_whodd_cluster_members.term_collection_id%type index by pls_integer;
    type mems_coll_rev_tab is
        table of gom_whodd_cluster_members.term_collection_revision%type index by pls_integer;
    type delete_cluster_id_tab is
        table of gom_whodd_clusters.gom_whodd_cluster_id%type index by pls_integer;
    type upd_clust_contained_id_tab is
        table of gom_whodd_clusters.gom_whodd_cluster_id%type index by pls_integer;
    v_cluster_ids                cluster_id_tab;
    v_cluster_level              cluster_level_tab;
    v_cluster_thres_low          cluster_thres_low_tab;
    v_cluster_thres_high         cluster_thres_high_tab;
    v_mems_cluster_ids           cluster_id_tab;
    v_mems_coll_ids              mems_coll_id_tab;
    v_mems_coll_revs             mems_coll_rev_tab;
    v_delete_cluster_ids         delete_cluster_id_tab;
    v_upd_clust_contained_ids    upd_clust_contained_id_tab;
    l_c                          pls_integer := 0;
    l_m                          pls_integer := 0;
    l_d_c                        pls_integer := 0;
    l_u_c_c                      pls_integer := 0;
    --
    l_bulk_limit                 pls_integer := 10000;
    l_bulk_start                 pls_integer := 1;
    l_bulk_end                   pls_integer;

    procedure update_contained_clusters_ind (
        p_gom_whodd_cluster_id  in number,
        p_term_collection_id    in number,
        p_cluster_threshold_low in number,
        p_term_collection_count in number
    ) is
    begin
        update gom_whodd_clusters clust
        set
            contained_clusters_ind = 0
        where
                contained_clusters_ind = 1
            and cluster_threshold_low = p_cluster_threshold_low
            and term_collection_count = p_term_collection_count - 1
           -- check that the "clust" cluster would really be the same as the one we're about to delete but without the p_master_id member
            and term_collection_count = (
                select
                    count(*)
                from
                    (
                        select
                            term_collection_id,
                            term_collection_revision
                        from
                            gom_whodd_cluster_members mems
                        where
                                mems.gom_whodd_cluster_id = p_gom_whodd_cluster_id
                            and mems.term_collection_id != p_term_collection_id
                        intersect
                        select
                            term_collection_id,
                            term_collection_revision
                        from
                            gom_whodd_cluster_members mems
                        where
                            mems.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                    )
            )
           -- check there is no other bigger cluster containing the same members as "clust" cluster, the one we're looking to updated as not contained in any other cluster
            and not exists (
                select
                    1
                from
                    gom_whodd_clusters clust_sq
                where
                        clust_sq.cluster_threshold_low = clust.cluster_threshold_low
                    and clust_sq.term_collection_count >= clust.term_collection_count + 1
                    and clust.term_collection_count = (
                        select
                            count(*)
                        from
                            (
                                select
                                    term_collection_id,
                                    term_collection_revision
                                from
                                    gom_whodd_cluster_members mems
                                where
                                    mems.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                                intersect
                                select
                                    term_collection_id,
                                    term_collection_revision
                                from
                                    gom_whodd_cluster_members mems
                                where
                                    mems.gom_whodd_cluster_id = clust_sq.gom_whodd_cluster_id
                            )
                    )
            );

        commit;
    end;

begin
    gom_write_log('DEBUG: ADD_TO_GOM_WHODD_CLUSTERS procedure started. p_master_id: '
                  || p_master_id
                  || ', p_revision: '
                  || p_revision
                  || ', p_temp: ' || p_temp);

    -- CLEANING, PART1
    -- Removing previous revision from the clusters, as only the current revision of any record should be in the clusters
    -- As all combinations exist, removing the revision means removing the whole cluster. If only the member would be removed, that would make a duplication of the lower level cluster..
    if
        p_revision > 1
        and p_temp = 0
    then
        for del_cl in (
            select
                clust.gom_whodd_cluster_id,
                clust.contained_clusters_ind,
                clust.term_collection_count,
                clust.cluster_threshold_low
            from
                     gom_whodd_clusters clust
                join gom_whodd_cluster_members mems on mems.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
            where
                    mems.term_collection_id = p_master_id
                and mems.term_collection_revision < p_revision
            group by
                clust.gom_whodd_cluster_id,
                clust.contained_clusters_ind,
                clust.term_collection_count,
                clust.cluster_threshold_low
        ) loop
            l_d_c := l_d_c + 1;
            v_delete_cluster_ids(l_d_c) := del_cl.gom_whodd_cluster_id;
            if
                del_cl.contained_clusters_ind = 0
                and del_cl.term_collection_count > 2
            then
                update_contained_clusters_ind(
                    p_gom_whodd_cluster_id  => del_cl.gom_whodd_cluster_id,
                    p_term_collection_id    => p_master_id,
                    p_cluster_threshold_low => del_cl.cluster_threshold_low,
                    p_term_collection_count => del_cl.term_collection_count
                );
            end if;

        end loop;

    end if;

    -- CLEANING, PART2
    -- Removing clusters that no longer satisfy the requirements of being not nullified, completed and (what can be most easily changed) in the current revision
    -- As all combinations exist, removing the revision means removing the whole cluster. If only the member would be removed, that would make a duplication of the lower level cluster..
    begin
        for del_cl in (
            select
                gom_whodd_cluster_id
            from
                     gom_whodd_cluster_members mems
                join gom_process_master gm on mems.term_collection_id = gm.master_id
                                              and mems.term_collection_revision = gm.revision
            where
                not ( gm.api_nullified_date is null
                      and gm.master_workflow_complete = 1
                      and gm.current_revision = 1 )
                    and mems.temporary_ind = 0
            group by
                gom_whodd_cluster_id
        ) loop
            l_d_c := l_d_c + 1;
            v_delete_cluster_ids(l_d_c) := del_cl.gom_whodd_cluster_id;
            for i in (
                select
                    mems.term_collection_id,
                    clust.cluster_threshold_low,
                    clust.term_collection_count
                from
                         gom_whodd_clusters clust
                    join gom_whodd_cluster_members mems on mems.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                where
                        clust.gom_whodd_cluster_id = del_cl.gom_whodd_cluster_id
                    and clust.contained_clusters_ind = 0
                    and clust.term_collection_count > 2
            ) loop
                update_contained_clusters_ind(
                    p_gom_whodd_cluster_id  => del_cl.gom_whodd_cluster_id,
                    p_term_collection_id    => i.term_collection_id,
                    p_cluster_threshold_low => i.cluster_threshold_low,
                    p_term_collection_count => i.term_collection_count
                );
            end loop;

        end loop;
    end;

    -- CLEANING, PART3
    -- Removing temporary clusters of the same record and revision
    begin
        for del_cl in (
            select
                gom_whodd_cluster_id
            from
                gom_whodd_cluster_members
            where
                    term_collection_id = p_master_id
                and term_collection_revision = p_revision
                and temporary_ind = 1
        ) loop
            l_d_c := l_d_c + 1;
            v_delete_cluster_ids(l_d_c) := del_cl.gom_whodd_cluster_id;
        end loop;
    end;
        
    -- Deletion taking place
    while l_bulk_start <= v_delete_cluster_ids.count loop
        l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_delete_cluster_ids.count);
        forall idx in l_bulk_start..l_bulk_end
            delete from gom_whodd_cluster_members
            where
                gom_whodd_cluster_id = v_delete_cluster_ids(idx);

        commit;
        forall idx in l_bulk_start..l_bulk_end
            delete from gom_whodd_clusters
            where
                gom_whodd_cluster_id = v_delete_cluster_ids(idx);

        commit;
        l_bulk_start := l_bulk_end + 1;
    end loop;

    l_d_c := 0;
    v_delete_cluster_ids.delete;
    begin
        select
            1
        into l_cluster_pairs_populated
        from
            (
                select
                    master_id,
                    revision,
                    linked_master_id,
                    linked_revision
                from
                    gom_whodd_cluster_pairs
                where
                        master_id = p_master_id
                    and revision = p_revision
                    and similarity is not null
                    and temporary_ind = p_temp
                union
                select
                    linked_master_id as master_id,
                    linked_revision  as revision,
                    master_id        as linked_master_id,
                    revision         as linked_revision
                from
                    gom_whodd_cluster_pairs
                where
                        linked_master_id = p_master_id
                    and linked_revision = p_revision
                    and similarity is not null
                    and temporary_ind = p_temp
            )
        where
            rownum = 1;

    exception
        when no_data_found then
              -- Note: Changes to the similar query inside the GOM_REFRESH_WHODD_CLUSTERS1 procedure should be considered to get implemented here as well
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
                max(1)
            into l_collection_pairs_exist_ind
            from
                     meta a                                 -- This Collection
                join meta b on a.master_id <> b.master_id   -- All other Collections
            where
                    least(a.cnt_drugs, b.cnt_drugs) / greatest(a.cnt_drugs, b.cnt_drugs) >= k_drug_count_threshold
                and a.master_id = p_master_id
                and a.revision = p_revision
                and b.master_workflow_complete = 1
                and rownum = 1;

            if l_collection_pairs_exist_ind = 1 then
                gom_write_log('ERROR point 0: ADD_TO_GOM_WHODD_CLUSTERS, GOM_WHODD_CLUSTER_PAIRS table was not properly filled');
                p_error_message := 'GOM_WHODD_CLUSTER_PAIRS table was not properly populated. ';
                return;
            end if;

    end;

    for threshold_low in (
        select
            60 as val,
            20 as increase
        from
            dual
        union
        select
            80 as val,
            15 as increase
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
        -- Go through the records from the GOM_WHODD_CLUSTER_PAIRS and see if some can still be added to one of the largest clusters
        for clust in (
            with member_sets as (
                select
                    mems.gom_whodd_cluster_id,
                    listagg(mems.term_collection_id
                            || ':'
                            || mems.term_collection_revision, '|') within group(
                    order by
                        mems.term_collection_id, mems.term_collection_revision
                    ) as member_set
                from
                    gom_whodd_cluster_members mems
                where
                    mems.temporary_ind = 0
                group by
                    mems.gom_whodd_cluster_id
            ), candidate_suggestions as (
                select
                    clust.gom_whodd_cluster_id,
                    clust.term_collection_count + 1 as term_collection_count,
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
                                    gom_whodd_cluster_members mems_sq
                                where
                                    mems_sq.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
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
                    )                               as new_member_set
                from
                         gom_whodd_clusters clust
                    join gom_whodd_cluster_members mems on mems.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                    join (
                        select
                            clust.linked_master_id as master_id,
                            clust.linked_revision  as revision,
                            clust.master_id        as linked_master_id,
                            clust.revision         as linked_revision
                        from
                                 gom_whodd_cluster_pairs clust
                            join gom_process_master gm on clust.master_id = gm.master_id
                                                          and clust.revision = gm.revision
                        where
                            gm.api_nullified_date is null
                            and gm.master_workflow_complete = 1
                            and gm.current_revision = 1
                            and clust.similarity >= threshold_low.val / 100
                            and clust.similarity < ( threshold_low.val + nvl(threshold_low.increase, 0.01) ) / 100
                            and clust.temporary_ind = p_temp
                            and clust.linked_master_id = p_master_id
                            and clust.linked_revision = p_revision
                    )                         candidates on candidates.linked_master_id = mems.term_collection_id
                                    and candidates.linked_revision = mems.term_collection_revision
                where
                    not exists (
                        select
                            msq.term_collection_id,
                            msq.term_collection_revision
                        from
                            gom_whodd_cluster_members msq
                        where
                                msq.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                            and msq.term_collection_id = candidates.master_id
                            and msq.term_collection_revision = candidates.revision
                    )
                        and clust.cluster_threshold_low = threshold_low.val
                        and clust.cluster_threshold_high = threshold_low.val + nvl(threshold_low.increase, 0)
                        and clust.temporary_ind = 0
                group by
                    clust.gom_whodd_cluster_id,
                    clust.term_collection_count + 1,
                    candidates.master_id,
                    candidates.revision
                having
                    count(distinct candidates.linked_master_id
                                   || ':'
                                   || candidates.linked_revision) = (
                        select
                            count(*)
                        from
                            gom_whodd_cluster_members mems_c
                        where
                            mems_c.gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                    )
            )
            select
                cs.gom_whodd_cluster_id,
                cs.term_collection_count,
                cs.master_id term_collection_id,
                cs.revision  term_collection_revision
            from
                candidate_suggestions cs
                left join member_sets           tms on cs.new_member_set = tms.member_set
            where
                tms.gom_whodd_cluster_id is null
        ) loop
            begin
                /*INSERT INTO GOM_WHODD_CLUSTER_MEMBERS (gom_WHODD_cluster_id, term_collection_id, term_collection_revision)
                VALUES (l_gom_WHODD_cluster_id, p_master_id, p_revision);

                UPDATE GOM_WHODD_CLUSTERS
                SET term_collection_count = term_collection_count + 1
                WHERE gom_WHODD_cluster_id = clust.cluster_id;*/

                if threshold_low.val != 100 then
                    l_c := l_c + 1;
                    v_cluster_ids(l_c) := halo.seq_gom_whodd_clusters_pk.nextval;
                    v_cluster_level(l_c) := clust.term_collection_count;
                    for i in (
                        select
                            term_collection_id,
                            term_collection_revision
                        from
                            gom_whodd_cluster_members
                        where
                            gom_whodd_cluster_id = clust.gom_whodd_cluster_id
                        union
                        select
                            p_master_id as term_collection_id,
                            p_revision  as term_collection_revision
                        from
                            dual
                    ) loop
                        l_m := l_m + 1;
                        v_mems_cluster_ids(l_m) := v_cluster_ids(l_c);
                        v_mems_coll_ids(l_m) := i.term_collection_id;
                        v_mems_coll_revs(l_m) := i.term_collection_revision;
                        if p_temp = 0 then
                            l_u_c_c := l_u_c_c + 1;
                            v_upd_clust_contained_ids(l_u_c_c) := clust.gom_whodd_cluster_id;
                        end if;

                    end loop;

                else -- threshold_low.val = 100
                    l_m := l_m + 1;
                    v_mems_cluster_ids(l_m) := clust.gom_whodd_cluster_id;
                    v_mems_coll_ids(l_m) := p_master_id;
                    v_mems_coll_revs(l_m) := p_revision;
                end if;

                l_added_to_cluster_count := l_added_to_cluster_count + 1;
            exception
                when others then
                    gom_write_log('ERROR point 1: ADD_TO_GOM_WHODD_CLUSTERS, '
                                  || dbms_utility.format_error_backtrace
                                  || ', ' || sqlerrm);
                    p_error_message := 'Error on creating the new clusters. ';
            end;
        end loop;

        -- Bulk insert in GOM_WHODD_CLUSTERS
        while l_bulk_start <= v_cluster_ids.count loop
            l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_cluster_ids.count);
            forall idx in l_bulk_start..l_bulk_end
                insert into gom_whodd_clusters (
                    gom_whodd_cluster_id,
                    term_collection_count,
                    cluster_threshold_low,
                    cluster_threshold_high,
                    temporary_ind
                ) values ( v_cluster_ids(idx),
                           v_cluster_level(idx),
                           threshold_low.val,
                           threshold_low.val + nvl(threshold_low.increase, 0),
                           p_temp );

            l_bulk_start := l_bulk_end + 1;
        end loop;

        l_bulk_start := 1;
        commit;

        -- Bulk insert in GOM_WHODD_CLUSTER_MEMBERS
        while l_bulk_start <= v_mems_cluster_ids.count loop
            l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_mems_cluster_ids.count);
            forall idx in l_bulk_start..l_bulk_end
                insert into gom_whodd_cluster_members (
                    gom_whodd_cluster_id,
                    term_collection_id,
                    term_collection_revision,
                    temporary_ind
                ) values ( v_mems_cluster_ids(idx),
                           v_mems_coll_ids(idx),
                           v_mems_coll_revs(idx),
                           p_temp );

            l_bulk_start := l_bulk_end + 1;
        end loop;

        l_bulk_start := 1;
        commit;
            
        -- Bulk update of GOM_WHODD_CLUSTERS
        while l_bulk_start <= v_upd_clust_contained_ids.count loop
            l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_upd_clust_contained_ids.count);
            forall idx in l_bulk_start..l_bulk_end
                update gom_whodd_clusters
                set
                    contained_clusters_ind = 1
                where
                    gom_whodd_cluster_id = v_upd_clust_contained_ids(idx);

            l_bulk_start := l_bulk_end + 1;
        end loop;

        l_bulk_start := 1;
        commit;
        v_cluster_ids.delete;
        v_cluster_level.delete;
        v_mems_cluster_ids.delete;
        v_mems_coll_ids.delete;
        v_mems_coll_revs.delete;
        v_upd_clust_contained_ids.delete;
        l_c := 0;
        l_m := 0;
        l_u_c_c := 0;
    end loop;

    -- Creating new 2-member starting clusters, created from pairing the p_master_id with each similar record
    for i in (
        select
            clust.gom_whodd_cluster_pairs_id,
            clust.master_id,
            clust.revision,
            clust.linked_master_id,
            clust.linked_revision,
            case
                when clust.similarity >= 0.6
                     and clust.similarity < 0.8 then
                    60
                when clust.similarity >= 0.8
                     and clust.similarity < 0.95 then
                    80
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
                     and clust.similarity < 0.8 then
                    80
                when clust.similarity >= 0.8
                     and clust.similarity < 0.95 then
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
                 gom_whodd_cluster_pairs clust
            join gom_process_master gm_l on clust.linked_master_id = gm_l.master_id
                                            and clust.linked_revision = gm_l.revision
            --JOIN gom_process_child meta on meta.child_id = clust.master_id AND meta.child_revision = clust.revision and meta.page_id = '291'
            --LEFT JOIN gom_LV ON LV_REFID = 102840 AND lv_numval1 = meta.CHILD_NUM_9
        where
            gm_l.api_nullified_date is null
            and gm_l.master_workflow_complete = 1
            and gm_l.current_revision = 1
            and clust.similarity >= 0.6 --AND clust.similarity < 1
            and clust.master_id = p_master_id
            and clust.revision = p_revision
        union
        select
            clust.gom_whodd_cluster_pairs_id,
            clust.linked_master_id as master_id,
            clust.linked_revision  as revision,
            clust.master_id        as linked_master_id,
            clust.revision         as linked_revision,
            case
                when clust.similarity >= 0.6
                     and clust.similarity < 0.8 then
                    60
                when clust.similarity >= 0.8
                     and clust.similarity < 0.95 then
                    80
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
                     and clust.similarity < 0.8 then
                    80
                when clust.similarity >= 0.8
                     and clust.similarity < 0.95 then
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
                 gom_whodd_cluster_pairs clust
            join gom_process_master gm on clust.master_id = gm.master_id
                                          and clust.revision = gm.revision
            --JOIN gom_process_child meta on meta.child_id = clust.master_id AND meta.child_revision = clust.revision and meta.page_id = '291'
            --LEFT JOIN gom_LV ON LV_REFID = 102840 AND lv_numval1 = meta.CHILD_NUM_9
        where
            gm.api_nullified_date is null
            and gm.master_workflow_complete = 1
            and gm.current_revision = 1
            and clust.similarity >= 0.6 --AND clust.similarity < 1
            and clust.linked_master_id = p_master_id
            and clust.linked_revision = p_revision
    ) loop
        begin
            /*INSERT INTO GOM_WHODD_CLUSTERS (term_collection_count, cluster_threshold_low, cluster_threshold_high)
            VALUES (2, i.cluster_threshold_low, i.cluster_threshold_high)
            RETURNING gom_WHODD_cluster_id into l_gom_WHODD_cluster_id;

            INSERT INTO GOM_WHODD_CLUSTER_MEMBERS (gom_WHODD_cluster_id, term_collection_id, term_collection_revision)
            SELECT l_gom_WHODD_cluster_id, i.master_id, i.revision FROM dual
            UNION
            SELECT l_gom_WHODD_cluster_id, i.linked_master_id, i.linked_revision FROM dual;

            COMMIT;*/

            l_c := l_c + 1;
            v_cluster_ids(l_c) := halo.seq_gom_whodd_clusters_pk.nextval;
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
        exception
            when others then
                gom_write_log('ERROR point 2: ADD_TO_GOM_WHODD_CLUSTERS, GOM_WHODD_CLUSTER_PAIRS_ID: '
                              || to_char(i.gom_whodd_cluster_pairs_id)
                              || '. '
                              || dbms_utility.format_error_backtrace
                              || ', ' || sqlerrm);
        end;
    end loop;

    -- Bulk insert in GOM_WHODD_CLUSTERS
    while l_bulk_start <= v_cluster_ids.count loop
        l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_cluster_ids.count);
        forall idx in l_bulk_start..l_bulk_end
            insert into gom_whodd_clusters (
                gom_whodd_cluster_id,
                term_collection_count,
                cluster_threshold_low,
                cluster_threshold_high,
                temporary_ind
            ) values ( v_cluster_ids(idx),
                       2,
                       v_cluster_thres_low(idx),
                       v_cluster_thres_high(idx),
                       p_temp );

        l_bulk_start := l_bulk_end + 1;
    end loop;

    l_bulk_start := 1;
    commit;

    -- Bulk insert in GOM_WHODD_CLUSTER_MEMBERS
    while l_bulk_start <= v_mems_cluster_ids.count loop
        l_bulk_end := least(l_bulk_start + l_bulk_limit - 1, v_mems_cluster_ids.count);
        forall idx in l_bulk_start..l_bulk_end
            insert into gom_whodd_cluster_members (
                gom_whodd_cluster_id,
                term_collection_id,
                term_collection_revision,
                temporary_ind
            ) values ( v_mems_cluster_ids(idx),
                       v_mems_coll_ids(idx),
                       v_mems_coll_revs(idx),
                       p_temp );

        l_bulk_start := l_bulk_end + 1;
    end loop;

    l_bulk_start := 1;
    commit;
    v_cluster_ids.delete;
    --v_cluster_level.DELETE;
    v_cluster_thres_low.delete;
    v_cluster_thres_high.delete;
    v_mems_cluster_ids.delete;
    v_mems_coll_ids.delete;
    v_mems_coll_revs.delete;
    l_c := 0;
    l_m := 0;
    commit;
    gom_write_log('INFO: ADD_TO_GOM_WHODD_CLUSTERS, procedure finished for master_id: '
                  || p_master_id
                  || ', revision: '
                  || p_revision
                  || '. Added to '
                  || l_added_to_cluster_count || ' cluster(s)!');

exception
    when others then
        gom_write_log('ERROR point 3: ADD_TO_GOM_WHODD_CLUSTERS, '
                      || dbms_utility.format_error_backtrace
                      || ', ' || sqlerrm);
        p_error_message := 'Error during the creating of new clusters. ';
end add_to_gom_whodd_clusters;
/

