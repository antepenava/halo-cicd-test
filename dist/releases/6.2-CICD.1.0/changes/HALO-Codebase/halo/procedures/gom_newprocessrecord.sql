-- liquibase formatted sql
-- changeset HALO:1764324940619 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_newprocessrecord.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_newprocessrecord.sql:null:458985294d71f7e5ad7aa825ce16588f690225b3:create

create or replace procedure halo.gom_newprocessrecord (
    p_master_lastchanged  in gom_process_master.master_lastchanged%type default current_timestamp,
    p_master_createtime   in gom_process_master.master_createtime%type default current_timestamp,
    p_master_orgentity_id in gom_process_master.master_orgentity_id%type,
    p_master_product_id   in gom_process_master.master_product_id%type default null,
    p_master_territory_id in gom_process_master_x_territory.gxt_territory_id%type default null,
    p_master_study_id     in gom_process_master.master_study_id%type default null,
    p_master_title        in gom_process_master.master_title%type default null,
    p_master_description  in gom_process_master.master_description%type default null,
    p_master_wf_id        in gom_process_master.master_wf_id%type,
    p_master_notes        in gom_process_master.master_notes%type default null,
    p_master_duedate      in gom_process_master.master_duedate%type default null,
    p_master_type         in gom_process_master.master_type%type default null,
    p_master_coreprocess  in gom_process_master.master_coreprocess%type default null,
    p_master_parent_id    in gom_process_master.master_parent_id%type default null,
    p_master_user_id      in gom_process_master.master_user_id%type default null,
    p_master_id           out gom_process_master.master_id%type,
    p_master_contents     in gom_process_master.master_contents%type default null
) as 
------------------------------------------------ 
-- Purpose:           Create a new process record (revision 1) 
-- Input/Output:      p_master_[x]: Multiple parameters to define the properties of the process record (matching the columns in the master table) 
-- Version:            2.0 
-- Changes:            1.0, 2018-12-13, Created (PSP) 
--                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP) 
--                     3.0, 2019-08-06, Added master_user_id and updated with default values for in-parameters 
--                     4.0, 2020-03-29 PSP: Updated to use the new territory cross table instead of master_territory_id (HALO 2.2) 
------------------------------------------------  
    l_master_coreprocess  number;
    l_master_orgentity_id number;
begin 
   -- Set security context (this procedure is run backend and therefore security context is needed) 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    l_master_coreprocess := p_master_coreprocess; 
 
  -- If core process is not sent to the procedure, then pickup from wf configuration 
    l_master_orgentity_id := p_master_orgentity_id;
    if
        p_master_orgentity_id is null
        and p_master_user_id is not null
    then
        l_master_orgentity_id := gom_user_orgentity(p_master_user_id);
    end if; 
 
  -- If org. entity is blank then pickup from assigned user  
    if l_master_coreprocess is null then
        begin
            select
                wf_coreprocess
            into l_master_coreprocess
            from
                gom_wf
            where
                wf_id = p_master_wf_id;

        exception
            when no_data_found then
                null;
        end;
    end if;

    insert into gom_process_master (
        master_id,
        master_user_id,
        master_lastchanged,
        master_createtime,
        master_orgentity_id,
        master_product_id,
        master_study_id,
        master_title,
        master_description,
        master_wf_id,
        master_notes,
        master_duedate,
        master_type,
        master_coreprocess,
        master_parent_id,
        revision,
        current_revision,
        master_contents
    ) values ( gom_process_master_seq.nextval,
               p_master_user_id,
               p_master_lastchanged,
               p_master_createtime,
               l_master_orgentity_id,
               p_master_product_id,
               p_master_study_id,
               p_master_title,
               p_master_description,
               p_master_wf_id,
               p_master_notes,
               p_master_duedate,
               p_master_type,
               l_master_coreprocess,
               p_master_parent_id,
               1,
               1,
               p_master_contents ) returning master_id into p_master_id;

    if p_master_territory_id is not null then
        gom_process_master_x_territory_add(p_master_territory_id, p_master_id);
    end if;
exception
    when others then
        gom_write_log('ERROR: An error occured in GOM_NEWPROCESSRECORD: '
                      || substr(sqlerrm, 1, 2000)
                      || '. Title: ' || p_master_title);

        raise;
end;
/

