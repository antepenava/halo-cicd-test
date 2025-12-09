-- liquibase formatted sql
-- changeset HALODB:1764246616817 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\global_root_config.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/global_root_config.sql:null:f1268a80ad520b506c6d23d7b51e88f1372d1e76:create

create or replace package body halodb.global_root_config is
/******************************************************************************
   NAME:       GLOBAL_ROOT_CONFIG (ProHalo version)
   PURPOSE:    Global Configuration lookups.
               This package represents the system/environment-wide equivalent of its HALO (per tenant) counterpart.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.31       2024/09/10  lomaxd     37. HLP-10360: Try to avoid some errors if duplicate config exists.
   3.3        2024/02/06  lomaxd     36. Added DISABLE_AUTHENTICATION + ENABLE_AUTHENTICATION.
   3.2        2024/02/05  lomaxd     35. Added overload of SET_VALUE with p_Entity_Specific parameter.
   3.1        2023/12/19  lomaxd     34. Added DO_IDX_ALL.  Added exception handlers.  Shuffled proc order by dependency.
   3.0        2023/12/19  lomaxd     33. Cleaned up multitenant config distribution.  SET_DEFAULTS_GLOBAL now calls MPD_PI_SP_BULK.INIT_MPD_PI_COMBINATIONS + MPD_PI_SP_BULK.COPY_MPD_PI_COMBINATIONS directly.
   2.9        2023/12/06  lomaxd     32. Added default Source.
   2.8        2023/11/21  lomaxd     31. Added MAKE_LIST_ENTITY_SPECIFIC to COPY_GOM_LV_TO_ALL_TENANTS, otherwise there are apparent duplicates (ENTITY_ID=1 + x)
   2.7        2023/11/16  lomaxd     30. Removed tenant-specific logic, which is delegated to HALO.GLOBAL_CONFIG.  (So code is in one place).
   2.6        2023/11/10  lomaxd     29. Moved enumeration of Tenants for config management from ICSR_CODING_BULK/MIR_CODING_BULK/PI_SP_BULK packages to here.
   2.5        2023/11/07  lomaxd     28. Use constant k_LV_REFID_Automation_functions.  Improved REGISTER_AUTOMATORS to delete redundant records of automation functions.
   2.4        2023/10/25  lomaxd     27. Added COPY_GOM_LV.  Call COPY_GOM_LV + MPD_PI_SP_BULK.COPY_MPD_PI_COMBINATIONS to initialize other tenants.
   2.3        2023/10/10  lomaxd     26. Improved REGISTER_AUTOMATORS.
   2.2        2023/09/26  lomaxd     25. New package instance as GLOBAL_ROOT_CONFIG, operating on ENTITY_ID=1 only for ProHalo.
   2.1        2023/09/23  lomaxd     24. Added function GET_LOGGING_LEVEL.
   2.01       2023/08/23  lomaxd     23. Added SET_VALUE overload without Description.
   2.0        2023/07/23  lomaxd     22. Added REGISTER_AUTOMATORS.
   1.99       2023/07/10  lomaxd     21. HLP-5665: Added switch to always augment Drug with Substances from coded Drug (for DKMA).
   1.98       2023/07/04  lomaxd     20. HLP-5391: Generate Obfuscation config, added Merge to copy table name from 'MIR_REPORTER_DETAILS' to 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS', for specific PII flag.
   1.97       2023/07/04  lomaxd     19. Added 'SMTP Disabled'.  Mail enabled for all clients except DKMA. 
   1.96       2023/06/23  lomaxd     18. HLP-5468: Switched off CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE.
   1.95       2023/06/15  lomaxd     17. Added FIND_MEDDRA_COL_SERIOUS + GET_MEDDRA_COL_ALERT_MASTER_ID to detect the MedDRA Serious + Alert terms collection.
   1.94       2023/06/13  lomaxd     16. Adjusted default + MHRA configuration to disable "lower coding" and "copy to case" for ICSRs.
   1.93       2023/05/24  lomaxd     15. Added NVT standard/custom naming update for default vs. MHRA config.
   1.92       2023/04/18  lomaxd     14. Added CODING_ICSR_DRUG_DIRECT_USING_EU_NAME_PART_FIELDS to skip DKMA coding.
   1.91       2023/04/17  lomaxd     13. Added GET_ENVIRONMENT_NAME, GET_ENVIRONMENT_TIER, SET_ENVIRONMENT_NAME, SET_ENVIRONMENT_TIER, EMAIL_PARAMETERS and Parameter/Key constants.
   1.9        2023/03/23  lomaxd     12. Added missing SMTP Server config, and non-overwrite of Description/Visibility if input parameter is NULL.
   1.8        2023/03/23  lomaxd     11. Added MedDRA current version fallback.
   1.7        2023/03/22  lomaxd     10. Added more coding switches.
   1.6        2023/03/21  lomaxd     9. Added coding switches for DKMA.
   1.51       2023/02/22  lomaxd     8. Bugfix for Autonomous transaction error.
   1.5        2023/02/22  lomaxd     7. Made all parameters Visible.  Added parameters for copying coded device info back to case.
   1.4        2023/02/20  lomaxd     6. Added MedDRA collection getters
   1.3        2023/02/08  lomaxd     5. Added wrappers to return result as a Boolean (for flags in config), and Number.
   1.21       2023/01/30  lomaxd     4. Made AUTONOMOUS_TRANSACTION.  Added Obfuscation config.
   1.2        2023/01/05  lomaxd     3. Added overload of SET_KEY with Visible flag, to expose SMTP settings to the Mart.
   1.1        2022/10/06  lomaxd     2. Added version for Key only
   1.0        2022/08/16  lomaxd     1. Created this package
******************************************************************************/

   --   -- Parameter > Key > Value
   --
   --   SELECT
   --      LK.LV_CHARVAL1 PARAMETER,
   --      LK.LV_CHARVAL3 KEY,
   --      LK.LV_CHARVAL4 DESCRIPTION,
   --      LK.LV_CHARVAL2 VALUE
   --   FROM   GOM_LV LK
   --   WHERE  LV_REFID = k_LV_REFID_Config_Switches
   --   ORDER BY 1, 2, 3, 4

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

    procedure do_idx_all is
    begin
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'BEGIN'
        );
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'Unlocking stats for table GOM_LV...'
        );
        halo_db_util.unlock_stats('GOM_LV');
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'Dropping Indexes from table GOM_LV...'
        );
        halo_db_util.drop_tbl_indexes('GOM_LV');
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'Recreating Indexes from table GOM_LV...'
        );
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX GOM_LV_ID ON GOM_LV (LV_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX GOM_LV_ENTID_ID ON GOM_LV (LV_ID, ENTITY_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_LAST_MODIFIED_DATE ON GOM_LV (LAST_MODIFIED_DATE) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID ON GOM_LV (ENTITY_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_REFID ON GOM_LV (LV_REFID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID ON GOM_LV (ENTITY_ID, LV_REFID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_NUMVAL1 ON GOM_LV (ENTITY_ID, LV_REFID, LV_NUMVAL1) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_NUMVAL1 ON GOM_LV (ENTITY_ID, LV_REFID, LV_NUMVAL2) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_NUMVAL12 ON GOM_LV (ENTITY_ID, LV_REFID, LV_NUMVAL1, LV_NUMVAL2) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_LV_CHARVAL1 ON GOM_LV (ENTITY_ID, LV_REFID, LV_CHARVAL1) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_LV_CHARVAL2 ON GOM_LV (ENTITY_ID, LV_REFID, LV_CHARVAL2) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_LV_CHARVAL3 ON GOM_LV (ENTITY_ID, LV_REFID, LV_CHARVAL3) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_LV_CHARVAL12 ON GOM_LV (ENTITY_ID, LV_REFID, LV_CHARVAL1, LV_CHARVAL2) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_ALL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOM_LV_ENTID_REFID_LV_CHARVAL13 ON GOM_LV (ENTITY_ID, LV_REFID, LV_CHARVAL1, LV_CHARVAL3) LOGGING TABLESPACE USERS;'
        );

        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'Analyzing table GOM_LV...'
        );
        halo_db_util.analyze_table('GOM_LV', 100);
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'Locking stats for table GOM_LV...'
        );
        halo_db_util.lock_stats('GOM_LV');
        log_debug(
            p_procname => 'DO_IDX_ALL',
            p_logtext  => 'END'
        );
    end do_idx_all;

   -- *************************************************** MAIN CODE ***************************************************

   -- Peter's old standalone function
    function gom_get_common_profile_value (
        parameter in varchar2,
        key       in varchar2,
        flip      in number default 0
    ) return varchar2 is
    begin
        return gom_get_common_profile_value(
            parameter => parameter,
            key       => key,
            flip      => flip
        );
    end gom_get_common_profile_value;

   -- Principal overload
    function get_value (
        p_parameter     in varchar2,
        p_key           in varchar2,
        p_language_code in varchar2,
        p_entity_id     in number
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
      --LOG_DEBUG('GET_VALUE', 'BEGIN p_Parameter=' || p_Parameter || ', p_Key=' || p_Key);

      -- Parameter (CV1) > Key (CV3) > Value (CV2)

      -- Get the Value from LV_CHARVAL2
        select /*+ INDEX(LK,IDX_SYS_CONFIG_KEY) NO_CPU_COSTING NO_STATEMENT_QUEUING */ distinct   -- HLP-10360: We can get around some dups, but not all
            trim(lk.lv_charval2) value
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = k_lv_refid_config_switches
            and upper(lk.lv_charval3) = upper(p_key)         -- OK
            and upper(lk.lv_charval1) = upper(p_parameter)   -- OK (wont be used by Index)
            and lk.lv_language_code = nvl(p_language_code, lk.lv_language_code)
            and lk.entity_id = nvl(p_entity_id, k_root_entity_id);

        return v_result;
    exception
        when too_many_rows then
            log_error('GET_VALUE',
                      'TOO_MANY_ROWS exception in GET_VALUE (p_Parameter='
                      || p_parameter
                      || ', p_Key='
                      || p_key
                      || ', p_Language_Code='
                      || p_language_code
                      || ', p_Entity_ID='
                      || p_entity_id
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
        when no_data_found then
         -- This will happen a lot, and is OK.
            return null;
        when others then
         -- Log Error
            log_error('GET_VALUE',
                      'Unhandled exception in GET_VALUE (p_Parameter='
                      || p_parameter
                      || ', p_Key='
                      || p_key
                      || ', p_Language_Code='
                      || p_language_code
                      || ', p_Entity_ID='
                      || p_entity_id
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value;

   -- Overload
    function get_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return varchar2 is
    begin
        return get_value(
            p_parameter     => p_parameter,
            p_key           => p_key,
            p_language_code => null,
            p_entity_id     => p_entity_id
        );
    end get_value;

   -- Overload
    function get_value (
        p_key       in varchar2,
        p_entity_id in number
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_VALUE', 'BEGIN p_Key=' || p_key);

      -- Parameter (CV1) > Key (CV3) > Value (CV2)

      -- Get the Value from LV_CHARVAL4
        select /*+ INDEX(LK,IDX_SYS_CONFIG_KEY) NO_CPU_COSTING NO_STATEMENT_QUEUING */
            trim(lk.lv_charval2) value
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = k_lv_refid_config_switches
            and upper(lk.lv_charval3) = upper(p_key)  -- OK
            and lk.entity_id = nvl(p_entity_id, k_root_entity_id);

        return v_result;
    exception
        when too_many_rows then
            log_error('GET_VALUE',
                      'TOO_MANY_ROWS exception in GET_VALUE (p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
        when no_data_found then
         -- This will happen a lot, and is OK.
            return null;
        when others then
         -- Log Error
            log_error('GET_VALUE',
                      'Unhandled exception in GET_VALUE (p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value;

   -- Wrapped with Boolean result
    function get_value_boolean (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return boolean is
    begin
        return
            case substr(
                get_value(
                    p_parameter => p_parameter,
                    p_key       => p_key,
                    p_entity_id => p_entity_id
                ),
                1,
                1
            )
                when '1' then
                    true
                when 'Y' then
                    true
                when 'T' then
                    true
                else
                    false
            end;
    exception
        when others then
            log_error('GET_VALUE_BOOLEAN',
                      'Unhandled exception in GET_VALUE (p_Parameter='
                      || p_parameter
                      || ', p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value_boolean;

   -- Wrapped with Number result
    function get_value_number (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return number is
        v_result number;
    begin
        v_result := to_number ( get_value(
            p_parameter => p_parameter,
            p_key       => p_key,
            p_entity_id => p_entity_id
        ) );

        return v_result;
    exception
        when others then
            log_error('GET_VALUE_NUMBER',
                      'Unhandled exception in GET_VALUE (p_Parameter='
                      || p_parameter
                      || ', p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value_number;

   -- Wrapped with Boolean result
    function get_value_boolean (
        p_key       in varchar2,
        p_entity_id in number
    ) return boolean is
    begin
        return
            case substr(
                get_value(
                    p_key       => p_key,
                    p_entity_id => p_entity_id
                ),
                1,
                1
            )
                when '1' then
                    true
                when 'Y' then
                    true
                when 'T' then
                    true
                else
                    false
            end;
    exception
        when others then
         -- Log Error
            log_error('GET_VALUE_BOOLEAN',
                      'Unhandled exception in GET_VALUE (p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value_boolean;

   -- Wrapped with Number result
    function get_value_number (
        p_key       in varchar2,
        p_entity_id in number
    ) return number is
        v_result number;
    begin
        v_result := to_number ( get_value(
            p_key       => p_key,
            p_entity_id => p_entity_id
        ) );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_VALUE_BOOLEAN',
                      'Unhandled exception in GET_VALUE (p_Key='
                      || p_key
                      || '): '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_value_number;

   -- As an exception, this is needed here as well as in HALO.GLOBAL_CONFIG, because the MEDDRA_LOAD_ROOT package calls it.
    function find_meddra_col_serious (
        p_entity_id in number
    ) return number is
        v_collection_id number;
    begin

      -- Detect the COLLECTION_ID holding the Serious terms
        select
            collection_id
        into v_collection_id
        from
            (
                select
                    mc.collection_id,
                    gpm.master_title,
                    gpm.master_description,
                    wf.wf_name,
                    count(1)
                from
                         meddra_x_collection mc
                    join gom_process_master gpm on mc.collection_id = gpm.master_id
                                                   and mc.collection_revision = gpm.revision
                                                   and gpm.current_revision = 1
                                                   and nvl(gpm.master_deactivated, 0) = 0
                    join gom_wf             wf on gpm.master_wf_id = wf.wf_id
                where
                    regexp_like ( upper(gpm.master_title),
                                  'MEDDRA|SERIOUS|MEDICALLY SIGNIFICANT' )
                    or regexp_like ( upper(gpm.master_description),
                                     'MEDDRA|SERIOUS|MEDICALLY SIGNIFICANT' )
                    or regexp_like ( upper(wf.wf_name),
                                     'MEDDRA|SERIOUS|MEDICALLY SIGNIFICANT' )
                group by
                    mc.collection_id,
                    gpm.master_title,
                    gpm.master_description,
                    wf.wf_name
                having
                    count(1) >= 1000
                order by
                    count(1) desc
            )
        where
            rownum = 1;

        return v_collection_id;
    exception
        when others then
            return null;
    end find_meddra_col_serious;

    function get_logging_level return number is
    begin
        return get_value_number(
            p_parameter => k_parameter_core_config,
            p_key       => halo.global_config.k_key_logging_level,
            p_entity_id => 1
        );
    end get_logging_level;

    function get_environment_name return varchar2 is
    begin
        return get_value(
            p_parameter => k_parameter_core_config,
            p_key       => halo.global_config.k_key_environment_name,
            p_entity_id => 1
        );
    end get_environment_name;

    function get_environment_tier return varchar2 is
    begin
        return get_value(
            p_parameter => k_parameter_core_config,
            p_key       => halo.global_config.k_key_environment_tier,
            p_entity_id => 1
        );
    end get_environment_tier;

   -- Shiny new, with visible flag
    procedure set_value (
        p_parameter       in varchar2,
        p_key             in varchar2,
        p_value           in varchar2,
        p_description     in varchar2,
        p_visible         in number,
        p_entity_id       in number,
        p_entity_specific in number
    ) is
        pragma autonomous_transaction;
    begin
        log_debug('SET_VALUE', 'BEGIN p_Parameter='
                               || p_parameter
                               || ', p_Key='
                               || p_key
                               || 'p_Value='
                               || p_value
                               || 'p_Description='
                               || p_description);

        merge into gom_lv tgt
        using (
            select
            -- Parameter (CV1) > Key (CV3) > Value (CV2)
                trim(p_parameter)          lv_charval1,  -- PARAMETER,
                trim(p_key)                lv_charval3,  -- KEY,
                trim(p_value)              lv_charval2,  -- VALUE,
                trim(p_description)        lv_charval4,  -- DESCRIPTION,
                nvl(p_visible, 0)          lv_numval1,   -- VISIBILITY FLAG
                k_lv_refid_config_switches lv_refid,
                current_timestamp          lv_lastchanged,
                1                          lv_is_factory,
                p_entity_specific          entity_specific,
                p_entity_id                entity_id
            from
                dual
        ) src on ( ( src.lv_charval1 = tgt.lv_charval1 )
                   and ( src.lv_charval3 = tgt.lv_charval3 )
                   and ( src.lv_refid = tgt.lv_refid )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.lv_id,
            tgt.lv_charval1,
            tgt.lv_charval2,
            tgt.lv_charval3,
            tgt.lv_charval4,
            tgt.lv_numval1,
            tgt.lv_refid,
            tgt.lv_createtime,
            tgt.lv_is_factory,
            tgt.entity_specific,
            tgt.entity_id )
        values
            ( halo.gom_lv_seq.nextval,
              src.lv_charval1,
              src.lv_charval2,
              src.lv_charval3,
              src.lv_charval4,
              src.lv_numval1,
              src.lv_refid,
              src.lv_lastchanged,
              src.lv_is_factory,
              src.entity_specific,
              p_entity_id )
        when matched then update
        set tgt.lv_charval2 = src.lv_charval2,                              -- VALUE
            tgt.lv_charval4 = nvl(src.lv_charval4, tgt.lv_charval4),        -- DESCRIPTION (don't wipe if NULL)
            tgt.lv_numval1 = coalesce(src.lv_numval1, tgt.lv_numval1, 0),   -- VISIBILITY FLAG
            tgt.lv_lastchanged = src.lv_lastchanged,
            tgt.lv_is_factory = src.lv_is_factory,
            tgt.entity_specific = src.entity_specific;

        commit;
        log_debug('SET_VALUE', 'END');
    exception
        when others then
         -- Log Error
            log_error('SET_VALUE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_value;

   -- Wrapper with visible flag
    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number,
        p_entity_id   in number
    ) is
    begin
        set_value(
            p_parameter       => p_parameter,
            p_key             => p_key,
            p_value           => p_value,
            p_description     => p_description,
            p_visible         => null,
            p_entity_id       => p_entity_id,
            p_entity_specific => null
        );
    end set_value;

   -- Wrapper without visible flag
    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_entity_id   in number
    ) is
    begin
        set_value(
            p_parameter   => p_parameter,
            p_key         => p_key,
            p_value       => p_value,
            p_description => p_description,
            p_visible     => null,
            p_entity_id   => p_entity_id
        );
    end set_value;

   -- Wrapper without visible flag, or Description
    procedure set_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_value     in varchar2,
        p_entity_id in number
    ) is
    begin
        set_value(
            p_parameter   => p_parameter,
            p_key         => p_key,
            p_value       => p_value,
            p_description => null,
            p_visible     => null,
            p_entity_id   => p_entity_id
        );
    end set_value;

    procedure set_environment_name (
        p_name in varchar2
    ) is
    begin
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => halo.global_config.k_key_environment_name,
            p_value       => p_name,
            p_description => 'Environment Descriptor',
            p_visible     => 1,
            p_entity_id   => 1
        );
    end set_environment_name;

    procedure set_environment_tier (
        p_tier in varchar2
    ) is
    begin
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => halo.global_config.k_key_environment_tier,
            p_value       => p_tier,
            p_description => 'Environment Tier',
            p_visible     => 1,
            p_entity_id   => 1
        );
    end set_environment_tier;

    procedure copy_gom_lv (
        p_ref_id         in number,
        p_from_entity_id in number,
        p_to_entity_id   in number
    ) is
    begin
        log_debug('COPY_GOM_LV', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_HALO_ENTITIES');
        halo.halo_db_util.enable_sequence_cache('GOM_LV_SEQ');

      -- Flag certain lists as ENTITY_SPECIFIC, LV_IS_FACTORY + LV_FACTORYLOCKED
        if p_ref_id in ( halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt ) then
            update gom_lv tgt
            set
                tgt.entity_specific = 1,
                tgt.lv_is_factory = 1,
                tgt.lv_factorylocked = 0
            where
                tgt.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt;

            commit;
        end if;

      -- Delete any [custom] values already under the target Tenant
        delete from gom_lv tgt
        where
                tgt.lv_refid = p_ref_id
            and tgt.entity_id = p_to_entity_id;

      -- Copy all config for this Ref. ID from the source Tenant to the target Tenant
        insert into gom_lv tgt (
            lv_id,
            lv_lastchanged,
            lv_refname,
            lv_refid,
            lv_numval1,
            lv_numval2,
            lv_charval1,
            lv_charval2,
            lv_dateval1,
            lv_dateval2,
            lv_sortorder,
            lv_createtime,
            lv_charval3,
            lv_limit_to_process,
            lv_limit_to_group,
            lv_factorylocked,
            lv_numval3,
            lv_charval4,
            lv_charval5,
            lv_charval6,
            lv_charval7,
            lv_is_factory,
            lv_requirement,
            lv_numval4,
            nullified_date,
            entity_specific,
            enviroment_specific,
            block_distribution,
            entity_id,
            last_modified_date
        )
            select
                halo.gom_lv_seq.nextval,
                lv_lastchanged,
                lv_refname,
                lv_refid,
                lv_numval1,
                lv_numval2,
                lv_charval1,
                lv_charval2,
                lv_dateval1,
                lv_dateval2,
                lv_sortorder,
                lv_createtime,
                lv_charval3,
                lv_limit_to_process,
                lv_limit_to_group,
                lv_factorylocked,
                lv_numval3,
                lv_charval4,
                lv_charval5,
                lv_charval6,
                lv_charval7,
                lv_is_factory,
                lv_requirement,
                lv_numval4,
                nullified_date,
                entity_specific,
                enviroment_specific,
                block_distribution,
                p_to_entity_id    as entity_id,
                current_timestamp as last_modified_date
            from
                gom_lv src
            where
                    src.lv_refid = p_ref_id
                and src.entity_id = p_from_entity_id
                and src.entity_specific = 1;

        commit;
        halo.halo_db_util.disable_sequence_cache('GOM_LV_SEQ');
        halo_db_util.enable_tbl_triggers('GOM_HALO_ENTITIES');
        log_debug('COPY_GOM_LV', 'END');
    end copy_gom_lv;

    procedure make_list_entity_specific (
        p_ref_id in number
    ) is
    begin
        log_debug('MAKE_LIST_ENTITY_SPECIFIC', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_HALO_ENTITIES');
        update gom_lv tgt
        set
            tgt.entity_specific = 1
        where
                tgt.lv_refid = p_ref_id
            and nvl(tgt.entity_specific, 0) <> 1;

        commit;
        halo_db_util.enable_tbl_triggers('GOM_HALO_ENTITIES');
        log_debug('MAKE_LIST_ENTITY_SPECIFIC', 'END');
    end make_list_entity_specific;

   -- Global Root Config
    procedure copy_gom_lv_to_all_tenants (
        p_ref_id         in number,
        p_from_entity_id in number
    ) is
    begin
        log_debug('COPY_GOM_LV_TO_ALL_TENANTS', 'BEGIN');

      -- Make sure list is consistently entity-specific before copying
        make_list_entity_specific(p_ref_id => p_ref_id);

      -- Do for all target tenants except the source
        for c_tenant in (
            select distinct
                t.entity_id
            from
                gom_halo_entities t
            where
                t.nullified_date is null
                and t.entity_id <> p_from_entity_id
            order by
                t.entity_id
        ) loop 
         -- Call above COPY_GOM_LV
            log_info('COPY_GOM_LV_TO_ALL_TENANTS',
                     'Copying config for Ref_ID='
                     || to_char(p_ref_id)
                     || ' from Tenant: '
                     || to_char(p_from_entity_id)
                     || ' to Tenant: '
                     || to_char(c_tenant.entity_id)
                     || '...');

            copy_gom_lv(
                p_ref_id         => p_ref_id,
                p_from_entity_id => p_from_entity_id,
                p_to_entity_id   => c_tenant.entity_id
            );

        end loop;

        log_debug('COPY_GOM_LV_TO_ALL_TENANTS', 'END');
    end copy_gom_lv_to_all_tenants;

    procedure disable_api_authentication is
    begin
        global_root_config.set_value(
            p_parameter       => 'MPD',
            p_key             => halo.global_config.k_key_api_auth_disabled,
            p_value           => 'TRUE',
            p_description     => 'Should the MPD API require authentication? (TRUE/FALSE)',
            p_visible         => 0,
            p_entity_id       => 1,
            p_entity_specific => 0
        );

        log_warn('DISABLE_API_AUTHENTICATION', 'API Authentication disabled!');
    end disable_api_authentication;

    procedure enable_api_authentication is
    begin
        global_root_config.set_value(
            p_parameter       => 'MPD',
            p_key             => halo.global_config.k_key_api_auth_disabled,
            p_value           => 'FALSE',
            p_description     => 'Should the MPD API require authentication? (TRUE/FALSE)',
            p_visible         => 0,
            p_entity_id       => 1,
            p_entity_specific => 0
        );

        log_info('ENABLE_API_AUTHENTICATION', 'API Authentication enabled!');
    end enable_api_authentication;

   -- Factory default configurations for "out of the box" Halo
   -- All steps in here should be PER TENANT - not global
   -- But only if they need access to HALODB/ROOT template data
   -- Otherwise they should be in HALO.GLOBAL_CONFIG.SET_DEFAULTS
    procedure set_defaults (
        p_tier      in varchar2,
        p_entity_id in number
    ) is
    begin
        log_debug('SET_DEFAULTS', 'BEGIN p_Tier=' || p_tier);

      -- Get like this:
      -- GET_VALUE_BOOLEAN (p_Parameter => 'Coding', p_Key => 'CODING_ICSR_DRUG_VIA_SUB_MISSPELLING'); 

      -- ************************************************ ENVIRONMENT-LEVEL GLOBAL/ROOT CONFIG ************************************************

      -- Core config override
        if p_tier is not null then
            set_environment_tier(p_tier => p_tier);

         -- Set log level
            if upper(trim(p_tier)) like '%PROD%' then
            -- Production running
                set_value(
                    p_parameter   => k_parameter_core_config,
                    p_key         => 'Log level',
                    p_value       => to_char(halo_db_logger.k_ll_info),
                    p_description => 'Application logging level (1=Debug, 2=Info, 3=Warn, 4=Error).',
                    p_entity_id   => p_entity_id
                );

            else
                set_value(
                    p_parameter   => k_parameter_core_config,
                    p_key         => 'Log level',
                    p_value       => to_char(halo_db_logger.k_ll_debug),
                    p_description => 'Application logging level (1=Debug, 2=Info, 3=Warn, 4=Error).',
                    p_entity_id   => p_entity_id
                );
            end if;

        end if;

      -- SMTP Mail server
        set_value(
            p_parameter   => 'Oracle Wallet',
            p_key         => 'Path',
            p_value       => 'file://rdsdbdata/userdirs/02',
            p_description => '',
            p_entity_id   => p_entity_id
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'SMTP server hostname',
            p_value       => 'email-smtp.eu-west-1.amazonaws.com',
            p_description => '',
            p_entity_id   => p_entity_id
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'SMTP server port',
            p_value       => '587',
            p_description => '',
            p_entity_id   => p_entity_id
        );
      --SET_VALUE (p_Parameter => k_PARAMETER_CORE_CONFIG, p_Key => 'SMTP server username', p_Value => '*****************', p_Description => '', p_Entity_ID => p_Entity_ID);
      --SET_VALUE (p_Parameter => k_PARAMETER_CORE_CONFIG, p_Key => 'SMTP server password', p_Value => '*****************', p_Description => '', p_Entity_ID => p_Entity_ID);
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'Alarms receiver email address',
            p_value       => 'alarms@insife.com',
            p_description => 'The default receiver email address for automated alert emails.',
            p_entity_id   => p_entity_id
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'DB Support receiver address',
            p_value       => 'db-support-group@insife.com',
            p_description => 'The default receiver email address for automated emails.',
            p_entity_id   => p_entity_id
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'Sender email address',
            p_value       => 'support@insife.com',
            p_description => 'The default sender email address for automated emails.',
            p_entity_id   => p_entity_id
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'SMTP Disabled',
            p_value       => 'FALSE',
            p_description => 'Should Halo Mail / SMTP be disabled? (TRUE/FALSE)',
            p_entity_id   => p_entity_id
        );

      -- ************************************************ LISTS ************************************************

      -- Copy Lookup lists from Source to Target Tenant specified
      -- Dont try copy root Tenant lists to the root Tenant - the pre-delete part will result in data loss 
        if p_entity_id <> k_root_entity_id then

         -- Copy required MPD Lookup lists
            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_ing_role,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_con_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_auth_proc,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_auth_status,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_term_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_auth_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_product_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_sub_grp_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_sub_snt,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_boolean_type,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_con_prefix,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_device_reg_status,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

            copy_gom_lv(
                p_ref_id         => halo.mpd_lookups.k_gom_lv_ref_id_device_risk_class,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );

         -- Configuration for obfuscation/anonymization of PII fields in MIR_REPORTER_DETAILS under MIR_INITIAL_REPORTER_INFO.
            copy_gom_lv(
                p_ref_id         => 103,
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );
            commit;
        end if;

      -- ************************************************ SPECIAL (PI) ************************************************

      -- Copy (push) the required PI Combinations matrix under the new Tenant
      -- Dont try copy root Tenant lists to the root Tenant - the pre-delete part will result in data loss
      -- (necessary because SET_DEFAULTS in the context on a Tenant can't access the Root data)
        if p_entity_id <> k_root_entity_id then
            log_debug('SET_DEFAULTS', 'Calling MPD_PI_SP_BULK.COPY_MPD_PI_COMBINATIONS...');
            mpd_pi_sp_bulk.copy_mpd_pi_combinations(
                p_from_entity_id => k_root_entity_id,
                p_to_entity_id   => p_entity_id
            );
        end if;

      -- ************************************************ DEFAULT DATA ************************************************

      -- Create default HALO Source
        log_debug('SET_DEFAULTS', 'Creating default HALO Source in MPD_ST_SOURCE...');
        insert into mpd_st_source tgt (
            mpd_st_source_id,
            source_name,
            halo_code,
            owner_org_id,
            comment_source,
            created_date,
            sender_local_code,
            last_modified_date,
            entity_id
        )
            select
                0                                                         as mpd_st_source_id,
                'HALO Default'                                            as source_name,
                'SRC0'                                                    as halo_code,
                1                                                         as owner_org_id,
                'HALO Default Source, so that all records have a source.' as comment_source,
                current_timestamp                                         as created_date,
                'HALO'                                                    as sender_local_code,
                current_timestamp                                         as last_modified_date,
                1                                                         as entity_id
            from
                dual
            where
                not exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                        s.mpd_st_source_id = 0
                );

        commit;

      -- ************************************************ DELEGATE to TENANT SCOPE ************************************************

      -- Call into single mode per-tenant SET_DEFAULTS
        log_debug('SET_DEFAULTS', 'Calling HALO.GLOBAL_CONFIG.SET_DEFAULTS...');
        prohalo_root.set_halo_entity_id(p_entity_id);
        commit;
        halo_db_util.set_lock_timeout(5);
        halo.global_config.set_defaults(p_tier => p_tier);
        log_debug('SET_DEFAULTS', 'END');
    exception
        when others then
         -- Log Error
            log_error('SET_DEFAULTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_defaults;

   -- Config for MHRA
   -- All steps in here should be PER TENANT - not global
   -- But only if they need access to HALODB/ROOT template data
   -- Otherwise they should be in HALO.GLOBAL_CONFIG.SET_DEFAULTS
    procedure set_defaults_mhra (
        p_tier      in varchar2,
        p_entity_id in number
    ) is
    begin
        log_debug('SET_DEFAULTS_MHRA', 'BEGIN p_Tier=' || p_tier);

      -- Always start with environment defaults
        set_defaults(p_tier,
                     p_entity_id => p_entity_id);

      -- Call into single mode per-tenant SET_DEFAULTS
        prohalo_root.set_halo_entity_id(p_entity_id);
        halo.global_config.set_defaults_mhra(p_tier => p_tier);
        log_debug('SET_DEFAULTS_MHRA', 'END');
    exception
        when others then
         -- Log Error
            log_error('SET_DEFAULTS_MHRA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_defaults_mhra;

   -- Config for DKMA
   -- All steps in here should be PER TENANT - not global
   -- But only if they need access to HALODB/ROOT template data
   -- Otherwise they should be in HALO.GLOBAL_CONFIG.SET_DEFAULTS
    procedure set_defaults_dkma (
        p_tier      in varchar2,
        p_entity_id in number
    ) is
    begin
        log_debug('SET_DEFAULTS_DKMA', 'BEGIN p_Tier=' || p_tier);

      -- Always start with environment defaults
        set_defaults(p_tier,
                     p_entity_id => p_entity_id);

      -- Call into single mode per-tenant SET_DEFAULTS
        prohalo_root.set_halo_entity_id(p_entity_id);
        halo.global_config.set_defaults_dkma(p_tier => p_tier);
        log_debug('SET_DEFAULTS_DKMA', 'END');
    exception
        when others then
         -- Log Error
            log_error('SET_DEFAULTS_DKMA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_defaults_dkma;

   -- Global Root Config
    procedure set_defaults_global (
        p_tier in varchar2
    ) is
    begin
        log_debug('SET_DEFAULTS_GLOBAL', 'BEGIN');

      -- In case of compilation errors, trap early
        halo.mpd_pi_sp.recompile_me;
        halo.global_config.recompile_me;
        mpd_pi_sp_bulk.recompile_me;

      -- Global/root initialization without Tenant parameters go here

      -- Make sure lists is consistently Tenant-specific before copying
        log_debug('SET_DEFAULTS_GLOBAL', 'Calling MAKE_LIST_ENTITY_SPECIFIC...');
        make_list_entity_specific(p_ref_id => halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt);

      -- SP/PI Build - Register PI Combinations matrix in Root Tenant
        log_debug('SET_DEFAULTS_GLOBAL', 'MPD_PI_SP_BULK.INIT_MPD_PI_COMBINATIONS...');
        mpd_pi_sp_bulk.init_mpd_pi_combinations(p_entity_id => global_root_config.k_root_entity_id);

      -- Set defaults for each Tenant
        for c_tenant in (
         -- N.B. it includes the root tenant!
            select distinct
                t.entity_id
            from
                gom_halo_entities t
            where
                t.nullified_date is null
            order by
                t.entity_id
        ) loop
            log_debug('SET_DEFAULTS_GLOBAL', 'Processing Tenant having ENTTIY_ID='
                                             || c_tenant.entity_id
                                             || '...');

        -- Call into single mode per-tenant SET_DEFAULTS
         --PROHALO_ROOT.SET_HALO_ENTITY_ID (c_tenant.ENTITY_ID);
            set_defaults(
                p_tier      => p_tier,
                p_entity_id => c_tenant.entity_id
            );
        end loop;

        log_debug('SET_DEFAULTS_GLOBAL', 'END');
    exception
        when others then
         -- Log Error
            log_error('SET_DEFAULTS_GLOBAL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_defaults_global;

    function export_lv_as_sql (
        p_lv_ref_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('EXPORT_LV_AS_SQL', 'BEGIN');
        v_result := '-- HALODB';
        v_result := v_result
                    || chr(13)
                    || chr(10);
        v_result := v_result
                    || 'SET DEFINE OFF;'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || 'SET SCAN OFF;'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || chr(13)
                    || chr(10);
        v_result := v_result
                    || 'DELETE FROM HALODB.GOM_LV WHERE LV_REFID = 15 AND LV_NUMVAL1 = '
                    || to_char(p_lv_ref_id)
                    || ';'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || 'DELETE FROM HALODB.GOM_LV_METADATA WHERE REFID = '
                    || to_char(p_lv_ref_id)
                    || ';'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || 'DELETE FROM HALODB.GOM_LV WHERE LV_REFID = '
                    || to_char(p_lv_ref_id)
                    || ';'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || chr(13)
                    || chr(10);

      -- Generate Ref list entry
      -- INSERT INTO HALODB.GOM_LV (LV_ID, LV_REFID,  LV_NUMVAL1,  LV_NUMVAL2,  LV_NUMVAL3,  LV_NUMVAL4,  LV_CHARVAL1,  LV_CHARVAL2,  LV_CHARVAL3,  LV_CHARVAL4,  LV_CHARVAL5,  LV_CHARVAL6,  LV_CHARVAL7,   LV_FACTORYLOCKED,  LV_IS_FACTORY, LV_CREATETIME, LV_LASTCHANGED) 
      -- VALUES (HALO.GOM_LV_SEQ.nextVal, 15, 161, NULL, NULL, NULL, 'Incident Report Type', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
        v_result := v_result
                    || ddl_util.generate_table_inserts(
            p_table_owner     => 'HALODB',
            p_table_name      => 'GOM_LV',
            p_where_clause    => 'LV_REFID = 15 AND LV_NUMVAL1 = 161',
            p_order_by_clause => 'ENTITY_ID, LV_NUMVAL1',
            p_pk_seq_name     => 'GOM_LV_SEQ'
        )
                    || chr(13)
                    || chr(10);

      -- Generate Metadata entry
      -- INSERT INTO HALODB.GOM_LV_METADATA (REFID, TEXTCOL5, TEXTCOL6, TEXTCOL14, TEXTCOL16, TEXTCOL7, TEXTCOL8, TEXTCOL13, TEXTCOL15, TEXTCOL1, TEXTCOL3, TEXTCOL4,  LIMIT_TO_PROCESS, LIMIT_TO_GROUP) 
      -- VALUES (161, 'ID', NULL, NULL, NULL, 'DESCRIPTION', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
        v_result := v_result
                    || ddl_util.generate_table_inserts(
            p_table_owner     => 'HALODB',
            p_table_name      => 'GOM_LV_METADATA',
            p_where_clause    => 'REFID = 161',
            p_order_by_clause => null,
            p_pk_seq_name     => null
        )
                    || chr(13)
                    || chr(10);

      -- Generate list data records
      -- INSERT INTO HALODB.GOM_LV (LV_ID, LV_REFID,  LV_NUMVAL1,  LV_NUMVAL2,  LV_NUMVAL3,  LV_NUMVAL4,  LV_CHARVAL1,  LV_CHARVAL2,  LV_CHARVAL3,  LV_CHARVAL4,  LV_CHARVAL5,  LV_CHARVAL6,  LV_CHARVAL7,   LV_FACTORYLOCKED,  LV_IS_FACTORY, LV_CREATETIME, LV_LASTCHANGED) 
      -- VALUES (HALO.GOM_LV_SEQ.nextVal, 161, 0, NULL, NULL, NULL, 'Unknown', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
        v_result := v_result
                    || ddl_util.generate_table_inserts(
            p_table_owner     => 'HALODB',
            p_table_name      => 'GOM_LV',
            p_where_clause    => 'LV_REFID = 161',
            p_order_by_clause => 'ENTITY_ID, LV_NUMVAL1',
            p_pk_seq_name     => 'GOM_LV_SEQ'
        )
                    || chr(13)
                    || chr(10);

        log_debug('EXPORT_LV_AS_SQL', 'END');

      -- Return result
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('EXPORT_LV_AS_SQL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end export_lv_as_sql;

end global_root_config;
/

