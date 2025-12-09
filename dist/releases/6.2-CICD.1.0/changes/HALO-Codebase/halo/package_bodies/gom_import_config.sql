-- liquibase formatted sql
-- changeset HALO:1764246178544 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_import_config.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_import_config.sql:null:28863035bc8c9f0b687e57a874106c4df8c7bec6:create

create or replace package body halo.gom_import_config as
   /******************************************************************************
      NAME:       GOM_IMPORT_CONFIG
      PURPOSE:    Import configuration from GOM_LV, GOM_LV_METADATA, GOM_WF and its child tables,
                  GOM_USERGROUPS and GOM_TEMPLATES/PARAMETERS tables using GOM_EXPORT_CONFIG package.
                  GOM_CALL_CONFIG_IMPORT_APIS procedure consists of multiple block which invoke all configuration API-s

      AUTHOR:     Dorian Habek

      Ver        Date        Author     Description
      ---------  ----------  ---------  ------------------------------------
      1.0        2024/09/13  Dorian Habek     1. Created package
   ******************************************************************************/

    procedure gom_lv_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_LV_DATA_IMPORT', 1,
                                 'BEGIN GOM_LV IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_LV_DATA_IMPORT',
                                 1,
                                 'GOM_LV_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_lv_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_LV_DATA[*]'
                    columns (
                        lv_id path '$.LV_ID',
                        lv_lastchanged path '$.LV_LASTCHANGED',
                        lv_refname path '$.LV_REFNAME',
                        lv_refid path '$.LV_REFID',
                        lv_numval1 path '$.LV_NUMVAL1',
                        lv_numval2 path '$.LV_NUMVAL2',
                        lv_charval1 path '$.LV_CHARVAL1',
                        lv_charval2 path '$.LV_CHARVAL2',
                        lv_dateval1 path '$.LV_DATEVAL1',
                        lv_dateval2 path '$.LV_DATEVAL2',
                        lv_sortorder path '$.LV_SORTORDER',
                        lv_createtime path '$.LV_CREATETIME',
                        lv_charval3 path '$.LV_CHARVAL3',
                        lv_limit_to_process path '$.LV_LIMIT_TO_PROCESS',
                        lv_limit_to_group path '$.LV_LIMIT_TO_GROUP',
                        lv_factorylocked path '$.LV_FACTORYLOCKED',
                        lv_numval3 path '$.LV_NUMVAL3',
                        lv_charval4 path '$.LV_CHARVAL4',
                        lv_charval5 path '$.LV_CHARVAL5',
                        lv_charval6 path '$.LV_CHARVAL6',
                        lv_charval7 path '$.LV_CHARVAL7',
                        lv_is_factory path '$.LV_IS_FACTORY',
                        lv_requirement path '$.LV_REQUIREMENT',
                        lv_numval4 path '$.LV_NUMVAL4',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        nullified_date path '$.NULLIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        entity_specific path '$.ENTITY_SPECIFIC',
                        enviroment_specific path '$.ENVIROMENT_SPECIFIC',
                        block_distribution path '$.BLOCK_DISTRIBUTION',
                        lv_language_code path '$.LV_LANGUAGE_CODE',
                        lv_charval8 path '$.LV_CHARVAL8',
                        lv_charval9 path '$.LV_CHARVAL9',
                        lv_numval5 path '$.LV_NUMVAL5',
                        lv_numval6 path '$.LV_NUMVAL6'
                    )
                )
        ) loop
            insert into gom_lv_load (
                lv_id,
                lv_lastchanged,
                lv_refname,
                lv_refid,
                lv_numval1,
                lv_numval2,
                lv_charval1,
                lv_charval2,
                lv_dateval1,
                lv_dateval2,
                lv_sortorder,
                lv_createtime,
                lv_charval3,
                lv_limit_to_process,
                lv_limit_to_group,
                lv_factorylocked,
                lv_numval3,
                lv_charval4,
                lv_charval5,
                lv_charval6,
                lv_charval7,
                lv_is_factory,
                lv_requirement,
                lv_numval4,
                last_modified_date,
                nullified_date,
                entity_id,
                entity_specific,
                enviroment_specific,
                block_distribution,
                lv_language_code,
                lv_charval8,
                lv_charval9,
                lv_numval5,
                lv_numval6
            ) values ( case_rec.lv_id,
                       to_timestamp(case_rec.lv_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.lv_refname,
                       case_rec.lv_refid,
                       case_rec.lv_numval1,
                       case_rec.lv_numval2,
                       case_rec.lv_charval1,
                       case_rec.lv_charval2,
                       case_rec.lv_dateval1,
                       case_rec.lv_dateval2,
                       case_rec.lv_sortorder,
                       to_timestamp(case_rec.lv_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.lv_charval3,
                       case_rec.lv_limit_to_process,
                       case_rec.lv_limit_to_group,
                       case_rec.lv_factorylocked,
                       case_rec.lv_numval3,
                       case_rec.lv_charval4,
                       case_rec.lv_charval5,
                       case_rec.lv_charval6,
                       case_rec.lv_charval7,
                       case_rec.lv_is_factory,
                       case_rec.lv_requirement,
                       case_rec.lv_numval4,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       case_rec.entity_specific,
                       case_rec.enviroment_specific,
                       nvl(case_rec.block_distribution, 0),
                       case_rec.lv_language_code,
                       case_rec.lv_charval8,
                       case_rec.lv_charval9,
                       case_rec.lv_numval5,
                       case_rec.lv_numval6 );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_LV_DATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_lv_data_import;

    procedure gom_wf_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
        l_count     number;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_WF_DATA_IMPORT', 1,
                                 'BEGIN GOM_WF_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_WF_DATA_IMPORT',
                                 1,
                                 'GOM_WF_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_wf_load;

        for case_rec in                                                                                                                                                              --import gom_wf table

         (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_WF[*]'
                    columns (
                        wf_id path '$.WF_ID',
                        wf_name path '$.WF_NAME',
                        wf_owner_id path '$.WF_OWNER_ID',
                        wf_createtime path '$.WF_CREATETIME',
                        wf_lastchanged path '$.WF_LASTCHANGED',
                        wf_recordprefix path '$.WF_RECORDPREFIX',
                        wf_coreprocess path '$.WF_COREPROCESS',
                        wf_process_workflow_allocation path '$.WF_PROCESS_WORKFLOW_ALLOCATION',
                        wf_kpi_low path '$.WF_KPI_LOW',
                        wf_kpi_high path '$.WF_KPI_HIGH',
                        wf_sortorder path '$.WF_SORTORDER',
                        wf_lock_proc_rec_on_complete path '$.WF_LOCK_PROC_REC_ON_COMPLETE',
                        wf_enabled path '$.WF_ENABLED',
                        wf_link_study path '$.WF_LINK_STUDY',
                        wf_link_product path '$.WF_LINK_PRODUCT',
                        wf_link_orgentity path '$.WF_LINK_ORGENTITY',
                        wf_link_territory path '$.WF_LINK_TERRITORY',
                        wf_link_type path '$.WF_LINK_TYPE',
                        wf_link_reportingdestination path '$.WF_LINK_REPORTINGDESTINATION',
                        wf_link_dueby path '$.WF_LINK_DUEBY',
                        wf_link_customercomplaint path '$.WF_LINK_CUSTOMERCOMPLAINT',
                        wf_link_medinfo path '$.WF_LINK_MEDINFO',
                        wf_childform path '$.WF_CHILDFORM',
                        wf_link_assignedto path '$.WF_LINK_ASSIGNEDTO',
                        wf_record_details path '$.WF_RECORD_DETAILS',
                        wf_basic_information path '$.WF_BASIC_INFORMATION',
                        wf_workflow_actions path '$.WF_WORKFLOW_ACTIONS',
                        wf_child_records path '$.WF_CHILD_RECORDS',
                        wf_access_filters path '$.WF_ACCESS_FILTERS',
                        wf_title_label path '$.WF_TITLE_LABEL',
                        wf_print path '$.WF_PRINT',
                        wf_notifications path '$.WF_NOTIFICATIONS',
                        wf_org_persons path '$.WF_ORG_PERSONS',
                        wf_org_agreement_info path '$.WF_ORG_AGREEMENT_INFO',
                        wf_org_reporting_obligations path '$.WF_ORG_REPORTING_OBLIGATIONS',
                        wf_org_territories path '$.WF_ORG_TERRITORIES',
                        wf_org_products path '$.WF_ORG_PRODUCTS',
                        wf_org_roles path '$.WF_ORG_ROLES',
                        wf_org_organization path '$.WF_ORG_ORGANIZATION',
                        wf_org_benchmarking path '$.WF_ORG_BENCHMARKING',
                        wf_show_print_help path '$.WF_SHOW_PRINT_HELP',
                        wf_show_custom_url_help path '$.WF_SHOW_CUSTOM_URL_HELP',
                        wf_icon path '$.WF_ICON',
                        wf_default_parent_wf path '$.WF_DEFAULT_PARENT_WF',
                        wf_default_parent_wf_label path '$.WF_DEFAULT_PARENT_WF_LABEL',
                        wf_default_child_wf path '$.WF_DEFAULT_CHILD_WF',
                        wf_default_child_wf_label path '$.WF_DEFAULT_CHILD_WF_LABEL',
                        wf_default_details_form path '$.WF_DEFAULT_DETAILS_FORM',
                        wf_description path '$.WF_DESCRIPTION',
                        wf_task_create_role path '$.WF_TASK_CREATE_ROLE',
                        wf_upload_to_working_on_init path '$.WF_UPLOAD_TO_WORKING_ON_INIT',
                        wf_cs_threshold_high path '$.WF_CS_THRESHOLD_HIGH',
                        wf_cs_threshold_low path '$.WF_CS_THRESHOLD_LOW',
                        wf_task_create_options path '$.WF_TASK_CREATE_OPTIONS',
                        wf_type path '$.WF_TYPE',
                        wf_correspondence_in path '$.WF_CORRESPONDENCE_IN',
                        wf_correspondence_email path '$.WF_CORRESPONDENCE_EMAIL',
                        wf_title_overwrite_tag path '$.WF_TITLE_OVERWRITE_TAG',
                        wf_description_switch path '$.WF_DESCRIPTION_SWITCH',
                        wf_notes_switch path '$.WF_NOTES_SWITCH',
                        wf_summary_switch path '$.WF_SUMMARY_SWITCH',
                        wf_summary_id path '$.WF_SUMMARY_ID',
                        wf_priority_sql path '$.WF_PRIORITY_SQL',
                        wf_worklist_id path '$.WF_WORKLIST_ID',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        nullified_date path '$.NULLIFIED_DATE',
                        wf_assign_on_create path '$.WF_ASSIGN_ON_CREATE',
                        block_distribution path '$.BLOCK_DISTRIBUTION'
                    )
                )
        ) loop
            insert into gom_wf_load (
                wf_id,
                wf_name,
                wf_owner_id,
                wf_createtime,
                wf_lastchanged,
                wf_recordprefix,
                wf_coreprocess,
                wf_process_workflow_allocation,
                wf_kpi_low,
                wf_kpi_high,
                wf_sortorder,
                wf_lock_proc_rec_on_complete,
                wf_enabled,
                wf_link_study,
                wf_link_product,
                wf_link_orgentity,
                wf_link_territory,
                wf_link_type,
                wf_link_reportingdestination,
                wf_link_dueby,
                wf_link_customercomplaint,
                wf_link_medinfo,
                wf_childform,
                wf_link_assignedto,
                wf_record_details,
                wf_basic_information,
                wf_workflow_actions,
                wf_child_records,
                wf_access_filters,
                wf_title_label,
                wf_print,
                wf_notifications,
                wf_org_persons,
                wf_org_agreement_info,
                wf_org_reporting_obligations,
                wf_org_territories,
                wf_org_products,
                wf_org_roles,
                wf_org_organization,
                wf_org_benchmarking,
                wf_show_print_help,
                wf_show_custom_url_help,
                wf_icon,
                wf_default_parent_wf,
                wf_default_parent_wf_label,
                wf_default_child_wf,
                wf_default_child_wf_label,
                wf_default_details_form,
                wf_description,
                wf_task_create_role,
                wf_upload_to_working_on_init,
                wf_cs_threshold_high,
                wf_cs_threshold_low,
                wf_task_create_options,
                wf_type,
                wf_correspondence_in,
                wf_correspondence_email,
                wf_title_overwrite_tag,
                wf_description_switch,
                wf_notes_switch,
                wf_summary_switch,
                wf_summary_id,
                wf_priority_sql,
                wf_worklist_id,
                last_modified_date,
                entity_id,
                nullified_date,
                wf_assign_on_create,
                block_distribution
            ) values ( case_rec.wf_id,
                       case_rec.wf_name,
                       case_rec.wf_owner_id,
                       to_timestamp(case_rec.wf_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                       to_timestamp(case_rec.wf_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.wf_recordprefix,
                       case_rec.wf_coreprocess,
                       case_rec.wf_process_workflow_allocation,
                       case_rec.wf_kpi_low,
                       case_rec.wf_kpi_high,
                       case_rec.wf_sortorder,
                       case_rec.wf_lock_proc_rec_on_complete,
                       case_rec.wf_enabled,
                       case_rec.wf_link_study,
                       case_rec.wf_link_product,
                       case_rec.wf_link_orgentity,
                       case_rec.wf_link_territory,
                       case_rec.wf_link_type,
                       case_rec.wf_link_reportingdestination,
                       case_rec.wf_link_dueby,
                       case_rec.wf_link_customercomplaint,
                       case_rec.wf_link_medinfo,
                       case_rec.wf_childform,
                       case_rec.wf_link_assignedto,
                       case_rec.wf_record_details,
                       case_rec.wf_basic_information,
                       case_rec.wf_workflow_actions,
                       case_rec.wf_child_records,
                       case_rec.wf_access_filters,
                       case_rec.wf_title_label,
                       case_rec.wf_print,
                       case_rec.wf_notifications,
                       case_rec.wf_org_persons,
                       case_rec.wf_org_agreement_info,
                       case_rec.wf_org_reporting_obligations,
                       case_rec.wf_org_territories,
                       case_rec.wf_org_products,
                       case_rec.wf_org_roles,
                       case_rec.wf_org_organization,
                       case_rec.wf_org_benchmarking,
                       case_rec.wf_show_print_help,
                       case_rec.wf_show_custom_url_help,
                       case_rec.wf_icon,
                       case_rec.wf_default_parent_wf,
                       case_rec.wf_default_parent_wf_label,
                       case_rec.wf_default_child_wf,
                       case_rec.wf_default_child_wf_label,
                       case_rec.wf_default_details_form,
                       case_rec.wf_description,
                       case_rec.wf_task_create_role,
                       case_rec.wf_upload_to_working_on_init,
                       case_rec.wf_cs_threshold_high,
                       case_rec.wf_cs_threshold_low,
                       case_rec.wf_task_create_options,
                       case_rec.wf_type,
                       case_rec.wf_correspondence_in,
                       case_rec.wf_correspondence_email,
                       case_rec.wf_title_overwrite_tag,
                       case_rec.wf_description_switch,
                       case_rec.wf_notes_switch,
                       case_rec.wf_summary_switch,
                       case_rec.wf_summary_id,
                       case_rec.wf_priority_sql,
                       case_rec.wf_worklist_id,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.wf_assign_on_create,
                       nvl(case_rec.block_distribution, 0) );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_WF_DATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_data_import;

    procedure gom_wf_tasks_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
        l_count     number;
   --import GOM_WF_TASKS table
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_WF_TASKS_DATA_IMPORT', 1,
                                 'BEGIN GOM_WF_TASKS_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_WF_TASKS_DATA_IMPORT',
                                 1,
                                 'GOM_WF_TASKS_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_wf_tasks_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_WF_TASKS[*]'
                    columns (
                        wf_task_id path '$.WF_TASK_ID',
                        wf_id path '$.WF_ID',
                        wf_task_name path '$.WF_TASK_NAME',
                        wf_task_description path '$.WF_TASK_DESCRIPTION',
                        wf_task_assignment_1 path '$.WF_TASK_ASSIGNMENT_1',
                        wf_task_escalation path '$.WF_TASK_ESCALATION',
                        wf_task_allow_attachments path '$.WF_TASK_ALLOW_ATTACHMENTS',
                        wf_task_allow_sendback path '$.WF_TASK_ALLOW_SENDBACK',
                        wf_task_allow_routetocomplete path '$.WF_TASK_ALLOW_ROUTETOCOMPLETE',
                        wf_task_daysallocated path '$.WF_TASK_DAYSALLOCATED',
                        wf_task_escalatedays path '$.WF_TASK_ESCALATEDAYS',
                        wf_task_createtime path '$.WF_TASK_CREATETIME',
                        wf_task_lastchanged path '$.WF_TASK_LASTCHANGED',
                        wf_task_type path '$.WF_TASK_TYPE',
                        wf_task_sortorder path '$.WF_TASK_SORTORDER',
                        wf_task_bot_function path '$.WF_TASK_BOT_FUNCTION',
                        wf_task_lock_proc_rec path '$.WF_TASK_LOCK_PROC_REC',
                        wf_task_allowdateoverride path '$.WF_TASK_ALLOWDATEOVERRIDE',
                        wf_task_kpi_high path '$.WF_TASK_KPI_HIGH',
                        wf_task_kpi_low path '$.WF_TASK_KPI_LOW',
                        wf_task_escalation_workflow path '$.WF_TASK_ESCALATION_WORKFLOW',
                        wf_task_hide_on_individ_assign path '$.WF_TASK_HIDE_ON_INDIVID_ASSIGN',
                        wf_task_completion_notif path '$.WF_TASK_COMPLETION_NOTIF',
                        wf_task_notifydays path '$.WF_TASK_NOTIFYDAYS',
                        wf_notify_create_user path '$.WF_NOTIFY_CREATE_USER',
                        wf_task_creation_notification path '$.WF_TASK_CREATION_NOTIFICATION',
                        wf_task_disabled path '$.WF_TASK_DISABLED',
                        wf_task_show_notes path '$.WF_TASK_SHOW_NOTES',
                        wf_task_incl_late_invest path '$.WF_TASK_INCL_LATE_INVEST',
                        wf_execute_field_validations path '$.WF_EXECUTE_FIELD_VALIDATIONS',
                        wf_task_condition path '$.WF_TASK_CONDITION',
                        wf_task_autoassign path '$.WF_TASK_AUTOASSIGN',
                        wf_task_assign_override path '$.WF_TASK_ASSIGN_OVERRIDE',
                        wf_task_assign_userid path '$.WF_TASK_ASSIGN_USERID',
                        wf_task_assign_userlevel path '$.WF_TASK_ASSIGN_USERLEVEL',
                        wf_task_bot_function_add path '$.WF_TASK_BOT_FUNCTION_ADD',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        nullified_date path '$.NULLIFIED_DATE',
                        block_distribution path '$.BLOCK_DISTRIBUTION'
                    )
                )
        ) loop
            insert into gom_wf_tasks_load (
                wf_task_id,
                wf_id,
                wf_task_name,
                wf_task_description,
                wf_task_assignment_1,
                wf_task_escalation,
                wf_task_allow_attachments,
                wf_task_allow_sendback,
                wf_task_allow_routetocomplete,
                wf_task_daysallocated,
                wf_task_escalatedays,
                wf_task_createtime,
                wf_task_lastchanged,
                wf_task_type,
                wf_task_sortorder,
                wf_task_bot_function,
                wf_task_lock_proc_rec,
                wf_task_allowdateoverride,
                wf_task_kpi_high,
                wf_task_kpi_low,
                wf_task_escalation_workflow,
                wf_task_hide_on_individ_assign,
                wf_task_completion_notif,
                wf_task_notifydays,
                wf_notify_create_user,
                wf_task_creation_notification,
                wf_task_disabled,
                wf_task_show_notes,
                wf_task_incl_late_invest,
                wf_execute_field_validations,
                wf_task_condition,
                wf_task_autoassign,
                wf_task_assign_override,
                wf_task_assign_userid,
                wf_task_assign_userlevel,
                wf_task_bot_function_add,
                last_modified_date,
                entity_id,
                nullified_date,
                block_distribution
            ) values ( case_rec.wf_task_id,
                       case_rec.wf_id,
                       case_rec.wf_task_name,
                       case_rec.wf_task_description,
                       case_rec.wf_task_assignment_1,
                       case_rec.wf_task_escalation,
                       case_rec.wf_task_allow_attachments,
                       case_rec.wf_task_allow_sendback,
                       case_rec.wf_task_allow_routetocomplete,
                       case_rec.wf_task_daysallocated,
                       case_rec.wf_task_escalatedays,
                       to_timestamp(case_rec.wf_task_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                       to_timestamp(case_rec.wf_task_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.wf_task_type,
                       case_rec.wf_task_sortorder,
                       case_rec.wf_task_bot_function,
                       case_rec.wf_task_lock_proc_rec,
                       case_rec.wf_task_allowdateoverride,
                       case_rec.wf_task_kpi_high,
                       case_rec.wf_task_kpi_low,
                       case_rec.wf_task_escalation_workflow,
                       case_rec.wf_task_hide_on_individ_assign,
                       case_rec.wf_task_completion_notif,
                       case_rec.wf_task_notifydays,
                       case_rec.wf_notify_create_user,
                       case_rec.wf_task_creation_notification,
                       case_rec.wf_task_disabled,
                       case_rec.wf_task_show_notes,
                       case_rec.wf_task_incl_late_invest,
                       case_rec.wf_execute_field_validations,
                       case_rec.wf_task_condition,
                       case_rec.wf_task_autoassign,
                       case_rec.wf_task_assign_override,
                       case_rec.wf_task_assign_userid,
                       case_rec.wf_task_assign_userlevel,
                       case_rec.wf_task_bot_function_add,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       nvl(case_rec.block_distribution, 0) );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in  GOM_WF_TASKS_DATA_IMPORT ',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_tasks_data_import;

    procedure gom_wf_task_actions_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
   --import GOM_WF_TASK_ACTIONS table
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_WF_TASK_ACTIONS_DATA_IMPORT', 1,
                                 'BEGIN GOM_WF_TASK_ACTIONS_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_WF_TASK_ACTIONS_DATA_IMPORT',
                                 1,
                                 'GOM_WF_TASK_ACTIONS_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_wf_task_actions_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_WF_TASK_ACTIONS[*]'
                    columns (
                        id path '$.ID',
                        wf_task_action_id path '$.WF_TASK_ACTION_ID',
                        wf_task_id path '$.WF_TASK_ID',
                        wf_task_action_sortorder path '$.WF_TASK_ACTION_SORTORDER',
                        wf_task_action_type path '$.WF_TASK_ACTION_TYPE',
                        wf_task_action_repeat path '$.WF_TASK_ACTION_REPEAT',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        nullified_date path '$.NULLIFIED_DATE',
                        block_distribution path '$.BLOCK_DISTRIBUTION'
                    )
                )
        ) loop
            insert into gom_wf_task_actions_load (
                id,
                wf_task_action_id,
                wf_task_id,
                wf_task_action_sortorder,
                wf_task_action_type,
                wf_task_action_repeat,
                last_modified_date,
                entity_id,
                nullified_date,
                block_distribution
            ) values ( case_rec.id,
                       case_rec.wf_task_action_id,
                       case_rec.wf_task_id,
                       case_rec.wf_task_action_sortorder,
                       case_rec.wf_task_action_type,
                       case_rec.wf_task_action_repeat,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       nvl(case_rec.block_distribution, 0) );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in  GOM_WF_TASK_ACTIONS_DATA_IMPORT import block',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_task_actions_data_import;

    procedure gom_wf_task_notification_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
        l_count     number;
   --import GOM_WF_TASK_NOTIFICATION
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_WF_TASK_NOTIFICATION_DATA_IMPORT', 1,
                                 'BEGIN GOM_WF_TASK_NOTIFICATION_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_WF_TASK_NOTIFICATION_DATA_IMPORT',
                                 1,
                                 'GOM_WF_TASK_NOTIFICATION_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_wf_task_notifications_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_WF_TASK_NOTIFICATIONS[*]'
                    columns (
                        id path '$.ID',
                        wf_id path '$.WF_ID',
                        wf_task_id path '$.WF_TASK_ID',
                        usergroup_id path '$.USERGROUP_ID',
                        notify_creator path '$.NOTIFY_CREATOR',
                        notify_assignee path '$.NOTIFY_ASSIGNEE',
                        where_clause path '$.WHERE_CLAUSE',
                        in_app_notification path '$.IN_APP_NOTIFICATION',
                        notify_assign_group path '$.NOTIFY_ASSIGN_GROUP',
                        type path '$.TYPE',
                        notification_message path '$.NOTIFICATION_MESSAGE',
                        mail_subject path '$.MAIL_SUBJECT',
                        rerouted path '$.REROUTED',
                        routeback path '$.ROUTEBACK',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        notify_master_org_only path '$.NOTIFY_MASTER_ORG_ONLY',
                        ignore_task_role_access path '$.TIGNORE_TASK_ROLE_ACCESSYPE',
                        block_distribution path '$.BLOCK_DISTRIBUTION'
                    )
                )
        ) loop
            insert into gom_wf_task_notifications_load (
                id,
                wf_id,
                wf_task_id,
                usergroup_id,
                notify_creator,
                notify_assignee,
                where_clause,
                in_app_notification,
                notify_assign_group,
                type,
                notification_message,
                mail_subject,
                rerouted,
                routeback,
                last_modified_date,
                entity_id,
                notify_master_org_only,
                ignore_task_role_access,
                block_distribution
            ) values ( case_rec.id,
                       case_rec.wf_id,
                       case_rec.wf_task_id,
                       case_rec.usergroup_id,
                       case_rec.notify_creator,
                       case_rec.notify_assignee,
                       case_rec.where_clause,
                       case_rec.in_app_notification,
                       case_rec.notify_assign_group,
                       case_rec.type,
                       case_rec.notification_message,
                       case_rec.mail_subject,
                       case_rec.rerouted,
                       case_rec.routeback,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       case_rec.notify_master_org_only,
                       case_rec.ignore_task_role_access,
                       nvl(case_rec.block_distribution, 0) );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in  GOM_WF_TASK_NOTIFICATION_DATA_IMPORT import block',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_task_notification_data_import;

    procedure gom_usergroups_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_USERGROUPS_DATA_IMPORT', 1,
                                 'BEGIN GOM_USERGROUPS_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_USERGROUPS_DATA_IMPORT',
                                 1,
                                 'GOM_USERGROUPS_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_usergroups_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_USERGROUPS[*]'
                    columns (
                        usergroup_id path '$.USERGROUP_ID',
                        usergroup_name path '$.USERGROUP_NAME',
                        usergroup_createtime path '$.USERGROUP_CREATETIME',
                        usergroup_lastchanged path '$.USERGROUP_LASTCHANGED',
                        usergroup_processid path '$.USERGROUP_PROCESSID',
                        usergroup_limit_to_group path '$.USERGROUP_LIMIT_TO_GROUP',
                        usergroup_factory path '$.USERGROUP_FACTORY',
                        sync_with_sso path '$.SYNC_WITH_SSO',
                        sync_with_sso_group_name path '$.SYNC_WITH_SSO_GROUP_NAME',
                        usergroup_description path '$.USERGROUP_DESCRIPTION',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        nullified_date path '$.NULLIFIED_DATE'
                    )
                )
        ) loop
            insert into gom_usergroups_load (
                usergroup_id,
                usergroup_name,
                usergroup_createtime,
                usergroup_lastchanged,
                usergroup_processid,
                usergroup_limit_to_group,
                usergroup_factory,
                sync_with_sso,
                sync_with_sso_group_name,
                usergroup_description,
                last_modified_date,
                entity_id,
                nullified_date
            ) values ( case_rec.usergroup_id,
                       case_rec.usergroup_name,
                       to_timestamp(case_rec.usergroup_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                       to_timestamp(case_rec.usergroup_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.usergroup_processid,
                       case_rec.usergroup_limit_to_group,
                       case_rec.usergroup_factory,
                       case_rec.sync_with_sso,
                       case_rec.sync_with_sso_group_name,
                       case_rec.usergroup_description,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS') );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_USERGROUPS_DATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_usergroups_data_import;

    procedure gom_templates_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_TEMPLATES_DATA_IMPORT', 1,
                                 'BEGIN GOM_TEMPLATES_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_TEMPLATES_DATA_IMPORT',
                                 1,
                                 'GOM_TEMPLATES_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_templates_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_TEMPLATES[*]'
                    columns (
                        id path '$.ID',
                        filename path '$.FILENAME',
                        process_id path '$.PROCESS_ID',
                        workflow_id path '$.WORKFLOW_ID',
                        template_name path '$.TEMPLATE_NAME',
                        modified path '$.MODIFIED',
                        modified_by path '$.MODIFIED_BY',
                        template path '$.TEMPLATE',
                        type_id path '$.TYPE_ID',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        nullified_date path '$.NULLIFIED_DATE'
                    )
                )
        ) loop
            insert into gom_templates_load (
                id,
                filename,
                process_id,
                workflow_id,
                template_name,
                modified,
                modified_by,
                template,
                type_id,
                last_modified_date,
                entity_id,
                nullified_date
            ) values ( case_rec.id,
                       case_rec.filename,
                       case_rec.process_id,
                       case_rec.workflow_id,
                       case_rec.template_name,
                       to_timestamp(case_rec.modified, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.modified_by,
                       case_rec.template,
                       case_rec.type_id,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       to_timestamp(case_rec.nullified_date, 'YYYY-MM-DD HH24:MI:SS') );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_TEMPLATES_DATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_templates_data_import;

    procedure gom_templates_paramaters_data_import (
        p_json_text in clob
    ) as
        l_json_text clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_TEMPLATES_PARAMATERS_DATA_IMPORT', 1,
                                 'BEGIN GOM_TEMPLATES_PARAMATERS_DATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_TEMPLATES_PARAMATERS_DATA_IMPORT',
                                 1,
                                 'GOM_TEMPLATES_PARAMATERS_DATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_template_parameters_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_TEMPLATE_PARAMETERS[*]'
                    columns (
                        id path '$.ID',
                        template_id path '$.TEMPLATE_ID',
                        template_placeholder path '$.TEMPLATE_PLACEHOLDER',
                        placeholder_type path '$.PLACEHOLDER_TYPE',
                        placeholder_data path '$.PLACEHOLDER_DATA',
                        placeholder_ir_region_id path '$.PLACEHOLDER_IR_REGION_ID',
                        placeholder_ir_page_id path '$.PLACEHOLDER_IR_PAGE_ID',
                        placeholder_ir_saved_report path '$.PLACEHOLDER_IR_SAVED_REPORT',
                        placeholder_ir_parameters path '$.PLACEHOLDER_IR_PARAMETERS',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        placeholder_level path '$.PLACEHOLDER_LEVEL'
                    )
                )
        ) loop
            insert into gom_template_parameters_load (
                id,
                template_id,
                template_placeholder,
                placeholder_type,
                placeholder_data,
                placeholder_ir_region_id,
                placeholder_ir_page_id,
                placeholder_ir_saved_report,
                placeholder_ir_parameters,
                last_modified_date,
                entity_id,
                placeholder_level
            ) values ( case_rec.id,
                       case_rec.template_id,
                       case_rec.template_placeholder,
                       case_rec.placeholder_type,
                       case_rec.placeholder_data,
                       case_rec.placeholder_ir_region_id,
                       case_rec.placeholder_ir_page_id,
                       case_rec.placeholder_ir_saved_report,
                       case_rec.placeholder_ir_parameters,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       case_rec.placeholder_level );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_TEMPLATES_PARAMATERS_DATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_templates_paramaters_data_import;

    procedure gom_lv_metadata_import (
        p_json_text in clob
    ) as                                                                                                                             --withour refid
        l_json_text clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_LV_METADATA_IMPORT', 1,
                                 'BEGIN GOM_LV_METADATA_IMPORT');
        l_json_text := p_json_text;
        halo_db_logger.write_log('CONFIG',
                                 'HALO',
                                 'GOM_IMPORT_CONFIG',
                                 'GOM_LV_METADATA_IMPORT',
                                 1,
                                 'GOM_LV_METADATA_IMPORT Json: '
                                 || substr(l_json_text, 1, 2000));

        delete from gom_lv_metadata_load;

        for case_rec in (
            select
                *
            from
                json_table ( l_json_text, '$.GOM_LV_METADATA[*]'
                    columns (
                        refid path '$.REFID',
                        textcol1 path '$.TEXTCOL1',
                        showcol1 path '$.SHOWCOL1',
                        textcol2 path '$.TEXTCOL2',
                        showcol2 path '$.SHOWCOL2',
                        textcol3 path '$.TEXTCOL3',
                        showcol3 path '$.SHOWCOL3',
                        textcol4 path '$.TEXTCOL4',
                        showcol4 path '$.SHOWCOL4',
                        textcol5 path '$.TEXTCOL5',
                        showcol5 path '$.SHOWCOL5',
                        textcol6 path '$.TEXTCOL6',
                        showcol6 path '$.SHOWCOL6',
                        textcol7 path '$.TEXTCOL7',
                        showcol7 path '$.SHOWCOL7',
                        textcol8 path '$.TEXTCOL8',
                        showcol8 path '$.SHOWCOL8',
                        textcol9 path '$.TEXTCOL9',
                        showcol9 path '$.SHOWCOL9',
                        textcol10 path '$.TEXTCOL10',
                        showcol10 path '$.SHOWCOL10',
                        textcol11 path '$.TEXTCOL11',
                        showcol11 path '$.SHOWCOL11',
                        textcol12 path '$.TEXTCOL12',
                        showcol12 path '$.SHOWCOL12',
                        textcol13 path '$.TEXTCOL13',
                        showcol13 path '$.SHOWCOL13',
                        limit_to_process path '$.LIMIT_TO_PROCESS',
                        limit_to_group path '$.LIMIT_TO_GROUP',
                        textcol14 path '$.TEXTCOL14',
                        showcol14 path '$.SHOWCOL14',
                        textcol15 path '$.TEXTCOL15',
                        showcol15 path '$.SHOWCOL15',
                        lovcol1 path '$.LOVCOL1',
                        lovcol2 path '$.LOVCOL2',
                        lovcol3 path '$.LOVCOL3',
                        lovcol4 path '$.LOVCOL4',
                        lovcol5 path '$.LOVCOL5',
                        lovcol6 path '$.LOVCOL6',
                        lovcol7 path '$.LOVCOL7',
                        lovcol8 path '$.LOVCOL8',
                        lovcol9 path '$.LOVCOL9',
                        lovcol10 path '$.LOVCOL10',
                        lovcol11 path '$.LOVCOL11',
                        lovcol12 path '$.LOVCOL12',
                        lovcol13 path '$.LOVCOL13',
                        lovcol14 path '$.LOVCOL14',
                        lovcol15 path '$.LOVCOL15',
                        textcol16 path '$.TEXTCOL16',
                        showcol16 path '$.SHOWCOL16',
                        lovcol16 path '$.LOVCOL16',
                        last_modified_date path '$.LAST_MODIFIED_DATE',
                        entity_id path '$.ENTITY_ID',
                        textcol17 path '$.TEXTCOL17',
                        textcol18 path '$.TEXTCOL18',
                        textcol19 path '$.TEXTCOL19',
                        textcol20 path '$.TEXTCOL20',
                        textcol21 path '$.TEXTCOL21',
                        lovcol17 path '$.LOVCOL17',
                        lovcol18 path '$.LOVCOL18',
                        lovcol19 path '$.LOVCOL19',
                        lovcol20 path '$.LOVCOL20',
                        lovcol21 path '$.LOVCOL21',
                        showcol17 path '$.SHOWCOL17',
                        showcol18 path '$.SHOWCOL18',
                        showcol19 path '$.SHOWCOL19',
                        showcol20 path '$.SHOWCOL20',
                        showcol21 path '$.SHOWCOL21'
                    )
                )
        ) loop
            insert into gom_lv_metadata_load (
                refid,
                textcol1,
                showcol1,
                textcol2,
                showcol2,
                textcol3,
                showcol3,
                textcol4,
                showcol4,
                textcol5,
                showcol5,
                textcol6,
                showcol6,
                textcol7,
                showcol7,
                textcol8,
                showcol8,
                textcol9,
                showcol9,
                textcol10,
                showcol10,
                textcol11,
                showcol11,
                textcol12,
                showcol12,
                textcol13,
                showcol13,
                limit_to_process,
                limit_to_group,
                textcol14,
                showcol14,
                textcol15,
                showcol15,
                lovcol1,
                lovcol2,
                lovcol3,
                lovcol4,
                lovcol5,
                lovcol6,
                lovcol7,
                lovcol8,
                lovcol9,
                lovcol10,
                lovcol11,
                lovcol12,
                lovcol13,
                lovcol14,
                lovcol15,
                textcol16,
                showcol16,
                lovcol16,
                last_modified_date,
                entity_id,
                textcol17,
                textcol18,
                textcol19,
                textcol20,
                textcol21,
                lovcol17,
                lovcol18,
                lovcol19,
                lovcol20,
                lovcol21,
                showcol17,
                showcol18,
                showcol19,
                showcol20,
                showcol21
            ) values ( case_rec.refid,
                       case_rec.textcol1,
                       case_rec.showcol1,
                       case_rec.textcol2,
                       case_rec.showcol2,
                       case_rec.textcol3,
                       case_rec.showcol3,
                       case_rec.textcol4,
                       case_rec.showcol4,
                       case_rec.textcol5,
                       case_rec.showcol5,
                       case_rec.textcol6,
                       case_rec.showcol6,
                       case_rec.textcol7,
                       case_rec.showcol7,
                       case_rec.textcol8,
                       case_rec.showcol8,
                       case_rec.textcol9,
                       case_rec.showcol9,
                       case_rec.textcol10,
                       case_rec.showcol10,
                       case_rec.textcol11,
                       case_rec.showcol11,
                       case_rec.textcol12,
                       case_rec.showcol12,
                       case_rec.textcol13,
                       case_rec.showcol13,
                       case_rec.limit_to_process,
                       case_rec.limit_to_group,
                       case_rec.textcol14,
                       case_rec.showcol14,
                       case_rec.textcol15,
                       case_rec.showcol15,
                       case_rec.lovcol1,
                       case_rec.lovcol2,
                       case_rec.lovcol3,
                       case_rec.lovcol4,
                       case_rec.lovcol5,
                       case_rec.lovcol6,
                       case_rec.lovcol7,
                       case_rec.lovcol8,
                       case_rec.lovcol9,
                       case_rec.lovcol10,
                       case_rec.lovcol11,
                       case_rec.lovcol12,
                       case_rec.lovcol13,
                       case_rec.lovcol14,
                       case_rec.lovcol15,
                       case_rec.textcol16,
                       case_rec.showcol16,
                       case_rec.lovcol16,
                       to_timestamp(case_rec.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                       case_rec.entity_id,
                       case_rec.textcol17,
                       case_rec.textcol18,
                       case_rec.textcol19,
                       case_rec.textcol20,
                       case_rec.textcol21,
                       case_rec.lovcol17,
                       case_rec.lovcol18,
                       case_rec.lovcol19,
                       case_rec.lovcol20,
                       case_rec.lovcol21,
                       case_rec.showcol17,
                       case_rec.showcol18,
                       case_rec.showcol19,
                       case_rec.showcol20,
                       case_rec.showcol21 );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_LV_METADATA_IMPORT',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_lv_metadata_import;

   --MAIN PROCEDURE TO INVOKE ALL API CALLS FOR CONFIG MIGRATION
    procedure gom_call_config_import_apis as

        l_url_source        varchar2(1000) := ( gom_get_common_profile_value('Config migration source', 'URL') );
        l_gom_lv            varchar2(1000) := l_url_source || 'halo/config migration/gom_lv_export';
        l_gom_wf            varchar2(1000) := l_url_source || 'halo/config migration/gom_wf_export';
        l_gom_wf_task       varchar2(1000) := l_url_source || 'halo/config migration/gom_wf_tasks_export';
        l_gom_wf_task_act   varchar2(1000) := l_url_source || 'halo/config migration/gom_wf_task_actions_export';
        l_gom_wf_task_notif varchar2(1000) := l_url_source || 'halo/config migration/gom_wf_task_notif_export';
        l_gom_userg         varchar2(1000) := l_url_source || 'halo/config migration/gom_usergroups_export';
        l_gom_templ         varchar2(1000) := l_url_source || 'halo/config migration/gom_templates_export';
        l_gom_templpar      varchar2(1000) := l_url_source || 'halo/config migration/gom_temp_param_export';
        l_gom_meta          varchar2(1000) := l_url_source || 'halo/config migration/gom_lv_metadata_export';
        l_key               varchar2(1000) := gom_decrypt(gom_get_common_profile_value('Config migration key', 'API_KEY'));  -- this needs to be changed based on from what enviroment you get config
        api_key             varchar2(1000) := l_key;
        l_response          clob;
        l_body              clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                 'BEGIN GOM_CALL_CONFIG_IMPORT_APIS');

      --BEGIN API CALL FOR GOM_LV_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_LV_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_lv,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_lv_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_LV_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_WF_DATA_IMPORT

        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_WF_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_wf,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_wf_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_WF_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_WF_TASKS_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_WF_TASKS_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_wf_task,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_wf_tasks_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_WF_TASKS_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_WF_TASK_ACTIONS_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_WF_TASK_ACTIONS_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_wf_task_act,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_wf_task_actions_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_WF_TASK_ACTIONS_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_WF_TASK_NOTIFICATION_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_WF_TASK_NOTIFICATION_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_wf_task_notif,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_wf_task_notification_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_WF_TASK_NOTIFICATION_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_USERGROUPS_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_USERGROUPS_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_userg,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_usergroups_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_USERGROUPS_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_TEMPLATES_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_TEMPLATES_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_templ,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_templates_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_TEMPLATES_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_TEMPLATES_PARAMATERS_DATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_TEMPLATES_PARAMATERS_DATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_templpar,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_templates_paramaters_data_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_TEMPLATES_PARAMATERS_DATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

      --BEGIN API CALL FOR GOM_LV_METADATA_IMPORT
        begin
            halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_IMPORT_CONFIG', 'GOM_CALL_CONFIG_IMPORT_APIS', 1,
                                     'BEGIN GOM_LV_METADATA_IMPORT API CALL');
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := api_key;
            apex_web_service.g_request_headers(2).name := 'User-Agent';
            apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
            l_response := apex_web_service.make_rest_request(
                p_url         => l_gom_meta,
                p_body        => null,
                p_http_method => 'POST'
            );

            l_body := l_response;
            gom_import_config.gom_lv_metadata_import(l_body);
        exception
            when others then
                halo_db_logger.write_log('CONFIG',
                                         'HALO',
                                         'GOM_IMPORT_CONFIG',
                                         'Error in GOM_LV_METADATA_IMPORT API CALL',
                                         4,
                                         ' EXCEPTION: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_IMPORT_CONFIG',
                                     'Error in procedure GOM_CALL_CONFIG_IMPORT_APIS',
                                     4,
                                     ' EXCEPTION: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_call_config_import_apis;

end gom_import_config;
/

