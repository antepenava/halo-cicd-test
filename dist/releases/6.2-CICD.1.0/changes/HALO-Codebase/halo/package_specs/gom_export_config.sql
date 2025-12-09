-- liquibase formatted sql
-- changeset HALO:1764324897181 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_export_config.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_export_config.sql:null:ba71b4dfd318d70a634a2f8f779e0359e17b73b1:create

create or replace package halo.gom_export_config as 
/******************************************************************************
   NAME:       GOM_EXPORT_CONFIG
   PURPOSE:    Export of configuration to JSON format for GOM_IMPORT_CONFIG used for configuration migration of GOM_LV, GOM_LV_METADATA, GOM_WF and its child tables,
               GOM_USERGROUPS and GOM_TEMPLATES/PARAMETERS
   PARAMETERS: p_entity_id IN/json OUT

   AUTHOR:     Dorian Habek

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/08/21  Dorian Habek     1. Created package
******************************************************************************/

    function gom_lv_data_export return clob;

    function gom_wf_data_export return clob;

    function gom_wf_tasks_data_export return clob;

    function gom_wf_task_actions_data_export return clob;

    function gom_wf_task_notifications_data_export return clob;

    function gom_usergroups_data_export return clob;

    function gom_templates_data_export return clob;

    function gom_templates_paramaters_data_export return clob;

    function gom_lv_metadata_export return clob;

end gom_export_config;
/

