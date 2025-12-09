-- liquibase formatted sql
-- changeset HALODB:1764246821747 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\config_load.sql
-- sqlcl_snapshot src/database/halodb/package_specs/config_load.sql:null:520a9f9d083f3c629f2a6314a49918d26bb3b59f:create

create or replace package halodb.config_load is
/******************************************************************************
   NAME:       CONFIG_LOAD
   PURPOSE:    Manage import of config from load tables to the respective live table based on config flags and constants set in this package
   AUTHOR:     Vedran Katusic

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023/10/19  VK     1. Created this package
******************************************************************************/

   --CORE CONFIG
    k_do_gom_lv constant boolean := true;
    k_do_gom_lv_sysconfig constant boolean := true;

   --Workflow config 
    k_do_wf constant boolean := true;

   --Template config
    k_do_template constant boolean := true;
    k_do_usergroups constant boolean := true;
    k_do_tenants constant boolean := false;
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'CONFIG_LOAD';
    procedure do_gom_lv_metadata;

    procedure do_gom_lv_other;

    procedure do_gom_lv_system;

    procedure do_gom_wf;

    procedure do_gom_wf_tasks;

    procedure do_gom_wf_task_actions;

    procedure do_gom_wf_task_notifications;

    procedure do_gom_templates;

    procedure do_gom_template_parameters;

    procedure do_gom_usergroups;

    procedure do_system_config_single_tenants (
        p_entity_id in number
    );

    procedure do_all_tenants;

    procedure do_codelists_single (
        p_entity_id in number
    );

    procedure do_all;

    procedure truncate_all;

    procedure reset_sequnces;

end config_load;
/

