-- liquibase formatted sql
-- changeset HALO:1764324914934 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_change_workflow.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_change_workflow.sql:null:ebca30180c5d91c566299504fc904f0aa70fe189:create

create or replace procedure halo.gom_change_workflow 	/******************************************************************************************************************
	File Name     : GOM_CHANGE_WORKFLOW
	Purpose       : To Change the workflow of imported org to external org.
	Input         : master_id=> Imported org master id, p_Reason=> reason, p_Next_WF_Id => next workflow id, p_Next_Task => next task, p_close_wf=> close workflow decision.
	Change Log    : Praveen Gupta, 05-JUL-2022 Created Jira ID: HLP-1722
	******************************************************************************************************************/ (
    p_master_id  in number,
    p_reason     in varchar2,
    p_next_wf_id in number,
    p_next_task  in number,
    p_close_wf   in number default 0
) is

    l_current_task  number := gom_wf_current_task_inst_id(p_master_id);
    l_next_task     number;
	--l_source_folder VARCHAR2(4000);
    l_target_folder varchar2(4000);
    l_revision      number := gom_current_prec_revision(p_master_id);
    l_ext_wf_id     number;
begin
	-- Get initial folder
	--l_source_folder := Gom_Get_Common_Profile_Value('S3 Integration', 'S3_PROCESSREC_FOLDER') || '/' || GET_UNIQUE_KEY(p_Master_Id, l_revision) || '/';
	-- Move to new workflow step if specified.
    l_ext_wf_id := p_next_wf_id;
    l_next_task := p_next_task;
    if
        l_next_task is not null
        and l_current_task is not null
    then
        begin
            gom_complete_wf_step_new_task(
                p_wf_task_instance_id => l_current_task,
                p_wf_next_task_id     => l_next_task,
                p_completed_time      => current_date,
                p_new_revision        => gom_current_prec_revision(p_master_id) + 1
            );

        end;
    elsif l_next_task is not null then
        gom_wf_new_task_instance(
            workflow_id            => null,
            task_id                => l_next_task,
            processrecord_id       => p_master_id,
            processrecord_revision => l_revision
        );
    end if;
-- Update task notes with reason and mark record as deactivated (if switch is set)
	--IF :P51_DEACTIVATE_RECORD = 1 THEN
	--	 GOM_NULLIFY_MASTER_RECORD (P_MASTER_ID => p_Master_Id, P_REASON => p_Reason, P_USER => 'APP_USER');
	--ELSE
    update gom_process_master
    set
        master_notes = master_notes
                       || chr(13)
                       || current_date
                       || ' '
                       || 'APP_USER'
                       || ': '
                       || chr(13)
                       || p_reason
                       || chr(13)
    where
            master_id = p_master_id
        and current_revision = 1;
	--END IF;
	-- Close workflow automatically
    if
        p_close_wf = 1
        and l_next_task is not null
    then
        gom_wf_instance_allcomplete(
            gom_wf_current_task_inst_id(p_master_id),
            current_date,
            current_date
        );
    end if;

    gom_process_master_aud_proc(p_master_id);
end gom_change_workflow;
/

