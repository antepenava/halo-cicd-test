-- liquibase formatted sql
-- changeset HALO:1764246553521 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_translate_bot_icsr_narrative.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_translate_bot_icsr_narrative.sql:null:c66b39c744276f73416796f4c097e9adcd330b0b:create

create or replace procedure halo.gom_translate_bot_icsr_narrative (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure handles the automation of workflow task steps configured to perform translation via an AWS webservice. 
-- The procedure is hardcoded to translate local language narratives into the main narrative.
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-16
-- Changes:            1.0, Created (PSP)  https://insife.atlassian.net/browse/HLP-3471
------------------------------------------------  
    l_master_id    number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision     number := gom_current_prec_revision(l_master_id);
    l_narrative    clob;
    l_narrativeorg clob;
begin
    begin
        select
            h_5_r_1a
        into l_narrativeorg
        from
            gom_e2br3_h_5_r
        where
                master_id = l_master_id
            and revision = l_revision
            and (
                select
                    dbms_lob.getlength(h_1)
                from
                    gom_e2br3_h
                where
                        master_id = l_master_id
                    and revision = l_revision
            ) = 0 -- Dont run if narrative is already populated
            and rownum = 1; -- Pick first narrative in local language (we only assume that there is one)
    exception
        when others then
            null;
    end;

    if l_narrativeorg is not null then
        select
            gom_translate_ws(l_narrativeorg)
        into l_narrative
        from
            dual;

    end if;

    if l_narrative is not null then
        update gom_e2br3_h
        set
            h_1 = l_narrative
        where
                master_id = l_master_id
            and revision = l_revision;

    end if;

    -- Complete wf step and move to next 
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Narrative translated',
        p_pending_jobs => 0
    );

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Narrative translation failed ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/

