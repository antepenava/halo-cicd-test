-- liquibase formatted sql
-- changeset HALO:1764329067750 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_78_signal_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_page_78_signal_requirements.sql:null:001237e33559334c48bfa469c5f3421c7dbb4192:create

create or replace force editionable view halo.view_page_78_signal_requirements (
    master_id,
    master_title,
    type,
    type_id,
    organization,
    orgentity_id,
    product,
    territory,
    study,
    process,
    workflow,
    wf_id,
    destination,
    master_orgentity_dest_id,
    final_approved,
    p78_signal_detection_required_clincal,
    p78_signal_clinical_emerging,
    p78_signal_clinical_emerging_timelines,
    p78_signal_clinical_emerging_frequency_other,
    p78_signal_clinical_validated,
    p78_signal_clinical_validated_timelines,
    p78_signal_clinical_validated_frequency_other,
    p78_signal_clinical_other,
    p78_signal_clinical_other_timeline,
    p78_signal_clinical_other_frequency_other,
    p78_implemented,
    p78_regreq_impl_notes,
    p78_documents,
    p78_signal_detection_required_marketed,
    p78_signal_marketed_emerging,
    p78_signal_marketed_emerging_timelines,
    p78_signal_marketed_emerging_frequency_other,
    p78_signal_marketed_validated,
    p78_signal_marketed_validated_timelines,
    p78_signal_marketed_validated_frequency_other,
    p78_signal_marketed_other,
    p78_signal_marketed_other_timeline,
    p78_signal_marketed_other_frequency_other,
    p78_signal_detection_required_non_hq,
    p78_signal_detection_required_non_hq_specify,
    p78_regreq_notes,
    p78_regreq_url,
    p78_effective_date,
    p78_published_date,
    p78_processes_covered,
    p78_signal_detection_required,
    revision,
    p78_signals_being_refuted,
    p78_signals_being_refuted_timeline,
    p78_signals_leading_to_label_upd,
    p78_signals_leading_to_label_upd_timeline
) as
    select
        gm.master_id                                     as master_id,
        gm.master_title                                  as master_title,
        gm.type                                          as type,
        gm.master_type                                   type_id,
        gm.orgentity                                     as organization,
        gm.master_orgentity_id                           orgentity_id,
        gm.product                                       as product,
        gm.territory                                     as territory,
        gm.study                                         as study,
        gm.process                                       as process,
        gm.wf_name                                       as workflow,
        gm.master_wf_id                                  as wf_id,
        gm.dest_orgentity                                as destination,
        gm.master_orgentity_dest_id                      as master_orgentity_dest_id,
        decode(master_workflow_complete, 1, 'Yes', 'No') as final_approved,
        decode(child_num_8, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_detection_required_clincal,
        decode(child_num_9, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_clinical_emerging,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_10
        )                                                as p78_signal_clinical_emerging_timelines,
        child_char255_13                                 as p78_signal_clinical_emerging_frequency_other,
        decode(child_num_11, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_clinical_validated,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_12
        )                                                as p78_signal_clinical_validated_timelines,
        child_char255_14                                 as p78_signal_clinical_validated_frequency_other,
        decode(child_num_13, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_clinical_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_14
        )                                                as p78_signal_clinical_other_timeline,
        child_char255_15                                 as p78_signal_clinical_other_frequency_other,
        child_char255_4                                  as p78_implemented,
        child_char4000_9                                 as p78_regreq_impl_notes,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    master_wf_id = 623
                and master_id in (
                    select
                        regexp_substr(child_char4000_10, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_10, '[^:]+', 1, level) is not null
                )
        )                                                as p78_documents,
        decode(child_num_1, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_detection_required_marketed,
        decode(child_num_2, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_marketed_emerging,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_3
        )                                                as p78_signal_marketed_emerging_timelines,
        child_char255_10                                 as p78_signal_marketed_emerging_frequency_other,
        decode(child_num_4, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_marketed_validated,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_5
        )                                                as p78_signal_marketed_validated_timelines,
        child_char255_11                                 as p78_signal_marketed_validated_frequency_other,
        decode(child_num_6, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_marketed_other,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_7
        )                                                as p78_signal_marketed_other_timeline,
        child_char255_12                                 as p78_signal_marketed_other_frequency_other,
        decode(child_num_15, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_detection_required_non_hq,
        child_char4000_1                                 as p78_signal_detection_required_non_hq_specify,
        child_char4000_3                                 as p78_regreq_notes,
        child_char255_1                                  as p78_regreq_url,
        child_date_1                                     as p78_effective_date,
        child_date_2                                     as p78_published_date,
        (
            select
                listagg(wf_name, '; ') within group(
                order by
                    1 asc
                )
            from
                view_regulatory_intelligence_workflows
            where
                wf_id in (
                    select
                        regexp_substr(child_char4000_6, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_6, '[^:]+', 1, level) is not null
                )
        )                                                as p78_processes_covered,
        decode(child_num_20, 1, 'Yes', 0, 'No',
               null)                                     as p78_signal_detection_required,
        gm.revision                                      revision,
        decode(child_num_16, 1, 'Yes', 0, 'No',
               null)                                     as p78_signals_being_refuted,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_17
        )                                                as p78_signals_being_refuted_timeline,
        decode(child_num_21, 1, 'Yes', 0, 'No',
               null)                                     as p78_signals_leading_to_label_upd,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_22
        )                                                as p78_signals_leading_to_label_upd_timeline
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 78;

