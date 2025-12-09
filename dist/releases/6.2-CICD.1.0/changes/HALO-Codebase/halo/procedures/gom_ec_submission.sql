-- liquibase formatted sql
-- changeset HALO:1764324929505 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_ec_submission.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_ec_submission.sql:null:9e7ab805abfde5c08c9eb3301643db518d6161e5:create

create or replace procedure halo.gom_ec_submission (
    p_instance_id number
) is  
------------------------------------------------  
-- Purpose:            Creates submission records to Ethical Committees based on Study ID 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2021-01-31 (PSP) Created 
--                     2.0, 2021-08-29 PSP, Updated due to JIRA HAL-37 
------------------------------------------------   

    l_master_id       number := gom_get_instance_master_id(p_instance_id);
    l_revision        number := gom_current_prec_revision(l_master_id);
    l_procallocated   number := 3; -- Submissions process ID 
    l_wf_id           number := gom_get_common_profile_value('Aggregated reports - EC notification', 'EC notification workflow ID');
    l_s3_folder       varchar2(500) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_default_task_id number;
    l_studies         varchar2(4000);
    l_study_id        number;
    l_territory       number;
    l_duedate         date;
    l_regreportid     varchar2(200);
    l_sdbicsrid       varchar2(200);
    l_type_id         number := gom_get_common_profile_value('Aggregated reports - EC notification', 'Master type ID');
    l_study_title     varchar2(255);
    l_new_instance_id number;
    l_submission_id   number;
    l_committee_id    number;
    l_object_keys     apex_t_varchar2;
    type l_cur_committees is ref cursor;
    l_committees      l_cur_committees;
begin  
      -- Get first (default) workflow task 
    begin
        l_default_task_id := gom_get_first_wf_task_id(l_wf_id);
    exception
        when no_data_found then
            gom_write_log('ERROR: GOM_EC_SUBMISSION: Submission record processing: No default workflow task found for wf_id ' || l_wf_id
            );
    end; 
     
    -- Get studies 

    begin
        select
            child_char255_1
        into l_studies
        from
                 gom_process_child
            join gom_process_master on master_id = child_id
                                       and child_revision = revision
        where
                current_revision = 1
            and nvl(master_deactivated, 0) = 0
            and master_id = l_master_id
            and page_id = 143;

    exception
        when others then
            gom_write_log('ERROR: GOM_EC_SUBMISSION: unable to get configured studies for ' || l_master_id);
            return;
    end;

    if l_wf_id is not null then 
    -- Get each study (if multiple) 
        l_object_keys := apex_string.split(l_studies, ':');
        for i in 1..l_object_keys.count loop
            begin
                select
                    study_id,
                    study
                into
                    l_study_id,
                    l_study_title
                from
                    view_studies
                where
                    study = l_object_keys(i);

            exception
                when others then
                    gom_write_log('ERROR: GOM_EC_SUBMISSION: Invalid study Name ' || l_object_keys(i));
            end;

            if l_study_id is not null then 
        -- Get due date 
                begin
                    select
                        current_date + sum(wf_task_daysallocated)
                    into l_duedate
                    from
                        gom_wf_tasks
                    where
                            nvl(wf_task_disabled, 0) != 1
                        and wf_id = l_wf_id;

                exception
                    when others then
                        l_duedate := null;
                end; 
         -- Get all study Ethical committees 
                open l_committees for 'SELECT VS.COMMITTEE_ID FROM VIEW_ETHIC_COMMITTEES VS 
                                    WHERE VS.CURRENT_REVISION = 1 AND (VS.COMMITTEE_ID, VS.REVISION) IN  
                                    ( 
                                    SELECT OXS_ORGENTITYID, ORG_REVISION FROM GOM_ORGENTITY_X_STUDY  
                                    WHERE OXS_STUDYID = :1)'
                    using l_study_id;

                loop
                    fetch l_committees into l_committee_id;
                    exit when l_committees%notfound; 
                      -- process record 
                    gom_newsubmission(
                        p_territory             => null,
                        p_duedate               => l_duedate,
                        p_created               => current_timestamp,
                        p_lastchanged           => current_timestamp,
                        p_regreportid           => null,
                        p_sdbicsrid             => null,
                        p_sdbrulename           => 'EC notifications',
                        p_submissionreqrecordid => null,
                        p_orgentity_dest        => l_committee_id,
                        p_master_orgentity_id   => l_committee_id,
                        p_submission_id         => l_submission_id,
                        p_submission_type       => null, -- no distinction on type in HALO - submission type is instead used to select the appropriate workflow 
                        p_master_wf_id          => l_wf_id,
                        p_master_coreprocess    => l_procallocated,
                        p_report_form           => l_type_id,
                        p_parent_id             => l_master_id,
                        p_master_user_id        => null,
                        p_master_title          => substr('Ethics committee notification - Study: ' || l_study_title, 1, 255),
                        p_master_notes          => 'Scheduled automatically - please see the linked parent record for details'
                    ); 
                           
                          -----------------------------------------------------------            
                          -- Transfer country from the rule to the Submission record  
                          -----------------------------------------------------------            
                    insert into gom_process_master_x_territory (
                        gxt_master_id,
                        gxt_territory_id,
                        gxt_revision /*,	REVISION_ONLY*/
                    )
                        select
                            l_submission_id,
                            gxt_territory_id,
                            1 /*, REVISION_ONLY   */
                        from
                            gom_process_master_x_territory
                        where
                                gxt_master_id = l_master_id
                            and gxt_revision = gom_current_prec_revision(l_master_id);

                    gom_write_log('INFO: GOM_EC_SUBMISSION Submission record created: ' || l_submission_id);
                    sdb_wf_new_task_instance(l_default_task_id, l_wf_id, l_submission_id, 1, l_territory,
                                             'Ethical committee notification', l_new_instance_id);       
                           
                          -- Copy attachments 
                    gom_copy_s3_files_to_record(
                        p_master_id        => l_master_id,
                        p_target_master_id => l_submission_id
                    );
                end loop;

                close l_committees;
            end if;

        end loop; 
       -- Complete step 
        gom_complete_wf_step_bot(p_instance_id);
    else
        gom_write_log('INFO: GOM_EC_SUBMISSION Unable to initiate EC workflow - please check that a workflow is configured');
    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_EC_SUBMISSION - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_INVESTIGATOR_SUBMISSION: Unable to generate EC notification records, Record ID: ' || l_master_id
        where
            wf_task_instance_id = p_instance_id;

end;
/

