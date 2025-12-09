-- liquibase formatted sql
-- changeset HALO:1764246180322 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_apex_util.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_apex_util.sql:null:827af593b93c55ca775da80c3efe395ae484521a:create

create or replace package body halo.halo_apex_util is
/******************************************************************************
   NAME:       HALO_APEX_UTIL - don't call it APEX_UTIL as it takes precedence over Oracle APEX_UTIL
   PURPOSE:    Proxy for access to some important Apex procedures.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023-12-22  lomaxd     1. Created this package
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

    procedure log_trace (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_trace, p_logtext);
    end log_trace;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- *************************************************** MAIN CODE ***************************************************

    procedure register_api_schema (
        p_schema_name in varchar2
    ) is
    begin

      -- Register this Schema for ORDS
        log_debug('REGISTER_REST_API', 'Enabling ORDS for Schema ('
                                       || p_schema_name
                                       || ')...');
        ords.enable_schema(
            p_enabled             => true,
            p_schema              => p_schema_name,   -- HALO
            p_url_mapping_type    => 'BASE_PATH',
            p_url_mapping_pattern => lower(p_schema_name),   --- halo
            p_auto_rest_auth      => false
        );

        log_info('REGISTER_REST_API', 'Enabling ORDS for Schema ('
                                      || p_schema_name
                                      || ')...   ...done!');
    end register_api_schema;

    procedure register_api_module (
        p_module_name in varchar2
    ) is
    begin

      -- Register the Module (group)
      -- Caution!  This will wipe out all APIs under the module!
        log_debug('REGISTER_REST_API', 'Registering Module ('
                                       || p_module_name
                                       || ')...');
        ords.define_module(
            p_module_name    => p_module_name,   -- product
            p_base_path      => '/'
                           || p_module_name
                           || '/',   -- /product/
            p_items_per_page => 25,
            p_status         => 'PUBLISHED',
            p_comments       => null
        );

        log_info('REGISTER_REST_API', 'Registering Module ('
                                      || p_module_name
                                      || ')...   ...done!');
    end register_api_module;

    procedure delete_rest_api (
        p_module_name in varchar2,
        p_pattern     in varchar2
    ) is
        v_module_name_u varchar2(2000 char);
        v_pattern_u     varchar2(2000 char);
    begin
        log_debug('DELETE_REST_API', 'BEGIN p_Module_Name='
                                     || p_module_name
                                     || ', p_Pattern='
                                     || p_pattern);
        v_module_name_u := upper(trim(p_module_name));
        v_pattern_u := upper(trim(p_pattern));
        for c_api in (
            select
                t.id as tid
            from
                     user_ords_templates t
                join user_ords_modules m on t.module_id = m.id
            where
                    upper(m.name) = v_module_name_u
                and upper(t.uri_template) = v_pattern_u
        ) loop
         -- Delete Handlers- not needed?
         -- USER_ORDS_HANDLERS
         -- ords_services.delete_handler(p_ID => 9999999999);

         -- Delete Template
         -- USER_ORDS_TEMPLATES
            ords_services.delete_template(p_id => c_api.tid);
            log_info('DELETE_REST_API', 'Deletion of ORDS service Succeeded!  (p_Module_Name='
                                        || p_module_name
                                        || ', p_Pattern='
                                        || p_pattern
                                        || ')');

        end loop;

        log_debug('DELETE_REST_API', 'END');
    exception
        when others then
            log_error('DELETE_REST_API',
                      'Deletion of ORDS service FAILED!  (p_Module_Name='
                      || p_module_name
                      || ', p_Pattern='
                      || p_pattern
                      || ';  Exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_rest_api;

    procedure register_rest_api (
        p_module_name   in varchar2,
        p_pattern       in varchar2,
        p_method        in varchar2,
        p_source_type   in varchar2,
        p_mimes_allowed in varchar2,
        p_priority      in number,
        p_etag_type     in varchar2,
        p_etag_query    in varchar2,
        p_comments      in varchar2,
        p_source        in clob
    ) is
        l_roles    owa.vc_arr;
        l_modules  owa.vc_arr;
        l_patterns owa.vc_arr;
    begin
        log_debug('REGISTER_REST_API', 'BEGIN p_Module_Name='
                                       || p_module_name
                                       || ', p_Pattern='
                                       || p_pattern
                                       || ', p_Method='
                                       || p_method
                                       || ', p_Source_Type='
                                       || p_source_type
                                       || ', p_MIMES_Allowed='
                                       || p_mimes_allowed
                                       || ', p_Priority='
                                       || p_priority
                                       || ', p_ETAG_Type='
                                       || p_etag_type
                                       || ', p_ETAG_Query='
                                       || p_etag_query
                                       || ', p_Comments='
                                       || p_comments
                                       || ', p_Source='
                                       || p_source);

      -- See: https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/18.3/aelig/ORDS-reference.html#GUID-BBB858FB-DB54-44E3-A2D5-387443FF6B8E

      -- First, delete existing Template (service)
        if k_delete_before_create then
            log_debug('REGISTER_REST_API', 'Deleting old Template ('
                                           || p_pattern
                                           || ')...');
            delete_rest_api(
                p_module_name => p_module_name,   -- 'product'
                p_pattern     => p_pattern   -- 'submitmpd'
            );
            log_info('REGISTER_REST_API', 'Deleting old Template ('
                                          || p_pattern
                                          || ')...   ...done!');
        end if;

      -- Create the Template (service)
        log_debug('REGISTER_REST_API', 'Registering Template ('
                                       || p_pattern
                                       || ')...');
        ords.define_template(
            p_module_name => p_module_name,   -- 'product'
            p_pattern     => p_pattern,   -- 'submitmpd'
            p_priority    => nvl(p_priority, 0),   --0
            p_etag_type   => nvl(p_etag_type, 'HASH'),   -- 'HASH'
            p_etag_query  => p_etag_query,   -- NULL
            p_comments    => p_comments   -- NULL
        );

        log_info('REGISTER_REST_API', 'Registering Template ('
                                      || p_pattern
                                      || ')...   ...done!');

      -- Add the POST Handler (method)
        log_debug('REGISTER_REST_API', 'Registering Handler ('
                                       || p_method
                                       || ')...');
        ords.define_handler(
            p_module_name   => p_module_name,   -- 'product'
            p_pattern       => p_pattern,   -- 'submitmpd'
            p_method        => nvl(p_method, 'POST'),   -- 'POST'
            p_source_type   => nvl(p_source_type, 'plsql/block'),   -- 'plsql/block' 
            p_mimes_allowed => nvl(p_mimes_allowed, 'application/json'),   -- 'application/json'
            p_comments      => p_comments,   -- NULL
            p_source        => p_source
        );

        log_info('REGISTER_REST_API', 'Registering Handler ('
                                      || p_method
                                      || ')...   ...done!');

      --ORDS.DEFINE_PARAMETER
      --(
      --   p_module_name        IN ords_modules.name%type,
      --   p_pattern            IN ords_templates.uri_template%type,
      --   p_method             IN ords_handlers.method%type,
      --   p_name               IN ords_parameters.name%type ,
      --   p_bind_variable_name IN ords_parameters.bind_variable_name%type DEFAULT NULL,
      --   p_source_type        IN ords_parameters.source_type%type DEFAULT 'HEADER',
      --   p_param_type         IN ords_parameters.param_type%type DEFAULT 'STRING',
      --   p_access_method      IN ords_parameters.access_method%type DEFAULT 'IN',
      --   p_comments           IN ords_parameters.comments%type DEFAULT NULL
      --);

      -- Add Header Parameters
        log_debug('REGISTER_REST_API', 'Registering Parameters (p_Module_Name='
                                       || p_module_name
                                       || ', p_Pattern='
                                       || p_pattern
                                       || ', p_Method='
                                       || p_method
                                       || ')...');

        ords.define_parameter(
            p_module_name        => p_module_name,
            p_pattern            => p_pattern,
            p_method             => nvl(p_method, 'POST'),
            p_name               => 'Auth_Timestamp',
            p_bind_variable_name => 'p_Auth_Timestamp_Str',
            p_source_type        => 'HEADER',
            p_param_type         => 'STRING',
            p_access_method      => 'IN',
            p_comments           => p_comments
        );

        ords.define_parameter(
            p_module_name        => p_module_name,
            p_pattern            => p_pattern,
            p_method             => nvl(p_method, 'POST'),
            p_name               => 'Auth_Hash',
            p_bind_variable_name => 'p_Auth_Hash',
            p_source_type        => 'HEADER',
            p_param_type         => 'STRING',
            p_access_method      => 'IN',
            p_comments           => p_comments
        );

        ords.define_parameter(
            p_module_name        => p_module_name,
            p_pattern            => p_pattern,
            p_method             => nvl(p_method, 'POST'),
            p_name               => 'Tenant_ID',
            p_bind_variable_name => 'p_Tenant_ID',
            p_source_type        => 'HEADER',
            p_param_type         => 'INT',
            p_access_method      => 'IN',
            p_comments           => p_comments
        );

        log_info('REGISTER_REST_API', 'Registering Parameters (p_Module_Name='
                                      || p_module_name
                                      || ', p_Pattern='
                                      || p_pattern
                                      || ', p_Method='
                                      || p_method
                                      || ')...   ...done!');

      -- Register privileges
        log_debug('REGISTER_REST_API', 'Registering Privileges (p_Module_Name='
                                       || p_module_name
                                       || ', p_Pattern='
                                       || p_pattern
                                       || ', p_Method='
                                       || p_method
                                       || ')...');

        ords.define_privilege(
            p_privilege_name => 'APIUSER',
            p_roles          => l_roles,
            p_patterns       => l_patterns,
            p_modules        => l_modules,
            p_label          => 'APIUSER',
            p_description    => '',
            p_comments       => null
        );

        log_info('REGISTER_REST_API', 'Registering Privileges (p_Module_Name='
                                      || p_module_name
                                      || ', p_Pattern='
                                      || p_pattern
                                      || ', p_Method='
                                      || p_method
                                      || ')...   ...done!');

        commit;
        log_info('REGISTER_REST_API', 'Registration of ORDS service Succeeded!  (p_Module_Name='
                                      || p_module_name
                                      || ', p_Pattern='
                                      || p_pattern
                                      || ', p_Method='
                                      || p_method
                                      || ', p_Source_Type='
                                      || p_source_type
                                      || ', p_MIMES_Allowed='
                                      || p_mimes_allowed
                                      || ', p_Priority='
                                      || p_priority
                                      || ', p_ETAG_Type='
                                      || p_etag_type
                                      || ', p_ETAG_Query='
                                      || p_etag_query
                                      || ', p_Comments='
                                      || p_comments
                                      || ', p_Source='
                                      || p_source
                                      || ')');

        log_debug('REGISTER_REST_API', 'END');
    exception
        when others then
            log_error('REGISTER_REST_API',
                      'Registration of ORDS service FAILED!  (p_Module_Name='
                      || p_module_name
                      || ', p_Pattern='
                      || p_pattern
                      || ', p_Method='
                      || p_method
                      || ', p_Source_Type='
                      || p_source_type
                      || ', p_MIMES_Allowed='
                      || p_mimes_allowed
                      || ', p_Priority='
                      || p_priority
                      || ', p_ETAG_Type='
                      || p_etag_type
                      || ', p_ETAG_Query='
                      || p_etag_query
                      || ', p_Comments='
                      || p_comments
                      || ', p_Source='
                      || p_source
                      || ');  Exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end register_rest_api;

    procedure register_rest_apis is
    begin
      -- Register this Schema for ORDS
        register_api_schema(p_schema_name => k_user_name);

      --Process Modules
        for c_module in (
            select distinct
                api_module
            from
                halodb.vw_gom_halo_api a
            where
                a.source_code is not null
        ) loop
            log_debug(
                p_procname => 'REGISTER_REST_APIS',
                p_logtext  => 'Processing Module: ' || c_module.api_module
            );

         -- Register Module
            register_api_module(p_module_name => c_module.api_module);

         -- Register all APIs from the table
            for c_api in (
                select
                    src.entity_id,
                    src.api_module,
                    src.api_endpoint,
                    src.api_method,
               --SRC.API_KEY,
                    src.enabled,
                    src.source_code
                from
                    (
                        select
                            a.entity_id,
                            a.api_module,
                            a.api_endpoint,
                            a.api_method,
                     --A.API_KEY,
                            a.enabled,
                            a.source_code,
                            row_number()
                            over(partition by a.api_module, a.api_endpoint, a.api_method
                                 order by
                                     a.entity_id, a.enabled desc
                            ) rn
                        from
                            halodb.vw_gom_halo_api a
                        where
                            a.source_code is not null
                            and a.api_module = c_module.api_module
                    ) src
                where
                    rn = 1
            ) loop
                log_debug(
                    p_procname => 'REGISTER_REST_APIS',
                    p_logtext  => 'Registering API: '
                                 || c_api.api_module
                                 || '/'
                                 || c_api.api_endpoint
                                 || '/'
                                 || c_api.api_method
                );

                begin
                    register_rest_api(
                        p_module_name   => c_api.api_module,
                        p_pattern       => c_api.api_endpoint,
                        p_method        => c_api.api_method,
                        p_source_type   => null,
                        p_mimes_allowed => null,
                        p_priority      => null,
                        p_etag_type     => null,
                        p_etag_query    => null,
                        p_comments      => 'Auto-registered by HALO_APEX_UTIL on ' || to_char(current_timestamp, 'rrrr-mm-dd hh24:mi:ss'
                        ),
                        p_source        => c_api.source_code
                    );

                    commit;
                exception
                    when others then
                        log_error('REGISTER_REST_APIS',
                                  'Unhandled exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end loop;

        end loop;

    end register_rest_apis;

end halo_apex_util;
/

