-- liquibase formatted sql
-- changeset HALO:1764324960448 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_task_custom_notifications.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_task_custom_notifications.sql:null:aaa274c3e2b13ba358b279082ce19b1c021a01c9:create

create or replace procedure halo.gom_task_custom_notifications (
    p_task_instance_id in number,
    p_type             in number,
    p_routeback        in number default 0
) is

    l_master_id       number := gom_get_instance_master_id(p_task_instance_id);
    l_master_revision number := gom_current_prec_revision(l_master_id);
    l_notif_id        number;
    l_message         varchar2(4000);
    l_groupsql        varchar2(4000);
    l_creatorsql      varchar2(4000);
    l_ruleapplicable  number := 0;
    l_user            varchar2(255);
    l_useremail       varchar2(255);
    l_usertype        number;
    l_rerouted        number; 
------------------------------------------------ 
-- Purpose:           This procedure sends notifications on task completion or creation. Receipients are configured in the workflow task via roles. In addition to emails, a notification record is created for the notification group. 
--                    Notifications are send via email to users if: 
--                            1. User is configured to receive emails 
--                            2. User is subscribing to the configured notification roles 
--                            3. User has access to the record and write access to the current task instance OR user type is Distribution group and has access to the record
-- Input/Output:      p_type: 1 - Creation notification, 2 - Completion notification 
--                    p_task_instance_id: Instance triggering a notification 
--                    p_routeback: 1 if the procedure is triggered by a route-back action (i.e. the task was not completed to next step, but was sent back to the previous step) 
-- Changes:           1.0, 2020-01-15 PSP, Created 
--                    2.0, JLP-345 Added deleted filter on users to ensure that mails only trigger on enabled users
--                    2.1, PSP, 03-05-2022 Minor bug fix on the group query  
--                    3.0, 2023-09-01 JD: new switch NOTIFY_MASTER_ORG_ONLY to send notification only to users that have the record entity assigned (hlp-6052)
--                                        added record access restriction to Distribution group, distribution group user must have access to the record (hlp-5292)
--                    3.1, 2023-09-18 JD: new switch IGNORE_TASK_ROLE_ACCESS to send notifications to users with access to the record but without access to the task instance (HLP-6257)
--                    3.2, 2025-01-10 PSP: HLP-10994 Updated to allow filtering on assignees in addition to Creator.  
------------------------------------------------  
    -- Get configured notifications 
    cursor notifconfig is
    select
        id,
        usergroup_id,
        notify_creator,
        notify_assignee,
        where_clause,
        in_app_notification,
        notify_assign_group,
        type,
        notification_message,
        mail_subject,
        rerouted,
        routeback,
        nvl(notify_master_org_only, 0)  notify_master_org_only,
        nvl(ignore_task_role_access, 0) ignore_task_role_access
    from
        gom_wf_task_notifications
    where
        wf_task_id in (
            select
                wf_task_instance_taskid
            from
                gom_wf_task_instance
            where
                wf_task_instance_id = p_task_instance_id
        )
        and type = p_type;

    type curtype is ref cursor;
    curnotif          curtype;
begin
    begin
        select
            nvl(wf_task_instance_routedback, 0)
        into l_rerouted
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = p_task_instance_id;

    exception
        when others then
            l_rerouted := 0;
    end; 

  -- Loop through configured notifications for the task in scope 
    for config in notifconfig loop 

        -- Check if configuration is applicable for re-routed instances or normal instances - only proceed if the instance matches the configuration 
        -- If routing back FROM the current instance (p_routeback = 1) then do not notify. Instead configure the notification on the task that is the target of the route-back (i.e. previous task) 
        if
            ( nvl(config.rerouted, 0) = nvl(l_rerouted, 0)
            or config.rerouted is null )
            and ( nvl(p_routeback, 0) = nvl(config.routeback, 0)
            or config.routeback is null )
        then
            begin
                if substr(
                    lower(config.where_clause),
                    1,
                    7
                ) = 'select ' then -- verify that the notification criteria is valid 
                    execute immediate config.where_clause
                    into l_ruleapplicable
                        using l_master_id;
                end if;
            exception
                when others then
                    gom_write_log('GOM_TASK_CUSTOM_NOTIFICATIONS: Unexpected error when running WHERE clause for custom notification' || sqlerrm
                    );
            end;

            if l_ruleapplicable = 1
            or config.where_clause is null then
                if config.usergroup_id is not null then
                    l_groupsql := 'select distinct gu.user_email, gu.user_login_id, gu.user_type from 
                     gom_users_in_groups gug 
                         join gom_users gu on gug.users_in_groups_user_id = gu.user_login_id and gu.EMAIL_NOTIFICATION = 1 and user_email is not null 
                         and nvl(deleted, 0) = 0
                         and  
                            ( 
                                ( 
                                    GOM_MASTER_ACCESS('
                                  || l_master_id
                                  || ', gu.user_login_id) = 1  
                                    AND (GOM_USER_TASK_INSTANCE_ACCESS(p_task_instance_id => '
                                  || p_task_instance_id
                                  || ', p_user_id => gu.user_login_id) = 2 OR '
                                  || config.ignore_task_role_access
                                  || '=1)

									and (
                                        exists (select 1 from gom_process_master where master_id = '
                                  || l_master_id
                                  || ' and current_revision =1 
                                        and master_orgentity_id in (select ORGENTITY_ID from GOM_USER_OTHER_ORGANIZATIONS where USER_ID = gu.user_id))
                                        OR '
                                  || config.notify_master_org_only
                                  || '=0
                                    )

                                   ) 
                                OR 
								(
									GU.USER_TYPE = 2 
									AND GOM_MASTER_ACCESS('
                                  || l_master_id
                                  || ', gu.user_login_id) = 1  

									and (
                                        exists (select 1 from gom_process_master where master_id = '
                                  || l_master_id
                                  || ' and current_revision =1 
                                        and master_orgentity_id in (select ORGENTITY_ID from GOM_USER_OTHER_ORGANIZATIONS where USER_ID = gu.user_id))
                                        OR '
                                  || config.notify_master_org_only
                                  || '=0
                                    )
								)
                            ) -- Only mail-notify users who have data access to the record in scope or usertype is distribution group 
                      where gug.USERS_IN_GROUPS_USERGROUP_ID = '
                                  || config.usergroup_id;  

                    -- Open cursor & specify bind argument in USING clause: 
                    open curnotif for l_groupsql; 
                          -- Fetch rows from result set one at a time: 
                    loop
                        fetch curnotif into
                            l_useremail,
                            l_user,
                            l_usertype;
                        exit when curnotif%notfound;
                        if
                            p_type in ( 1 )
                            and l_useremail is not null
                        then --- Creation 

                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Task Creation notification send to '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                        elsif
                            p_type = 2
                            and l_useremail is not null
                        then -- Completion 
                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Completion notification send to '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                            if config.in_app_notification = 1 then  -- Notification record in HALO 
                                gom_create_notification(
                                    p_notif_id        => gom_notifications_seq.nextval,
                                    p_master_id       => l_master_id,
                                    p_master_revision => l_master_revision,
                                    p_notification    => config.mail_subject
                                                      || chr(13)
                                                      || config.notification_message
                                                      || chr(13)
                                                      || 'Record: '
                                                      || l_master_id,
                                    p_sender          => 'SYSTEM',
                                    p_recipient       => l_user,
                                    p_group_id        => null
                                );
                            end if;

                        end if;

                    end loop; 
                          -- Close cursor: 
                    close curnotif;
                end if;

                if config.notify_creator = 1 then  
                -- User creating the record (notified if the current task step switch for notification of creating user is enabled and the creating user has email notifications enabled) 
                    l_creatorsql := 'select gu.user_email, gu.user_login_id, gu.user_type  
                    from gom_wf_task_instance gi  
                       join gom_users gu   
                         join gom_wf_task_instance first_gi 
                         on first_gi.WF_TASK_INSTANCE_LOGIN_USER_ID = gu.USER_LOGIN_ID 
                         and first_gi.wf_task_instance_id in  
                          (select min(wf_task_instance_id) from gom_wf_task_instance where  
                          PROCESS_RECORD_REVISION = '
                                    || l_master_revision
                                    || ' 
                          and WF_TASK_PROCESSRECORDID = '
                                    || l_master_id
                                    || ' 
                          group by WF_TASK_PROCESSRECORDID) 
                     on gu.EMAIL_NOTIFICATION = 1
                     and nvl(gu.deleted, 0) = 0 
                     where gi.wf_task_instance_id  = '
                                    || p_task_instance_id;

                    open curnotif for l_creatorsql; 
                      -- Fetch rows from result set one at a time (currently, only one creator is supported - loop is created for future use): 
                    loop
                        fetch curnotif into
                            l_useremail,
                            l_user,
                            l_usertype;
                        exit when curnotif%notfound;
                        if
                            p_type in ( 1 )
                            and l_useremail is not null
                        then --- Creation 
                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Task Creation notification send to Creator of record - '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                        elsif
                            p_type = 2
                            and l_useremail is not null
                        then -- Completion 
                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Task Completion notification send to Creator of record - '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                            if config.in_app_notification = 1 then  -- Notification record in HALO 
                                gom_create_notification(
                                    p_notif_id        => gom_notifications_seq.nextval,
                                    p_master_id       => l_master_id,
                                    p_master_revision => l_master_revision,
                                    p_notification    => config.mail_subject
                                                      || chr(13)
                                                      || config.notification_message
                                                      || chr(13)
                                                      || 'Record: '
                                                      || l_master_id,
                                    p_sender          => 'SYSTEM',
                                    p_recipient       => l_user,
                                    p_group_id        => null
                                );
                            end if;

                        end if;

                        exit when curnotif%notfound;
                    end loop; 
                      -- Close cursor: 
                    close curnotif;
                end if;

                if config.notify_assignee > 0 then  
                -- User assigned to the record (notified if the current task step switch for notification of creating user is enabled and the creating user has email notifications enabled) 
                    l_creatorsql := 'select gu.user_email, gu.user_login_id, gu.user_type  
                     from 
                     gom_process_master m 
                     left join GOM_PROCESS_MASTER_X_ASSIGNEE ass on ass.gxa_master_id = m.master_id and ass.gxa_revision = m.revision  
                     and ass.assignment_type_id = '
                                    || config.notify_assignee
                                    || '
                     
                     join gom_users gu                           
                        on gu.EMAIL_NOTIFICATION = 1
                        and nvl(gu.deleted, 0) = 0  
                        
                     where 
                        m.revision = '
                                    || l_master_revision
                                    || ' 
                        and m.master_id = '
                                    || l_master_id
                                    || '
                        and gu.user_login_id = ass.GXA_MASTER_USER_ID
                        ' -- The original assigned user ID has not type - we use 2 as hardcoded type here.
                                    ;

                    open curnotif for l_creatorsql; 
                      -- Fetch rows from result set one at a time (currently, only one creator is supported - loop is created for future use): 
                    loop
                        fetch curnotif into
                            l_useremail,
                            l_user,
                            l_usertype;
                        exit when curnotif%notfound;
                        if
                            p_type in ( 1 )
                            and l_useremail is not null
                        then --- Creation 
                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Task Creation notification send to Creator/Assignee of record - '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                        elsif
                            p_type = 2
                            and l_useremail is not null
                        then -- Completion 
                            gom_send_custom_notification_email(
                                p_recipient     => l_useremail,
                                p_instance_id   => p_task_instance_id,
                                p_master_id     => l_master_id,
                                p_usertype      => l_usertype,
                                p_message       => config.notification_message,
                                p_type          => p_type,
                                p_subject       => config.mail_subject,
                                p_user_login_id => l_user
                            );

                            gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS. Task Completion notification send to Creator/Assignee of record - '
                                          || l_user
                                          || '. Message: '
                                          || config.notification_message
                                          || '. Record: ' || l_master_id);

                            if config.in_app_notification = 1 then  -- Notification record in HALO 
                                gom_create_notification(
                                    p_notif_id        => gom_notifications_seq.nextval,
                                    p_master_id       => l_master_id,
                                    p_master_revision => l_master_revision,
                                    p_notification    => config.mail_subject
                                                      || chr(13)
                                                      || config.notification_message
                                                      || chr(13)
                                                      || 'Record: '
                                                      || l_master_id,
                                    p_sender          => 'SYSTEM',
                                    p_recipient       => l_user,
                                    p_group_id        => null
                                );
                            end if;

                        end if;

                        exit when curnotif%notfound;
                    end loop; 
                      -- Close cursor: 
                    close curnotif;
                end if;

            end if;

        end if;
    end loop;

exception
    when others then
        gom_write_log('ERROR: GOM_TASK_CUSTOM_NOTIFICATIONS: An unexpected error occured during task notification. Error: ' || substr
        (sqlerrm, 1, 2000));
end;
/

