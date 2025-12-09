-- liquibase formatted sql
-- changeset HALO:1764246523444 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_setup_timereg_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_setup_timereg_bot.sql:null:e693dbea96e6db4aba4897ca5429f7089bcf802e:create

create or replace procedure halo.gom_setup_timereg_bot (
    p_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation creates individual timereg. records - the automations creates records in the timereg. workflow by simply duplicating details (title and due date) of the record on which it runs
--                     The automation is configured via System configuration > Timereg switches
-- Input/Output:       N/A (should run scheduled)
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2021-03-29
--                     2.0, Updated (PSP) https://insife.atlassian.net/browse/HLP-6860 to check if records are already present (allow re-run) 
------------------------------------------------  

    v_master_id      number := gom_get_instance_master_id(p_instance_id);
    v_new_master_id  number;
    v_new_task_id    number;
    v_title          varchar2(255);
    v_duedate        date;
    v_wf_id          number := gom_get_common_profile_value('Timereg', 'Workflow ID');
    v_usergroup_id   number := gom_get_common_profile_value('Timereg', 'Role');
    v_master_type_id number := gom_get_common_profile_value('Timereg', 'Master Type ID');
    v_exists         number;
    cursor users is
    select
        user_login_id
    from
        gom_users
    where
            nvl(deleted, 0) = 0
        and user_login_id in (
            select
                users_in_groups_user_id
            from
                gom_users_in_groups
            where
                users_in_groups_usergroup_id = v_usergroup_id
        );

begin
    if
        v_wf_id is not null
        and v_usergroup_id is not null
    then
        select
            master_title,
            master_duedate
        into
            v_title,
            v_duedate
        from
            gom_process_master
        where
                master_id = v_master_id
            and current_revision = 1;

        for tr in users loop
            v_exists := 0;
            -- Check if record is already created
            begin
                select
                    count(1)
                into v_exists
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and master_title = v_title
                    and master_wf_id = v_wf_id
                    and master_user_id = tr.user_login_id;

            exception
                when others then
                    v_exists := 0;
            end;

            if v_exists = 0 then
                gom_newprocessrecord(
                    p_master_orgentity_id => gom_user_orgentity(tr.user_login_id),
                    p_master_title        => v_title,
                    p_master_duedate      => v_duedate,
                    p_master_wf_id        => v_wf_id,
                    p_master_parent_id    => v_master_id,
                    p_master_type         => v_master_type_id,
                    p_master_user_id      => tr.user_login_id,
                    p_master_id           => v_new_master_id
                ); 
                    -- Start workfow 
                sdb_wf_new_task_instance(
                    workflow_id       => v_wf_id,
                    task_id           => gom_get_first_wf_task_id(v_wf_id),
                    processrecord_id  => v_new_master_id,
                    prec_revision     => 1,
                    notes             => '',
                    origin_id         => null,
                    v_instance_id_out => v_new_task_id
                );

            end if;

        end loop; -- Training records

        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'GOM_SETUP_TIMEREG_BOT: Completed'
        where
            wf_task_instance_id = p_instance_id;

        gom_wf_instance_allcomplete(
            instance_id   => p_instance_id,
            dueby         => null,
            processeddate => current_timestamp
        );
    else
        gom_write_log('ERROR: GOM_SETUP_TIMEREG_BOT failed to run. Please make sure that System configuration > Timereg switches are populated with role and workflow ID.'
        );
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_SETUP_TIMEREG_BOT failed to run. ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_SETUP_TIMEREG_BOT: An unexpected error occured.'
        where
            wf_task_instance_id = p_instance_id;

end;
/

