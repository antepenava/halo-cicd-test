-- liquibase formatted sql
-- changeset HALO:1764246554404 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_update_type.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_update_type.sql:null:72c2962cc265c718d37e53352eb4e17c39c0b722:create

create or replace procedure halo.gom_update_type (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Updates the record type to 100281 (Unknown) 
-- Input/Output:       p_master_id: The ID of the workflow task instance where the action should be created 
-- Changes:            1.0, 2020-06-22 Created (MHP) 
--                     DEVELOPMENT - NOT YET IN USE 
------------------------------------------------  

    v_master_id   number := gom_get_instance_master_id(p_instance_id);
    v_type_id     number;
    v_title       gom_process_master.master_title%type;
    v_description varchar2(4000);
begin
    select
        master_type,
        master_title,
        master_description
    into
        v_type_id,
        v_title,
        v_description
    from
        gom_process_master
    where
            current_revision = 1
        and master_id = v_master_id;

    if
        v_master_id is not null
        and v_type_id = 100282
    then -- Valid E2B 
       -- Create Intake record 
        gom_create_new_record(
            p_parent_id      => null,
            p_wf_coreprocess => 1,
            p_title          => v_title,
            p_wf_id          => 1721,
            p_description    => v_description,
            p_type           => null,
            p_comments       => 'SQS mail queue intake',
            p_new_record     => v_master_id
        );

    else
        gom_create_new_record(
            p_parent_id      => null,
            p_wf_coreprocess => 1,
            p_title          => v_title,
            p_wf_id          => 1741,
            p_description    => v_description,
            p_type           => null,
            p_comments       => 'SQS mail queue intake',
            p_new_record     => v_master_id
        );
    end if;  
           -- Complete wf step and move to next 
    gom_complete_wf_step_bot(p_instance_id);
end;
/

