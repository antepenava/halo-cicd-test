-- liquibase formatted sql
-- changeset HALO:1764246463500 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_comprehend_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_comprehend_bot.sql:null:a6db4d2c863abcaf011dec2dcecba67fd6e7659e:create

create or replace procedure halo.gom_comprehend_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            Automation for AWS Comprehend - handles workflow task steps configured with this procedure via call to the comprehend webservice 
-- Input/Output:       N/A 
-- Version:            1.0, 2019-06-10 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    v_master_id number;
    v_narrative clob;
    v_result    clob;
begin
    dbms_lob.createtemporary(v_result, false);
    begin
        select
            wf_task_processrecordid
        into v_master_id
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = p_wf_task_instance_id;

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            h_1
        into v_narrative
        from
            gom_e2br3_h
        where
                master_id = v_master_id
            and revision = gom_current_prec_revision(v_master_id);

    exception
        when no_data_found then
            null;
    end;

    if
        v_narrative is not null
        and v_master_id is not null
    then
        begin
            v_result := gom_comprehend_ws(v_narrative);
        exception
            when others then
                null;
        end;
    end if; 
 -- if v_result is not null then 
    update gom_e2br3_h
    set
        h_1_comprehend = v_result
    where
            master_id = v_master_id
        and revision = gom_current_prec_revision(v_master_id); 
    -- Complete wf step and move to next 
    gom_complete_wf_step_bot(p_wf_task_instance_id); 
 -- end if;  
end;
/

