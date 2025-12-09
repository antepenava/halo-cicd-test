-- liquibase formatted sql
-- changeset APEX_240100:1764327926660 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\functions\halo_check_credentials.sql
-- sqlcl_snapshot src/database/apex_240100/functions/halo_check_credentials.sql:null:863e2f0497a01fd9f17ea0d357e81c39ea6790a5:create

create or replace function apex_240100.halo_check_credentials (
    p_username   varchar2,
    p_pw         varchar2,
    p_schemaname varchar2
) return number as

    v_version           apex_240100.wwv_flow_fnd_user.web_password_version%type;
    v_security_group_id apex_240100.wwv_flow_fnd_user.security_group_id%type;
    v_authorized        number;
    v_hash              apex_240100.wwv_flow_fnd_user.web_password2%type;
    v_user_id           apex_240100.wwv_flow_fnd_user.user_id%type;
begin
    v_version := apex_240100.wwv_flow_crypto.get_current_password_version;
    begin
        select
            fu.user_id
        into v_user_id
        from
            apex_240100.wwv_flow_fnd_user fu
        where
                fu.user_name = p_username
            and default_schema = p_schemaname;

    exception
        when no_data_found then
            v_authorized := -1;
    end;

    begin
        select
            security_group_id
        into v_security_group_id
        from
            apex_240100.wwv_flow_fnd_user
        where
                user_name = p_username
            and default_schema = p_schemaname;

    exception
        when no_data_found then
            v_authorized := -2;
    end;

    if
        v_user_id is not null
        and v_security_group_id is not null
    then
        v_hash := apex_240100.wwv_flow_crypto.hash_password(
            p_password          => p_pw,
            p_version           => v_version,
            p_security_group_id => v_security_group_id,
            p_user_name         => p_username,
            p_user_id           => v_user_id
        );
    end if;

    if v_hash is not null then
        select
            count(1)
        into v_authorized
        from
            apex_240100.wwv_flow_fnd_user fu
        where
                fu.user_name = p_username
            and fu.web_password2 = v_hash;

    end if;

    return v_authorized;
end;
/

