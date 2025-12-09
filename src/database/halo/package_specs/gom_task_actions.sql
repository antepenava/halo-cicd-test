create or replace package halo.gom_task_actions as /******************************************************************************
   NAME:       GOM_TASK_ACTIONS
   PURPOSE:    Import/export of task actions. Called via API
   AUTHOR:     Dorian Habek
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/06/27  DH     1. Created this package
******************************************************************************/

    function export_task_action (
        p_sdb_num in varchar2
    ) return clob;

    procedure import_task_actions (
        p_case_num in varchar2
    );

end gom_task_actions;
/


-- sqlcl_snapshot {"hash":"b0592ae8ab174eecb6afec2ddfc5a47aedb68e5b","type":"PACKAGE_SPEC","name":"GOM_TASK_ACTIONS","schemaName":"HALO","sxml":""}