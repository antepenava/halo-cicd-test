-- liquibase formatted sql
-- changeset HALO:1764329047519 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_data_check.sql
-- sqlcl_snapshot src/database/halo/views/view_data_check.sql:null:8117d7f19d8a75b13c868ea01367fdc06266a5a0:create

create or replace force editionable view halo.view_data_check (
    "Icon",
    "Item / record",
    "Details",
    "Problem"
) as
    select
        case
            when "Problem" = 'PASSED' then
                'fa fa-link fa-2x fam-check fam-is-success'
            else
                'fa fa-unlink fa-2x fam-warning fam-is-danger'
        end "Icon",
        "Item / record",
        "Details",
        "Problem"
    from
        (
            select
                null                                     "Icon",
                'Connectivity testing'                   "Item / record",
                'Connecting to AWS Comprehend service..' "Details",
                case
                    when instr(
                        gom_comprehend_normal_ws('Testing comprehend..'),
                        'HTTP request failed'
                    ) > 0 then
                        'FAILED'
                    else
                        'PASSED'
                end                                      "Problem"
            from
                dual
            union all
            select
                null,
                'Connectivity testing',
                'Connecting to AWS S3 attachment API (read/write)..',
                case
                    when instr(
                        to_char(gom_s3_presigned_url('Connection testing.txt')),
                        '"https://'
                    ) > 0 then
                        'PASSED'
                    else
                        'FAILED'
                end
            from
                dual
            union all
            select
                null,
                'Connectivity testing',
                'Connecting to AWS Translation service..',
                case
                    when to_char(gom_translate_ws('Dette er et træ')) = 'This is a tree' then
                        'PASSED'
                    else
                        'FAILED'
                end
            from
                dual
            union all
            select
                'fa fa-database fa-2x fam-warning fam-is-danger',
                'Workflow configuration',
                listagg(wf_name, ', ')
                || ' ('
                || wf_correspondence_email
                || ')',
                'Multiple workflows are setup with the same incoming mailbox'
            from
                gom_wf
            where
                    wf_enabled = 1
                and wf_correspondence_email is not null
            group by
                wf_correspondence_email
            having
                count(1) > 1
            union all
            select
                *
            from
                (
                    select
                        'fa fa-wrench fa-2x fam-warning fam-is-warning',
                        'Possible performance issues (warning)',
                        listagg(master_title, ', ' on overflow truncate '<...>') rules,
                        'Customer has rules including the "Same ingredient" scheduling option. Check that the customer is using specific coding and is not having large size internal product libraries'
                    from
                             gom_process_master m
                        join gom_process_child c on c.child_id = m.master_id
                                                    and c.child_revision = m.revision
                    where
                            page_id = 27
                        and child_num_10 = 1 /* Same ingredient */
                        and current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                )
            where
                rules is not null
            union all
            select
                null,
                'Backend jobs execution status',
                'Checking status of available jobs (Application log > Scheduled jobs)..',
                case
                    when exists (
                        select
                            job_name
                        from
                            all_scheduler_job_run_details
                        where
                            owner like '%HALO%'
                            and status = 'FAILED'
                            and req_start_date > current_date - 0.01
                    ) then
                        'FAILED'
                    else
                        'PASSED'
                end
            from
                dual
            union all
            select
                'fa fa-database fa-2x fam-warning fam-is-danger',
                'Master record / Workflow task mismatch',
                master_id
                || ' - '
                || master_title,
                'Master record is complete, but tasks are open'
            from
                (
                    select
                        master_id,
                        master_wf_id,
                        master_title
                    from
                        gom_process_master
                    where
                            master_workflow_complete = 1
                        and current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                        and gom_wf_current_task_inst_id(master_id) is not null
                )
            union all
            select
                'fa fa-database fa-2x fam-warning fam-is-danger',
                'Master record / Workflow task mismatch',
                master_id
                || ' - '
                || master_title,
                'Master record workflow does not match with the workflow task'
            from
                (
                    select
                        master_id,
                        master_title,
                        master_wf_id,
                        (
                            select
                                wf_id
                            from
                                gom_wf_task_instance
                            where
                                    wf_task_processrecordid = master_id
                                and revision = process_record_revision
                                and wf_task_instance_completed = 0
                        ) inst_wf_id
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                )
            where
                master_wf_id != nvl(inst_wf_id, master_wf_id)
            union all
            select
                null,
                'Missing backend jobs',
                exp.expjob,
                'FAILED'
            from
                (
                    select
                        regexp_substr('AUTO_ASSIGN_CASES_JOB, CUSTOM_NOTIFICATIONS_BACKEND_JOB, GET_AZURE_MAIL_JOB, GOM_CALCULATE_PRIORITY_JOB, GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB, GOM_GET_TEXTRACT_FILES_JOB, GOM_IMPORT_E2B_JOB, GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB, GOM_SCHEDULE_START_WORKFLOWS_JOB, HALOBOT, HALODUESOONTASKS, HALOESCALATIONMAILS, HALOMAIL, HALO_BACKEND_AUDIT_LOG_PROC, LITERATURE_SEARCH_GET_RESULTS, SDB_GET_ACTIONS_STATUS_JOB, SDB_GET_SUBMISSION_STATUS_JOB, SDB_TRANSFER_ATTACHMENTS_JOB'
                        , '[^,]+', 1, level) expjob
                    from
                        dual
                    connect by
                        regexp_substr('AUTO_ASSIGN_CASES_JOB, CUSTOM_NOTIFICATIONS_BACKEND_JOB, GET_AZURE_MAIL_JOB, GOM_CALCULATE_PRIORITY_JOB, GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB, GOM_GET_TEXTRACT_FILES_JOB, GOM_IMPORT_E2B_JOB, GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB, GOM_SCHEDULE_START_WORKFLOWS_JOB, HALOBOT, HALODUESOONTASKS, HALOESCALATIONMAILS, HALOMAIL, HALO_BACKEND_AUDIT_LOG_PROC, LITERATURE_SEARCH_GET_RESULTS, SDB_GET_ACTIONS_STATUS_JOB, SDB_GET_SUBMISSION_STATUS_JOB, SDB_TRANSFER_ATTACHMENTS_JOB'
                        , '[^,]+', 1, level) is not null
                )                  exp
                left join all_scheduler_jobs a on trim(a.job_name) = trim(exp.expjob)
            where
                a.job_name is null
            union all
            select
                null,
                'Procedures and functions',
                'Checking for broken/disabled functions and procedures..',
                case
                    when exists (
                        select
                            1
                        from
                            all_objects
                        where
                            object_type in ( 'FUNCTION', 'PACKAGE', 'PROCECURE' )
                            and status != 'VALID'
                            and owner like '%HALO%'
                    ) then
                        'FAILED'
                    else
                        'PASSED'
                end
            from
                dual
-- Make sure to update counts below for new releases
            union all
            select
                'fa fa-wrench fa-2x fam-warning fam-is-warning',
                'Code lists'                                                                    "Process Record ID",
                'Count mismatch'                                                                as "Title",
                '"Dataelements Show/Hide settings" code list count does not match the baseline' as "Data problem"
            from
                dual ml
            where
                (
                    select
                        count(1)
                    from
                        gom_lv
                    where
                        lv_refid = 1003
                ) <> 690 /* Update count from Insife baseline environment here! */
            union all
            select
                'fa fa-wrench fa-2x fam-warning fam-is-warning',
                'Code lists'                                                 "Process Record ID",
                'Count mismatch'                                             as "Title",
                '"Dataelements" code list count does not match the baseline' as "Data problem"
            from
                dual ml
            where
                (
                    select
                        count(1)
                    from
                        gom_lv
                    where
                        lv_refid = 103
                ) <> 8817 /* Update count from Insife baseline environment here! */
            union all
            select
                'fa fa-wrench fa-2x fam-warning fam-is-warning',
                'Code lists'                                                    "Process Record ID",
                'Count mismatch'                                                as "Title",
                '"GOM_LV_METADATA" code list count does not match the baseline' as "Data problem"
            from
                dual ml
            where
                (
                    select
                        count(1)
                    from
                        gom_lv_metadata
                ) <> 290 /* Update count from Insife baseline environment here! */
            union all
            select
                null,
                'Triggers',
                'Checking for broken/disabled triggers..',
                case
                    when exists (
                        select
                            1
                        from
                            all_triggers
                        where
                                status != 'ENABLED'
                            and owner like '%HALO%'
                    ) then
                        'FAILED'
                    else
                        'PASSED'
                end
            from
                dual
        )
/* System config switches - generate in golden environment using:
select 'union all select ''fa fa-wrench fa-2x fam-warning fam-is-warning'', ''' || lv_charval1 || ' > ' || lv_charval3 || ''' "Process Record ID", ''Missing'' as "Title", ''System configuration switch'' as "Data problem" from   
dual ml where not exists (select 1 from gom_lv where lv_refid = 45 and lv_charval3 = ''' || lv_charval3 || ''' and lv_charval1 = ''' || lv_charval1 || ''')'
from gom_lv where lv_Refid = 45;*/
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Customer configuration > Email extension' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Email extension'
                and lv_charval1 = 'Customer configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR report type (Argus to HALO) > Sponsored Trial' "Process Record ID",
        'Missing'                                                                              as "Title",
        'System configuration switch'                                                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Sponsored Trial'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR report type (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Application configuration > Title' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Title'
                and lv_charval1 = 'Application configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Integration > S3_PROCESSREC_FOLDER' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'S3_PROCESSREC_FOLDER'
                and lv_charval1 = 'S3 Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Integration > S3_HOST'    "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'S3_HOST'
                and lv_charval1 = 'S3 Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Word Merger > URL'           "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Word Merger'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Core config > Sender email address' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Sender email address'
                and lv_charval1 = 'Core config'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Core config > Workspace'     "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workspace'
                and lv_charval1 = 'Core config'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Dictionaries > MedDRA version' "Process Record ID",
        'Missing'                       as "Title",
        'System configuration switch'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'MedDRA version'
                and lv_charval1 = 'Dictionaries'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Core config > Application Id' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Application Id'
                and lv_charval1 = 'Core config'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Word Merger > API Key'       "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Word Merger'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Requirement text in original language' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Requirement text in original language'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Document process scope' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Document process scope'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Organizational Entities > Products > MAH' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'MAH'
                and lv_charval1 = 'Organizational Entities > Products'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Organizational Entities > Products > Global Database Holder' "Process Record ID",
        'Missing'                                                     as "Title",
        'System configuration switch'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Global Database Holder'
                and lv_charval1 = 'Organizational Entities > Products'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Organizational Entities > Products > Joint Escalation Process' "Process Record ID",
        'Missing'                                                       as "Title",
        'System configuration switch'                                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Joint Escalation Process'
                and lv_charval1 = 'Organizational Entities > Products'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Organizational Entities > Products > CCSI in Place' "Process Record ID",
        'Missing'                                            as "Title",
        'System configuration switch'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CCSI in Place'
                and lv_charval1 = 'Organizational Entities > Products'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Organizational Entities > Products > Countries' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Countries'
                and lv_charval1 = 'Organizational Entities > Products'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend > URL'            "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Comprehend'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Oracle Wallet > Path'        "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Path'
                and lv_charval1 = 'Oracle Wallet'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Application configuration > Extended Logging' "Process Record ID",
        'Missing'                                      as "Title",
        'System configuration switch'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Extended Logging'
                and lv_charval1 = 'Application configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - FU > Workflow ID' "Process Record ID",
        'Missing'                                          as "Title",
        'System configuration switch'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'HALO-Argus Integration Config - FU'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Integration > S3_BUCKETNAME' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'S3_BUCKETNAME'
                and lv_charval1 = 'S3 Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Which sections need translation?' "Process Record ID",
        'Missing'                                           as "Title",
        'System configuration switch'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Which sections need translation?'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'External Agreements > Agreement due days after Master agreement > Days' "Process Record ID",
        'Missing'                                                                as "Title",
        'System configuration switch'                                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Days'
                and lv_charval1 = 'External Agreements > Agreement due days after Master agreement'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Obfuscation > Obfuscation Mode' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Obfuscation Mode'
                and lv_charval1 = 'Obfuscation'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend > API Key'        "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Comprehend'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Translate > API Key'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Translate'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Translate > URL'             "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Translate'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Selenium > URL'              "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Selenium'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Selenium > API Key'          "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Selenium'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Intake workflow mode > Skip workflow updates' "Process Record ID",
        'Missing'                                      as "Title",
        'System configuration switch'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Skip workflow updates'
                and lv_charval1 = 'Intake workflow mode'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data analyzer ADR > URL'     "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Data analyzer ADR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data analyzer ADR > API Key' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Data analyzer ADR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Intake workflow mode > Korea fields maintained in HALO' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Korea fields maintained in HALO'
                and lv_charval1 = 'Intake workflow mode'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Authentication > Azure > Client ID' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Client ID'
                and lv_charval1 = 'Authentication > Azure'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Argus configuration BOT > Organization' "Process Record ID",
        'Missing'                                as "Title",
        'System configuration switch'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Organization'
                and lv_charval1 = 'Argus configuration BOT'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Implemented tickmark (Regulatory intelligence)' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Implemented tickmark (Regulatory intelligence)'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Regulators name of document' "Process Record ID",
        'Missing'                                      as "Title",
        'System configuration switch'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Regulators name of document'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Field Label > Process record - Due date' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Process record - Due date'
                and lv_charval1 = 'Field Label'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > QMS documents in implementation scope' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'QMS documents in implementation scope'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Help document template > Template ID' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Template ID'
                and lv_charval1 = 'Help document template'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Action Type > Letter' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Letter'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Action Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Case States > Open' "Process Record ID",
        'Missing'                                              as "Title",
        'System configuration switch'                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Open'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Case States'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Case States > Submission' "Process Record ID",
        'Missing'                                                    as "Title",
        'System configuration switch'                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Submission'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Case States'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Case States > Data Entry' "Process Record ID",
        'Missing'                                                    as "Title",
        'System configuration switch'                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Data Entry'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Case States'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Case States > Closed' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Closed'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Case States'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Action Type > Periodic Report' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Periodic Report'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Action Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Action Type > Local Event' "Process Record ID",
        'Missing'                                                     as "Title",
        'System configuration switch'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Local Event'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Action Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Submission state name > Submitted' "Process Record ID",
        'Missing'                                                             as "Title",
        'System configuration switch'                                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Submitted'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Submission state name'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Submission state name > Scheduled' "Process Record ID",
        'Missing'                                                             as "Title",
        'System configuration switch'                                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Scheduled'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Submission state name'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Transmission method > DEFAULT' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'DEFAULT'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Transmission method'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Transmission method > e2b-edi gateway' "Process Record ID",
        'Missing'                                                                 as "Title",
        'System configuration switch'                                             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'e2b-edi gateway'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Transmission method'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Transmission method > E2b-XML Transmission' "Process Record ID",
        'Missing'                                                                      as "Title",
        'System configuration switch'                                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'E2b-XML Transmission'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Transmission method'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Transmission method > e2b-physical media' "Process Record ID",
        'Missing'                                                                    as "Title",
        'System configuration switch'                                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'e2b-physical media'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Transmission method'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > US FDA MedWatch 3500A Drug' "Process Record ID",
        'Missing'                                                                    as "Title",
        'System configuration switch'                                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'US FDA MedWatch 3500A Drug'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > CIOMS' "Process Record ID",
        'Missing'                                               as "Title",
        'System configuration switch'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CIOMS'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > EU MIR' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'EU MIR'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > MedWatch 3500A Device (eMDR)' "Process Record ID",
        'Missing'                                                                      as "Title",
        'System configuration switch'                                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'MedWatch 3500A Device (eMDR)'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > E2B XML (R3)' "Process Record ID",
        'Missing'                                                      as "Title",
        'System configuration switch'                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'E2B XML (R3)'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > E2B XML (R2)' "Process Record ID",
        'Missing'                                                      as "Title",
        'System configuration switch'                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'E2B XML (R2)'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > Local format' "Process Record ID",
        'Missing'                                                      as "Title",
        'System configuration switch'                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Local format'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > Other' "Process Record ID",
        'Missing'                                               as "Title",
        'System configuration switch'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Other'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR Format > CIOMS and EU MIR (Combination products only)' "Process Record ID",
        'Missing'                                                                                      as "Title",
        'System configuration switch'                                                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CIOMS and EU MIR (Combination products only)'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR Format'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Type > Clinical - Drug' "Process Record ID",
        'Missing'                                                  as "Title",
        'System configuration switch'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Clinical - Drug'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Type > Spontaneous - Drug' "Process Record ID",
        'Missing'                                                     as "Title",
        'System configuration switch'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Spontaneous - Drug'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Type > Clinical - Device' "Process Record ID",
        'Missing'                                                    as "Title",
        'System configuration switch'                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Clinical - Device'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Type > Post-marketing - Device' "Process Record ID",
        'Missing'                                                          as "Title",
        'System configuration switch'                                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Post-marketing - Device'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Type > Solicited - Drug' "Process Record ID",
        'Missing'                                                   as "Title",
        'System configuration switch'                               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Solicited - Drug'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Investigator sites > Master type ID' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Master type ID'
                and lv_charval1 = 'Investigator sites'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - Submission > Investigator Destination name' "Process Record ID",
        'Missing'                                                                    as "Title",
        'System configuration switch'                                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Investigator Destination name'
                and lv_charval1 = 'HALO-Argus Integration Config - Submission'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Integration > S3_URL_API' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'S3_URL_API'
                and lv_charval1 = 'S3 Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PDF merger > Authorization key' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Authorization key'
                and lv_charval1 = 'PDF merger'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Timeregistration > Project Workflow ID' "Process Record ID",
        'Missing'                                as "Title",
        'System configuration switch'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Project Workflow ID'
                and lv_charval1 = 'Timeregistration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Workflow due date configuration > Fixed task due date' "Process Record ID",
        'Missing'                                               as "Title",
        'System configuration switch'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Fixed task due date'
                and lv_charval1 = 'Workflow due date configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - ICSR > Workflow ID' "Process Record ID",
        'Missing'                                            as "Title",
        'System configuration switch'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'HALO-Argus Integration Config - ICSR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR report type (Argus to HALO) > Spontaneous' "Process Record ID",
        'Missing'                                                                          as "Title",
        'System configuration switch'                                                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Spontaneous'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR report type (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR format (Argus to HALO) > US FDA MedWatch 3500A Device' "Process Record ID",
        'Missing'                                                                                      as "Title",
        'System configuration switch'                                                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'US FDA MedWatch 3500A Device'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR format (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR format (Argus to HALO) > US FDA MedWatch 3500A Drug' "Process Record ID",
        'Missing'                                                                                    as "Title",
        'System configuration switch'                                                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'US FDA MedWatch 3500A Drug'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR format (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR format (Argus to HALO) > CIOMS-I' "Process Record ID",
        'Missing'                                                                 as "Title",
        'System configuration switch'                                             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CIOMS-I'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR format (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR format (Argus to HALO) > E2B' "Process Record ID",
        'Missing'                                                             as "Title",
        'System configuration switch'                                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'E2B'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR format (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - ICSR format (Argus to HALO) > EU Device Vigilance Initial' "Process Record ID",
        'Missing'                                                                                     as "Title",
        'System configuration switch'                                                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'EU Device Vigilance Initial'
                and lv_charval1 = 'HALO-Argus Integration Mappings - ICSR format (Argus to HALO)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Action Status > Closed' "Process Record ID",
        'Missing'                                                  as "Title",
        'System configuration switch'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Closed'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Action Status'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Action Type > Expedited Report' "Process Record ID",
        'Missing'                                                          as "Title",
        'System configuration switch'                                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Expedited Report'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Action Type'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Submission > DEFAULT R3 SENDERIDENTIFIER' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'DEFAULT R3 SENDERIDENTIFIER'
                and lv_charval1 = 'Submission'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Drive ID' "Process Record ID",
        'Missing'                         as "Title",
        'System configuration switch'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Drive ID'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Root folder' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Root folder'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Field Label > Organizational Entity - Agreement Info - Description' "Process Record ID",
        'Missing'                                                            as "Title",
        'System configuration switch'                                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Organizational Entity - Agreement Info - Description'
                and lv_charval1 = 'Field Label'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Field Label > Organizational Entity - Agreement Info - Agreement ID' "Process Record ID",
        'Missing'                                                             as "Title",
        'System configuration switch'                                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Organizational Entity - Agreement Info - Agreement ID'
                and lv_charval1 = 'Field Label'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Application configuration > Login credentials' "Process Record ID",
        'Missing'                                       as "Title",
        'System configuration switch'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Login credentials'
                and lv_charval1 = 'Application configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Application configuration > HALO Login' "Process Record ID",
        'Missing'                                as "Title",
        'System configuration switch'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'HALO Login'
                and lv_charval1 = 'Application configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Application configuration > AZURE' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'AZURE'
                and lv_charval1 = 'Application configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PSMF Configuration > Annex A - QPPV Role' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Annex A - QPPV Role'
                and lv_charval1 = 'PSMF Configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PSMF Configuration > Annex A - QPPV Backup Role' "Process Record ID",
        'Missing'                                         as "Title",
        'System configuration switch'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Annex A - QPPV Backup Role'
                and lv_charval1 = 'PSMF Configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PSMF Configuration > Distributor PPV Role' "Process Record ID",
        'Missing'                                   as "Title",
        'System configuration switch'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Distributor PPV Role'
                and lv_charval1 = 'PSMF Configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PSMF Configuration > Local contact person role' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Local contact person role'
                and lv_charval1 = 'PSMF Configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PSMF Configuration > Deputy Distributor PPV Role' "Process Record ID",
        'Missing'                                          as "Title",
        'System configuration switch'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Deputy Distributor PPV Role'
                and lv_charval1 = 'PSMF Configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SQS Email purger > URL'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'SQS Email purger'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SQS Email receiver > Workflow ID' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'SQS Email receiver'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - Submission > Automatic workflow ID' "Process Record ID",
        'Missing'                                                            as "Title",
        'System configuration switch'                                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Automatic workflow ID'
                and lv_charval1 = 'HALO-Argus Integration Config - Submission'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - Submission > Manual workflow ID' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Manual workflow ID'
                and lv_charval1 = 'HALO-Argus Integration Config - Submission'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PDF Merger > URL'            "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'PDF Merger'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HTML-to-PDF > URL'           "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'HTML-to-PDF'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Mappings - Submission state name > Deleted' "Process Record ID",
        'Missing'                                                           as "Title",
        'System configuration switch'                                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Deleted'
                and lv_charval1 = 'HALO-Argus Integration Mappings - Submission state name'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'HALO-Argus Integration Config - Submission > Investigator notification workflow ID' "Process Record ID",
        'Missing'                                                                            as "Title",
        'System configuration switch'                                                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Investigator notification workflow ID'
                and lv_charval1 = 'HALO-Argus Integration Config - Submission'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SQS Email receiver > URL'    "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'SQS Email receiver'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'OFFICE-to-PDF > URL'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'OFFICE-to-PDF'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Aggregated reports - Investigator notification > Master type ID' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Master type ID'
                and lv_charval1 = 'Aggregated reports - Investigator notification'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Investigator committees > Master type ID' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Master type ID'
                and lv_charval1 = 'Investigator committees'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature search > Authorization key' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Authorization key'
                and lv_charval1 = 'Literature search'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature search > URL'     "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Literature search'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature search > Configuration ID' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Configuration ID'
                and lv_charval1 = 'Literature search'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature search > Literature review workflow' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Literature review workflow'
                and lv_charval1 = 'Literature search'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature search > Default master type' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default master type'
                and lv_charval1 = 'Literature search'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PDF Header > URL'            "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'PDF Header'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PDF Header > API Key'        "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'PDF Header'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Audit log > Backend execution' "Process Record ID",
        'Missing'                       as "Title",
        'System configuration switch'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Backend execution'
                and lv_charval1 = 'Audit log'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Study Import API > Workflow Task ID' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow Task ID'
                and lv_charval1 = 'Study Import API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ORG_WORKFLOWS > EXTERNAL_WORKFLOW' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'EXTERNAL_WORKFLOW'
                and lv_charval1 = 'ORG_WORKFLOWS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ORG_WORKFLOWS > IMPORTED_WORKFLOW' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'IMPORTED_WORKFLOW'
                and lv_charval1 = 'ORG_WORKFLOWS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data analyzer ADR > Customer ID' "Process Record ID",
        'Missing'                         as "Title",
        'System configuration switch'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Customer ID'
                and lv_charval1 = 'Data analyzer ADR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint > Response URL' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Response URL'
                and lv_charval1 = 'AI Prediction Endpoint'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint - Device > Initiate URL' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Initiate URL'
                and lv_charval1 = 'AI Prediction Endpoint - Device'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint - Device > API Key' "Process Record ID",
        'Missing'                                   as "Title",
        'System configuration switch'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'AI Prediction Endpoint - Device'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Event coding > CODING_ICSR_EVENTS_FUZZY_ENABLED' "Process Record ID",
        'Missing'                                         as "Title",
        'System configuration switch'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_ICSR_EVENTS_FUZZY_ENABLED'
                and lv_charval1 = 'Event coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'R3 > JSON Converter > URL'   "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'R3 > JSON Converter'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Study Import API > Non-interventional Study type ID' "Process Record ID",
        'Missing'                                             as "Title",
        'System configuration switch'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Non-interventional Study type ID'
                and lv_charval1 = 'Study Import API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Study Import API > Organization ID' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Organization ID'
                and lv_charval1 = 'Study Import API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Token endpoint' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Token endpoint'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MFA > Add User'              "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Add User'
                and lv_charval1 = 'MFA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Auto scheduling > IMP Product ID' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'IMP Product ID'
                and lv_charval1 = 'Auto scheduling'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SSO > User info URL'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'User info URL'
                and lv_charval1 = 'SSO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Secure mail > API endpoint'  "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API endpoint'
                and lv_charval1 = 'Secure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Burn links > Target page'    "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Target page'
                and lv_charval1 = 'Burn links'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine incident duplicate default workflow task ID > Default' "Process Record ID",
        'Missing'                                                        as "Title",
        'System configuration switch'                                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine incident duplicate default workflow task ID'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SUBMIT_REPORT_API > API_KEY' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API_KEY'
                and lv_charval1 = 'SUBMIT_REPORT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SUBMIT_REPORT_API > API_URL' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API_URL'
                and lv_charval1 = 'SUBMIT_REPORT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SUBMIT_REPORT_API > X-App-Id' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'X-App-Id'
                and lv_charval1 = 'SUBMIT_REPORT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Excel Generator > URL'       "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Excel Generator'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data retention workflow - source workflow > target workflow mapping > 241' "Process Record ID",
        'Missing'                                                                   as "Title",
        'System configuration switch'                                               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = '241'
                and lv_charval1 = 'Data retention workflow - source workflow > target workflow mapping'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'SQS > API KEY'               "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API KEY'
                and lv_charval1 = 'SQS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend > Max text size'  "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Max text size'
                and lv_charval1 = 'Comprehend'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend (normal) > URL'   "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Comprehend (normal)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend (normal) > API Key' "Process Record ID",
        'Missing'                       as "Title",
        'System configuration switch'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Comprehend (normal)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Comprehend (normal) > Max text size' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Max text size'
                and lv_charval1 = 'Comprehend (normal)'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > API Key'          "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > URL'              "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > Bucket'           "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Bucket'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > INFOLDER'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'INFOLDER'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > Workflow ID'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Textract > Organization ID'  "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Organization ID'
                and lv_charval1 = 'Textract'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Auto-routing > COMMERCIAL_ITEM:NovoMix® 3n FlexPen®' "Process Record ID",
        'Missing'                                             as "Title",
        'System configuration switch'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'COMMERCIAL_ITEM:NovoMix® 3n FlexPen®'
                and lv_charval1 = 'Auto-routing'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Timereg > Workflow ID'       "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'Timereg'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Gateway > INFOLDER'       "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'INFOLDER'
                and lv_charval1 = 'S3 Gateway'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Gateway > OUTFOLDER'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'OUTFOLDER'
                and lv_charval1 = 'S3 Gateway'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Gateway > Bucket'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Bucket'
                and lv_charval1 = 'S3 Gateway'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Client ID' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Client ID'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Secret' "Process Record ID",
        'Missing'                       as "Title",
        'System configuration switch'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Secret'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Graph endpoint' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Graph endpoint'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Submission email configuration > Email subject' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Email subject'
                and lv_charval1 = 'Submission email configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Aggregated reports - Investigator notification > Investigator notification workflow ID' "Process Record ID",
        'Missing'                                                                                as "Title",
        'System configuration switch'                                                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Investigator notification workflow ID'
                and lv_charval1 = 'Aggregated reports - Investigator notification'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Timereg > Role'              "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Role'
                and lv_charval1 = 'Timereg'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Timereg > Master Type ID'    "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Master Type ID'
                and lv_charval1 = 'Timereg'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Burn links > Expire (days)'  "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Expire (days)'
                and lv_charval1 = 'Burn links'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MFA > Verify MFA Code URL'   "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Verify MFA Code URL'
                and lv_charval1 = 'MFA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MFA > Generate MFA URL'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Generate MFA URL'
                and lv_charval1 = 'MFA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Autogeneration template ID > Adverse Incident Report' "Process Record ID",
        'Missing'                                              as "Title",
        'System configuration switch'                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Adverse Incident Report'
                and lv_charval1 = 'Autogeneration template ID'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MFA > API Key'               "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'MFA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MFA > Disabled'              "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Disabled'
                and lv_charval1 = 'MFA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Submission email configuration > Email body' "Process Record ID",
        'Missing'                                     as "Title",
        'System configuration switch'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Email body'
                and lv_charval1 = 'Submission email configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'GOM_COMPLETE_WF_STEP_BOT_NO_OPEN_CHILDREN > Workflow IDs' "Process Record ID",
        'Missing'                                                  as "Title",
        'System configuration switch'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow IDs'
                and lv_charval1 = 'GOM_COMPLETE_WF_STEP_BOT_NO_OPEN_CHILDREN'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data retention workflow - source workflow > target workflow mapping > 1923' "Process Record ID",
        'Missing'                                                                    as "Title",
        'System configuration switch'                                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = '1923'
                and lv_charval1 = 'Data retention workflow - source workflow > target workflow mapping'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PROHALO > Override mode (always update)' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Override mode (always update)'
                and lv_charval1 = 'PROHALO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PROHALO > Authorization key' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Authorization key'
                and lv_charval1 = 'PROHALO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Autogeneration template ID > CIOMS' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CIOMS'
                and lv_charval1 = 'Autogeneration template ID'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'GMDN coding > GMDN CT preferred collection ID' "Process Record ID",
        'Missing'                                       as "Title",
        'System configuration switch'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'GMDN CT preferred collection ID'
                and lv_charval1 = 'GMDN coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Core config > Show timestamp on top menu' "Process Record ID",
        'Missing'                                  as "Title",
        'System configuration switch'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Show timestamp on top menu'
                and lv_charval1 = 'Core config'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Aggregated reports - EC notification > Record type ID' "Process Record ID",
        'Missing'                                               as "Title",
        'System configuration switch'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Record type ID'
                and lv_charval1 = 'Aggregated reports - EC notification'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Aggregated reports - EC notification > EC notification workflow ID' "Process Record ID",
        'Missing'                                                            as "Title",
        'System configuration switch'                                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'EC notification workflow ID'
                and lv_charval1 = 'Aggregated reports - EC notification'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ImageType > URL'             "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'ImageType'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'CLIENT_CASE_SUBMIT_API > API_KEY' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API_KEY'
                and lv_charval1 = 'CLIENT_CASE_SUBMIT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ICSR Export to Signaling > URL' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'ICSR Export to Signaling'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ICSR Export to Signaling > API_KEY' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API_KEY'
                and lv_charval1 = 'ICSR Export to Signaling'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device Export to Signaling > URL' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'URL'
                and lv_charval1 = 'Device Export to Signaling'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device Export to Signaling > API_KEY' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API_KEY'
                and lv_charval1 = 'Device Export to Signaling'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Worklist configuration > Show completed records' "Process Record ID",
        'Missing'                                         as "Title",
        'System configuration switch'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Show completed records'
                and lv_charval1 = 'Worklist configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Intake workflow mode > China fields maintained in HALO' "Process Record ID",
        'Missing'                                                as "Title",
        'System configuration switch'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'China fields maintained in HALO'
                and lv_charval1 = 'Intake workflow mode'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Keywords > Evaluate keywords on record load' "Process Record ID",
        'Missing'                                     as "Title",
        'System configuration switch'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Evaluate keywords on record load'
                and lv_charval1 = 'Keywords'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Translate > Enabled'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Enabled'
                and lv_charval1 = 'Translate'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ORG_WORKFLOWS > INTERNAL_WORKFLOW' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'INTERNAL_WORKFLOW'
                and lv_charval1 = 'ORG_WORKFLOWS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ORG_WORKFLOWS > PV_CLAUSE_WORKFLOW' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'PV_CLAUSE_WORKFLOW'
                and lv_charval1 = 'ORG_WORKFLOWS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Display fields > Narrative pop-up' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Narrative pop-up'
                and lv_charval1 = 'Display fields'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Literature review > Literature article ICSR intake workflow ID' "Process Record ID",
        'Missing'                                                        as "Title",
        'System configuration switch'                                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Literature article ICSR intake workflow ID'
                and lv_charval1 = 'Literature review'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine Intake workflow routing > Default' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine Intake workflow routing'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake FSCA > Workflow Task ID' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow Task ID'
                and lv_charval1 = 'Device intake FSCA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'CLIENT_CASE_SUBMIT_API > X-App-Id' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'X-App-Id'
                and lv_charval1 = 'CLIENT_CASE_SUBMIT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint > API Key' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'AI Prediction Endpoint'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Auto-assignment > User case limit' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'User case limit'
                and lv_charval1 = 'Auto-assignment'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Event coding > Always serious term collection ID' "Process Record ID",
        'Missing'                                          as "Title",
        'System configuration switch'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Always serious term collection ID'
                and lv_charval1 = 'Event coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Dictionaries > WHODRUG'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'WHODRUG'
                and lv_charval1 = 'Dictionaries'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'CIOMS configuration > Manufacturer address' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Manufacturer address'
                and lv_charval1 = 'CIOMS configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Dictionaries > WHODRUG KOREA' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'WHODRUG KOREA'
                and lv_charval1 = 'Dictionaries'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine Intake > Record prefix' "Process Record ID",
        'Missing'                         as "Title",
        'System configuration switch'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Record prefix'
                and lv_charval1 = 'Medicine Intake'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Intake workflow mode > Support update mode' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Support update mode'
                and lv_charval1 = 'Intake workflow mode'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Case Summary > Hide on completion' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Hide on completion'
                and lv_charval1 = 'Case Summary'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint - Device > Response URL' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Response URL'
                and lv_charval1 = 'AI Prediction Endpoint - Device'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Page 119 > Show Source ID in title' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Show Source ID in title'
                and lv_charval1 = 'Page 119'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'S3 Gateway > Default Intake Workflow ID' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default Intake Workflow ID'
                and lv_charval1 = 'S3 Gateway'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Event coding > Alert term collection ID' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Alert term collection ID'
                and lv_charval1 = 'Event coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake module > Record prefix' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Record prefix'
                and lv_charval1 = 'Device intake module'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake MIR > Workflow Task ID' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow Task ID'
                and lv_charval1 = 'Device intake MIR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Data Loader > Excel formatter API' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Excel formatter API'
                and lv_charval1 = 'Data Loader'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine Processing type mapping > Default' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine Processing type mapping'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'ORG_WORKFLOWS > AGREEMENT_WORKFLOW' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'AGREEMENT_WORKFLOW'
                and lv_charval1 = 'ORG_WORKFLOWS'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MIR Acknowledgments > Correspondence Workflow ID' "Process Record ID",
        'Missing'                                          as "Title",
        'System configuration switch'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Correspondence Workflow ID'
                and lv_charval1 = 'MIR Acknowledgments'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Environment > Unique name'   "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Unique name'
                and lv_charval1 = 'Environment'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Worklist configuration > Show open records' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Show open records'
                and lv_charval1 = 'Worklist configuration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI Prediction Endpoint > Initiate URL' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Initiate URL'
                and lv_charval1 = 'AI Prediction Endpoint'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine incident invalid default workflow task ID > Default' "Process Record ID",
        'Missing'                                                      as "Title",
        'System configuration switch'                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine incident invalid default workflow task ID'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'QC Check > Enforce different user' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Enforce different user'
                and lv_charval1 = 'QC Check'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake MIR > Type ID' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Type ID'
                and lv_charval1 = 'Device intake MIR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Mail acknowledgment > Acknowledgement template' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Acknowledgement template'
                and lv_charval1 = 'Mail acknowledgment'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI > Device Score Threshold' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Device Score Threshold'
                and lv_charval1 = 'AI'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AI > Device Confidence Threshold' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Device Confidence Threshold'
                and lv_charval1 = 'AI'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Case Communication > MED_INC' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'MED_INC'
                and lv_charval1 = 'Case Communication'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Case Communication > DEV_INC' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'DEV_INC'
                and lv_charval1 = 'Case Communication'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Mail subject reference prefix' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Mail subject reference prefix'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Secure mail > API Key'       "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'API Key'
                and lv_charval1 = 'Secure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PROHALO > Root organization' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Root organization'
                and lv_charval1 = 'PROHALO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PROHALO > Tenant organization' "Process Record ID",
        'Missing'                       as "Title",
        'System configuration switch'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Tenant organization'
                and lv_charval1 = 'PROHALO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'PROHALO > Complete first task?' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Complete first task?'
                and lv_charval1 = 'PROHALO'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake MIR > Type ID - Other' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Type ID - Other'
                and lv_charval1 = 'Device intake MIR'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Device intake FSCA > Type ID' "Process Record ID",
        'Missing'                      as "Title",
        'System configuration switch'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Type ID'
                and lv_charval1 = 'Device intake FSCA'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine Intake type mapping > Default' "Process Record ID",
        'Missing'                                as "Title",
        'System configuration switch'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine Intake type mapping'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AUTO_REMINDER > Days'        "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Days'
                and lv_charval1 = 'AUTO_REMINDER'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'AUTO_REMINDER > AutoReminderText' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'AutoReminderText'
                and lv_charval1 = 'AUTO_REMINDER'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE' "Process Record ID",
        'Missing'                                         as "Title",
        'System configuration switch'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_COPY_MFR_DETAILS_TO_CASE' "Process Record ID",
        'Missing'                                      as "Title",
        'System configuration switch'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_COPY_MFR_DETAILS_TO_CASE'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine incident processing default workflow task ID > Default' "Process Record ID",
        'Missing'                                                         as "Title",
        'System configuration switch'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine incident processing default workflow task ID'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Study Import API > Workflow ID' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Workflow ID'
                and lv_charval1 = 'Study Import API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Mailbox (send)' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Mailbox (send)'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'MIR Acknowledgments > Master Type ID' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Master Type ID'
                and lv_charval1 = 'MIR Acknowledgments'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Intake workflow mode > Auto-code ICSR on intake' "Process Record ID",
        'Missing'                                         as "Title",
        'System configuration switch'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Auto-code ICSR on intake'
                and lv_charval1 = 'Intake workflow mode'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Mailbox (move)' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Mailbox (move)'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Medicine Duplicate type mapping > Default' "Process Record ID",
        'Missing'                                   as "Title",
        'System configuration switch'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Default'
                and lv_charval1 = 'Medicine Duplicate type mapping'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > P242_SHOW_GMDN_LABELLED_MODE_CHECKBOX' "Process Record ID",
        'Missing'                                        as "Title",
        'System configuration switch'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'P242_SHOW_GMDN_LABELLED_MODE_CHECKBOX'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > P242_USE_GMDN_LABELLED_MODE_DEFAULT' "Process Record ID",
        'Missing'                                      as "Title",
        'System configuration switch'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'P242_USE_GMDN_LABELLED_MODE_DEFAULT'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_UDI_DI_TO_UDI' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_UDI_DI_TO_UDI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_UDI_DI_BASIC_TO_UDI' "Process Record ID",
        'Missing'                                 as "Title",
        'System configuration switch'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_UDI_DI_BASIC_TO_UDI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_UDI_PI_TO_UDI' "Process Record ID",
        'Missing'                           as "Title",
        'System configuration switch'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_UDI_PI_TO_UDI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_UDI_DI_UNIT_USE_TO_UDI' "Process Record ID",
        'Missing'                                    as "Title",
        'System configuration switch'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_UDI_DI_UNIT_USE_TO_UDI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM' "Process Record ID",
        'Missing'                                            as "Title",
        'System configuration switch'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID' "Process Record ID",
        'Missing'                                           as "Title",
        'System configuration switch'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_MODEL_TO_PI' "Process Record ID",
        'Missing'                                   as "Title",
        'System configuration switch'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_MODEL_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_MODEL_GMDN_TO_DEVID' "Process Record ID",
        'Missing'                                     as "Title",
        'System configuration switch'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_MODEL_GMDN_TO_DEVID'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_TRADE_MODEL_TO_PI' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_TRADE_MODEL_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_MODEL_TO_PI' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_MODEL_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MODEL_TO_PI' "Process Record ID",
        'Missing'                         as "Title",
        'System configuration switch'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MODEL_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_GMDN_TO_DEVID' "Process Record ID",
        'Missing'                                     as "Title",
        'System configuration switch'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_GMDN_TO_DEVID'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_TO_PI' "Process Record ID",
        'Missing'                             as "Title",
        'System configuration switch'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_TRADE_TO_PI' "Process Record ID",
        'Missing'                         as "Title",
        'System configuration switch'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_TRADE_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_GMDN_TO_DEVID' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_GMDN_TO_DEVID'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_PN_TO_PI' "Process Record ID",
        'Missing'                          as "Title",
        'System configuration switch'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_PN_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_PN_TERMS_TO_PI' "Process Record ID",
        'Missing'                            as "Title",
        'System configuration switch'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_PN_TERMS_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_MODEL_CATALOG_TERMS_TO_PI' "Process Record ID",
        'Missing'                                                 as "Title",
        'System configuration switch'                             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TERMS_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_TRADE_MODEL_CATALOG_TO_PI' "Process Record ID",
        'Missing'                                       as "Title",
        'System configuration switch'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING' "Process Record ID",
        'Missing'                                                           as "Title",
        'System configuration switch'                                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Coding > CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING' "Process Record ID",
        'Missing'                                                       as "Title",
        'System configuration switch'                                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
                and lv_charval1 = 'Coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Event coding > CODING_ICSR_EVENTS_FUZZY_THRESHOLD' "Process Record ID",
        'Missing'                                           as "Title",
        'System configuration switch'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'CODING_ICSR_EVENTS_FUZZY_THRESHOLD'
                and lv_charval1 = 'Event coding'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'CLIENT_CASE_SUBMIT_API > MIR_API_URL' "Process Record ID",
        'Missing'                              as "Title",
        'System configuration switch'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'MIR_API_URL'
                and lv_charval1 = 'CLIENT_CASE_SUBMIT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'CLIENT_CASE_SUBMIT_API > ICSR_API_URL' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'ICSR_API_URL'
                and lv_charval1 = 'CLIENT_CASE_SUBMIT_API'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Onedrive Integration > Graph endpoint' "Process Record ID",
        'Missing'                               as "Title",
        'System configuration switch'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Graph endpoint'
                and lv_charval1 = 'Onedrive Integration'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Client ID'      "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Client ID'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Secret'         "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Secret'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Token endpoint' "Process Record ID",
        'Missing'                     as "Title",
        'System configuration switch' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Token endpoint'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-warning',
        'Azure mail > Mailbox (receive)' "Process Record ID",
        'Missing'                        as "Title",
        'System configuration switch'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval3 = 'Mailbox (receive)'
                and lv_charval1 = 'Azure mail'
        )
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'Master type List',
        'Ref. ID '
        || lv_refid
        || ', Master type ID: '
        || lv_numval1,
        'Master type IDs must not be duplicated - Please check the values configured for the master types'
    from
        gom_lv
    where
        lv_refid = 10
    group by
        lv_refid,
        lv_numval1
    having
        count(1) > 1
    union all
-- Duplicate dataelements
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'Duplicated items (same ID)',
        listagg(lv_charval1, ', ' on overflow truncate),
        'Duplicated dataelements (Data elements code list)'
    from
        gom_lv
    where
            lv_refid = 103
        and lv_numval1 is not null
    group by
        lv_numval1
    having
        count(1) > 1
    union all
-- Duplicate dataelements
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'Duplicated items (same element name)',
        listagg(lv_charval1, ', ' on overflow truncate),
        'Duplicated dataelements (Data elements code list)'
    from
        gom_lv
    where
            lv_refid = 103
        and lv_charval1 is not null
    group by
        lv_charval1
    having
        count(1) > 1
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'Sequence: ' || sequence_name as "Title",
        'Sequence is behind',
        'Last sequence number is lower than actual numbers used (actual: '
        || actual_max
        || ', last seq. num: '
        || last_number
        || ')'                        as "Data problem"
    from
        (
            select
                last_number,
                sequence_name,
                (
                    select
                        max(master_id)
                    from
                        gom_process_master
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_PROCESS_MASTER_SEQ'
            union
            select
                last_number,
                'Sequence: ' || sequence_name,
                (
                    select
                        max(wf_task_instance_id)
                    from
                        gom_wf_task_instance
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_WF_TASK_INSTANCE_SEQ'
            union
            select
                last_number,
                'Sequence: ' || sequence_name,
                (
                    select
                        max(lv_id)
                    from
                        gom_lv
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_LV_SEQ'
            union
            select
                last_number,
                'Sequence: ' || sequence_name,
                (
                    select
                        max(id)
                    from
                        gom_wf_task_actions
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_WF_TASK_ACTIONS_SEQ'
            union
            select
                last_number,
                'Sequence: ' || sequence_name,
                (
                    select
                        max(wf_task_id)
                    from
                        gom_wf_tasks
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_WF_TASKS_ID_SEQ'
            union
            select
                last_number,
                'Sequence: ' || sequence_name,
                (
                    select
                        max(wf_id)
                    from
                        gom_wf
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_WF_ID_SEQ'
            union
            select
                last_number,
                sequence_name,
                (
                    select
                        max(usergroup_id)
                    from
                        gom_usergroups
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_USERGROUPS_SEQ'
            union
            select
                last_number,
                sequence_name,
                (
                    select
                        max(id)
                    from
                        gom_user_other_organizations
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_USER_OTHER_ORGANIZATIONS_SEQ'
            union
            select
                last_number,
                sequence_name,
                (
                    select
                        max(users_in_groups_id)
                    from
                        gom_users_in_groups
                ) actual_max
            from
                user_sequences
            where
                sequence_name = 'GOM_USERS_IN_GROUPS_SEQ'
        )
    where
        actual_max > last_number
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-danger',
        'System config',
        'Number of VPC endpoint ID configured: ' || count(1),
        'Only one VPCE endpoint configuration should be used in the System configuration code-list. Check all entries containing "vpce"'
    from
        gom_lv
    where
        lv_refid = 10
    group by
        lv_refid,
        lv_numval1
    having
        count(1) > 1
    union all
    select
        'fa fa-wrench fa-2x fam-warning fam-is-danger',
        'Page ' || page_id                                                                                                                        as
        "Item / record",
        item_source
        || ' used in: '
        ||
        listagg(item_name, ', ') within group(
            order by
                1 asc
            )
        as "Details",
        'Duplicate source fields in page configuration. Make sure not to use the same source field in the same Item (on the same page). In some scenarios this may be ok however - e.g. if the same items are never enabled at the same time and if they should share the same database source field.' as
        "Problem"
    from
        apex_application_page_items
    where
        item_source like 'CHILD%'
        and application_id = v('APP_ID')
    group by
        item_source,
        page_id,
        application_id
    having
        count(1) > 1
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        to_char(m.master_id),
        'Record title: ' || m.master_title,
        'Multiple open user locks.'
    from
             gom_process_master m
        join (
            select
                master_id
            from
                gom_process_master_user_locks
            group by
                master_id
            having
                count(*) > 1
        ) i on i.master_id = m.master_id
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        to_char(m.master_id),
        'Record title: ' || m.master_title,
        'Multiple open Task instance records.'
    from
             gom_process_master m
        join (
            select
                wf_task_processrecordid
            from
                gom_wf_task_instance
            where
                nvl(wf_task_instance_completed, 0) = 0
            group by
                wf_task_processrecordid
            having
                count(*) > 1
        ) i on i.wf_task_processrecordid = m.master_id
    where
        m.current_revision = 1
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        to_char(a.master_id)                                 as "Process Record ID",
        'Record title: ' || a.master_title                   as "Title",
        'Multiple process records with same revision number' as "Data problem"
    from
             gom_process_master a
        join (
            select
                master_id,
                revision
            from
                gom_process_master b
            group by
                master_id,
                revision
            having
                count(1) > 1
        ) b on b.master_id = a.master_id
               and b.revision = a.revision
    where
            a.current_revision = 1
        and nvl(master_deactivated, 0) = 0
    union all
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'Invalid index',
        index_name,
        'Please rebuild invalid indexes'
    from
        all_indexes
    where
        status != 'VALID'
    union all
    select
        "Icon",
        "Item / record",
        "Details",
        "Problem"
    from 
-- Duplicated form-dataelements with broken links
        (
            select
                'fa fa-database fa-2x fam-warning fam-is-warning'                                                                                    "Icon"
                ,
                'Page/forms'                                                                                                                         "Item / record"
                ,
                listagg('Page ' || lv_numval1, ', ' on overflow truncate)                                                                            "Details"
                ,
                'Form - Dataelement codelist links with invalid validation links (Re-select the Validation rules in the Form Dataelement code list)' "Problem"
            from
                gom_lv
            where
                    lv_refid = 102
                and lv_numval3 not in (
                    select
                        lv_numval1
                    from
                        gom_lv
                    where
                            lv_refid = 104
                        and lv_numval3 = 1 /* validations */
                )
        )
    where
        length("Details") > 0
    union all
    select
        "Icon",
        "Item / record",
        "Details",
        "Problem"
    from 
-- Duplicated form-dataelements with broken links
        (
            select
                'fa fa-database fa-2x fam-warning fam-is-warning'                                                                           "Icon"
                ,
                'Page/forms'                                                                                                                "Item / record"
                ,
                listagg('Page ' || lv_numval1, ', ' on overflow truncate)                                                                   "Details"
                ,
                'Form - Dataelement codelist with invalid dataelement links (Re-select the Dataelements in the Form Dataelement code list)' "Problem"
            from
                gom_lv
            where
                    lv_refid = 102
                and lv_numval2 not in (
                    select
                        lv_numval1
                    from
                        gom_lv
                    where
                        lv_refid = 103 /* Dataelements */
                )
        )
    where
        length("Details") > 0
    union all
-- Duplicated keywords / validations
    select
        'fa fa-database fa-2x fam-warning fam-is-danger',
        'LV_NUMVAL_1: ' || lv_numval1,
        listagg(lv_charval1, ', ' on overflow truncate),
        'Duplicated validations/keywords'
    from
        gom_lv
    where
        lv_refid = 104
    group by
        lv_numval1
    having
        count(1) > 1
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'System config'                                                                                                                         as
        "Process Record ID",
        'Worklist configuration > Show completed records: ' || gom_get_common_profile_value('Worklist configuration', 'Show completed records'
        ) as "Title",
        'Doublecheck worklist settings - does it match customer requirements?'                                                                  as
        "Data problem"
    from
        dual
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'System config'                                                                                                               as
        "Process Record ID",
        'Worklist configuration > Show open records: ' || gom_get_common_profile_value('Worklist configuration', 'Show open records') as
        "Title",
        'Doublecheck worklist settings - does it match customer requirements?'                                                        as
        "Data problem"
    from
        dual
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'APEX item popup config',
        listagg(item_name, ', ' on overflow truncate),
        'Popup LOV items do not have a Null display value (it prevents user from clearing the field once populated) - Only a sample of items are shown here'
    from
        apex_application_page_items
    where
            display_as = 'Popup LOV'
        and lov_null_text is null
        and rownum < 5
        and attribute_03 != 'Y' /* Ignore if multi-select */
        and application_id = 100
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID: ' || ml.lv_numval1     as "Process Record ID",
        'Code list: ' || ml.lv_charval1 as "Title",
        'Code list is not populated'    as "Data problem"
    from
        gom_lv ml
    where
            ml.lv_refid = 15
        and not exists (
            select
                1
            from
                gom_lv
            where
                lv_refid = ml.lv_numval1
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID: ' || ml.lv_numval1                                                          as "Process Record ID",
        'Code list: ' || ml.lv_charval1                                                      as "Title",
        'Attrribute of the code list is not defined in the Metadata table (gom_lv_metadata)' as "Data problem"
    from
        gom_lv ml
    where
            ml.lv_refid = 15
        and not exists (
            select
                1
            from
                gom_lv_metadata
            where
                refid = ml.lv_numval1
        ) 
-- Clean obsolete access filter records in organizations
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Master id: ' || oxo_orgentity_linked_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = oxo_orgentity_linked_id
        )
        || ' is listed twice in Orgentities tab of the entity '
        || (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = oxo_orgentity_id
        ),
        'To clean these records, run: delete from gom_orgentity_x_orgentity where oxo_id in (select max(oxo_id) from gom_orgentity_x_orgentity group by oxo_orgentity_id, oxo_orgentity_linked_id, oxo_orgentity_revision having count(1) > 1)'
    from
        gom_orgentity_x_orgentity
    where
        oxo_id in ( (
            select
                max(oxo_id)
            from
                gom_orgentity_x_orgentity
            group by
                oxo_orgentity_id, oxo_orgentity_linked_id, oxo_orgentity_revision
            having
                count(1) > 1
        ) )
/* List value definitions - generate in golden environment using:
select 'union all select ''fa fa-info fa-2x fam-circle fam-is-warning'', ''Ref ID ' || lv_numval1 || ''' "Process Record ID", ''' || lv_charval1 || ''' as "Title", ''Code list is missing'' as "Data problem" from   
dual ml where not exists (select 1 from gom_lv where lv_refid = 15 and lv_numval1 = ''' || lv_numval1 || ''')'
from gom_lv where lv_Refid = 15; */
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 29'            "Process Record ID",
        'QPPV location'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '29'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 30'            "Process Record ID",
        'ICSR Study reporting' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '30'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 31'                              "Process Record ID",
        'Argus Safety Advanced Conditions (ACs)' as "Title",
        'Code list is missing'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '31'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 78'              "Process Record ID",
        'ICSR Literature to LHA' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '78'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 2'             "Process Record ID",
        'Quick Links'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '2'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 3'             "Process Record ID",
        'Regions'              as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '3'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 4'             "Process Record ID",
        'Main menu'            as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '4'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 5'             "Process Record ID",
        'Forms'                as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '5'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1'             "Process Record ID",
        'Territories'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 10'            "Process Record ID",
        'Master type list'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '10'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 7'                      "Process Record ID",
        'My setting functionality menu' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '7'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 32'            "Process Record ID",
        'Reporting language'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '32'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 33'                    "Process Record ID",
        'PSUR/DSUR guidance standards' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '33'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 16'                     "Process Record ID",
        'My organizational entity menu' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '16'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 15'                  "Process Record ID",
        'Manage list value elements' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '15'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 18'                       "Process Record ID",
        'Causality (Relatedness) (Rules)' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '18'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 21'                 "Process Record ID",
        'IMDRF Annex G: Components' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '21'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 23'                   "Process Record ID",
        'Reporting destination types' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '23'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 24'                             "Process Record ID",
        'IMDRF Annex C: Investigation Findings' as "Title",
        'Code list is missing'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '24'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 6'                  "Process Record ID",
        'Functionality Menu Master' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '6'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 12'            "Process Record ID",
        'Literature Journals'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '12'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 14'            "Process Record ID",
        'Core processes'       as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '14'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 520'           "Process Record ID",
        'E2B R3 - Listedness'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '520'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 521'               "Process Record ID",
        'E2B R3 - Languages (ISO)' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '521'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 9'             "Process Record ID",
        'Task Actions'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '9'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 13'            "Process Record ID",
        'Seriousness'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '13'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 75'            "Process Record ID",
        'ICSR Timeline'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '75'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 76'                "Process Record ID",
        'ICSR Timeline definition' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '76'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 77'            "Process Record ID",
        'ICSR Days definition' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '77'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 26'                 "Process Record ID",
        'Sites and programs status' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '26'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 28'                                       "Process Record ID",
        'Risk Minimization Measures and commitment types' as "Title",
        'Code list is missing'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '28'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 49'            "Process Record ID",
        'MAH Approval status'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '49'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 51'            "Process Record ID",
        'Prioritizations'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '51'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 71'            "Process Record ID",
        'RMP References'       as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '71'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 72'                 "Process Record ID",
        'Signal Detection Timeline' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '72'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 73'                     "Process Record ID",
        'Signal Management Methodology' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '73'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 527'                                    "Process Record ID",
        'E2B R3 Other Health Professional Type (Korea)' as "Title",
        'Code list is missing'                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '527'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 500'                      "Process Record ID",
        'E2B R3 - Type of Report (C.1.3)' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '500'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 501'             "Process Record ID",
        'E2B R3 - Null flavours' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '501'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 502'           "Process Record ID",
        'E2B R3 - TRUE-FALSE'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '502'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 503'                                   "Process Record ID",
        'E2B R3 - First Sender of This Case (C.1.8.2)' as "Title",
        'Code list is missing'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '503'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 504'                                           "Process Record ID",
        'E2B R3 - Report Nullification / Amendment (C.1.11.1)' as "Title",
        'Code list is missing'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '504'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 505'                   "Process Record ID",
        'E2B R3 - Sender Type (C.3.1)' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '505'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 46'                       "Process Record ID",
        'Template Placeholder Parameters' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '46'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 37'            "Process Record ID",
        'Dashboards menu'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '37'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 22'                 "Process Record ID",
        'HALO Automation functions' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '22'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 43'                          "Process Record ID",
        'Application Log Functionality menu' as "Title",
        'Code list is missing'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '43'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 50'                        "Process Record ID",
        'Organization benchmark groupings' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '50'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 74'                                   "Process Record ID",
        'ICSR Reporting Interval - No local timeline' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '74'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 42'                      "Process Record ID",
        'Submissions Functionality Menu' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '42'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 39'            "Process Record ID",
        'Interaction types'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '39'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 40'                                            "Process Record ID",
        'Risk management documents and periodic reports types' as "Title",
        'Code list is missing'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '40'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 44'                            "Process Record ID",
        'IMDRF Annex B: Type of Investigation' as "Title",
        'Code list is missing'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '44'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 45'            "Process Record ID",
        'System configuration' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '45'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 95'            "Process Record ID",
        'SDEA Party roles'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '95'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 34'                                "Process Record ID",
        'Periodic report due date after data lock' as "Title",
        'Code list is missing'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '34'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 36'               "Process Record ID",
        'PSUR report periodicity' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '36'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 38'                               "Process Record ID",
        'IMDRF Annex D: Investigation Conclusion' as "Title",
        'Code list is missing'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '38'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 47'                "Process Record ID",
        'Joint escalation process' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '47'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 48'            "Process Record ID",
        'CCSI in place'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '48'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 88'               "Process Record ID",
        'DSUR report periodicity' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '88'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 89'                "Process Record ID",
        'Product criteria - other' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '89'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 90'             "Process Record ID",
        'SUSAR product details' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '90'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 529'                                   "Process Record ID",
        'E2B R3 WHO UMC Results of assessment (Korea)' as "Title",
        'Code list is missing'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '529'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 530'                               "Process Record ID",
        'E2B R3 KRCT Result of Assessment (Korea)' as "Title",
        'Code list is missing'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '530'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 52'                   "Process Record ID",
        'Sites and programs Category' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '52'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 53'            "Process Record ID",
        'Therapeutic area'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '53'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 54'                              "Process Record ID",
        'Sites and programs - Role of other org' as "Title",
        'Code list is missing'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '54'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 55'                         "Process Record ID",
        'Reporting Language - No narrative' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '55'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 56'            "Process Record ID",
        'DLP type'             as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '56'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 57'                   "Process Record ID",
        'DSUR Local law requirements' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '57'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 58'            "Process Record ID",
        'DSUR Content'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '58'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 59'            "Process Record ID",
        'DSUR References'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '59'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 60'            "Process Record ID",
        'PSUR content'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '60'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 61'                       "Process Record ID",
        'PSUR IBD / DLP Gap requirements' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '61'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 62'                "Process Record ID",
        'Renewal document formats' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '62'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 63'             "Process Record ID",
        'Safety document types' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '63'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 64'                             "Process Record ID",
        'Renewal document submission deadlines' as "Title",
        'Code list is missing'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '64'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 65'                "Process Record ID",
        'RMP requirement criteria' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '65'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 66'                     "Process Record ID",
        'RMP local content requirement' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '66'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 67'                "Process Record ID",
        'RMP core RMA negotiation' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '67'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 68'                                         "Process Record ID",
        'SUSAR to DMC/EC reporting requirement peridiocity' as "Title",
        'Code list is missing'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '68'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 69'              "Process Record ID",
        'SDEA Party role groups' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '69'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 70'                          "Process Record ID",
        'MRP Safety Information probability' as "Title",
        'Code list is missing'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '70'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 79'            "Process Record ID",
        'Custom tags'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '79'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 81'             "Process Record ID",
        'Scheduler periodicity' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '81'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 82'            "Process Record ID",
        'Renewal cycle'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '82'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 83'            "Process Record ID",
        'Listedness source'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '83'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 84'            "Process Record ID",
        'DMC clock start'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '84'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 85'              "Process Record ID",
        'English Translation by' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '85'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 86'                      "Process Record ID",
        'PV System requirement coverage' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '86'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 87'                          "Process Record ID",
        'PV Masterfile requirement coverage' as "Title",
        'Code list is missing'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '87'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 91'            "Process Record ID",
        'PRMD Frequency'       as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '91'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 506'                                                             "Process Record ID",
        'E2B R3 - Study Type Where Reaction(s) / Event(s) Were Observed (C.5.4)' as "Title",
        'Code list is missing'                                                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '506'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 507'                       "Process Record ID",
        'E2B R3 - Qualification (C.2.R.4)' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '507'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 508'                 "Process Record ID",
        'E2B R3 - Age unit (D.2.2b)' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '508'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 517'                                                    "Process Record ID",
        'E2B R3 - Did Reaction Recur on Re-administration? (G.K.9.I.4)' as "Title",
        'Code list is missing'                                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '517'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 509'                                                                                 "Process Record ID",
        'E2B R3 - Gestation Period When Reaction/Event Was Observed in the Foetus (unit) (D.2.2.1b)' as "Title",
        'Code list is missing'                                                                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '509'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 510'                "Process Record ID",
        'E2B R3 - Age group (D.2.3' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '510'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 511'           "Process Record ID",
        'E2B R3 - Sex (D.5)'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '511'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 512'                            "Process Record ID",
        'E2B R3 - Test Result (code) (F.R.3.1)' as "Title",
        'Code list is missing'                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '512'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 513'            "Process Record ID",
        'E2B-R3 - Dosage Units' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '513'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 514'                                     "Process Record ID",
        'E2B R3 - Characterization of Drug Role (G.K.1)' as "Title",
        'Code list is missing'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '514'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 515'                                 "Process Record ID",
        'E2B R3 - Action(s) Taken with Drug (G.K.8)' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '515'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 516'                     "Process Record ID",
        'E2B R3 - Time intervals (UCUM)' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '516'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 518'                                          "Process Record ID",
        'E2B R3 - Term Highlighted by the Reporter (E.i.3.1)' as "Title",
        'Code list is missing'                                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '518'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 519'                                                                   "Process Record ID",
        'E2B R3 - Outcome of Reaction / Event at the Time of Last Observation (E.I.7)' as "Title",
        'Code list is missing'                                                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '519'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 92'            "Process Record ID",
        'Active substances'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '92'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 93'              "Process Record ID",
        'PRMD format (marketed)' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '93'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 94'            "Process Record ID",
        'Agreement locations'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '94'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 522'                       "Process Record ID",
        'E2B R3 - Route of administration' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '522'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 600'           "Process Record ID",
        'E2B R2 - Date format' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '600'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 601'                                      "Process Record ID",
        'E2B R2 - FDA - Product available for evaluation' as "Title",
        'Code list is missing'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '601'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 602'                  "Process Record ID",
        'E2B R2 - FDA - Product code' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '602'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 603'                  "Process Record ID",
        'E2B R2 - FDA - Device usage' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '603'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 604'                     "Process Record ID",
        'E2B R2 - FDA - Evaluation type' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '604'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 605'                      "Process Record ID",
        'E2B R2 - FDA - Evaluation value' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '605'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1000'                                   "Process Record ID",
        'Field configuration (Show/Hide) [LEGACY LIST]' as "Title",
        'Code list is missing'                          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1000'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 96'            "Process Record ID",
        'Audit category'       as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '96'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 97'               "Process Record ID",
        'Audit detailed category' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '97'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 98'            "Process Record ID",
        'Audit status'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '98'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 99'            "Process Record ID",
        'Type of auditee'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '99'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 524'                     "Process Record ID",
        'E2B R3 - Causality result (EU)' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '524'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 523'                     "Process Record ID",
        'E2B R3 - Causality source (EU)' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '523'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 606'                    "Process Record ID",
        'E2B R3 - Drug code (G.K.10.R)' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '606'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 610'           "Process Record ID",
        'ICSR Product type'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '610'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 620'                   "Process Record ID",
        'Intake Workflow task mapping' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '620'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 526'                        "Process Record ID",
        'E2B R3 Other Studies Type (Korea)' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '526'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 528'                              "Process Record ID",
        'E2B R3 Health Professional Type (Korea)' as "Title",
        'Code list is missing'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '528'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 900'                      "Process Record ID",
        'PSMF Responsible for alteration' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '900'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 550'             "Process Record ID",
        'E2B DTD header mapping' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '550'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100574'                "Process Record ID",
        'HALO SCIENTIFIC PRODUCT TYPE' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100574'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100577'           "Process Record ID",
        'HALO PRODUCT INDEX TYPE' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100577'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 910'           "Process Record ID",
        'Datasheets'           as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '910'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1001'          "Process Record ID",
        'MIME TYPE'            as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1001'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102452'             "Process Record ID",
        'Oversight Days Definition' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102452'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 525'           "Process Record ID",
        'CAPA/Finding Status'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '525'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1003'                       "Process Record ID",
        'Dataelements - show/hide settings' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1003'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 740'               "Process Record ID",
        'Clinical reference types' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '740'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100549'        "Process Record ID",
        'SA_AGENCY_OBLIGATION' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100549'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100550'        "Process Record ID",
        'SA_ANALYSIS_TYPE'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100550'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100551'        "Process Record ID",
        'SA_CASE_TYPE'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100551'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100552'        "Process Record ID",
        'SA_CONSULT_WITH'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100552'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100553'            "Process Record ID",
        'SA_CONSULTATION_DECISION' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100553'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 150'                                "Process Record ID",
        'ISO-8859-1 Special character substitution' as "Title",
        'Code list is missing'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '150'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 103'           "Process Record ID",
        'Dataelements'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '103'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102'              "Process Record ID",
        'Form - Dataelement link' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 104'               "Process Record ID",
        'Validations and keywords' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '104'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 621'           "Process Record ID",
        'Document types'       as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '621'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 607'                                   "Process Record ID",
        'E2B R2 - FDA - Expedite criteria FDA (D.1.7)' as "Title",
        'Code list is missing'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '607'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1500'             "Process Record ID",
        'E2B R3 - Privacy fields' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1500'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1501'                  "Process Record ID",
        'Personal Identifiable fields' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1501'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1600'          "Process Record ID",
        'Inclusion criteria'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1600'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100554'        "Process Record ID",
        'SA_CONSULTATION_TYPE' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100554'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100555'        "Process Record ID",
        'SA_CONTACT_ROLE'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100555'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100556'        "Process Record ID",
        'SA_EVIDENCE_TYPE'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100556'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100557'        "Process Record ID",
        'SA_IMP_ANALYS_RESLT'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100557'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100558'        "Process Record ID",
        'SA_NOTIFICATION_TYPE' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100558'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100559'        "Process Record ID",
        'SA_OUTCOME'           as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100559'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100560'        "Process Record ID",
        'SA_PRIORITY'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100560'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100561'        "Process Record ID",
        'SA_PROCEDURE'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100561'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100562'        "Process Record ID",
        'SA_PUB_HEALTH_IMPL'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100562'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100563'        "Process Record ID",
        'SA_PUB_PERCEPTION'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100563'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100564'        "Process Record ID",
        'SA_REACTION_TYPE'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100564'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100565'        "Process Record ID",
        'SA_RECOMMENDATION'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100565'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100566'        "Process Record ID",
        'SA_STATUS'            as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100566'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100567'        "Process Record ID",
        'SA_STRENGTH_EVI'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100567'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100568'        "Process Record ID",
        'SA_SUBMISSION_SOURCE' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100568'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100'                 "Process Record ID",
        'Reason for late submission' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101'                "Process Record ID",
        'Reason for non-submission' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100569'        "Process Record ID",
        'YELLOW_CARD_TYPE'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100569'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1271'                             "Process Record ID",
        'DefMed - Referral / onward notification' as "Title",
        'Code list is missing'                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1271'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 622'           "Process Record ID",
        'E2B R3 WHO UNIT'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '622'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 806'           "Process Record ID",
        'Patient Race (China)' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '806'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101344'          "Process Record ID",
        'Reconciliation Outcome' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101344'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102537'                              "Process Record ID",
        'Entity Qualification - Assessment Activity' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102537'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102543'                              "Process Record ID",
        'Entity Qualification - Medical Information' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102543'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102573'        "Process Record ID",
        'Study arms'           as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102573'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102579'        "Process Record ID",
        'Study product type'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102579'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102545'                             "Process Record ID",
        'Entity Qualification - Regulatory Affairs' as "Title",
        'Code list is missing'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102545'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 210'                                 "Process Record ID",
        'Agreements status of Business Relationship' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '210'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 700'               "Process Record ID",
        'ICSR Rule report formats' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '700'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101209'                                          "Process Record ID",
        'Entity Qualification 2 - PV System Legislation Changes' as "Title",
        'Code list is missing'                                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101209'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101202'                        "Process Record ID",
        'Entity Qualification 2 - Partner MAH' as "Title",
        'Code list is missing'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101202'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101212'                                "Process Record ID",
        'Entity Qualification 2 - Drug Safety - PSURs' as "Title",
        'Code list is missing'                         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101212'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101216'                                          "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Case processing' as "Title",
        'Code list is missing'                                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101216'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101217'                                                     "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Risk minimization measures' as "Title",
        'Code list is missing'                                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101217'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101220'                                             "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Global submissions' as "Title",
        'Code list is missing'                                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101220'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101222'                                            "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Global literature' as "Title",
        'Code list is missing'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101222'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101227'                               "Process Record ID",
        'Entity Qualification 2 - Territories served' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101227'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101228'                              "Process Record ID",
        'Entity Qualification 2 - Compliance issues' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101228'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101230'                                   "Process Record ID",
        'Entity Qualification 2 - Promotional activities' as "Title",
        'Code list is missing'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101230'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101237'                                     "Process Record ID",
        'Entity Qualification - Regulatory Reporting ICSRs' as "Title",
        'Code list is missing'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101237'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 744'                       "Process Record ID",
        'Duplicate search workflow config' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '744'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 191'           "Process Record ID",
        'Review outcomes'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '191'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 110'           "Process Record ID",
        'Drug source'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '110'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 111'           "Process Record ID",
        'Record link types'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '111'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100929'          "Process Record ID",
        'Reason for termination' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100929'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 204'                      "Process Record ID",
        'Orphan product indication types' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '204'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 5001'              "Process Record ID",
        'REVIEW_APPROVED_REJECTED' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '5001'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101203'                                  "Process Record ID",
        'Entity Qualification 2 - QPPV/Local PV Contact' as "Title",
        'Code list is missing'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101203'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101206'                                   "Process Record ID",
        'Entity Qualification 2 - Company Staff Turnover' as "Title",
        'Code list is missing'                            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101206'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101223'                                           "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Local literature' as "Title",
        'Code list is missing'                                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101223'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101224'                                     "Process Record ID",
        'Entity Qualification 2 - Drug Safety - SmPCs PILs' as "Title",
        'Code list is missing'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101224'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101234'                               "Process Record ID",
        'Entity Qualification - Qualification Status' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101234'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101235'                          "Process Record ID",
        'Entity Qualification - Assessment Type' as "Title",
        'Code list is missing'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101235'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101239'                              "Process Record ID",
        'Entity Qualification - Previous Experience' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101239'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 193'           "Process Record ID",
        'Priority algorithms'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '193'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102565'        "Process Record ID",
        'Entity Category'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102565'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101342'         "Process Record ID",
        'Business Relationship' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101342'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101343'              "Process Record ID",
        'Entity Questionnaire Types' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101343'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101347'                               "Process Record ID",
        'Entity Qualification - Assessment Frequency' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101347'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101350'                   "Process Record ID",
        'Safety Officer Dashboard Status' as "Title",
        'Code list is missing'            as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101350'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 400'           "Process Record ID",
        'Auto-routing'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '400'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100911'              "Process Record ID",
        'Reconciliation Periodicity' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100911'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100912'                       "Process Record ID",
        'Reconciliation Responsible Function' as "Title",
        'Code list is missing'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100912'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100913'        "Process Record ID",
        'Reconciliation Type'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100913'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100914'         "Process Record ID",
        'Reconciliation Status' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100914'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102626'                             "Process Record ID",
        'Vendor Services - ODCS Number of patients' as "Title",
        'Code list is missing'                      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102626'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100534'             "Process Record ID",
        'MIR Reporter Details Type' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100534'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102484'        "Process Record ID",
        'Vendor Services'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102484'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102511'               "Process Record ID",
        'Alternative Territory Names' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102511'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 208'           "Process Record ID",
        'Worklists'            as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '208'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 211'                "Process Record ID",
        'Dataelements localization' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '211'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 212'            "Process Record ID",
        'Clinical Product Type' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '212'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101341'                            "Process Record ID",
        'Entity Qualification - Assessment Result' as "Title",
        'Code list is missing'                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101341'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100955'               "Process Record ID",
        'Agreement Reason for Review' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100955'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101345'                 "Process Record ID",
        'Reconciliation Responsibility' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101345'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101346'        "Process Record ID",
        'Respondent Types'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101346'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101348'               "Process Record ID",
        'Reason No Follow-up Attempt' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101348'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100576'        "Process Record ID",
        'MPD Ingredient Role'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100576'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100578'          "Process Record ID",
        'MPD Concentration Type' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100578'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100580'            "Process Record ID",
        'MPD Authorisation Status' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100580'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100581'        "Process Record ID",
        'MPD Term Type'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100581'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 206'           "Process Record ID",
        'Signal Assessment'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '206'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 803'                   "Process Record ID",
        'Source of assessment (China)' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '803'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 805'                    "Process Record ID",
        'YesNoUnknownNA (non-standard)' as "Title",
        'Code list is missing'          as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '805'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101204'                                     "Process Record ID",
        'Entity Qualification 2 - QPPV Risk Categorization' as "Title",
        'Code list is missing'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101204'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101207'                                     "Process Record ID",
        'Entity Qualification 2 - Organisational Structure' as "Title",
        'Code list is missing'                              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101207'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101208'                              "Process Record ID",
        'Entity Qualification 2 - PV System Changes' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101208'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101210'                                                           "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Collection of safety information' as "Title",
        'Code list is missing'                                                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101210'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101211'                                                           "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Communication of safety concerns' as "Title",
        'Code list is missing'                                                    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101211'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101213'                               "Process Record ID",
        'Entity Qualification 2 - Drug Safety - RMPs' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101213'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101219'                                            "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Local submissions' as "Title",
        'Code list is missing'                                     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101219'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101226'                               "Process Record ID",
        'Entity Qualification 2 - Number of Products' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101226'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101229'                          "Process Record ID",
        'Entity Qualification 2 - Audit History' as "Title",
        'Code list is missing'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101229'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101232'                                    "Process Record ID",
        'Entity Qualification 2 - Overall Risk Assessment' as "Title",
        'Code list is missing'                             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101232'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102428'                "Process Record ID",
        'Mechanism of Data Collection' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102428'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101201'                                        "Process Record ID",
        'Entity Qualification 2 - NonPV outsourced activities' as "Title",
        'Code list is missing'                                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101201'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101215'                                                  "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Benefit risk evaluation' as "Title",
        'Code list is missing'                                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101215'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101225'                                      "Process Record ID",
        'Entity Qualification 2 - Drug Safety - Local label' as "Title",
        'Code list is missing'                               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101225'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 630'               "Process Record ID",
        'Auto-Narrative Templates' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '630'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100586'           "Process Record ID",
        'MPD Substance Name Type' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100586'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100585'            "Process Record ID",
        'MPD Substance Group Type' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100585'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100587'        "Process Record ID",
        'Boolean type'         as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100587'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100575'        "Process Record ID",
        'MPD Substance Class'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100575'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100589'              "Process Record ID",
        'Device Registration Status' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100589'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100590'              "Process Record ID",
        'Device Risk Classification' as "Title",
        'Code list is missing'       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100590'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102570'                        "Process Record ID",
        'Entity Qualification - Vendor Status' as "Title",
        'Code list is missing'                 as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102570'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101339'               "Process Record ID",
        'Entity Qualification - PTCs' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101339'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101340'                     "Process Record ID",
        'Entity Qualification - Risk Level' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101340'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102544'                                  "Process Record ID",
        'Entity Qualification - Local Literature Search' as "Title",
        'Code list is missing'                           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102544'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 199'                "Process Record ID",
        'License application types' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '199'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 200'                       "Process Record ID",
        'License Authorization Procedures' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '200'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 201'                  "Process Record ID",
        'License Authorization Types' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '201'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100588'            "Process Record ID",
        'MPD Concentration Prefix' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100588'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 207'           "Process Record ID",
        'YESNO'                as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '207'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 741'           "Process Record ID",
        'E2B Message Type'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '741'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 186'                "Process Record ID",
        'MIR Initial Reporter Role' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '186'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101349'                     "Process Record ID",
        'Reason No Reconciliation Required' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101349'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 203'           "Process Record ID",
        'MPD Legal Basis'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '203'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 742'               "Process Record ID",
        'ICSR rule exclusion list' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '742'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 102360'                "Process Record ID",
        'Local Submission Authorities' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '102360'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 1010'                         "Process Record ID",
        'Show/Hide page regions per workflow' as "Title",
        'Code list is missing'                as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '1010'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 105'           "Process Record ID",
        'User levels'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '105'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 18780409'         "Process Record ID",
        'Impact Assessment Level' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '18780409'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 179'           "Process Record ID",
        'MIR Yes No type'      as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '179'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 180'              "Process Record ID",
        'MIR Yes No Unknown type' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '180'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 182'           "Process Record ID",
        'MIR CE Mark'          as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '182'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 161'               "Process Record ID",
        'MIR Event Classification' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '161'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 164'                "Process Record ID",
        'MIR Device Classification' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '164'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 166'                        "Process Record ID",
        'MIR Incident Event Classification' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '166'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 168'            "Process Record ID",
        'MIR Device Class IVDR' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '168'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 165'           "Process Record ID",
        'MIR Device Class MDD' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '165'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 167'           "Process Record ID",
        'MIR Device Class MDR' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '167'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 170'           "Process Record ID",
        'MIR Device Operator'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '170'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 171'           "Process Record ID",
        'MIR Device Usage'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '171'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 177'                   "Process Record ID",
        'MIR Distribution Region Type' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '177'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 185'              "Process Record ID",
        'MIR Yes No Unknown type' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '185'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 163'           "Process Record ID",
        'MIR Market Date Type' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '163'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 175'                         "Process Record ID",
        'MIR Mfr. Investigation Code Choice' as "Title",
        'Code list is missing'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '175'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 162'                       "Process Record ID",
        'MIR Incident Nomenclature system' as "Title",
        'Code list is missing'             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '162'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 184'           "Process Record ID",
        'MIR Num Based On'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '184'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100926'               "Process Record ID",
        'QA Assessment - Risk Rating' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100926'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101010'                     "Process Record ID",
        'Entity Qualification - Facilities' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101010'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101011'                                                    "Process Record ID",
        'Entity Qualification - Management of Safety Cases/Adverse Events' as "Title",
        'Code list is missing'                                             as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101011'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101012'                              "Process Record ID",
        'Entity Qualification - Qualified personnel' as "Title",
        'Code list is missing'                       as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101012'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101043'        "Process Record ID",
        'Agreement Required'   as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101043'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 174'                   "Process Record ID",
        'MIR Patient Info Code Choice' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '174'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 173'                "Process Record ID",
        'MIR Reporter Details Type' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '173'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 160'           "Process Record ID",
        'Incident Report Type' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '160'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 183'           "Process Record ID",
        'MIR Similar Variant'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '183'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 176'                        "Process Record ID",
        'MIR Similar Incidents Time Period' as "Title",
        'Code list is missing'              as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '176'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100582'        "Process Record ID",
        'MPD Auth Type'        as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100582'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 172'           "Process Record ID",
        'MIR Internal Outcome' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '172'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 178'           "Process Record ID",
        'MIR Status Reporter'  as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '178'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 192'           "Process Record ID",
        'Ethnicity'            as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '192'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100579'               "Process Record ID",
        'MPD Authorisation Procedure' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100579'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100584'           "Process Record ID",
        'MPD Name Variation Type' as "Title",
        'Code list is missing'    as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100584'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100583'        "Process Record ID",
        'MPD Product Type'     as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100583'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100956'            "Process Record ID",
        'Agreement Review outcome' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100956'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 202'               "Process Record ID",
        'License Marketing Status' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '202'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 205'                  "Process Record ID",
        'Product Concentration types' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '205'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101008'                               "Process Record ID",
        'Entity Qualification - Computerized Systems' as "Title",
        'Code list is missing'                        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101008'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101009'                                         "Process Record ID",
        'Entity Qualification - Record Retention and Archiving' as "Title",
        'Code list is missing'                                  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101009'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101013'                          "Process Record ID",
        'Entity Qualification - Sub-Contractors' as "Title",
        'Code list is missing'                   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101013'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 101014'                      "Process Record ID",
        'Entity Qualification - Company QMS' as "Title",
        'Code list is missing'               as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '101014'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 190'           "Process Record ID",
        'SQL search operators' as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '190'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 650'                   "Process Record ID",
        'Country specific state codes' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '650'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 800'                     "Process Record ID",
        'Source of ICSR reports (China)' as "Title",
        'Code list is missing'           as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '800'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 801'                "Process Record ID",
        'Report Categories (China)' as "Title",
        'Code list is missing'      as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '801'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 802'            "Process Record ID",
        'Nationalities (China)' as "Title",
        'Code list is missing'  as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '802'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 804'                   "Process Record ID",
        'Result of assessment (China)' as "Title",
        'Code list is missing'         as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '804'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 100600'            "Process Record ID",
        'Organisation Name Suffix' as "Title",
        'Code list is missing'     as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '100600'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 209'             "Process Record ID",
        'Status (Master Record)' as "Title",
        'Code list is missing'   as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '209'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 181'           "Process Record ID",
        'MIR Injury Status'    as "Title",
        'Code list is missing' as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '181'
        )
    union all
    select
        'fa fa-info fa-2x fam-circle fam-is-warning',
        'Ref ID 169'                  "Process Record ID",
        'MIR Current Device Location' as "Title",
        'Code list is missing'        as "Data problem"
    from
        dual ml
    where
        not exists (
            select
                1
            from
                gom_lv
            where
                    lv_refid = 15
                and lv_numval1 = '169'
        );

