-- liquibase formatted sql
-- changeset HALO:1764246554178 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_update_nullification_reason.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_update_nullification_reason.sql:null:f3a9587f54e01b421bfea5f320fcdfd9dc18f959:create

create or replace procedure halo.gom_update_nullification_reason (
    p_master_id number,
    p_reason    varchar2,
    p_user      varchar2
) is  
------------------------------------------------  
-- Purpose:            Updates the nullification reason (appending) 
-- Input/Output:       p_master_id: The ID of the nullified record,P_REASON: nullification reason 
-- Changes:            1.0, 2023-09-07 Created (AJ)  
--                      
------------------------------------------------   

    l_reason varchar2(4000);
begin
    begin
        select
            nullification_reason
        into l_reason
        from
            gom_process_master m
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            l_reason := null;
    end;

    if l_reason is null then
        update gom_process_master
        set
            nullification_reason = current_date
                                   || ' '
                                   || p_user
                                   || ': '
                                   || chr(13)
                                   || p_reason
                                   || chr(13),
            master_workflow_complete = 0
        where
                master_id = p_master_id
            and current_revision = 1;

    elsif length(l_reason) + length(p_reason) < 3970 then
        update gom_process_master
        set
            nullification_reason = nullification_reason
                                   || chr(13)
                                   || current_date
                                   || ' '
                                   || p_user
                                   || ': '
                                   || chr(13)
                                   || p_reason
                                   || chr(13),
            master_workflow_complete = 0
        where
                master_id = p_master_id
            and current_revision = 1;

    else
        l_reason := substr(l_reason
                           || chr(13)
                           || current_date
                           || ' '
                           || p_user
                           || ': '
                           || chr(13)
                           || p_reason
                           || chr(13),
                           1,
                           3900)
                    || ' [Please see workflow history for further nullify comments...] '; -- We do not log more than 4000 chars in the notes 
        update gom_process_master
        set
            nullification_reason = l_reason,
            master_workflow_complete = 0
        where
                master_id = p_master_id
            and current_revision = 1;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_UPDATE_NULLIFICATION_REASON ' || sqlerrm);
end;
/

