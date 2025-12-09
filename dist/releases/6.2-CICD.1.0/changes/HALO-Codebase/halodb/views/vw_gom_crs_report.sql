-- liquibase formatted sql
-- changeset HALODB:1764329889172 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_crs_report.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_crs_report.sql:null:7eae058586ee05293ffb2223e94a8a44b038397a:create

create or replace force editionable view halodb.vw_gom_crs_report (
    entity_id,
    record_id,
    crs_id,
    crs_revision,
    crs_name,
    crs_version_start,
    crs_version_end,
    therapy_name,
    compound_code,
    generic_name,
    safety_topic_name,
    risk_purpose,
    soc,
    domain_name,
    term_collection,
    term_collection_code,
    mq_version,
    crs_comment,
    additional_instructions,
    assigned_project_code,
    project_indication,
    project_code,
    reason,
    adr_status,
    sex_applicability,
    age_applicability,
    age_applicability_lower_limit,
    age_applicability_upper_limit,
    age_applicability_unit,
    last_updated,
    term_type,
    term_scope,
    term_record_id,
    term_revision,
    event_record_id,
    event_revision,
    cluster_ids_60,
    cluster_ids_95,
    cluster_ids_99_75,
    cluster_ids_100
) as
    select
        crs.entity_id,
        crs.master_id                                                                             record_id,
        crs.source_system_ref                                                                     crs_id,
        crs.revision                                                                              crs_revision,
        crs.master_title                                                                          crs_name, 
    /* Completion date of the CRS record workflow - as CRS records are purely handled via custom integrations, no workflow instance details are available and we purely go by record creation time (created = completed) */
        crs.master_createtime                                                                     crs_version_start,
    /* Completion date of the next version of the CRS record workflow (see comment above - no workflow instance details, therefore we use the master createtime) */
        (
            select
                master_createtime
            from
                gom_process_master e
            where
                    e.master_id = crs.master_id
                and e.revision = crs.revision + 1
        )                                                                                         crs_version_end,
        therapy_details.therapy_name,
        therapy_details.compound_code,
        therapy_details.generic_name,
        topic_details.safety_topic_name,

    -- From gom_safety_topics details
        trim(trailing ',' from trim(decode(rk_dspp, 1, 'DSPP' || ', ', null)
                                    || decode(rk_psur, 1, 'PSUR' || ', ', null)
                                    || decode(rk_rmp, 1, 'RMP' || ', ', null)
                                    || decode(rk_ib, 1, 'IB' || ', ', null)
                                    || decode(rk_cds, 1, 'CDS' || ', ', null)
                                    || decode(rk_umc, 1, 'UMC' || ', ', null)
                                    || decode(rk_smpc, 1, 'SMPC' || ', ', null)
                                    || decode(rk_uspi, 1, 'USPI' || ', ', null)
                                    || decode(rk_dsur, 1, 'DSUR' || ', ', null)
                                    || decode(rk_mi, 1, 'MI' || ', ', null)
                                    || decode(rk_os, 1, 'OS' || ', ', null)
                                    || decode(rk_jppi, 1, 'JPPI' || ', ', null)
                                    || decode(rk_other1, 1, 'OTHER1' || ', ', null) || decode(rk_other2, 1, 'OTHER2', null))) risk_purpose
                                    ,
        topic_details.user_soc                                                                    soc,
        topic_details.domain_name                                                                 domain_name,
        event.master_title                                                                        term_collection,
        event.source_system_ref                                                                   term_collection_code,
        tm.revision                                                                               mq_version,
        crscomment                                                                                crs_comment,
        additional_instructions                                                                   additional_instructions,
        (
            select
                listagg(prod_code, ', ')
            from
                gom_linked_products prod
            where
                    prod.linked_master_id = topic_l.linked_master_id
                and prod.linked_revision = topic_l.linked_revision
        )                                                                                         assigned_project_code,
        (
            select
                listagg(indication_name, ', ')
            from
                gom_linked_products prod
            where
                    prod.linked_master_id = therapy_l.linked_master_id
                and prod.linked_revision = therapy_l.linked_revision
        )                                                                                         project_indication,
        (
            select
                listagg(prod_code, ', ')
            from
                gom_linked_products prod
            where
                    prod.linked_master_id = therapy_l.linked_master_id
                and prod.linked_revision = therapy_l.linked_revision
        )                                                                                         project_code,
        event_l.reason                                                                            reason,
        decode(topic_details.adr_confirmed, 1, 'Confirmed', null)                                 adr_status,
        topic_details.gender                                                                      sex_applicability,
        topic_details.age_group                                                                   age_applicability,
        topic_details.age_min                                                                     age_applicability_lower_limit,
        topic_details.age_max                                                                     age_applicability_upper_limit,
        topic_details.age_unit                                                                    age_applicability_unit,
        topic_details.last_modified_date                                                          last_updated,
        term_c_lv.lv_charval1                                                                     term_type,
        term_c_lv_scope.lv_charval1                                                               as term_scope,
        tm.master_id                                                                              as term_record_id,
        tm.revision                                                                               as term_revision,
        event.master_id                                                                           as event_record_id,
        event.revision                                                                            as event_revision,
        (
            select
                listagg(clust.gom_meddra_cluster_id, ', ' on overflow truncate ' ... CSV is too long to render it further' without count
                )
            from
                gom_meddra_clusters clust
            where
                    clust.cluster_threshold_low = 60
                and clust.temporary_ind = 0
                and exists (
                    select
                        1
                    from
                        gom_meddra_cluster_members mems
                    where
                            mems.term_collection_id = tm.master_id
                        and mems.term_collection_revision = tm.revision
                        and clust.gom_meddra_cluster_id = mems.gom_meddra_cluster_id
                      --and mems.temporary_ind = 0
                        and rownum = 1
                )
        )                                                                                         as cluster_ids_60,
        (
            select
                listagg(clust.gom_meddra_cluster_id, ', ' on overflow truncate ' ... CSV is too long to render it further' without count
                )
            from
                gom_meddra_clusters clust
            where
                    clust.cluster_threshold_low = 95
                and clust.temporary_ind = 0
                and exists (
                    select
                        1
                    from
                        gom_meddra_cluster_members mems
                    where
                            mems.term_collection_id = tm.master_id
                        and mems.term_collection_revision = tm.revision
                        and clust.gom_meddra_cluster_id = mems.gom_meddra_cluster_id
                      --and mems.temporary_ind = 0
                        and rownum = 1
                )
        )                                                                                         as cluster_ids_95,
        (
            select
                listagg(clust.gom_meddra_cluster_id, ', ' on overflow truncate ' ... CSV is too long to render it further' without count
                )
            from
                gom_meddra_clusters clust
            where
                    clust.cluster_threshold_low = 99.75
                and clust.temporary_ind = 0
                and exists (
                    select
                        1
                    from
                        gom_meddra_cluster_members mems
                    where
                            mems.term_collection_id = tm.master_id
                        and mems.term_collection_revision = tm.revision
                        and clust.gom_meddra_cluster_id = mems.gom_meddra_cluster_id
                      --and mems.temporary_ind = 0
                        and rownum = 1
                )
        )                                                                                         as cluster_ids_99_75,
        (
            select
                listagg(clust.gom_meddra_cluster_id, ', ' on overflow truncate ' ... CSV is too long to render it further' without count
                )
            from
                gom_meddra_clusters clust
            where
                    clust.cluster_threshold_low = 100
                and clust.temporary_ind = 0
                and exists (
                    select
                        1
                    from
                        gom_meddra_cluster_members mems
                    where
                            mems.term_collection_id = tm.master_id
                        and mems.term_collection_revision = tm.revision
                        and clust.gom_meddra_cluster_id = mems.gom_meddra_cluster_id
                      --and mems.temporary_ind = 0
                        and rownum = 1
                )
        )                                                                                         as cluster_ids_100
    from
             gom_process_master crs 

    -- Therapy
        join gom_process_master_linked_records therapy_l
        join gom_process_master therapy on therapy.master_id = therapy_l.linked_master_id
                                           and therapy.revision = therapy_l.linked_revision
                                           and therapy.master_wf_id = 3617
                                           and therapy.current_revision = 1
        -- Details
        join gom_therapy        therapy_details on therapy_details.master_id = therapy_l.linked_master_id
                                            and therapy_details.revision = therapy_l.linked_revision on therapy_l.master_id = crs.master_id
                                                                                                        and therapy_l.revision = crs.revision

    -- topics
        join gom_process_master_linked_records topic_l
        join gom_process_master topic on topic.master_id = topic_l.linked_master_id
                                         and topic.revision = topic_l.linked_revision
                                         and topic.current_revision = 1
                                         and topic.master_wf_id = 2583

        -- Details
        join gom_safety_topic   topic_details on topic_details.master_id = topic_l.linked_master_id
                                               and topic_details.revision = topic_l.linked_revision

        -- Events in topic    
        left join gom_process_master_linked_records event_l
        join gom_process_master event             

                 -- Terms in collection
        left join gom_process_master tm 
                    -- Details
        join gom_process_child  term_child on term_child.child_id = tm.master_id
                                             and term_child.child_revision = tm.revision
                                             and term_child.page_id = 291
                    -- GOM_LV
        join gom_lv             term_c_lv on term_c_lv.lv_numval1 = term_child.child_num_9
                                 and term_c_lv.lv_refid = 102840 
                    -- GOM_LV
        join gom_lv             term_c_lv_scope on term_c_lv_scope.lv_numval1 = term_child.child_num_11
                                       and term_c_lv_scope.lv_refid = 102874 on to_char(tm.master_id) = event.source_system_ref
                                                                                and tm.current_revision = 1
                                                                                and tm.master_deactivated = 0
                                                                                and tm.master_coreprocess = 20
                                                                                and tm.current_revision = 1
                                                                                and tm.master_wf_id = 2586 on event.master_id = event_l.linked_master_id
                                                                                                              and event.revision = event_l.linked_revision
                                                                                                              and event.master_coreprocess = 20
                                                                                                              and event.master_wf_id in
                                                                                                              ( 2593, 2592 )
                                                                                                              and event.current_revision = 1
                                                                                                              on event_l.master_id = topic_l.linked_master_id
                                                                                                                                         and
                                                                                                                                         event_l.revision = topic_l.linked_revision
                                                                                                                                         and
                                                                                                                                         event_l.reason
                                                                                                                                         in
                                                                                                                                         (
                                                                                                                                         'ADVERSE_EVENT'
                                                                                                                                         ,
                                                                                                                                         'MEDICAL_HISTORY'
                                                                                                                                         )
                                                                                                                                         on
                                                                                                                                         topic_l.master_id = crs.master_id
                                                                                                                                             and
                                                                                                                                             topic_l.revision = crs.revision
                                                                                                                                             and
                                                                                                                                             topic_l.reason = 'SAFETYTOPIC'
    where
            crs.current_revision = 1
        and crs.master_deactivated = 0
        and crs.master_wf_id = 2581;

