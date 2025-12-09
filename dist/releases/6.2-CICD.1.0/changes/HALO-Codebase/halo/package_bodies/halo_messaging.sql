-- liquibase formatted sql
-- changeset HALO:1764246185330 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_messaging.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_messaging.sql:null:0161a459a38f744d1efeff2c6d7346a2abe4294b:create

create or replace package body halo.halo_messaging as
   /******************************************************************************
      NAME:       HALO_MESSAGING
      PURPOSE:    xxx in JSON format
      AUTHOR:     David Lomax
      
      Ver        Date        Author     Description
      ---------  ----------  ---------  ------------------------------------
      1.11       2024-02-06  lomaxd     3. Bugfix for assuming root tenant, if authentication is disabled.
      1.10       2024-01-17  lomaxd     2. Added overload of GET_TEMPLATE_ACK, for addition of p_Supplement_JSON.
      1.00       2023-12-22  lomaxd     1. Created this package
   ******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** HELPER FUNCTIONS ***************************************************

    function authenticate_tenant (
        p_tenant_id          in number,
        p_auth_hash          in varchar2,
        p_auth_timestamp_str in varchar2
    ) return number is
        v_tenant_id number;
        v_tz        varchar2(400);
    begin
        log_debug('AUTHENTICATE_TENANT', 'Read parameters from API as: p_Tenant_ID='
                                         || p_tenant_id
                                         || ', p_Auth_Hash='
                                         || p_auth_hash
                                         || ', p_Auth_Timestamp_Str='
                                         || p_auth_timestamp_str);

        select
            dbtimezone
        into v_tz
        from
            dual;

        execute immediate 'ALTER SESSION SET TIME_ZONE = '''
                          || v_tz
                          || '''';
      -- Check if Authentication is enabled in this environment
        if not global_config.get_value_boolean(global_config.k_key_api_auth_disabled) then
            if halodb.cross_schema.api_authenticate(
                p_tenant_id          => p_tenant_id,
                p_auth_hash          => p_auth_hash,
                p_auth_timestamp_str => p_auth_timestamp_str
            ) then
               -- AUTHENTICATION SUCCEEDED!
                v_tenant_id := p_tenant_id;
                log_info('AUTHENTICATE_TENANT',
                         'Authentication succceeded... recognized Tenant ' || to_char(v_tenant_id));
                halo_ctx.set_halo_entity_id(v_tenant_id);
            else
               -- AUTHENTICATION FAILED: Throw exception to stop processing
                log_warn('AUTHENTICATE_TENANT', 'Authentication failed!');
               --RAISE_APPLICATION_ERROR (k_EX_NOT_AUTHENTICATED, 'API requires authentication, but the sender could not be authenticated.');
            end if;
        else
            v_tenant_id := halodb.cross_schema.get_root_tenant_id;
            log_warn('AUTHENTICATE_TENANT', 'Authentication disabled, assuming root tenant!');
            halo_ctx.set_halo_entity_id(v_tenant_id);
        end if;

        return v_tenant_id;
    exception
        when others then
         -- Unhandled, unexpected exception!
            log_error('AUTHENTICATE_TENANT',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end authenticate_tenant;

    function get_template_ack (
        p_status          in varchar2,
        p_code            in number,
        p_message         in varchar2,
        p_supplement_json in clob
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_TEMPLATE_ACK', 'BEGIN');

      -- Build standard template
        select
            regexp_replace(
                json_object(
                    'HALO_message' value
                        json_object(
                            'OPERATION_RESULT_STATUS' value p_status,   -- "ERROR"
                            'OPERATION_RESULT_CODE' value p_code,     -- -1
                            'OPERATION_RESULT_MESSAGE' value p_message,   -- "Not Authenticated."
                            'DUMMY_PLACEHOLDER_KEY' value 'DUMMY_PLACEHOLDER_VALUE'
                        )
                ),
                '"DUMMY_PLACEHOLDER_KEY"\s*:\s*"DUMMY_PLACEHOLDER_VALUE"',
                p_supplement_json
            )
        into v_result
        from
            dual;

        return v_result;
    exception
        when others then
         -- Unhandled, unexpected exception!
            log_error('GET_TEMPLATE_ACK',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_template_ack;

   -- Wrapper
    function get_template_ack (
        p_status  in varchar2,
        p_code    in number,
        p_message in varchar2
    ) return clob is
    begin
        return get_template_ack(
            p_status          => p_status,
            p_code            => p_code,
            p_message         => p_message,
            p_supplement_json => null
        );
    end get_template_ack;

end;
/

