-- liquibase formatted sql
-- changeset HALO:1764324980362 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_template_to_send_ack.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_template_to_send_ack.sql:null:dc6617e4a93d7cb4a40d87e0345a7eb5140f58dc:create

create or replace procedure halo.gom_upload_template_to_send_ack (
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
------------------------------------------------  
*/
    l_master_id   number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision    number;
    l_template_id number;
begin 
    --------------------
    -- 1. Get the Template id and revision
    --------------------

    begin
        select
            k.keyword,
            m.revision
        into
            l_template_id,
            l_revision
        from
            gom_process_master_x_keywords k,
            gom_process_master            m,
            gom_process_master            p
        where
                m.master_parent_id = p.master_id
            and p.master_id = k.master_id
            and p.current_revision = 1
            and k.context = 'ACK_TEMPLATE'
            and m.master_id = l_master_id;

    exception
        when no_data_found then
            l_template_id := null;
    end;
	
	
    --------------------
    -- 2. Call GOM_PRINT_TEMPLATE
    --------------------
    begin
        gom_print_template(
            p_process_record_id       => l_master_id,
            p_process_record_revision => l_revision,
            p_template_id             => l_template_id,
            p_is_letter               => 1
        );

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to upload template ' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Template uploaded successfully',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Unable to upload template for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_upload_template_to_send_ack;
/

