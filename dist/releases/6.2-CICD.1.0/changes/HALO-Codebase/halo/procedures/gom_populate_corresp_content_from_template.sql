-- liquibase formatted sql
-- changeset HALO:1764324944372 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_populate_corresp_content_from_template.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_populate_corresp_content_from_template.sql:null:936d92ae018ef373986474b82eebfcd56040174b:create

create or replace procedure halo.gom_populate_corresp_content_from_template (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation populates template to send acknowledge:
1. Fecthes the template id from parent master id keword 
2. Call GOM_PRINT_TEMPLATE to populate ack template into child(correspondence) record. 
3. Update the workflow history of the record and complete the step 
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history 
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2023-01-31 Ajay Jain: Created  HLP-2474 upload template to Send automatic acknowledgement for manual records.
--				   1.1 2023-03-27 Ajay Jain: HLP-3771 Adjusted keyword queries
--				   1.2 2023-05-16 Ajay Jain: HLP-4882 Get recipient from GOM_NOTIFICATION in case of invalid xml.
--                 1.3 2024-05-13 PSP: HLP-8335 added l_is_letter to support non-letter templates to be attached instead of writing to content. Fixed error in the handling of the recipient keyword.
--                 1.4 2024-05-19 PSP: HLP-8335 Added support for multiple templates
------------------------------------------------  
*/
    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_templates        varchar2(4000);
    l_revision         number;
    l_recipient        varchar2(255);
    l_add_notification number := 1;
    l_is_letter        number;
    l_err              varchar2(1000);
begin
    l_err := 'Getting recipient..';
    begin
        select
            k.keyword,
            m.revision
        into
            l_recipient,
            l_revision
        from
            gom_process_master_x_keywords k,
            gom_process_master            m
        where
                m.master_id = k.master_id
            and m.current_revision = 1
            and k.context = 'CORRESPONDENCE_RECIPIENT_EMAIL'
            and m.master_id = l_master_id
            and not exists (
                select
                    1
                from
                    gom_notifications s
                where
                        s.master_id = l_master_id
                    and s.master_revision = m.revision
                    and s.recipient = k.keyword
            ) /* Not already present */;

    exception
        when no_data_found then
            begin
                select
                    recipient,
                    0
                into
                    l_recipient,
                    l_add_notification
                from
                    gom_notifications
                where
                    master_id = l_master_id;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'No Recipient keyword found',
                        p_pending_jobs => 0
                    );
            end;
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'No Recipient found ('
                           || sqlerrm
                           || ')',
                p_pending_jobs => 0
            );
    end;

    l_err := 'Add recipient..';
    if
        l_recipient is not null
        and l_add_notification = 1
    then
        insert into gom_notifications (
            notif_id,
            master_id,
            master_revision,
            recipient
        ) values ( gom_notifications_seq.nextval,
                   l_master_id,
                   l_revision,
                   l_recipient );

    end if;
    --------------------
    -- 2. Call GOM_PRINT_TEMPLATE
    --------------------
    l_err := 'Getting template type..';
    begin
        select
            k.keyword template_id
        into l_templates
        from
            gom_process_master_x_keywords k,
            gom_process_master            m
        where
                m.master_id = k.master_id
            and m.current_revision = 1
            and k.context = 'ACK_TEMPLATE'
            and m.master_id = l_master_id;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable retrieve template from keyword ('
                           || sqlerrm
                           || ')',
                p_pending_jobs => 0
            );

            return;
    end;

    if l_templates is not null then
        for tp in (
            select
                to_number(trim(regexp_substr(l_templates, '[^,]+', 1, level))) template_id
            from
                dual
            connect by
                regexp_substr(l_templates, '[^,]+', 1, level) is not null
        ) loop
            select
                case
                    when count(1) > 0 then
                        1
                    else
                        0
                end
            into l_is_letter
            from
                gom_template_parameters
            where
                    template_id = tp.template_id
                and placeholder_type = 5;

            l_err := 'Print template(s)..';
            begin
                gom_print_template(
                    p_process_record_id       => l_master_id,
                    p_process_record_revision => l_revision,
                    p_template_id             => tp.template_id,
                    p_is_letter               => l_is_letter
                );
            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to print template ('
                                   || sqlerrm
                                   || ')',
                        p_pending_jobs => 0
                    );
            end;

        end loop;
    end if;

    l_err := 'Update notes..';
    
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Templates ('
                   || l_templates
                   || ') processed',
        p_pending_jobs => 0
    );  
    
    -- Complete workflow step

    l_err := 'Update workflow..';
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed when '
                       || l_err
                       || ' ('
                       || utl_http.get_detailed_sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end gom_populate_corresp_content_from_template;
/

