-- liquibase formatted sql
-- changeset HALO:1764246559155 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_nullify_mobile_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_nullify_mobile_user.sql:null:80aaa40e1d285a57755ba585b2c55a2c2bd2ef04:create

create or replace procedure halo.halo_nullify_mobile_user /******************************************************************************************************************
File Name     : HALO_NULLIFY_MOBILE_USER
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text   in varchar2,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out varchar2
) as

    v_json_text   varchar2(4000);
    v_resp        varchar2(4000);
    v_status_code number;
    v_user_id     number;
    v_sqlerrm     varchar2(4000);
    v_tenant_id   number;
begin
    v_json_text := p_json_text;
    v_tenant_id := p_tenant_id;
    halo.halo_ctx.set_halo_entity_id(v_tenant_id);
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    user_login_id varchar2 path '$.userLoginID'
                )
            )
    ) loop
        select
            user_id
        into v_user_id
        from
            gom_users
        where
            upper(user_login_id) = upper(case_rec.user_login_id);

        update gom_users
        set
            user_lastchanged = current_timestamp,
            deleted = 1,
            last_modified_date = current_timestamp
        where
            user_id = v_user_id;

        update gom_user_entities
        set
            nullified_date = current_timestamp,
            last_modified_date = current_timestamp
        where
            user_id = v_user_id;

    end loop;

    v_status_code := 200;
    v_resp := 'User deleted.';
    p_status_code := v_status_code;
    p_resp := v_resp;
    commit;
exception
    when no_data_found then
        p_status_code := 400;
        p_resp := 'User Login ID not found.';
        gom_write_log('ERROR: HALO_NULLIFY_MOBILE_USER: ' || sqlerrm);
    when others then
        p_status_code := 500;
        p_resp := sqlerrm;
        gom_write_log('ERROR: HALO_NULLIFY_MOBILE_USER: Unexpected error ' || sqlerrm);
end halo_nullify_mobile_user;
/

