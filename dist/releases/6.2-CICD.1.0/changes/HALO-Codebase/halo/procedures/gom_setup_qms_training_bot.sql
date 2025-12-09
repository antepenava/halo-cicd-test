-- liquibase formatted sql
-- changeset HALO:1764324957834 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_setup_qms_training_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_setup_qms_training_bot.sql:null:d9a48555e16780a85e3db7ccfc95e8acb362d448:create

create or replace procedure halo.gom_setup_qms_training_bot is 
------------------------------------------------ 
-- Purpose:            This automation creates individual training records (QMS documents) for users based on the configured roles/users in the Role > QMS document training workflow.
--                     The automation is record independent, and should run scheduled - it will run through all configurations, identify users based on their roles, and assign the lastest, APPROVED QMS document accordingly (if a training record do not already exist)
-- Input/Output:       N/A (should run scheduled)
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2021-03-29
------------------------------------------------  

    v_documents     apex_t_varchar2;
    v_role          number;
    v_new_master_id number;
    v_new_task_id   number;
    cursor training_recs is
    select
        role,
        users_in_groups_user_id,
        qmsdoc,
        qms_approved,
        qms_title
    from
        (
            select
                role,
                users_in_groups_user_id,
                qmsdoc,
                master_title qms_title,
                (
                    select
                        max(wf_task_instance_completedtime) qms_approved
                    from
                        gom_wf_task_instance
                    where
                            wf_task_processrecordid = qmsdoc
                        and process_record_revision = revision
                )            qms_approved
            from
                (
                    select
                        d.revision,
                        c.child_num_1 role,
                        g.users_in_groups_user_id,
                        d.master_id   qmsdoc,
                        d.master_title
                    from
                             gom_process_master gm
                        join gom_process_child c
                        join gom_users_in_groups g
                        join gom_users          u on u.user_login_id = g.users_in_groups_user_id
                                            and nvl(u.deleted, 0) = 0 on g.users_in_groups_usergroup_id = c.child_num_1 on c.child_id = gm.master_id
                                                                                                                           and c.child_revision = gm.revision
                                                                                                                           and c.page_id = 162
                        join gom_process_master d on gom_check_multi_val_lov(c.child_char4000_1, d.master_id) = 1
                                                     and d.master_approved_revision = 1
                                                     and nvl(d.master_deactivated, 0) = 0
                                                     and d.master_wf_id = 623
                    where
                            gm.master_wf_id = 1921
                        and nvl(gm.master_deactivated, 0) = 0
                        and gm.current_revision = 1
                )
        )
    where
        not exists (
            select
                1
            from
                     gom_wf_task_instance gi
                join gom_process_master t on t.master_id = gi.wf_task_processrecordid
                                             and t.revision = gi.process_record_revision
            where
                ( gi.wf_task_instance_completed = 0
                  or gi.wf_task_instance_completedtime > qms_approved )
                and t.master_parent_id = qmsdoc
                and nvl(t.master_deactivated, 0) = 0
                and t.master_user_id = users_in_groups_user_id
        );

begin 
  
  -- 1. loop through all records
      -- 2. Get all users assigned to the configured role
      -- 3. Create a new training record if the user do not already have a record for the current document revision (approved only)    

    for train in training_recs loop
        gom_newprocessrecord(
            p_master_orgentity_id => null,
            p_master_title        => train.qms_title,
            p_master_wf_id        => 622,
            p_master_parent_id    => train.qmsdoc,
            p_master_user_id      => train.users_in_groups_user_id,
            p_master_id           => v_new_master_id
        ); 
 
            -- Start workfow 
        sdb_wf_new_task_instance(
            workflow_id       => 622,
            task_id           => gom_get_first_wf_task_id(622),
            processrecord_id  => v_new_master_id,
            prec_revision     => 1,
            notes             => '',
            origin_id         => null,
            v_instance_id_out => v_new_task_id
        );

    end loop; -- Training records
exception
    when others then
        gom_write_log('ERROR: GOM_SETUP_TRAINING_BOT failed to run. ' || sqlerrm);
end;
/

