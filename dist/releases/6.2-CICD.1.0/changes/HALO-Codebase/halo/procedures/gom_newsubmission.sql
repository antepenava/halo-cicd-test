-- liquibase formatted sql
-- changeset HALO:1764246500317 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_newsubmission.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_newsubmission.sql:null:87ccc60213012f625c732f9d11991223dae2c859:create

create or replace procedure halo.gom_newsubmission (
    p_territory             in number,
    p_duedate               in date,
    p_created               in timestamp,
    p_lastchanged           in timestamp,
    p_regreportid           in number,
    p_sdbicsrid             in varchar2,
    p_sdbrulename           in varchar2,
    p_submissionreqrecordid in number,
    p_orgentity_dest        in number,
    p_submission_id         out number,
    p_submission_type       in number,
    p_master_wf_id          in number,
    p_master_coreprocess    in number,
    p_report_form           in number,
    p_parent_id             in number,
    p_master_user_id        in varchar2,
    p_master_orgentity_id   in number,
    p_master_title          in varchar2 default null,
    p_master_product_id     in number default null,
    p_master_study_id       in number default null,
    p_master_notes          in varchar2 default null,
    p_blind                 in number default null,
    p_privacy               in number default null,
    p_rule_id               in number default null,
    p_rule_downgrade        in number default null,
    p_submit_date           in date default null,
    p_submission_version    in number default null,
    p_listedness            in number default null,
    p_serious               in number default null,
    p_lt                    in number default null,
    p_fatal                 in number default null,
    p_coi                   in number default null,
    p_exp_criteria          in varchar2 default null,
    p_meddrallt             in number default null,
    p_dev_problem_code      in varchar2 default null,
    p_c_1_1                 in varchar2 default null,
    p_related               in number default null,
    p_nullifyammend         in number default null,
    p_updateexistingsubmid  in number default 0,
    p_latestreceiptdate     date default null,
    p_license_id            number default null,
    p_license_auth_num      varchar2 default null,
    p_icsr_revision         number default null
) as 
------------------------------------------------ 
-- Purpose:           Create a new submission process record (revision 1) 
-- Input/Output:      Input: Various in parameters defining the properties of the submission record to create 
--                    Returns: ID of the created submission record 
-- Version:            2.0 
-- Changes:            1.0, 2018-12-13, Created (PSP) 
--                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP) 
--                     3.0, 2019-11-02, Updated to align with HALO 2.1 (see URS and system specification change logs for details) 
--                     4.0, 2020-03-14, PSP, added p_master_user_id to allow assignment of submissions to investigators (HALO 2.2). Add use of territory cross table instead of master_territory_id 
--                     5.0, 2020-08-13, PSP, added p_master_study_id and p_master_product_id. Added privacy and downgrade flags (HALO 2.3) 
--					   6.0, 2021-08-01, PSP: Added p_serious (HALO 3.0.1) JIRA HAL-6	 	
--					   7.0, 2021-10-15, PSP: Add return values (JIRA HAL-163): added return values for update (making sure case ID is returned also for existing records)
--                     8.0, PSP, 15-08-2022 PSP, Backported code to populate HALO 4 related items on the submission details form (ICSR last receipt date, product-, license-, and auth ID)
--                     9.0, PSP, 02-02-2023: Added p_icsr_revision https://insife.atlassian.net/browse/HLP-3336 
------------------------------------------------  
    l_master_title gom_process_master.master_title%type := p_master_title;
begin 
   -- Set security context (this procedure is run backend and therefore security context is needed) 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    if p_updateexistingsubmid = 0 then
        if l_master_title is null then
            l_master_title := 'Argus Submission - ' || p_regreportid;
        end if;
        insert into gom_process_master (
            master_id,
            master_lastchanged,
            master_createtime,
            master_orgentity_dest_id,
            master_orgentity_id,
            master_product_id,
            master_study_id,
            master_title,
            master_description,
            master_wf_id,
            master_notes,
            master_duedate,
            master_type,
            master_coreprocess,
            master_parent_id,
            revision,
            current_revision,
            master_user_id,
            master_url
        ) values ( gom_process_master_seq.nextval,
                   p_lastchanged,
                   p_created,
                   p_orgentity_dest,
                   p_master_orgentity_id,
                   p_master_product_id,
                   p_master_study_id,
                   l_master_title,
                   p_sdbrulename,
                   p_master_wf_id,
                   p_master_notes,
                   p_duedate,
                   p_report_form,
                   p_master_coreprocess,
                   p_parent_id,
                   1,
                   1,
                   p_master_user_id,
                   p_regreportid ) returning master_id into p_submission_id; 
        -- Create submission child form 
        gom_create_child_record(
            p_child_char255_1  => p_regreportid,
            p_child_id         => p_submission_id,
            p_child_num_3      => p_blind,
            p_child_num_6      => p_privacy,
            p_child_num_20     => p_rule_id,
            p_child_num_21     => p_rule_downgrade,
            p_page_id          => 116,
            p_child_date_1     => p_submit_date,
            p_child_num_17     => p_submission_version,
            p_child_num_9      => p_listedness,
            p_child_num_14     => p_lt,
            p_child_num_13     => p_fatal,
            p_child_num_15     => p_coi,
            p_child_char255_11 => p_exp_criteria,
            p_child_num_7      => p_meddrallt,
            p_child_num_11     => p_dev_problem_code,
            p_child_char255_10 => p_c_1_1,
            p_child_num_8      => p_related,
            p_child_num_12     => p_serious,
            p_child_num_19     => p_nullifyammend,
            p_child_date_3     => p_latestreceiptdate,
            p_child_num_23     => p_master_product_id,
            p_child_num_24     => p_license_id,
            p_child_char255_15 => p_license_auth_num,
            p_child_num_25     => p_icsr_revision
        ); 
        -- Insert master territory 
        if p_territory is not null then
            gom_process_master_x_territory_add(p_territory, p_submission_id);
        end if;
    else
    -- Update
        update gom_process_child
        set
            child_char255_1 = p_regreportid,
            child_id = p_updateexistingsubmid,
            child_num_3 = p_blind,
            child_num_6 = p_privacy,
            child_num_20 = p_rule_id,
            child_num_21 = p_rule_downgrade,
            child_date_1 = p_submit_date,
            child_num_17 = p_submission_version,
            child_num_9 = p_listedness,
            child_num_14 = p_lt,
            child_num_13 = p_fatal,
            child_num_15 = p_coi,
            child_char255_11 = p_exp_criteria,
            child_num_7 = p_meddrallt,
            child_num_11 = p_dev_problem_code,
            child_char255_10 = p_c_1_1,
            child_num_8 = p_related,
            child_num_12 = p_serious,
            child_num_19 = p_nullifyammend,
            child_date_3 = p_latestreceiptdate,
            child_num_23 = p_master_product_id,
            child_num_24 = p_license_id,
            child_char255_15 = p_license_auth_num,
            child_num_25 = p_icsr_revision
        where
                child_id = p_updateexistingsubmid
            and child_current_revision = 1
            and page_id = 116;

        update gom_process_master
        set
            master_product_id = p_master_product_id
        where
                master_id = p_updateexistingsubmid
            and current_revision = 1;

        p_submission_id := p_updateexistingsubmid;
    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_NEWSUBMISSION - An error occured: ' || substr(sqlerrm, 1, 2000));
        raise;
end;
/

