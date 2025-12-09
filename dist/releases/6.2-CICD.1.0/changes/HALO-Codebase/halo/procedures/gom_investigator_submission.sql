-- liquibase formatted sql
-- changeset HALO:1764324937126 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_investigator_submission.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_investigator_submission.sql:null:803aafaf428d1453caf8124b9428de43409d3ea4:create

create or replace procedure halo.gom_investigator_submission (
    p_instance_id number
) is  
------------------------------------------------  
-- Purpose:            Creates submission records to Investigators based on Study ID 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2020-11-15 (PSP) Created 
--                     2.0, 2020-12-20 (PSP) Minor updates 
--                     3.0, 2021-01-18 (PSP) Updated to handle multiple studies (from child_char255_1)  
--                     4.0, 2021-08-29 PSP, Updated due to JIRA HAL-37 
------------------------------------------------   

    l_master_id       number := gom_get_instance_master_id(p_instance_id);
    l_revision        number := gom_current_prec_revision(l_master_id);
    l_procallocated   number := 3; -- Submissions process ID 
    l_investigator    gom_users.user_login_id%type;
    l_wf_id           number := gom_get_common_profile_value('Aggregated reports - Investigator notification', 'Investigator notification workflow ID'
    );
    l_s3_folder       varchar2(500) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_default_task_id number;
    l_studies         varchar2(4000);
    l_study_id        number;
    l_territory       number;
    l_duedate         date;
    l_regreportid     varchar2(200);
    l_sdbicsrid       varchar2(200);
    l_orgentity_id    number;
    l_type_id         number := gom_get_common_profile_value('Aggregated reports - Investigator notification', 'Master type ID');
    l_study_title     varchar2(255);
    l_new_instance_id number;
    l_submission_id   number;
    l_site_id         number;
    l_object_keys     apex_t_varchar2;
    type l_cur_investigators is ref cursor;
    l_investigators   l_cur_investigators;
begin  
      -- Get first (default) workflow task 
    begin
        l_default_task_id := gom_get_first_wf_task_id(l_wf_id);
    exception
        when no_data_found then
            gom_write_log('ERROR: GOM_INVESTIGATOR_SUBMISSION: Submission record processing: No default workflow task found for wf_id ' || l_wf_id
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
            gom_write_log('ERROR: GOM_INVESTIGATOR_SUBMISSION: unable to get configured studies for ' || l_master_id);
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
                    gom_write_log('ERROR: GOM_INVESTIGATOR_SUBMISSION: Invalid study Name ' || l_object_keys(i));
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
         -- Get all study sites and investigators 
                open l_investigators for 'SELECT VS.SITE_ID, VS.INVESTIGATOR FROM VIEW_INVESTIGATOR_SITES_INVESTIGATORS VS 
                                    WHERE VS.CURRENT_REVISION = 1 AND (VS.SITE_ID, VS.REVISION) IN  
                                    ( 
                                    SELECT OXS_ORGENTITYID, ORG_REVISION FROM GOM_ORGENTITY_X_STUDY  
                                    WHERE OXS_STUDYID = :1)'
                    using l_study_id;

                loop
                    fetch l_investigators into
                        l_site_id,
                        l_investigator;
                    exit when l_investigators%notfound; 
                      -- process record 
                    gom_newsubmission(
                        p_territory             => null,
                        p_duedate               => l_duedate,
                        p_created               => current_timestamp,
                        p_lastchanged           => current_timestamp,
                        p_regreportid           => null,
                        p_sdbicsrid             => null,
                        p_sdbrulename           => 'Investigator notifications',
                        p_submissionreqrecordid => null,
                        p_orgentity_dest        => l_orgentity_id,
                        p_master_orgentity_id   => l_site_id,
                        p_submission_id         => l_submission_id,
                        p_submission_type       => null, -- no distinction on type in HALO - submission type is instead used to select the appropriate workflow 
                        p_master_wf_id          => l_wf_id,
                        p_master_coreprocess    => l_procallocated,
                        p_report_form           => l_type_id,
                        p_parent_id             => l_master_id,
                        p_master_user_id        => l_investigator,
                        p_master_title          => substr('Investigator notification - Study: ' || l_study_title, 1, 255),
                        p_master_notes          => 'Scheduled automatically - please see the linked parent record for details'
                    ); 
                           
                          -----------------------------------------------------------            
                          -- Transfer country from the rule to the Submission record  
                          -----------------------------------------------------------            
                    insert into gom_process_master_x_territory (
                        gxt_master_id,
                        gxt_territory_id,
                        gxt_revision/*,	REVISION_ONLY*/
                    )
                        select
                            l_submission_id,
                            gxt_territory_id,
                            1/*, REVISION_ONLY   */
                        from
                            gom_process_master_x_territory
                        where
                                gxt_master_id = l_master_id
                            and gxt_revision = gom_current_prec_revision(l_master_id);

                    gom_write_log('INFO: GOM_INVESTIGATOR_SUBMISSION Submission record created: ' || l_submission_id);
                    sdb_wf_new_task_instance(l_default_task_id, l_wf_id, l_submission_id, 1, l_territory,
                                             'Investigator notification', l_new_instance_id);       
                           
                          -- Copy attachments 
                    gom_copy_s3_files_to_record(
                        p_master_id        => l_master_id,
                        p_target_master_id => l_submission_id
                    );
                end loop;

                close l_investigators;
            end if;

        end loop; 
       -- Complete step 
        gom_complete_wf_step_bot(p_instance_id);
    else
        gom_write_log('INFO: GOM_INVESTIGATOR_SUBMISSION Unable to initiate investigator workflow - please check that a workflow is configured'
        );
    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_INVESTIGATOR_SUBMISSION - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_INVESTIGATOR_SUBMISSION: Unable to generate investigator notification records, Record ID: ' || l_master_id
        where
            wf_task_instance_id = p_instance_id;

end;
/

