-- liquibase formatted sql
-- changeset HALO:1764246527668 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_task_custom_notifications_backend.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_task_custom_notifications_backend.sql:null:027c3537e277a1f3c57957f2df74e0b5bb15d691:create

create or replace procedure halo.gom_task_custom_notifications_backend is

    l_master_id            number;
    l_master_revision      number;
    l_wf_task_instance_id  number;
    l_cur_task_instance_id number;
    l_notif_id             number;
    l_message              varchar2(4000);
    l_groupsql             varchar2(4000);
    l_creatorsql           varchar2(4000);
    l_ruleapplicable       number := 0;
    l_user                 varchar2(255);
    l_useremail            varchar2(255);
    l_usertype             number;
------------------------------------------------
-- Purpose:           This procedure sends notifications if the conditions specified in backend notification configuration is fulfilled for a record.
--                    Notifications are send via email to users if:
--                            1. User is configured to receive emails
--                            2. User is subscribing to the configured notification roles
--                            3. User has access to the record OR user type is Distribution group
-- Input/Output:      N/A
-- Changes:           1.0, 2020-01-15 PSP, Created  [HALO Patch 2.1.1 / CSSERVICE-21896]
--                    2.0, 2020-02-16 PSP, HALO 2.2: Creator SQL updated to support record which are not currently in workflow
--                    3.0, 2021-03-27 PSP: Updated to send p_user_login_id to the email procedure (this ensures that burn links are created for light users) CSSERVICE-136891
--                    4.0, CSSERVICE-137615, JIRA HAL-64, Avoid notifications to readonly subscribtions and ensure proper links for records in complete state:
--                               Added "and nvl(gug.USERS_IN_GROUPS_READONLY, 0) = 0" in SQL query to get users
--                               "l_wf_task_instance_id := GOM_WF_CURRENT_TASK_INST_ID(l_master_id);" changed to use GOM_WF_LATEST_TASK_INST_ID
--                    5.0, JLP-345 Added deleted filter on users to ensure that mails only trigger on enabled users
--                    6.0, 2025-02-07 JD, HLP-8524 Align backend procedure with standard notification procedure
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
            type = 3
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');
-- Backend jobs
    type curtype is ref cursor;
    curnotif               curtype;
    currecs                curtype;
begin
    gom_set_session_tz();
-- Loop through configured notifications
    for config in notifconfig loop
        begin -- Get records in scope
            if substr(
                lower(config.where_clause),
                1,
                7
            ) = 'select ' then -- verify that the notification criteria is valid

                open currecs for config.where_clause;

                loop
                    fetch currecs into l_master_id;
                    exit when currecs%notfound;
                    l_wf_task_instance_id := gom_wf_latest_task_inst_id(l_master_id);
                    l_cur_task_instance_id := gom_wf_current_task_inst_id(l_master_id);
                    l_master_revision := gom_current_prec_revision(l_master_id);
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
                                      || ', gu.user_login_id) = 1 '
                                      ||
                            case
                                when l_cur_task_instance_id is not null then
                                    'AND (GOM_USER_TASK_INSTANCE_ACCESS(p_task_instance_id => '
                                    || l_cur_task_instance_id
                                    || ', p_user_id => gu.user_login_id) = 2 OR '
                                    || config.ignore_task_role_access
                                    || '=1)'
                            end
                                      || ' and (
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
                            and nvl(gug.USERS_IN_GROUPS_READONLY, 0) = 0
                      where gug.USERS_IN_GROUPS_USERGROUP_ID = '
                                      || config.usergroup_id;  
            -- Open cursor
                        open curnotif for l_groupsql;
                -- Fetch rows from result set one at a time:
                        loop
                            fetch curnotif into
                                l_useremail,
                                l_user,
                                l_usertype;
                            exit when curnotif%notfound;
                            if l_useremail is not null then
                                gom_send_custom_notification_email(
                                    p_user_login_id => l_user,
                                    p_recipient     => l_useremail,
                                    p_instance_id   => l_wf_task_instance_id,
                                    p_master_id     => l_master_id,
                                    p_usertype      => l_usertype,
                                    p_message       => config.notification_message,
                                    p_type          => 3,
                                    p_subject       => config.mail_subject
                                );

                                gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS_BACKEND. Custom backend notification to '
                                              || l_user
                                              || '. Message: '
                                              || config.notification_message
                                              || '. Record: ' || l_master_id);

                                if config.in_app_notification = 1 then -- Notification record in HALO
                                    gom_create_notification(
                                        p_notif_id        => gom_notifications_seq.nextval,
                                        p_master_id       => l_master_id,
                                        p_master_revision => l_master_revision,
                                        p_notification    => config.notification_message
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

                    if config.notify_creator = 1 then -- User creating the record (notified if the current task step switch for notification of creating user is enabled and the creating user has email notifications enabled)
                        l_creatorsql := 'select distinct gu.user_email, gu.user_login_id, gu.user_type  
                                    from gom_users gu
									join gom_process_master gm
                                    on gm.master_created_by = gu.user_login_id									
                                        join gom_wf_task_instance first_gi 
                                        on first_gi.WF_TASK_PROCESSRECORDID = gm.master_id 
                                        and first_gi.wf_task_instance_id in  
                                        (select min(wf_task_instance_id) from gom_wf_task_instance where  
                                        PROCESS_RECORD_REVISION = '
                                        || l_master_revision
                                        || ' 
                                        and WF_TASK_PROCESSRECORDID = '
                                        || l_master_id
                                        || ' 
                                        group by WF_TASK_PROCESSRECORDID) 
                                    where gu.EMAIL_NOTIFICATION = 1
                                        and nvl(gu.deleted, 0) = 0 ';
                        open curnotif for l_creatorsql;
                -- Fetch rows from result set one at a time (currently, only one creator is supported - loop is created for future use):
                        loop
                            fetch curnotif into
                                l_useremail,
                                l_user,
                                l_usertype;
                            exit when curnotif%notfound;
                            if l_useremail is not null then --- Creation
                                gom_send_custom_notification_email(
                                    p_user_login_id => l_user,
                                    p_recipient     => l_useremail,
                                    p_instance_id   => l_wf_task_instance_id,
                                    p_master_id     => l_master_id,
                                    p_usertype      => l_usertype,
                                    p_message       => config.notification_message,
                                    p_type          => 3,
                                    p_subject       => config.mail_subject
                                );

                                gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS_BACKEND. Task Creation notification send to Creator of record - '
                                              || l_user
                                              || '. Message: '
                                              || config.notification_message
                                              || '. Record: ' || l_master_id);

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
                            if l_useremail is not null then --- Creation

                                gom_send_custom_notification_email(
                                    p_user_login_id => l_user,
                                    p_recipient     => l_useremail,
                                    p_instance_id   => l_wf_task_instance_id,
                                    p_master_id     => l_master_id,
                                    p_usertype      => l_usertype,
                                    p_message       => config.notification_message,
                                    p_type          => 3,
                                    p_subject       => config.mail_subject
                                );

                                gom_write_log('INFO: GOM_TASK_CUSTOM_NOTIFICATIONS_BACKEND. Task assignment notification send to assigned user of record - '
                                              || l_user
                                              || '. Message: '
                                              || config.notification_message
                                              || '. Record: ' || l_master_id);

                            end if;

                            exit when curnotif%notfound;
                        end loop; 
				-- Close cursor: 
                        close curnotif;
                    end if;

                end loop;

                close currecs;
            end if;

        end;
    end loop;

exception
    when others then
        gom_write_log('ERROR: GOM_TASK_CUSTOM_NOTIFICATIONS_BACKEND: An unexpected error occured during task notification. Error: ' || substr
        (sqlerrm, 1, 2000));
end;
/

