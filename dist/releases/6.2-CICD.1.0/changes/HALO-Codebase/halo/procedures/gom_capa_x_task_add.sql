-- liquibase formatted sql
-- changeset HALO:1764246461834 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_capa_x_task_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_capa_x_task_add.sql:null:5bd254214fe05f6e37b9e25e6094ae73411d6a59:create

create or replace procedure halo.gom_capa_x_task_add (
    p_task_id in number,
    p_capa_id in number
) is 
------------------------------------------------ 
-- Purpose:           Create a link between a Capa and a Workflow Task 
-- Input/Output:      p_task_id: Workflow task ID 
--                    p_capa_id: Capa ID 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_capa_revision number;
begin
    p_capa_revision := gom_current_prec_revision(p_capa_id);
    insert into gom_capa_x_task (
        cxt_capaid,
        cxt_taskid,
        capa_revision
    ) values ( p_capa_id,
               p_task_id,
               p_capa_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

