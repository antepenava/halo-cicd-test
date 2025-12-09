-- liquibase formatted sql
-- changeset HALO:1764246439292 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_case_assignment.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_case_assignment.sql:null:d5de79ee4521f054351e2da2275bd877981edabc:create

create or replace package halo.gom_case_assignment as
    procedure auto_assign_cases (
        p_workflow_id in varchar2 default null,
        p_master_id   in number default null
    );

    function get_user_assigned_cases (
        p_user_login_id varchar2
    ) return number;

    function get_user_allocation_setting (
        p_user_login_id varchar2
    ) return number;

    function get_user_allocation_setting_gui (
        p_user_login_id varchar2
    ) return varchar2;

    function get_curr_user_assigned_tasks_count_gui (
        p_user_login_id varchar2
    ) return varchar2;

    function get_curr_user_24h_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2;

    function get_curr_user_7d_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2;

    function get_curr_user_30d_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2;

    function get_user_completed_case_count (
        p_user_login_id varchar2,
        p_days          in number default 1
    ) return number;

end;
/

