-- liquibase formatted sql
-- changeset HALO:1764246467339 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_new_record_migration.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_new_record_migration.sql:null:71194a37c4b849016ce352f244034799e2e733a6:create

create or replace procedure halo.gom_create_new_record_migration (
    p_parent_id                in number default null,
    p_wf_coreprocess           in number,
    p_study_id                 in number default null,
    p_org_dest_id              in number default null,
    p_orgentity_id             in number default null,
    p_territory_id             in number default null,
    p_product_id               in number default null,
    p_title                    in gom_process_master.master_title%type,
    p_wf_id                    in number,
    p_description              gom_process_master.master_description%type default null,
    p_type                     in number default null,
    p_comments                 in varchar2 default null,
    p_duedate                  in date default null,
    p_new_record               in number,
    p_master_url               in varchar2 default null,
    p_schedule                 number default 1,
    p_contents                 clob default null,
    p_priority                 number default null,
    p_wf_task_id               number default null,
    p_revision                 number default null,
    p_master_notes             clob default null,
    p_master_workflow_complete number default 0
) is
    v_process_record_id   number;
    v_wf_task_id          number := p_wf_task_id;
    v_wf_task_instance_id number;
    v_record_default_form number;
begin
    -- Set security context
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    v_process_record_id := p_new_record;
    -- Create process record 
    insert into gom_process_master (
        master_orgentity_dest_id,
        master_orgentity_id,
        master_product_id,
        master_study_id,
        master_title,
        master_wf_id,
        master_coreprocess,
        master_id,
        revision,
        master_description,
        current_revision,
        master_parent_id,
        master_type,
        master_approved_revision,
        master_duedate,
        master_url,
        master_deactivated,
        master_contents,
        master_priority,
        master_notes,
        master_workflow_complete
    ) values ( p_org_dest_id,
               p_orgentity_id,
               p_product_id,
               p_study_id,
               p_title,
               p_wf_id,
               p_wf_coreprocess,
               case
                   when v_process_record_id is not null then
                       v_process_record_id
                   else
                       gom_process_master_seq.nextval
               end,
               nvl(p_revision, 1),
               p_description,
               1,
               p_parent_id,
               p_type,
               0,
               p_duedate,
               p_master_url,
               0,
               p_contents,
               p_priority,
               p_master_notes,
               p_master_workflow_complete ) returning master_id into v_process_record_id;

end gom_create_new_record_migration;
/

