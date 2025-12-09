-- liquibase formatted sql
-- changeset HALO:1764246485731 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generate_manufacturer_ack.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generate_manufacturer_ack.sql:null:817370b4dfb1b3075a89e4213e6cd5e3d7325781:create

create or replace procedure halo.gom_generate_manufacturer_ack (
    p_instance_id number
) is  
------------------------------------------------  
-- Purpose:            This automation function generates and ACK to the Device manufacturer. The ack is send using the correspondence workflow (configurable) to the manufacturer email address.
-- Input/Output:       p_instance_id: The ID of the ICSR record (ACKs trigger from the ICSR record itself)
-- Changes:            1.0, 27-03-2022 Created (PSP) (HALO 4.0)  JIRA HAL-839
--                     2.0, 06-10-2022 PSP, Updated to remove dependency on master_id and revision in mir_reporter_details table  https://insife.atlassian.net/browse/HLP-2290
------------------------------------------------   
    v_master_id                number := gom_get_instance_master_id(p_instance_id);
    l_instance_id              number := p_instance_id;
    v_master_revision          number := gom_current_prec_revision(v_master_id);
    l_master_title             varchar2(255);
    l_email                    varchar2(500);
    l_correspondence_wf_id     number := gom_get_common_profile_value('MIR Acknowledgments', 'Correspondence Workflow ID');
    l_correspondence_type      varchar2(500) := gom_get_common_profile_value('MIR Acknowledgments', 'Master Type');
    l_correspondence_type_id   number;
    l_master_coreprocess       number;
    l_master_orgentity_id      number;
    l_correspondence_master_id number;
begin
    begin
        select
            master_orgentity_id,
            master_coreprocess,
            master_title,
            (
                select
                    type_id
                from
                    view_master_types
                where
                        wf_id = l_correspondence_wf_id
                    and type = l_correspondence_type
            )
        into
            l_master_orgentity_id,
            l_master_coreprocess,
            l_master_title,
            l_correspondence_type_id
        from
            gom_process_master
        where
                master_id = v_master_id
            and revision = v_master_revision;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Manufacturer ACK failed: Unable to get basic details on the MIR record',
                p_pending_jobs => null
            );

            return;
    end;

    begin
        select
            email_address
        into l_email
        from
                 mir_reporter_details m
            join mir_contact_info_reporter r on r.mir_contact_info_mfr_rep_details_id = m.mir_reporter_details_id
        where
                r.master_id = v_master_id
            and r.revision = v_master_revision;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Manufacturer ACK failed: Unable to retrieve manufacturer email details.',
                p_pending_jobs => null
            );

            return;
    end;

    if
        l_email is not null
        and l_correspondence_wf_id is not null
    then
        gom_create_new_record(
            p_parent_id      => v_master_id,
            p_wf_coreprocess => l_master_coreprocess,
            p_study_id       => null,
            p_org_dest_id    => null,
            p_orgentity_id   => l_master_orgentity_id,
            p_territory_id   => null,
            p_product_id     => null,
            p_title          => l_master_title,
            p_wf_id          => l_correspondence_wf_id,
            p_description    => null,
            p_type           => l_correspondence_type_id,
            p_duedate        => null,
            p_new_record     => l_correspondence_master_id
        );

        insert into gom_notifications (
            notif_id,
            master_id,
            master_revision,
            recipient
        ) values ( gom_notifications_seq.nextval,
                   l_correspondence_master_id,
                   1,
                   l_email );

        gom_complete_wf_step_bot(p_instance_id);
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Acknowledgment record (correspondence ID '
                       || l_correspondence_master_id
                       || ') created for '
                       || l_email,
            p_pending_jobs => null
        );

    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Manufacturer ACK failed: Please check if a workflow is configured for the Manufacturer ACK (this is typically configured by your system administrator)'
            ,
            p_pending_jobs => null
        );

        return;
    end if;

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Acknowledgment record (correspondence) generation failed',
            p_pending_jobs => null
        );

        gom_write_log('ERROR: GOM_GENERATE_MANUFACTURER_ACK - Error processesing record '
                      || v_master_id
                      || ' ' || sqlerrm);
end;
/

