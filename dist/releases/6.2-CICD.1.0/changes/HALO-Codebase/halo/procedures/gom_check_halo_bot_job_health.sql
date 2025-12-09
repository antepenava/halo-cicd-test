-- liquibase formatted sql
-- changeset HALO:1764246462004 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_check_halo_bot_job_health.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_check_halo_bot_job_health.sql:null:b24356cf7419846e690baafa9129055d8ee1f621:create

create or replace procedure halo.gom_check_halo_bot_job_health is
    l_completed_last_hour number;
    l_last_completion     date;
    l_alarmmail           varchar2(500) := gom_get_common_profile_value('Core config', 'Insife Alarms email address');
begin
    gom_set_session_tz();

   -- Set security context ',
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    select
        count(1)
    into l_completed_last_hour
    from
        halo_bot_log
    where
            end_time > current_date - interval '60' minute
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    select
        max(end_time)
    into l_last_completion
    from
        halo_bot_log
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    if
        l_completed_last_hour = 0
        and l_alarmmail is not null
    then
        apex_mail.send(
            p_to        => l_alarmmail,
            p_from      => gom_get_common_profile_value('Core config', 'Sender email address'),
            p_body      => 'Last sucessfully completed job was ' || to_char(l_last_completion, 'DD-MON-YYYY HH24:MI'),
            p_body_html => 'Last sucessfully completed job was ' || to_char(l_last_completion, 'DD-MON-YYYY HH24:MI'),
            p_subj      => 'ALARM: The HALO automation bot has not completed within the past hour for '
                      || gom_get_common_profile_value('Application configuration', 'Title')
                      || ' (Entity: '
                      || sys_context('halo_ctx', 'HALO_ENTITY_ID')
                      || ')'
        );

        apex_mail.push_queue;
    end if;

end;
/

