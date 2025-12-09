-- liquibase formatted sql
-- changeset HALO:1764246455823 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_org_details.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_org_details.sql:null:fff1c26d0f13c9714f1c157eda14ac65feb7ebdf:create

create or replace procedure halo.gom_add_org_details (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation is called to fill organisation details from GOM_ORGENTITIES to MIR_REPORTER_DETAILS: 
1. Updates the details for organisation from GOM_ORGENTITIES to MIR_REPORTER_DETAILS
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2022-10-11 Ajay Jain: Created  HLP-2706
------------------------------------------------  
*/
    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_org_name                mir_reporter_details.org_name%type;
    l_parent_org_name         mir_reporter_details.parent_org_name%type;
    l_contact_first_name      mir_reporter_details.contact_first_name%type;
    l_contact_last_name       mir_reporter_details.contact_last_name%type;
    l_email_address           mir_reporter_details.email_address%type;
    l_street                  mir_reporter_details.street%type;
    l_city                    mir_reporter_details.city%type;
    l_postcode                mir_reporter_details.postcode%type;
    l_country                 mir_reporter_details.country%type;
    l_address                 mir_reporter_details.address%type;
    l_phone                   mir_reporter_details.phone%type;
    l_phone_extension         mir_reporter_details.phone_extension%type;
    l_mir_reporter_details_id mir_reporter_details.mir_reporter_details_id%type;
begin
    select
        go.orgentities_name,
        go.parent_id,
        go.e2b_givenname,
        go.e2b_familyname,
        go.e2b_emailaddress,
        go.e2b_streetaddress,
        go.e2b_city,
        go.e2b_postcode,
        go.e2b_countrycode,
        go.orgentities_address,
        go.e2b_tel,
        go.e2b_telextension,
        md.mir_reporter_details_id
    into
        l_org_name,
        l_parent_org_name,
        l_contact_first_name,
        l_contact_last_name,
        l_email_address,
        l_street,
        l_city,
        l_postcode,
        l_country,
        l_address,
        l_phone,
        l_phone_extension,
        l_mir_reporter_details_id
    from
        gom_process_master        gm,
        mir_contact_info_reporter mr,
        gom_orgentities           go,
        mir_reporter_details      md
    where
            gm.master_id = l_master_id
        and gm.current_revision = 1
        and gm.master_id = mr.master_id
        and gm.revision = mr.revision
        and mr.mir_contact_info_mfr_rep_details_id = md.mir_reporter_details_id
        and md.mir_reporter_details_type_id = 1
        and md.map_org_entities_id = go.orgentities_id
        and go.current_revision = 1;

    update mir_reporter_details md
    set
        org_name = l_org_name,
        parent_org_name = l_parent_org_name,
        contact_first_name = l_contact_first_name,
        contact_last_name = l_contact_last_name,
        email_address = l_email_address,
        street = l_street,
        city = l_city,
        postcode = l_postcode,
        country = l_country,
        address = l_address,
        phone = l_phone,
        phone_extension = l_phone_extension
    where
        md.mir_reporter_details_id = l_mir_reporter_details_id;

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Organisation details copied successfully.',
        p_pending_jobs => 0
    );

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to copy Organisation details.' || sqlerrm,
            p_pending_jobs => 0
        );
end;
/

