-- liquibase formatted sql
-- changeset HALO:1764246516489 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_schedule_start_workflows_update_content.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_schedule_start_workflows_update_content.sql:null:45977be455979fe554fa200fb0d1bb5ca125cccc:create

create or replace procedure halo.gom_schedule_start_workflows_update_content (
    p_master_id  in number,
    p_start_date in date,
    p_end_date   in date
) is 
------------------------------------------------ 
-- Purpose:           This procedure is used by GOM_SCHEDULE_START_WORKFLOWS to update the content of scheduled / re-scheduled records (i.e. setting start and stop dates) 
-- Input/Output:      N/A 
-- Version:            2.0 
-- Changes:            
--                     1.0, 22-01-2023 PSP, Created (https://insife.atlassian.net/browse/HLP-3563) 
------------------------------------------------  
    l_revision number := gom_current_prec_revision(p_master_id);
    l_child_id number := p_master_id;
    l_exists   number;
begin
    gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS_UPDATE_CONTENT: Update dates for ID ' || p_master_id);   
   -- Update content (Please note that this logic is currently hardcoded to support specicific forms / use cases)   
    ------------------------------------
    -- Aggr. report config screen - set start/Stop date fields
    ------------------------------------
    begin
        select
            count(1)
        into l_exists
        from
            gom_process_child
        where
                child_id = p_master_id
            and child_revision = l_revision
            and page_id = 143;

        if l_exists = 0 then
            gom_create_child_record(
                p_child_id     => p_master_id,
                p_child_date_1 => p_start_date,
                p_child_date_2 => p_end_date,
                p_page_id      => 143
            );

        end if;

    end;

    if
        l_child_id is not null
        and l_revision is not null
    then
        gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS_UPDATE_CONTENT: Run update statement - ' || p_master_id);
        update gom_process_child c
        set
            child_date_1 = nvl(p_start_date, child_date_1),
            child_date_2 = nvl(p_end_date, child_date_2)
        where
                child_id = l_child_id
            and child_revision = l_revision
            and page_id = 143; -- Aggr. report config.
    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_SCHEDULE_START_WORKFLOWS_UPDATE_CONTENT: ' || substr(sqlerrm, 1, 2000));
end;
/

