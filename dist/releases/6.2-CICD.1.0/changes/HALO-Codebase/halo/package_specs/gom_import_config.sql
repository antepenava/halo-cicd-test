-- liquibase formatted sql
-- changeset HALO:1764246439792 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_import_config.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_import_config.sql:null:40289848a3e82c486c952965a1c4f111176111de:create

create or replace package halo.gom_import_config as /******************************************************************************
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
    );

    procedure gom_wf_data_import (
        p_json_text in clob
    );

    procedure gom_wf_tasks_data_import (
        p_json_text in clob
    );

    procedure gom_wf_task_actions_data_import (
        p_json_text in clob
    );

    procedure gom_wf_task_notification_data_import (
        p_json_text in clob
    );

    procedure gom_usergroups_data_import (
        p_json_text in clob
    );

    procedure gom_templates_data_import (
        p_json_text in clob
    );

    procedure gom_templates_paramaters_data_import (
        p_json_text in clob
    );

    procedure gom_lv_metadata_import (
        p_json_text in clob
    );

    procedure gom_call_config_import_apis;

end gom_import_config;
/

