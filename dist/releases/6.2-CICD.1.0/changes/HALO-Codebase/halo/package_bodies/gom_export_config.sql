-- liquibase formatted sql
-- changeset HALO:1764246173906 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_export_config.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_export_config.sql:null:687bcad58f90226e1e9c2bdec23883b911c7ee23:create

create or replace package body halo.gom_export_config as

/******************************************************************************
   NAME:       GOM_EXPORT_CONFIG
   PURPOSE:    Export of configuration to JSON format for GOM_IMPORT_CONFIG used for configuration migration of GOM_LV,GOM_WF and its child tables,
               GOM_USERGROUPS and GOM_TEMPLATES/PARAMETERS

   PARAMETERS: p_entity_id IN/json OUT            

   AUTHOR:     Dorian Habek

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/08/21  Dorian Habek     1. Created package
******************************************************************************/
    k_entity_id number := 1;

    function gom_lv_data_export return clob as

--select all columns from gom_lv, make a json object and return it

        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_LV_DATA_EXPORT', 1,
                                 'BEGIN GOM_LV_DATA_EXPORT');
        select
            json_object(
                'GOM_LV_DATA' value(
                    select
                        json_arrayagg(
                            json_object(
                                'LV_ID' value gom.lv_id,
                                        'LV_LASTCHANGED' value to_char(gom.lv_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                                        'LV_REFNAME' value gom.lv_refname,
                                        'LV_REFID' value gom.lv_refid,
                                        'LV_NUMVAL1' value gom.lv_numval1,
                                        'LV_NUMVAL2' value gom.lv_numval2,
                                        'LV_CHARVAL1' value gom.lv_charval1,
                                        'LV_CHARVAL2' value gom.lv_charval2,
                                        'LV_DATEVAL1' value gom.lv_dateval1,
                                        'LV_DATEVAL2' value gom.lv_dateval2,
                                        'LV_SORTORDER' value gom.lv_sortorder,
                                        'LV_CREATETIME' value to_char(gom.lv_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                                        'LV_CHARVAL3' value gom.lv_charval3,
                                        'LV_LIMIT_TO_PROCESS' value gom.lv_limit_to_process,
                                        'LV_LIMIT_TO_GROUP' value gom.lv_limit_to_group,
                                        'LV_FACTORYLOCKED' value gom.lv_factorylocked,
                                        'LV_NUMVAL3' value gom.lv_numval3,
                                        'LV_CHARVAL4' value gom.lv_charval4,
                                        'LV_CHARVAL5' value gom.lv_charval5,
                                        'LV_CHARVAL6' value gom.lv_charval6,
                                        'LV_CHARVAL7' value gom.lv_charval7,
                                        'LV_IS_FACTORY' value gom.lv_is_factory,
                                        'LV_REQUIREMENT' value gom.lv_requirement,
                                        'LV_NUMVAL4' value gom.lv_numval4,
                                        'LAST_MODIFIED_DATE' value to_char(gom.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'NULLIFIED_DATE' value to_char(gom.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value gom.entity_id,
                                        'ENTITY_SPECIFIC' value gom.entity_specific,
                                        'ENVIROMENT_SPECIFIC' value gom.enviroment_specific,
                                        'BLOCK_DISTRIBUTION' value gom.block_distribution,
                                        'LV_LANGUAGE_CODE' value gom.lv_language_code,
                                        'LV_CHARVAL8' value gom.lv_charval8,
                                        'LV_CHARVAL9' value gom.lv_charval9,
                                        'LV_NUMVAL5' value gom.lv_numval5,
                                        'LV_NUMVAL6' value gom.lv_numval6
                            returning clob)
                        returning clob)
                    from
                        gom_lv gom
                    where
                        gom.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_LV_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_lv_data_export;

    function gom_wf_data_export return clob as
        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_WF_DATA_EXPORT', 1,
                                 'BEGIN GOM_WF_DATA_EXPORT');
        select
            json_object(
                'GOM_WF' value(
                    select
                        json_arrayagg(
                            json_object(
                                'WF_ID' value wf.wf_id,
                                        'WF_NAME' value wf.wf_name,
                                        'WF_OWNER_ID' value wf.wf_owner_id,
                                        'WF_CREATETIME' value to_char(wf.wf_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                                        'WF_LASTCHANGED' value to_char(wf.wf_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                                        'WF_RECORDPREFIX' value wf.wf_recordprefix,
                                        'WF_COREPROCESS' value wf.wf_coreprocess,
                                        'WF_PROCESS_WORKFLOW_ALLOCATION' value wf.wf_process_workflow_allocation,
                                        'WF_KPI_LOW' value wf.wf_kpi_low,
                                        'WF_KPI_HIGH' value wf.wf_kpi_high,
                                        'WF_SORTORDER' value wf.wf_sortorder,
                                        'WF_LOCK_PROC_REC_ON_COMPLETE' value wf.wf_lock_proc_rec_on_complete,
                                        'WF_ENABLED' value wf.wf_enabled,
                                        'WF_LINK_STUDY' value wf.wf_link_study,
                                        'WF_LINK_PRODUCT' value wf.wf_link_product,
                                        'WF_LINK_ORGENTITY' value wf.wf_link_orgentity,
                                        'WF_LINK_TERRITORY' value wf.wf_link_territory,
                                        'WF_LINK_TYPE' value wf.wf_link_type,
                                        'WF_LINK_REPORTINGDESTINATION' value wf.wf_link_reportingdestination,
                                        'WF_LINK_DUEBY' value wf.wf_link_dueby,
                                        'WF_LINK_CUSTOMERCOMPLAINT' value wf.wf_link_customercomplaint,
                                        'WF_LINK_MEDINFO' value wf.wf_link_medinfo,
                                        'WF_CHILDFORM' value wf.wf_childform,
                                        'WF_LINK_ASSIGNEDTO' value wf.wf_link_assignedto,
                                        'WF_RECORD_DETAILS' value wf.wf_record_details,
                                        'WF_BASIC_INFORMATION' value wf.wf_basic_information,
                                        'WF_WORKFLOW_ACTIONS' value wf.wf_workflow_actions,
                                        'WF_CHILD_RECORDS' value wf.wf_child_records,
                                        'WF_ACCESS_FILTERS' value wf.wf_access_filters,
                                        'WF_TITLE_LABEL' value wf.wf_title_label,
                                        'WF_PRINT' value wf.wf_print,
                                        'WF_NOTIFICATIONS' value wf.wf_notifications,
                                        'WF_ORG_PERSONS' value wf.wf_org_persons,
                                        'WF_ORG_AGREEMENT_INFO' value wf.wf_org_agreement_info,
                                        'WF_ORG_REPORTING_OBLIGATIONS' value wf.wf_org_reporting_obligations,
                                        'WF_ORG_TERRITORIES' value wf.wf_org_territories,
                                        'WF_ORG_PRODUCTS' value wf.wf_org_products,
                                        'WF_ORG_ROLES' value wf.wf_org_roles,
                                        'WF_ORG_ORGANIZATION' value wf.wf_org_organization,
                                        'WF_ORG_BENCHMARKING' value wf.wf_org_benchmarking,
                                        'WF_SHOW_PRINT_HELP' value wf.wf_show_print_help,
                                        'WF_SHOW_CUSTOM_URL_HELP' value wf.wf_show_custom_url_help,
                                        'WF_ICON' value wf.wf_icon,
                                        'WF_DEFAULT_PARENT_WF' value wf.wf_default_parent_wf,
                                        'WF_DEFAULT_PARENT_WF_LABEL' value wf.wf_default_parent_wf_label,
                                        'WF_DEFAULT_CHILD_WF' value wf.wf_default_child_wf,
                                        'WF_DEFAULT_CHILD_WF_LABEL' value wf.wf_default_child_wf_label,
                                        'WF_DEFAULT_DETAILS_FORM' value wf.wf_default_details_form,
                                        'WF_DESCRIPTION' value wf.wf_description,
                                        'WF_TASK_CREATE_ROLE' value wf.wf_task_create_role,
                                        'WF_UPLOAD_TO_WORKING_ON_INIT' value wf.wf_upload_to_working_on_init,
                                        'WF_CS_THRESHOLD_HIGH' value wf.wf_cs_threshold_high,
                                        'WF_CS_THRESHOLD_LOW' value wf.wf_cs_threshold_low,
                                        'WF_TASK_CREATE_OPTIONS' value wf.wf_task_create_options,
                                        'WF_TYPE' value wf.wf_type,
                                        'WF_CORRESPONDENCE_IN' value wf.wf_correspondence_in,
                                        'WF_CORRESPONDENCE_EMAIL' value wf.wf_correspondence_email,
                                        'WF_TITLE_OVERWRITE_TAG' value wf.wf_title_overwrite_tag,
                                        'WF_DESCRIPTION_SWITCH' value wf.wf_description_switch,
                                        'WF_NOTES_SWITCH' value wf.wf_notes_switch,
                                        'WF_SUMMARY_SWITCH' value wf.wf_summary_switch,
                                        'WF_SUMMARY_ID' value wf.wf_summary_id,
                                        'WF_PRIORITY_SQL' value wf.wf_priority_sql,
                                        'WF_WORKLIST_ID' value wf.wf_worklist_id,
                                        'LAST_MODIFIED_DATE' value to_char(wf.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value wf.entity_id,
                                        'NULLIFIED_DATE' value to_char(wf.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'WF_ASSIGN_ON_CREATE' value wf.wf_assign_on_create,
                                        'BLOCK_DISTRIBUTION' value wf.block_distribution
                            returning clob)
                        returning clob)
                    from
                        gom_wf wf
                    where
                        wf.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_WF_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_data_export;

    function gom_wf_tasks_data_export return clob as
        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_WF_TASKS_DATA_EXPORT', 1,
                                 'BEGIN GOM_WF_TASKS_DATA_EXPORT');
        select
            json_object(
                'GOM_WF_TASKS' value(
                    select
                        json_arrayagg(
                            json_object(
                                'WF_TASK_ID' value wf.wf_task_id,
                                        'WF_ID' value wf.wf_id,
                                        'WF_TASK_NAME' value wf.wf_task_name,
                                        'WF_TASK_DESCRIPTION' value wf.wf_task_description,
                                        'WF_TASK_ASSIGNMENT_1' value wf.wf_task_assignment_1,
                                        'WF_TASK_ESCALATION' value wf.wf_task_escalation,
                                        'WF_TASK_ALLOW_ATTACHMENTS' value wf.wf_task_allow_attachments,
                                        'WF_TASK_ALLOW_SENDBACK' value wf.wf_task_allow_sendback,
                                        'WF_TASK_ALLOW_ROUTETOCOMPLETE' value wf.wf_task_allow_routetocomplete,
                                        'WF_TASK_DAYSALLOCATED' value wf.wf_task_daysallocated,
                                        'WF_TASK_ESCALATEDAYS' value wf.wf_task_escalatedays,
                                        'WF_TASK_CREATETIME' value to_char(wf.wf_task_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                                        'WF_TASK_LASTCHANGED' value to_char(wf.wf_task_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                                        'WF_TASK_TYPE' value wf.wf_task_type,
                                        'WF_TASK_SORTORDER' value wf.wf_task_sortorder,
                                        'WF_TASK_BOT_FUNCTION' value wf.wf_task_bot_function,
                                        'WF_TASK_LOCK_PROC_REC' value wf.wf_task_lock_proc_rec,
                                        'WF_TASK_ALLOWDATEOVERRIDE' value wf.wf_task_allowdateoverride,
                                        'WF_TASK_KPI_HIGH' value wf.wf_task_kpi_high,
                                        'WF_TASK_KPI_LOW' value wf.wf_task_kpi_low,
                                        'WF_TASK_ESCALATION_WORKFLOW' value wf.wf_task_escalation_workflow,
                                        'WF_TASK_HIDE_ON_INDIVID_ASSIGN' value wf.wf_task_hide_on_individ_assign,
                                        'WF_TASK_COMPLETION_NOTIF' value wf.wf_task_completion_notif,
                                        'WF_TASK_NOTIFYDAYS' value wf.wf_task_notifydays,
                                        'WF_NOTIFY_CREATE_USER' value wf.wf_notify_create_user,
                                        'WF_TASK_CREATION_NOTIFICATION' value wf.wf_task_creation_notification,
                                        'WF_TASK_DISABLED' value wf.wf_task_disabled,
                                        'WF_TASK_SHOW_NOTES' value wf.wf_task_show_notes,
                                        'WF_TASK_INCL_LATE_INVEST' value wf.wf_task_incl_late_invest,
                                        'WF_EXECUTE_FIELD_VALIDATIONS' value wf.wf_execute_field_validations,
                                        'WF_TASK_CONDITION' value wf.wf_task_condition,
                                        'WF_TASK_AUTOASSIGN' value wf.wf_task_autoassign,
                                        'WF_TASK_ASSIGN_OVERRIDE' value wf.wf_task_assign_override,
                                        'WF_TASK_ASSIGN_USERID' value wf.wf_task_assign_userid,
                                        'WF_TASK_ASSIGN_USERLEVEL' value wf.wf_task_assign_userlevel,
                                        'WF_TASK_BOT_FUNCTION_ADD' value wf.wf_task_bot_function_add,
                                        'LAST_MODIFIED_DATE' value to_char(wf.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value wf.entity_id,
                                        'NULLIFIED_DATE' value to_char(wf.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'BLOCK_DISTRIBUTION' value wf.block_distribution
                            returning clob)
                        returning clob)
                    from
                        gom_wf_tasks wf
                    where
                        wf.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_WF_TASKS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_tasks_data_export;

    function gom_wf_task_actions_data_export return clob as
        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_WF_TASK_ACTIONS_DATA_EXPORT', 1,
                                 'BEGIN GOM_WF_TASK_ACTIONS_DATA_EXPORT');
        select
            json_object(
                'GOM_WF_TASK_ACTIONS' value(
                    select
                        json_arrayagg(
                            json_object(
                                'ID' value wf.id,
                                        'WF_TASK_ACTION_ID' value wf.wf_task_action_id,
                                        'WF_TASK_ID' value wf.wf_task_id,
                                        'WF_TASK_ACTION_SORTORDER' value wf.wf_task_action_sortorder,
                                        'WF_TASK_ACTION_TYPE' value wf.wf_task_action_type,
                                        'WF_TASK_ACTION_REPEAT' value wf.wf_task_action_repeat,
                                        'LAST_MODIFIED_DATE' value to_char(wf.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value wf.entity_id,
                                        'NULLIFIED_DATE' value to_char(wf.nullified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'BLOCK_DISTRIBUTION' value wf.block_distribution
                            returning clob)
                        returning clob)
                    from
                        gom_wf_task_actions wf
                    where
                        wf.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_WF_TASK_ACTIONS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_task_actions_data_export;

    function gom_wf_task_notifications_data_export return clob as
        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_WF_TASK_NOTIFICATIONS_DATA_EXPORT', 1,
                                 'BEGIN GOM_WF_TASK_NOTIFICATIONS_DATA_EXPORT');
        select
            json_object(
                'GOM_WF_TASK_NOTIFICATIONS' value(
                    select
                        json_arrayagg(
                            json_object(
                                'ID' value wf.id,
                                        'WF_ID' value wf.wf_id,
                                        'WF_TASK_ID' value wf.wf_task_id,
                                        'USERGROUP_ID' value wf.usergroup_id,
                                        'NOTIFY_CREATOR' value wf.notify_creator,
                                        'NOTIFY_ASSIGNEE' value wf.notify_assignee,
                                        'WHERE_CLAUSE' value wf.where_clause,
                                        'IN_APP_NOTIFICATION' value wf.in_app_notification,
                                        'NOTIFY_ASSIGN_GROUP' value wf.notify_assign_group,
                                        'TYPE' value wf.type,
                                        'NOTIFICATION_MESSAGE' value wf.notification_message,
                                        'MAIL_SUBJECT' value wf.mail_subject,
                                        'REROUTED' value wf.rerouted,
                                        'ROUTEBACK' value wf.routeback,
                                        'LAST_MODIFIED_DATE' value to_char(wf.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value wf.entity_id,
                                        'NOTIFY_MASTER_ORG_ONLY' value wf.notify_master_org_only,
                                        'IGNORE_TASK_ROLE_ACCESS' value wf.ignore_task_role_access,
                                        'BLOCK_DISTRIBUTION' value wf.block_distribution
                            returning clob)
                        returning clob)
                    from
                        gom_wf_task_notifications wf
                    where
                        wf.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_WF_TASK_NOTIFICATIONS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_wf_task_notifications_data_export;

    function gom_usergroups_data_export return clob as

--select all columns from GOM_USERGROUPS, make a json object and return it

        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_USERGROUPS_DATA_EXPORT', 1,
                                 'BEGIN GOM_USERGROUPS_DATA_EXPORT');
        select
            json_object(
                'GOM_USERGROUPS' value(
                    select
                        json_arrayagg(
                            json_object(
                                'USERGROUP_ID' value gom.usergroup_id,
                                        'USERGROUP_NAME' value gom.usergroup_name,
                                        'USERGROUP_CREATETIME' value to_char(gom.usergroup_createtime, 'YYYY-MM-DD HH24:MI:SS'),
                                        'USERGROUP_LASTCHANGED' value to_char(gom.usergroup_lastchanged, 'YYYY-MM-DD HH24:MI:SS'),
                                        'USERGROUP_PROCESSID' value gom.usergroup_processid,
                                        'USERGROUP_LIMIT_TO_GROUP' value gom.usergroup_limit_to_group,
                                        'USERGROUP_FACTORY' value gom.usergroup_factory,
                                        'SYNC_WITH_SSO' value gom.sync_with_sso,
                                        'SYNC_WITH_SSO_GROUP_NAME' value gom.sync_with_sso_group_name,
                                        'USERGROUP_DESCRIPTION' value gom.usergroup_description,
                                        'LAST_MODIFIED_DATE' value to_char(gom.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value gom.entity_id,
                                        'NULLIFIED_DATE' value to_char(gom.nullified_date, 'YYYY-MM-DD HH24:MI:SS')
                            returning clob)
                        returning clob)
                    from
                        gom_usergroups gom
                    where
                        gom.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_USERGROUPS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_usergroups_data_export;

    function gom_templates_data_export return clob as

--select all columns from GOM_TEMPLATES, make a json object and return it  

        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_TEMPLATES_DATA_EXPORT', 1,
                                 'BEGIN GOM_TEMPLATES_DATA_EXPORT');
        select
            json_object(
                'GOM_TEMPLATES' value(
                    select
                        json_arrayagg(
                            json_object(
                                'ID' value gom.id,
                                        'FILENAME' value gom.filename,
                                        'PROCESS_ID' value gom.process_id,
                                        'WORKFLOW_ID' value gom.workflow_id,
                                        'TEMPLATE_NAME' value gom.template_name,
                                        'MODIFIED' value to_char(gom.modified, 'YYYY-MM-DD HH24:MI:SS'),
                                        'MODIFIED_BY' value gom.modified_by,
                                        'TEMPLATE' value gom.template,
                                        'TYPE_ID' value gom.type_id,
                                        'LAST_MODIFIED_DATE' value to_char(gom.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value gom.entity_id,
                                        'NULLIFIED_DATE' value to_char(gom.nullified_date, 'YYYY-MM-DD HH24:MI:SS')
                            returning clob)
                        returning clob)
                    from
                        gom_templates gom
                    where
                        gom.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_USERGROUPS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_templates_data_export;

    function gom_templates_paramaters_data_export return clob as

--select all columns from GOM_TEMPLATE_PARAMETERS, make a json object and return it  

        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_TEMPLATES_PARAMATERS_DATA_EXPORT', 1,
                                 'BEGIN GOM_TEMPLATES_PARAMATERS_DATA_EXPORT');
        select
            json_object(
                'GOM_TEMPLATE_PARAMETERS' value(
                    select
                        json_arrayagg(
                            json_object(
                                'ID' value gom.id,
                                        'TEMPLATE_ID' value gom.template_id,
                                        'TEMPLATE_PLACEHOLDER' value gom.template_placeholder,
                                        'PLACEHOLDER_TYPE' value gom.placeholder_type,
                                        'PLACEHOLDER_DATA' value gom.placeholder_data,
                                        'PLACEHOLDER_IR_REGION_ID' value gom.placeholder_ir_region_id,
                                        'PLACEHOLDER_IR_PAGE_ID' value gom.placeholder_ir_page_id,
                                        'PLACEHOLDER_IR_SAVED_REPORT' value gom.placeholder_ir_saved_report,
                                        'PLACEHOLDER_IR_PARAMETERS' value gom.placeholder_ir_parameters,
                                        'LAST_MODIFIED_DATE' value to_char(gom.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value gom.entity_id,
                                        'PLACEHOLDER_LEVEL' value gom.placeholder_level
                            returning clob)
                        returning clob)
                    from
                        gom_template_parameters gom
                    where
                        gom.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_TEMPLATES_PARAMATERS_DATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_templates_paramaters_data_export;

    function gom_lv_metadata_export return clob as

--select all columns from GOM_LV_METADATA, make a json object and return it  

        l_json clob;
    begin
        halo_db_logger.write_log('CONFIG', 'HALO', 'GOM_EXPORT_CONFIG', 'GOM_LV_METADATA_EXPORT', 1,
                                 'BEGIN GOM_LV_METADATA_EXPORT');
        select
            json_object(
                'GOM_LV_METADATA' value(
                    select
                        json_arrayagg(
                            json_object(
                                'REFID' value gom.refid,
                                        'TEXTCOL1' value gom.textcol1,
                                        'SHOWCOL1' value gom.showcol1,
                                        'TEXTCOL2' value gom.textcol2,
                                        'SHOWCOL2' value gom.showcol2,
                                        'TEXTCOL3' value gom.textcol3,
                                        'SHOWCOL3' value gom.showcol3,
                                        'TEXTCOL4' value gom.textcol4,
                                        'SHOWCOL4' value gom.showcol4,
                                        'TEXTCOL5' value gom.textcol5,
                                        'SHOWCOL5' value gom.showcol5,
                                        'TEXTCOL6' value gom.textcol6,
                                        'SHOWCOL6' value gom.showcol6,
                                        'TEXTCOL7' value gom.textcol7,
                                        'SHOWCOL7' value gom.showcol7,
                                        'TEXTCOL8' value gom.textcol8,
                                        'SHOWCOL8' value gom.showcol8,
                                        'TEXTCOL9' value gom.textcol9,
                                        'SHOWCOL9' value gom.showcol9,
                                        'TEXTCOL10' value gom.textcol10,
                                        'SHOWCOL10' value gom.showcol10,
                                        'TEXTCOL11' value gom.textcol11,
                                        'SHOWCOL11' value gom.showcol11,
                                        'TEXTCOL12' value gom.textcol12,
                                        'SHOWCOL12' value gom.showcol12,
                                        'TEXTCOL13' value gom.textcol13,
                                        'SHOWCOL13' value gom.showcol13,
                                        'LIMIT_TO_PROCESS' value gom.limit_to_process,
                                        'LIMIT_TO_GROUP' value gom.limit_to_group,
                                        'TEXTCOL14' value gom.textcol14,
                                        'SHOWCOL14' value gom.showcol14,
                                        'TEXTCOL15' value gom.textcol15,
                                        'SHOWCOL15' value gom.showcol15,
                                        'LOVCOL1' value gom.lovcol1,
                                        'LOVCOL2' value gom.lovcol2,
                                        'LOVCOL3' value gom.lovcol3,
                                        'LOVCOL4' value gom.lovcol4,
                                        'LOVCOL5' value gom.lovcol5,
                                        'LOVCOL6' value gom.lovcol6,
                                        'LOVCOL7' value gom.lovcol7,
                                        'LOVCOL8' value gom.lovcol8,
                                        'LOVCOL9' value gom.lovcol9,
                                        'LOVCOL10' value gom.lovcol10,
                                        'LOVCOL11' value gom.lovcol11,
                                        'LOVCOL12' value gom.lovcol12,
                                        'LOVCOL13' value gom.lovcol13,
                                        'LOVCOL14' value gom.lovcol14,
                                        'LOVCOL15' value gom.lovcol15,
                                        'TEXTCOL16' value gom.textcol16,
                                        'SHOWCOL16' value gom.showcol16,
                                        'LOVCOL16' value gom.lovcol16,
                                        'LAST_MODIFIED_DATE' value to_char(gom.last_modified_date, 'YYYY-MM-DD HH24:MI:SS'),
                                        'ENTITY_ID' value gom.entity_id,
                                        'TEXTCOL17' value gom.textcol17,
                                        'TEXTCOL18' value gom.textcol18,
                                        'TEXTCOL19' value gom.textcol19,
                                        'TEXTCOL20' value gom.textcol20,
                                        'TEXTCOL21' value gom.textcol21,
                                        'LOVCOL17' value gom.lovcol17,
                                        'LOVCOL18' value gom.lovcol18,
                                        'LOVCOL19' value gom.lovcol19,
                                        'LOVCOL20' value gom.lovcol20,
                                        'LOVCOL21' value gom.lovcol21,
                                        'SHOWCOL17' value gom.showcol17,
                                        'SHOWCOL18' value gom.showcol18,
                                        'SHOWCOL19' value gom.showcol19,
                                        'SHOWCOL20' value gom.showcol20,
                                        'SHOWCOL21' value gom.showcol21
                            returning clob)
                        returning clob)
                    from
                        gom_lv_metadata gom
                    where
                        gom.entity_id = k_entity_id
                )
            returning clob)
        into l_json
        from
            dual;

        return l_json;
    exception
        when others then
            halo_db_logger.write_log('CONFIG',
                                     'HALO',
                                     'GOM_EXPORT_CONFIG',
                                     'Error in FUNCTION GOM_LV_METADATA_EXPORT',
                                     4,
                                     ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end gom_lv_metadata_export;

end gom_export_config;
/

