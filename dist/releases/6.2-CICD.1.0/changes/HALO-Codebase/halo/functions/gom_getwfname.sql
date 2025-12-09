-- liquibase formatted sql
-- changeset HALO:1764246096419 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_getwfname.sql
-- sqlcl_snapshot src/database/halo/functions/gom_getwfname.sql:null:e6ebc38da730707fe88eddb23e9a7e85ec88e59b:create

create or replace function halo.gom_getwfname (
    workflow_id in number
) return char is  
------------------------------------------------ 
-- Purpose:            Returns the name of workflow 
-- Input/Output:       workflow_id: Workflow ID number 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    w_name varchar(255);
begin
    select
        wf_name
    into w_name
    from
        gom_wf
    where
        wf_id = workflow_id;

    return ( w_name );
end;
/

