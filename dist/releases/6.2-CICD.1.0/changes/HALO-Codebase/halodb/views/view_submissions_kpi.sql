-- liquibase formatted sql
-- changeset HALODB:1764329884319 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\view_submissions_kpi.sql
-- sqlcl_snapshot src/database/halodb/views/view_submissions_kpi.sql:null:59f062f39ea03e703cf4e928358344dbbd5b7dc4:create

create or replace force editionable view halodb.view_submissions_kpi (
    entity_id,
    "Type",
    "Unique ID",
    "Organization",
    master_orgentity_id,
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
    "Safety Report Unique Identifier",
    "Worldwide Unique Case Identification",
    "Type ID",
    "LTI Deviation ID",
    "LTI Reason",
    "LTI Conclusion",
    "ICSR Title",
    "Country of Occurrence",
    "LTI Status",
    "Nullify-Amend",
    "Version",
    first_received_date_from_source,
    last_information_received_date
) as
    select
        entity_id,
        "Type",
        "Unique ID",
        "Organization",
        master_orgentity_id,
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
        "Safety Report Unique Identifier",
        "Worldwide Unique Case Identification",
        "Type ID",
        "LTI Deviation ID",
        "LTI Reason",
        "LTI Conclusion",
        "ICSR Title",
        "Country of Occurrence",
        "LTI Status",
        "Nullify-Amend",
        "Version",
        first_received_date_from_source,
        last_information_received_date
    from
        (
            select
                vm.entity_id,
--VM.tYPE AS "Type", 
                (
                    select
                        lv_charval1 type
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and lv_numval1 = vm.master_type
                )                                            as "Type",
                vm.master_id                                 as "Unique ID", 
            --VM.ORGENTITY as "Organization", 
                (
                    select
                        master_title
                    from
                        gom_process_master
                    where
                            nvl(master_deactivated, 0) = 0
                        and current_revision = 1
                        and vm.master_orgentity_id = master_id
                        and master_wf_id in ( 83, 1282, 1221 )
                )                                            as "Organization",
                vm.master_orgentity_id                       as master_orgentity_id,
            --VM.TERRITORY as "Territory", 
                (
                    select
                        listagg(vt.territory, ', ') territory
                    from
                             gom_process_master_x_territory gxt
                        join (
                            select
                                lv_charval1 territory,
                                lv_numval1  territory_id,
                                entity_id
                            from
                                gom_lv
                            where
                                gom_lv.lv_refid = 1
                        ) vt on vt.territory_id = gxt.gxt_territory_id
                                and gxt.entity_id = vt.entity_id
                    where
                            gxt.gxt_revision = vm.revision
                        and gxt.gxt_master_id = vm.master_id
                )                                            as "Territory",
            --VM.WF_NAME as "Method", 
                (
                    select
                        wf.wf_name
                    from
                        gom_wf wf
                    where
                            wf.wf_id = vm.master_wf_id
                        and wf.entity_id = vm.entity_id
                )                                            as "Method",
                to_char(vm.master_duedate, 'DD-MON-YYYY')    as "Due date",
                vm.master_parent_id                          as "HALO ICSR",
                gp.child_num_23                              as "PRODUCT ID", 
           -- VM.DEST_ORGENTITY as "Reporting destination", 
                (
                    select
                        master_title
                    from
                        gom_process_master
                    where
                            nvl(master_deactivated, 0) = 0
                        and current_revision = 1
                        and vm.master_orgentity_dest_id = master_id
                        and master_wf_id in ( 83, 1282, 1221 )
                )                                            as "Reporting destination",
                (
                    select
                        type
                    from
                        (
                            select
                                lv_charval1 type,
                                lv_numval1  type_id,
                                lv_numval2  wf_id
                            from
                                gom_lv
                            where
                                lv_refid = 10
                        )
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
            --VM.CURRENT_TASK_NAME as "Current task", 
                (
                    select
                        gt.wf_task_name
                    from
                        gom_wf_task_instance instances,
                        gom_wf_tasks         gt
                    where
                            gt.wf_task_id = instances.wf_task_instance_taskid
                        and instances.wf_task_processrecordid = vm.master_id
                        and instances.process_record_revision = vm.revision
                        and nvl(instances.wf_task_instance_completed, 0) = 0
                        and instances.entity_id = gt.entity_id
                )                                            as "Current task",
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
            --vm.WF_NAME "Workflow",
                (
                    select
                        wf.wf_name
                    from
                        gom_wf wf
                    where
                            wf.wf_id = vm.master_wf_id
                        and wf.entity_id = vm.entity_id
                )                                            "Workflow",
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
                to_date(c.c_1_4, 'YYYYMMDD')                 first_received_date_from_source,
                to_date(c.c_1_5, 'YYYYMMDD')                 last_information_received_date,
                c.c_5_4                                      "Study Type ID",
                c.c_1_1                                      "Safety Report Unique Identifier",
                c.c_1_8_1                                    "Worldwide Unique Case Identification",

            --ICSR.TYPE "ICSR Type",
                (
                    select
                        vmt.type
                    from
                        (
                            select
                                lv_charval1 type,
                                lv_numval1  type_id,
                                lv_numval2  wf_id
                            from
                                gom_lv
                            where
                                lv_refid = 10
                        ) vmt
                    where
                        vmt.type_id = icsr.master_type
                )                                            "ICSR Type",
                vm.master_type                               "Type ID",
                p164_deviation_id                            "LTI Deviation ID",
                p164_lti_reason                              "LTI Reason",
                p164_lti_conclusion                          "LTI Conclusion",
                icsr.master_title                            "ICSR Title",
                (
                    select
                        territory
                    from
                        (
                            select
                                lv_charval1 territory,
                                lv_numval1  territory_id
                            from
                                gom_lv
                            where
                                gom_lv.lv_refid = 1
                        )
                    where
                        territory_id = gp.child_num_15
                )                                            as "Country of Occurrence",
                lti.p164_lti_status                          "LTI Status",
                gp.child_num_19                              "Nullify-Amend",
                gp.child_num_17                              "Version"
            from
                gom_process_master vm
                left join (
                    select
                        l.master_parent_id,
                        listagg(l.p164_deviation_id, ', ')   p164_deviation_id,
                        listagg(l.p164_lti_reason, ', ')     p164_lti_reason,
                        listagg(l.p164_lti_conclusion, ', ') p164_lti_conclusion,
                        listagg(l.p164_lti_status, ', ')     p164_lti_status
                    from
                        (
                            select
                                child_id,
                                child_revision,
                                master_parent_id,
                                child_char255_1  p164_deviation_id,
                                child_char4000_1 p164_lti_reason,
                                child_char4000_2 p164_lti_conclusion,
                                child_char255_2  p164_lti_status
                            from
                                     gom_process_child
                                join gom_process_master on master_id = child_id
                                                           and revision = child_revision
                                                           and nvl(master_deactivated, 0) = 0
                                                           and page_id = 164 -- LIT 
                                                           and current_revision = 1
                        ) l
                    group by
                        l.master_parent_id
                )                  lti on lti.master_parent_id = vm.master_id
                left join gom_process_master icsr
                left join gom_e2br3_c        c on c.master_id = icsr.master_id
                                           and c.revision = icsr.revision on icsr.master_id = vm.master_parent_id
                                                                             and icsr.current_revision = 1
                left join gom_process_child  gp on gp.child_id = vm.master_id
                                                  and gp.child_revision = vm.revision
                                                  and page_id = 116
            where
                    vm.master_coreprocess = 3
                and nvl(vm.master_deactivated, 0) = 0
                and vm.current_revision = 1
        ) main;

