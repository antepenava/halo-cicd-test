-- liquibase formatted sql
-- changeset HALO:1764246528380 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_translate_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_translate_bot.sql:null:edc7db73ef61a4c58e56cdd22464c8f3f8dc725c:create

create or replace procedure halo.gom_translate_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure handles the automation of workflow task steps configured to perform translation via an AWS webservice. The procedure is hardcoded to run on regulatory requirement records only - translating the  
--                     text in the original language field and putting the translated text into the english requirement text field. 
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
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
            regreq_originallanguage
        into v_narrative
        from
            gom_regreq
        where
                regreq_id = v_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            null;
    end;

    if
        v_narrative is not null
        and v_master_id is not null
    then
        begin
            v_result := gom_translate_ws(v_narrative);
        exception
            when others then
                v_result := 'Translation failed';
        end;
    end if;

    if v_result <> 'Translation failed' then
        select
            dat.translatedtext
        into v_result
        from
                json_table ( v_result, '$[*]'
                    columns (
                        translatedtext clob path '$.TranslatedText'
                    )
                )
            dat;

    end if; 
 -- if v_result is not null then 
    update gom_regreq
    set
        regreq_english = regreq_english
                         || 'AUTOMATIC TRANSLATION: '
                         || v_result
    where
            regreq_id = v_master_id
        and current_revision = 1;  
    -- Complete wf step and move to next 
    gom_complete_wf_step_bot(p_wf_task_instance_id); 
 -- end if;  
end;
/

