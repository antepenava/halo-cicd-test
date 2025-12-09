-- liquibase formatted sql
-- changeset HALO:1764329074686 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_submissions.sql
-- sqlcl_snapshot src/database/halo/views/view_submissions.sql:null:d0999b694544760e8d962f2297db533ad395ad90:create

create or replace force editionable view halo.view_submissions (
    "Type",
    "Unique ID",
    "Organization",
    "Territory",
    "Method",
    "Due date",
    "HALO ICSR",
    "PRODUCT ID",
    "Reporting destination",
    "Current task",
    "Completed",
    "Submission date",
    "Authority confirmation date",
    "No submission",
    "Reason for no submission",
    "Late submission",
    "Reason for late submission",
    "Received",
    "Safety database report ID",
    "Revision",
    "Title",
    "Workflow",
    "ICSR Type ID",
    "Serious",
    "Destination type",
    "ICSR Type",
    "Study Type ID",
    "Type ID",
    "LTI Deviation ID",
    "LTI Reason",
    "LTI Conclusion",
    "ICSR Title",
    "Country of Occurrence",
    "LTI Status",
    "Nullify-Amend",
    "Version"
) as
    select
        "Type",
        "Unique ID",
        "Organization",
        "Territory",
        "Method",
        "Due date",
        "HALO ICSR",
        "PRODUCT ID",
        "Reporting destination",
        "Current task",
        "Completed",
        "Submission date",
        "Authority confirmation date",
        "No submission",
        "Reason for no submission",
        "Late submission",
        "Reason for late submission",
        "Received",
        "Safety database report ID",
        "Revision",
        "Title",
        "Workflow",
        "ICSR Type ID",
        "Serious",
        "Destination type",
        "ICSR Type",
        "Study Type ID",
        "Type ID",
        "LTI Deviation ID",
        "LTI Reason",
        "LTI Conclusion",
        "ICSR Title",
        "Country of Occurrence",
        "LTI Status",
        "Nullify-Amend",
        "Version"
    from
        (
            select
                vm.type                                      as "Type",
                vm.master_id                                 as "Unique ID",
                vm.orgentity                                 as "Organization",
                vm.territory                                 as "Territory",
                vm.wf_name                                   as "Method",
                to_char(vm.master_duedate, 'DD-MON-YYYY')    as "Due date",
                vm.master_parent_id                          as "HALO ICSR",
                gp.child_num_23                              as "PRODUCT ID",
                vm.dest_orgentity                            as "Reporting destination",
                (
                    select
                        type
                    from
                        view_master_types
                    where
                        type_id in (
                            select
                                master_type
                            from
                                gom_process_master
                            where
                                    current_revision = 1
                                and master_id = vm.master_orgentity_dest_id
                        )
                )                                            "Destination type",
                vm.current_task_name                         as "Current task",
                to_char((
                    select
                        max(wf_task_instance_completedtime) completed_date
                    from
                        gom_wf_task_instance
                    where
                            wf_task_instance_completed = 1
                        and wf_task_instance_wfcomplete = 1
                        and wf_task_processrecordid = vm.master_id
                        and process_record_revision = vm.revision
                ),
                        'DD-MON-YYYY')                       as "Completed",
                case
                    when gp.child_date_1 is not null then
                        to_char(gp.child_date_1, 'DD-MON-YYYY')
                    else
                        to_char((
                            select
                                max(wf_task_instance_completedtime) completed_date
                            from
                                gom_wf_task_instance
                            where
                                    wf_task_instance_completed = 1
                                and wf_task_instance_wfcomplete = 1
                                and wf_task_processrecordid = vm.master_id
                                and process_record_revision = vm.revision
                        ),
                                'DD-MON-YYYY')
                end                                          "Submission date",
                to_char(gp.child_date_2, 'DD-MON-YYYY')      as "Authority confirmation date",
                decode(gp.child_num_1, 1, 'Yes', '')         as "No submission",
                (
                    select
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 101
                        and lv_numval1 = gp.child_num_4
                )
                || decode(child_char255_3, null, null, ' ('
                                                       || child_char255_3
                                                       || ')')                                      as "Reason for no submission",
                case
                    when child_num_1 = 1                            then
                        'No' -- No submission required
                    when gp.child_num_2 is not null then
                        decode(gp.child_num_2, 1, 'Yes', '') 
                /* Enable to include lateness as last workflow not completed timely */ 
                /* when to_char(LAST_STEP.COMPLETED_DATE, 'YYYYMMDD') > TO_CHAR(VM.MASTER_DUEDATE, 'YYYYMMDD') then 'Yes' */
                    when to_char(
                        nvl(gp.child_date_1, current_date),
                        'YYYYMMDD'
                    ) > to_char(vm.master_duedate, 'YYYYMMDD') then
                        'Yes' -- Default to current, to make non-completed submissions late when current date is higher than the due date
                    else
                        'No'
                end                                          "Late submission",
                (
                    select
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 100
                        and lv_numval1 = gp.child_num_5
                )
                || decode(child_char255_2, null, null, ' ('
                                                       || child_char255_2
                                                       || ')')                                      as "Reason for late submission",
                to_char(vm.master_createtime, 'DD-MON-YYYY') "Received",
                gp.child_char255_1                           as "Safety database report ID",
                vm.revision                                  "Revision",
                vm.master_title                              "Title",
                vm.wf_name                                   "Workflow",
                case
                    when gp.child_id is null then
                        'N/A'
                    when gp.child_num_12 = 1
                         or gp.child_num_13 = 1
                         or gp.child_num_14 = 1 then
                        'Yes'
                    else
                        'No'
                end                                          "Serious",
                c.c_1_3                                      "ICSR Type ID",
                c.c_5_4                                      "Study Type ID",
                icsr.type                                    "ICSR Type",
                vm.master_type                               "Type ID",
                p164_deviation_id                            "LTI Deviation ID",
                p164_lti_reason                              "LTI Reason",
                p164_lti_conclusion                          "LTI Conclusion",
                icsr.master_title                            "ICSR Title",
                (
                    select
                        territory
                    from
                        view_territories
                    where
                        territory_id = gp.child_num_15
                )                                            as "Country of Occurrence",
                lti.p164_lti_status                          "LTI Status",
                gp.child_num_19                              "Nullify-Amend",
                gp.child_num_17                              "Version"
            from
                view_gom_process_master vm
                left join (
                    select
                        l.master_parent_id,
                        listagg(l.p164_deviation_id, ', ')                        p164_deviation_id,
                        listagg(l.p164_lti_reason, ', ' on overflow truncate)     p164_lti_reason,
                        listagg(l.p164_lti_conclusion, ', ' on overflow truncate) p164_lti_conclusion,
                        listagg(l.p164_lti_status, ', ' on overflow truncate)     p164_lti_status
                    from
                        view_page164_lti l
                    group by
                        l.master_parent_id
                )                       lti on lti.master_parent_id = vm.master_id
                left join view_gom_process_master icsr
                left join gom_e2br3_c             c on c.master_id = icsr.master_id
                                           and c.revision = icsr.revision on icsr.master_id = vm.master_parent_id
                left join gom_process_child       gp on gp.child_id = vm.master_id
                                                  and gp.child_revision = vm.revision
                                                  and page_id = 116
            where
                    vm.master_coreprocess = 3
                and nvl(vm.master_deactivated, 0) = 0
        ) main;

