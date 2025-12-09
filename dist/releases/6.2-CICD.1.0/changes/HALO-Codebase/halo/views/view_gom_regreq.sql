-- liquibase formatted sql
-- changeset HALO:1764329054830 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_regreq.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_regreq.sql:null:d6d426ad98156c164fdad85b32d48e4b99a67b78:create

create or replace force editionable view halo.view_gom_regreq (
    master_user_id,
    orgentity_type,
    master_revision,
    master_current_revision,
    master_id,
    master_lastchanged,
    master_createtime,
    master_orgentity_id,
    master_orgentity,
    master_product_id,
    master_product,
    master_territory,
    master_study_id,
    master_study,
    master_title,
    master_description,
    master_wf_id,
    master_wf_name,
    master_notes,
    master_duedate,
    master_type,
    master_type_name,
    master_coreprocess,
    master_process,
    master_parent_id,
    master_orgentity_dest_id,
    master_dest_orgentity,
    days,
    notes,
    icsr_reporting_format,
    reporting_language,
    protect_confidentiality,
    include_domestic,
    include_foreign,
    medically_confirmed_only,
    include_non_valid_cases,
    include_lack_of_effect_cases,
    return_if_authority_case,
    seriousness,
    listedness,
    relatedness,
    study_cross_reporting,
    send_blinded,
    psmf_required,
    psmf_name,
    pv_system,
    original_language,
    english,
    periodic_report_name,
    periodic_report_format,
    periodic_report_guidance,
    periodic_report_periodicity,
    periodic_report_use_ibd,
    periodic_report_duedate,
    periodic_report_other,
    regreq_ecirb,
    regreq_qppv,
    regreq_qppvlocation,
    orgentities_blinded_identifier,
    orgentities_url,
    orgentities_benchmark_grouping_name,
    regreq_effective_date,
    regreq_processes_covered,
    regreq_processes_covered_labels,
    regreq_url,
    "Created by"
) as
    select
        gm.master_user_id,
        vgo.master_type_name           orgentity_type,
        gm.revision                    master_revision,
        gm.current_revision            master_current_revision,
        gm.master_id,
        gm.master_lastchanged,
        gm.master_createtime,
        gm.master_orgentity_id,
        gm.orgentity                   master_orgentity,
        gm.master_product_id,
        gm.product                     master_product,
        gm.territory                   master_territory,
        gm.master_study_id,
        gm.study                       master_study,
        gm.master_title,
        gm.master_description,
        gm.master_wf_id,
        gm.wf_name                     master_wf_name,
        gm.master_notes,
        gm.master_duedate,
        gm.master_type,
        gm.type                        master_type_name,
        gm.master_coreprocess,
        gm.process                     master_process,
        gm.master_parent_id,
        gm.master_orgentity_dest_id,
        gm.dest_orgentity              master_dest_orgentity,
        regreq_days                    days,
        regreq_notes                   notes,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 in ( 201 )
                and lv_numval1 = regreq.regreq_icsr_reportingformat
        )                              icsr_reporting_format,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 32
                and lv_numval1 = regreq.regreq_language
        )                              reporting_language,
        decode(regreq.regreq_icsr_protect, 1, 'Yes', 0, 'No',
               'Ignore')               protect_confidentiality,
        decode(regreq.regreq_icsr_domestic, 1, 'Yes', 0, 'No',
               'Ignore')               include_domestic,
        decode(regreq.regreq_icsr_foreign, 1, 'Yes', 0, 'No',
               'Ignore')               include_foreign,
        decode(regreq.regreq_icsr_medically_confirm, 1, 'Yes', 0, 'No',
               'Ignore')               medically_confirmed_only,
        decode(regreq.regreq_includenvc, 1, 'Yes', 0, 'No',
               'Ignore')               include_non_valid_cases,
        decode(regreq.regreq_lack_of_eff, 1, 'Yes', 0, 'No',
               'Ignore')               include_lack_of_effect_cases,
        decode(regreq.regreq_icsr_return, 1, 'Yes', 0, 'No',
               'Ignore')               return_if_authority_case,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 13
                and lv_numval1 = regreq.regreq_icsr_seriousness
        ), 'Ignore')                   seriousness,
        decode(regreq.regreq_icsr_listedness, 1, 'Listed', 0, 'Unlisted',
               'Ignore')               listedness,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 18
                and lv_numval1 = regreq.regreq_icsr_causality
        ), 'Ignore')                   relatedness,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 30
                and lv_numval1 = regreq.regreq_icsr_studyreporting
        ), 'Ignore')                   study_cross_reporting,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 31
                and lv_numval1 = regreq.regreq_icsr_blinding
        ), 'Ignore')                   send_blinded,
        decode(regreq.regreq_psmfrequired, 1, 'Yes', 0, 'No',
               'Ignore')               psmf_required,
        regreq.regreq_psmfname         psmf_name,
        decode(regreq.regreq_pvsystem, 1, 'Yes', 0, 'No',
               'Ignore')               pv_system,
        regreq.regreq_originallanguage original_language,
        regreq.regreq_english          english,
        regreq.regreq_psurname         periodic_report_name,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 35
                and lv_numval1 = regreq.regreq_psurformat
        ), 'Ignore')                   periodic_report_format,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 33
                and lv_numval1 = regreq.regreq_psurguidance
        ), 'Ignore')                   periodic_report_guidance,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 36
                and lv_numval1 = regreq.regreq_psurperiodicity
        ), 'Ignore')                   periodic_report_periodicity,
        decode(regreq.regreq_psuribd, 1, 'Yes', 0, 'No',
               'Ignore')               periodic_report_use_ibd,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 34
                and lv_numval1 = regreq.regreq_psursubmissionduedate
        ), 'Ignore')                   periodic_report_duedate,
        regreq.regreq_psurotherreq     periodic_report_other,
        decode(regreq.regreq_ecirb, 1, 'Yes', 0, 'No',
               'Ignore')               regreq_ecirb,
        decode(regreq.regreq_qppv, 1, 'Yes', 0, 'No',
               'Ignore')               regreq_qppv,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 29
                and lv_numval1 = regreq.regreq_qppvlocation
        ), 'Ignore')                   regreq_qppvlocation,
        vgo.orgentities_blinded_identifier,
        vgo.orgentities_url,
        vgo.orgentities_benchmark_grouping_name,
        regreq.regreq_effective_date,
        regreq.regreq_processes_covered,
        (
            select
                listagg(wf_name, '; ') within group(
                order by
                    1 asc
                )
            from
                view_regulatory_intelligence_workflows
            where
                gom_check_multi_val_lov(regreq.regreq_processes_covered, wf_id) = 1
            group by
                1
        )                              regreq_processes_covered_labels,
        regreq.regreq_url,
        gm.master_user_id              "Created by"
    from
             view_gom_process_master gm
        join gom_regreq           regreq -- Join to ensure we only get req. req. data  
         on gm.master_id = regreq.regreq_id
                                  and regreq.current_revision = 1
        left join view_gom_orgentities vgo on vgo.master_id = gm.master_orgentity_id
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

