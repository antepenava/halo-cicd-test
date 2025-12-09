-- liquibase formatted sql
-- changeset HALO:1764246168942 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\global_config.sql
-- sqlcl_snapshot src/database/halo/package_bodies/global_config.sql:null:ebc01a844be623fea5260064e7a687da3e454c2e:create

create or replace package body halo.global_config is
/******************************************************************************
   NAME:       GLOBAL_CONFIG (ProHalo version)
   PURPOSE:    Global Configuration lookups
               This package manages tenant-specific configuration.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.31       2025/07/21  lomaxd     44. Bugfixed GET_VALUE overload.
   3.3        2025/07/17  lomaxd     43. Added GET_VALUE with Language.
   3.2        2025/01/24  lomaxd     42. Added GET_WHODD_SDG_WF_ID.
   3.1        2024/10/07  lomaxd     41. Moved mail configuration to HALO_MAIL package and delegated SET_DEFAULTS.
   3.02       2024/09/10  lomaxd     40. HLP-10360: Try to avoid some errors if duplicate config exists.
   3.01       2024/09/03  lomaxd     39. Bugfix: Return Collection ID of MedDRA serious terms collection
   3.0        2024/05/15  lomaxd     38. Added MedDRA SMQ builder default config.
   2.9        2024/02/12  AJ         37. HLP-7772: Added function GET_ROOT_ORGANISATION.
   2.81       2024/03/19  lomaxd     36. Remove call to GRANT_ALL.
   2.8        2024/03/05  lomaxd     35. Added GET_MEDDRA_SMQ_WF_ID.
   2.71       2024/02/27  lomaxd     34. Data type fix (NUMBER --> VARCHAR2 for default MedDRA Language lookup)
   2.7        2024/02/16  lomaxd     33. Added GET_MEDDRA_CURRENT_LANGUAGE.
   2.6        2024/02/08  lomaxd     32. Updated GET_MEDDRA_COL_SERIOUS_MASTER_ID.
   2.5        2024/02/05  lomaxd     31. Added overload of SET_VALUE with p_Entity_Specific parameter.
   2.4        2023/12/18  lomaxd     30. Removed SET_DEFAULTS_SIMPLEUSER.  Shuffled proc order.
   2.31       2023/11/23  lomaxd     29. Added call to GRANT_ALL('HALODB').
   2.3        2023/11/21  lomaxd     28. Removed global variable to avoid session errors.
   2.2        2023/11/17  lomaxd     27. Added SET_DEFAULTS_SIMPLEUSER + SET_DEFAULTS_SUPERUSER.
   2.12       2023/11/16  lomaxd     26. Consolidated per-tenant config here.
   2.11       2023/11/14  lomaxd     25. Update constants for NPCG (to SIG) and PBG to (PGR) in sync with new MPD_PI_SP.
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

    function get_root_organisation return number is
        v_root_org_id number;
    begin
        begin
            select
                t.root_orgentity_id
            into v_root_org_id
            from
                gom_halo_entities t
            where
                    t.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
                and t.nullified_date is null;

        exception
            when others then
                null;
        end;

        return v_root_org_id;
    end get_root_organisation;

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
        p_language_code in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
      --LOG_DEBUG('GET_VALUE', 'BEGIN p_Parameter=' || p_Parameter || ', p_Key=' || p_Key);

      -- Parameter (CV1) > Key (CV3) > Value (CV2)
        begin
         -- Get the Value from LV_CHARVAL2
            select /*+ INDEX(LK,IDX_SYS_CONFIG_KEY) NO_CPU_COSTING NO_STATEMENT_QUEUING */ distinct   -- HLP-10360: We can get around some dups, but not all
                trim(lk.lv_charval2) as interesting_value
            into v_result
            from
                gom_lv lk
            where
                    lk.lv_refid = k_lv_refid_config_switches
                and upper(lk.lv_charval3) = upper(p_key)         -- OK
                and upper(lk.lv_charval1) = upper(p_parameter)   -- OK (wont be used by Index)
                and lk.lv_language_code = nvl(p_language_code, lk.lv_language_code);

        exception
            when too_many_rows then
                log_error('GET_VALUE',
                          'TOO_MANY_ROWS exception in GET_VALUE (p_Parameter='
                          || p_parameter
                          || ', p_Key='
                          || p_key
                          || '): '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
            when no_data_found then
            -- This will happen a lot, and is OK.
                null;
        end;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_VALUE',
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
    end get_value;

   -- Overload
    function get_value (
        p_parameter in varchar2,
        p_key       in varchar2
    ) return varchar2 is
    begin
        return get_value(
            p_parameter     => p_parameter,
            p_key           => p_key,
            p_language_code => null
        );
    end get_value;

   -- Overload
    function get_value (
        p_key in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_VALUE', 'BEGIN p_Key=' || p_key);

      -- Parameter (CV1) > Key (CV3) > Value (CV2)

      -- Get the Value from LV_CHARVAL4
        begin
            select /*+ INDEX(LK,IDX_SYS_CONFIG_KEY) NO_CPU_COSTING NO_STATEMENT_QUEUING */
                trim(lk.lv_charval2) as interesting_value
            into v_result
            from
                gom_lv lk
            where
                    lk.lv_refid = k_lv_refid_config_switches
                and upper(lk.lv_charval3) = upper(p_key);  -- OK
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
            when no_data_found then
            -- This will happen a lot, and is OK.
                null;
        end;

        return v_result;
    exception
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
        p_key       in varchar2
    ) return boolean is
    begin
        return
            case substr(
                get_value(
                    p_parameter => p_parameter,
                    p_key       => p_key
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
        p_key       in varchar2
    ) return number is
        v_result number;
    begin
        v_result := to_number ( get_value(
            p_parameter => p_parameter,
            p_key       => p_key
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
        p_key in varchar2
    ) return boolean is
    begin
        return
            case substr(
                get_value(p_key => p_key),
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
        p_key in varchar2
    ) return number is
        v_result number;
    begin
        v_result := to_number ( get_value(p_key => p_key) );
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

   -- If updating this, also update the copy in HALODB.GLOBAL_ROOT_CONFIG.
    function find_meddra_col_serious return number is
        v_collection_id number;
    begin

      -- Detect the COLLECTION_ID holding the Serious terms
        begin
            select
                src.collection_id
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
                ) src
            where
                rownum = 1;

        exception
            when no_data_found then
                null;
            when too_many_rows then
                null;
        end;

        return v_collection_id;
    exception
        when others then
         -- Log Error
            log_error('FIND_MEDDRA_COL_SERIOUS',
                      'Unhandled exception in FIND_MEDDRA_COL_SERIOUS: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end find_meddra_col_serious;

   -- If updating this, also update the copy in HALODB.GLOBAL_ROOT_CONFIG.
    function get_meddra_col_serious_master_id return number is
        v_result number;
    begin
        v_result := get_value_number(
            p_parameter => 'Event coding',
            p_key       => 'Always serious term collection ID'
        );
        if v_result is null then
            v_result := find_meddra_col_serious;
            if v_result is not null then
                set_value(
                    p_parameter   => 'Event coding',
                    p_key         => 'Always serious term collection ID',
                    p_value       => v_result,
                    p_description => 'Master ID of the Always serious MedDRA collection record (Labelling module). This is used to auto-flag Event records.'
                );

            end if;

        end if;

      -- Check if the ID is valid (exists in GPM)
        if not master.master_exists_1cv(p_master_id => v_result) then
            v_result := null;
        end if;

      -- If None exists, create a new one
        if v_result is null then
         -- Create new one, and register id         
            v_result := master.create_initial_revision_mc_serious_terms(
                p_title       => 'MedDRA Always Serious Terms Collection',
                p_description => 'MedDRA Always Serious Terms Collection'
            );
            set_value(
                p_parameter   => 'Event coding',
                p_key         => 'Always serious term collection ID',
                p_value       => v_result,
                p_description => 'Master ID of the Always serious MedDRA collection record (Labelling module). This is used to auto-flag Event records.'
            );

        end if;

        return v_result;
    end get_meddra_col_serious_master_id;

    function find_meddra_col_alert return number is
        v_collection_id number;
    begin

      -- Detect the COLLECTION_ID holding the Serious terms
        begin
            select
                src.collection_id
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
                                      'ALERT' )
                        or regexp_like ( upper(gpm.master_description),
                                         'ALERT' )
                        or regexp_like ( upper(wf.wf_name),
                                         'MEDDRA|ALERT' )
                    group by
                        mc.collection_id,
                        gpm.master_title,
                        gpm.master_description,
                        wf.wf_name
                    having
                        count(1) >= 1000
                    order by
                        count(1) desc
                ) src
            where
                rownum = 1;

        exception
            when no_data_found then
                null;
            when too_many_rows then
                null;
        end;

        return v_collection_id;
    exception
        when others then
         -- Log Error
            log_error('FIND_MEDDRA_COL_ALERT',
                      'Unhandled exception in FIND_MEDDRA_COL_ALERT: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end find_meddra_col_alert;

    function get_meddra_col_alert_master_id return number is
        v_result number;
    begin
        v_result := get_value_number(
            p_parameter => 'Event coding',
            p_key       => 'Alert term collection ID'
        );
        if v_result is null then
            v_result := find_meddra_col_alert;
            if v_result is not null then
                set_value(
                    p_parameter   => 'Event coding',
                    p_key         => 'Alert term collection ID',
                    p_value       => v_result,
                    p_description => 'Master ID of the Alert term MedDRA collection record (Labelling module). This is used to auto-flag Event records.'
                );

            end if;

        end if;

        return v_result;
    end get_meddra_col_alert_master_id;

    function get_meddra_current_version return number is
        v_result number;
    begin
      -- First try system config
        v_result := get_value_number(
            p_parameter => 'Dictionaries',
            p_key       => 'MedDRA version'
        );

      -- Fallback to checking MEDDRA_SOC_TERM
        if v_result is null then
            begin
                select
                    max(m.meddra_version) as interesting_value
                into v_result
                from
                    meddra_soc_term m
                where
                    m.meddra_version is not null
                    and m.language_code in ( 'EN', 'ENG' );

            exception
                when no_data_found then
                    null;
                when too_many_rows then
                    null;
            end;

         -- Set the MedDRA version in the config
            set_value(
                p_parameter       => 'Dictionaries',
                p_key             => 'MedDRA version',
                p_value           => trim(to_char(v_result)),
                p_description     => 'Current version of the MedDRA dictionary',
                p_visible         => 1,
                p_entity_specific => 0
            );

        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MEDDRA_CURRENT_VERSION',
                      'Unhandled exception in GET_MEDDRA_CURRENT_VERSION: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_meddra_current_version;

    function get_meddra_current_language return varchar2 is
        v_version number;
        v_result  varchar2(5 char);
    begin
      -- First try system config
        v_result := get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'MedDRA language'
        );
        if v_result is null then
            v_version := get_meddra_current_version;
            begin
                select
                    max(src.language_code) as interesting_value
                into v_result
                from
                    (
                        select
                            m.language_code
                        from
                            meddra_soc_term m
                        where
                            m.meddra_version = v_version
                        order by
                            decode(m.language_code, 'EN', 1, 'ENG', 2,
                                   3)
                    ) src
                where
                    rownum = 1;

            exception
                when no_data_found then
                    null;
                when too_many_rows then
                    null;
            end;

         -- Set the MedDRA language in the config
            set_value(
                p_parameter       => 'Dictionaries',
                p_key             => 'MedDRA language',
                p_value           => trim(v_result),
                p_description     => 'Current language of the MedDRA dictionary',
                p_visible         => 1,
                p_entity_specific => 0
            );

        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MEDDRA_CURRENT_LANGUAGE',
                      'Unhandled exception in GET_MEDDRA_CURRENT_VERSION: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_meddra_current_language;

    function get_meddra_coding_fuzzy_enabled return boolean is
    begin
        return nvl(
            get_value_boolean(
                p_parameter => 'Event Coding',
                p_key       => 'CODING_ICSR_EVENTS_FUZZY_ENABLED'
            ),
            true
        );
    end get_meddra_coding_fuzzy_enabled;

    function get_meddra_coding_fuzzy_threshold return number is
    begin
        return nvl(
            get_value_number(
                p_parameter => 'Event Coding',
                p_key       => 'CODING_ICSR_EVENTS_FUZZY_THRESHOLD'
            ),
            0.9
        );
    end get_meddra_coding_fuzzy_threshold;

    function get_meddra_smq_wf_id return number is
    begin
        return nvl(
            get_value_number(
                p_parameter => 'Dictionaries',
                p_key       => 'MedDRA SMQ Workflow'
            ),
            master.k_wf_meddra_smq_id
        );
    end get_meddra_smq_wf_id;

    function get_whodd_sdg_wf_id return number is
    begin
        return nvl(
            get_value_number(
                p_parameter => 'Dictionaries',
                p_key       => 'WHODD SDG Workflow'
            ),
            master.k_wf_whodd_sdg_id
        );
    end get_whodd_sdg_wf_id;

-- Cant do this yet - there is no common MASTER_ID for GMDN CT collections.
--   FUNCTION GET_GMDN_CT_COL_MASTER_ID RETURN NUMBER IS
--
--      v_result   NUMBER;
--
--   BEGIN
--      v_result := GET_VALUE_NUMBER (p_Parameter => 'Event coding', p_Key => 'Alert term collection ID');
--
--      IF v_result IS NULL THEN
--         SELECT MIN(MASTER_ID)
--         INTO   v_result
--         FROM   HALO.GOM_PROCESS_MASTER M
--         WHERE  M.MASTER_TITLE = 'Alert list';
--      END IF;
--
--      RETURN v_result;
--   END GET_GMDN_CT_COL_MASTER_ID;

    function get_logging_level return number is
    begin
        return get_value_number(
            p_parameter => k_parameter_core_config,
            p_key       => k_key_logging_level
        );
    end get_logging_level;

    function get_environment_name return varchar2 is
    begin
        return get_value(
            p_parameter => k_parameter_core_config,
            p_key       => k_key_environment_name
        );
    end get_environment_name;

    function get_environment_tier return varchar2 is
    begin
        return get_value(
            p_parameter => k_parameter_core_config,
            p_key       => k_key_environment_tier
        );
    end get_environment_tier;

    procedure email_parameters (
        p_recipient in varchar2
    ) is

        k_nowrap                constant varchar2(2000 char) := ' style="white-space: nowrap" nowrap="nowrap"';
        k_align                 constant varchar2(2000 char) := ' valign="top" align="left"';
      --k_attrib_parameter        CONSTANT VARCHAR2(2000 CHAR) := ' width="20%"';       
      --k_attrib_key              CONSTANT VARCHAR2(2000 CHAR) := ' width="20%"';       
      --k_attrib_value            CONSTANT VARCHAR2(2000 CHAR) := ' width="20%"';       
      --k_attrib_description      CONSTANT VARCHAR2(2000 CHAR) := ' width="20%"';       
      --k_attrib_visible          CONSTANT VARCHAR2(2000 CHAR) := ' width="3%"';       
      --k_attrib_last_changed     CONSTANT VARCHAR2(2000 CHAR) := ' width="14%"';       
      --k_attrib_factory_locked   CONSTANT VARCHAR2(2000 CHAR) := ' width="3%"';       
        k_attrib_parameter      constant varchar2(2000 char) := ' width="600"';
        k_attrib_key            constant varchar2(2000 char) := ' width="600"';
        k_attrib_value          constant varchar2(2000 char) := ' width="500"';
        k_attrib_description    constant varchar2(2000 char) := ' width="1200"';
        k_attrib_visible        constant varchar2(2000 char) := ' width="120"';
        k_attrib_last_changed   constant varchar2(2000 char) := ' width="300"';
        k_attrib_factory_locked constant varchar2(2000 char) := ' width="140"';
        v_email_log             clob;
    begin

      -- Build the email body
        v_email_log := '<html>'
                       || chr(10)
                       || chr(13);
        v_email_log := v_email_log
                       || '<body width="100%">'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '<table role="presentation" cellspacing="0" cellpadding="6" border="0" width="100%">'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '<tr>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <th'
                       || k_nowrap
                       || k_align
                       || k_attrib_parameter
                       || '><b>Parameter</b></th>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <th'
                       || k_nowrap
                       || k_align
                       || k_attrib_key
                       || '><b>Key</b></th>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <th'
                       || k_align
                       || k_attrib_value
                       || '><b>Value</b></th>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <th'
                       || k_align
                       || k_attrib_description
                       || '><b>Description</b></th>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <th'
                       || k_nowrap
                       || k_align
                       || k_attrib_visible
                       || '><b>Visible?</b></th>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <th'
                       || k_nowrap
                       || k_align
                       || k_attrib_last_changed
                       || '><b>Last Changed</b></th>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <th'
                       || k_nowrap
                       || k_align
                       || k_attrib_factory_locked
                       || '><b>Factory locked?</b></th>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '</tr>'
                       || chr(10)
                       || chr(13);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                lk.lv_charval1    as parameter,  -- PARAMETER,
                lk.lv_charval3    as key,  -- KEY,
                lk.lv_charval2    as val,  -- VALUE,
                lk.lv_charval4    as description,  -- DESCRIPTION,
                lk.lv_numval1     as visibility_flag,   -- VISIBILITY FLAG
                lk.lv_lastchanged as last_changed,
                lk.lv_is_factory  as is_factory_flag
            from
                gom_lv lk
            where
                lk.lv_refid = 45
            order by
                lk.lv_charval1,
                lk.lv_charval3
        ) loop
            v_email_log := v_email_log
                           || '<tr>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_nowrap
                           || k_align
                           || k_attrib_parameter
                           || '>'
                           || c_log.parameter
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_nowrap
                           || k_align
                           || k_attrib_key
                           || '>'
                           || c_log.key
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_align
                           || k_attrib_value
                           || '>'
                           || c_log.val
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_align
                           || k_attrib_description
                           || '>'
                           || c_log.description
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_nowrap
                           || k_align
                           || k_attrib_visible
                           || '>'
                           ||
                case c_log.visibility_flag
                    when 1 then
                        'Yes'
                    else
                        'No'
                end
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_nowrap
                           || k_align
                           || k_attrib_last_changed
                           || '>'
                           || to_char(c_log.last_changed, 'rrrr/mm/dd hh24:mi:ss')
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '   <td '
                           || k_nowrap
                           || k_align
                           || k_attrib_factory_locked
                           || '>'
                           ||
                case c_log.is_factory_flag
                    when 1 then
                        'Yes'
                    else
                        'No'
                end
                           || '</td>'
                           || chr(10)
                           || chr(13)
                           || '</tr>'
                           || chr(10)
                           || chr(13);
        end loop;

        v_email_log := v_email_log
                       || '</table>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '</body>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '</html>'
                       || chr(10)
                       || chr(13);

      -- Send the email
        halo_mail.send_mail(
            p_to          => nvl(p_recipient,
                        nvl(
                                    get_value(
                                        p_parameter => k_parameter_core_config,
                                        p_key       => 'Alarms receiver email address'
                                    ),
                                    'David.Lomax@insife.com'
                                )),
            p_from        => nvl(
                get_value(
                    p_parameter => k_parameter_core_config,
                    p_key       => 'Sender email address'
                ),
                'support@insife.com'
            ),
            p_subject     => 'Configuration for Environment: '
                         || get_environment_name
                         || ' ['
                         || get_environment_tier
                         || ']',
            p_text_msg    => v_email_log,
            p_attach_name => null,
            p_attach_mime => null,
            p_attach_clob => null
        );

    end email_parameters;

   -- Wrapper
    procedure email_parameters is
    begin
        email_parameters(null);
    end email_parameters;

   -- Shiny new, with visible flag
    procedure set_value (
        p_parameter       in varchar2,
        p_key             in varchar2,
        p_value           in varchar2,
        p_description     in varchar2,
        p_visible         in number,
        p_entity_specific in number
    ) is
        pragma autonomous_transaction;
    begin
        log_debug('SET_VALUE',
                  'BEGIN p_Parameter='
                  || p_parameter
                  || ', p_Key='
                  || p_key
                  || ', p_Value='
                  || p_value
                  || ', p_Description='
                  || p_description
                  || ', p_Visible='
                  || to_char(p_visible)
                  || ', p_Entity_Specific='
                  || to_char(p_entity_specific));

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
                p_entity_specific          entity_specific
            from
                dual
        ) src on ( ( src.lv_charval1 = tgt.lv_charval1 )
                   and ( src.lv_charval3 = tgt.lv_charval3 )
                   and ( src.lv_refid = tgt.lv_refid ) )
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
            tgt.entity_specific )
        values
            ( gom_lv_seq.nextval,
              src.lv_charval1,
              src.lv_charval2,
              src.lv_charval3,
              src.lv_charval4,
              src.lv_numval1,
              src.lv_refid,
              src.lv_lastchanged,
              src.lv_is_factory,
              src.entity_specific )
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
        p_visible     in number
    ) is
    begin
        log_debug('SET_VALUE',
                  'BEGIN p_Parameter='
                  || p_parameter
                  || ', p_Key='
                  || p_key
                  || ', p_Value='
                  || p_value
                  || ', p_Description='
                  || p_description
                  || ', p_Visible='
                  || to_char(p_visible));

        set_value(
            p_parameter       => p_parameter,
            p_key             => p_key,
            p_value           => p_value,
            p_description     => p_description,
            p_visible         => null,
            p_entity_specific => null
        );

    end set_value;

   -- Wrapper without visible flag
    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2
    ) is
    begin
        log_debug('SET_VALUE', 'BEGIN p_Parameter='
                               || p_parameter
                               || ', p_Key='
                               || p_key
                               || ', p_Value='
                               || p_value
                               || ', p_Description='
                               || p_description);

        set_value(
            p_parameter   => p_parameter,
            p_key         => p_key,
            p_value       => p_value,
            p_description => p_description,
            p_visible     => null
        );

    end set_value;

   -- Wrapper without visible flag, or Description
    procedure set_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_value     in varchar2
    ) is
    begin
        log_debug('SET_VALUE', 'BEGIN p_Parameter='
                               || p_parameter
                               || ', p_Key='
                               || p_key
                               || ', p_Value='
                               || p_value);

        set_value(
            p_parameter   => p_parameter,
            p_key         => p_key,
            p_value       => p_value,
            p_description => null,
            p_visible     => null
        );

    end set_value;

    procedure set_environment_name (
        p_name in varchar2
    ) is
    begin
        log_debug('SET_ENVIRONMENT_NAME', 'BEGIN p_Name=' || p_name);
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => k_key_environment_name,
            p_value       => p_name,
            p_description => 'Environment Descriptor',
            p_visible     => 1
        );

    end set_environment_name;

    procedure set_environment_tier (
        p_tier in varchar2
    ) is
    begin
        log_debug('SET_ENVIRONMENT_NAME', 'BEGIN p_Tier=' || p_tier);
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => k_key_environment_tier,
            p_value       => p_tier,
            p_description => 'Environment Tier',
            p_visible     => 1
        );

    end set_environment_tier;

    procedure register_automators is
        v_start_ts     timestamp := current_timestamp;
        v_rows_updated number;
    begin
        log_debug('REGISTER_AUTOMATORS', 'BEGIN');
        merge into gom_lv tgt
        using (
            select
                upper(object_name) as proc_name,
                v_start_ts         as updated_ts,
                case
                    when upper(object_name) = 'GOM_UPDATE_PRODUCT_INDEX' then
                        'Update the Product Index'
                        || chr(13)
                        || chr(10)
                        || '(Deprecated Automator.   Try to use the type-specific Automators for updating the PI).'
                    else
                        'Update the Product Index whenever the entity is modified, and the revision is completed.'
                end                as descriptor
            from
                user_procedures p
            where
                upper(p.object_name) like 'GOM_AUTOMATOR_%'
        ) src on ( ( tgt.lv_refid = 22 )
                   and ( src.proc_name = tgt.lv_charval1 ) )
        when matched then update
        set tgt.lv_charval2 = nvl(tgt.lv_charval2, src.descriptor),
            tgt.lv_lastchanged = src.updated_ts,
            tgt.last_modified_date = src.updated_ts,
            tgt.lv_is_factory = 1
        when not matched then
        insert (
            lv_id,
            lv_lastchanged,
            lv_refid,
            lv_numval1,
            lv_charval1,
            lv_charval2,
            lv_createtime,
            lv_is_factory,
            last_modified_date )
        values
            ( gom_lv_seq.nextval,
              src.updated_ts,
              22,
              gom_lv_numval1_id.nextval,
              src.proc_name,
              src.descriptor,
              src.updated_ts,
              1,
              src.updated_ts );

        v_rows_updated := v_rows_updated + sql%rowcount;
        commit;
        log_debug('REGISTER_AUTOMATORS',
                  'Auto-Registered '
                  || to_char(v_rows_updated)
                  || ' automator functions!');
        log_debug('REGISTER_AUTOMATORS', 'END');
    exception
        when others then
         -- Log Error
            log_error('REGISTER_AUTOMATORS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end register_automators;

   -- Factory default configurations for "out of the box" Halo
    procedure set_defaults (
        p_tier in varchar2
    ) is
        v_start_ts timestamp;
    begin
        log_debug('SET_DEFAULTS', 'BEGIN p_Tier=' || p_tier);
        v_start_ts := current_timestamp;
        halo_db_util.set_lock_timeout(5);

      -- Get like this:
      -- GET_VALUE_BOOLEAN (p_Parameter => 'Coding', p_Key => 'CODING_ICSR_DRUG_VIA_SUB_MISSPELLING'); 

      -- Core config override
        if p_tier is not null then
            set_environment_tier(p_tier => p_tier);

         -- Set log level
         -- N.B. The log level is no longer used from config due to hanging issues
            if upper(trim(p_tier)) like '%PROD%' then
            -- Production running
                set_value(
                    p_parameter   => k_parameter_core_config,
                    p_key         => 'Log level',
                    p_value       => to_char(halo_db_logger.k_ll_info),
                    p_description => 'Application logging level (1=Debug, 2=Info, 3=Warn, 4=Error).'
                );

            else
                set_value(
                    p_parameter   => k_parameter_core_config,
                    p_key         => 'Log level',
                    p_value       => to_char(halo_db_logger.k_ll_debug),
                    p_description => 'Application logging level (1=Debug, 2=Info, 3=Warn, 4=Error).'
                );
            end if;

        end if;

      -- Mail
        halo_mail.set_defaults;

      -- SP/PI Build
        mpd_pi_sp.set_defaults;

      -- ICSR Coding
        icsr_coding.set_defaults;

      -- MIR Coding
        mir_coding.set_defaults;

      -- MIR Pages
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'P242_SHOW_GMDN_LABELLED_MODE_CHECKBOX',
            p_value       => 'TRUE',
            p_description => 'Should the GMDN CT Labelled Mode checkbox be shown on P242?  (TRUE/FALSE)'
        );   -- P242: Show the GMDN CT mode checkbox?  TRUE=Show, FALSE=Hide
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'P242_USE_GMDN_LABELLED_MODE_DEFAULT',
            p_value       => 'FALSE',
            p_description => 'Should the GMDN CT selector use Labelled Mode by default on P242?  (TRUE/FALSE)'
        );   -- P242: Use GMDN CT Labelled mode?  TRUE=Labelled, FALSE=Std. Dictionary

      -- Workflow related
        set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'MedDRA Serious Terms Collection Workflow',
            p_value       => to_char(master.k_wf_meddra_col_id),
            p_description => 'The Workflow ID of the MedDRA Serious Term Collection (factory default 2067)'
        );

        set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'MedDRA SMQ Workflow',
            p_value       => to_char(master.k_wf_meddra_smq_id),
            p_description => 'The Workflow ID of the MedDRA SMQs (factory default 2068)'
        );

      -- Configuration for obfuscation/anonymization of PII fields in MIR_REPORTER_DETAILS under MIR_INITIAL_REPORTER_INFO.
        merge into gom_lv tgt
        using (
            select
                v_start_ts                                       lv_lastchanged,
                lk.lv_refname,
                lk.lv_refid,
                lk.lv_numval1,
                case lk.lv_charval6
                    when 'ORG_NAME'               then
                        2
                    when 'PARENT_ORG_NAME'        then
                        2
                    when 'CONTACT_FIRST_NAME'     then
                        2
                    when 'CONTACT_LAST_NAME'      then
                        2
                    when 'ADDRESS'                then
                        2
                    when 'PHONE'                  then
                        2
                    when 'EMAIL_ADDRESS'          then
                        2
                    when 'STREET'                 then
                        2
                    when 'STREET_NUM'             then
                        2
                    when 'CITY'                   then
                        2
                    when 'PO_BOX'                 then
                        2
                    when 'POSTCODE'               then
                        2
                    when 'ALT_CONTACT_FIRST_NAME' then
                        2
                    when 'ALT_CONTACT_LAST_NAME'  then
                        2
                    when 'ALT_EMAIL'              then
                        2
                    when 'ALT_PHONE'              then
                        2
                    else
                        lk.lv_numval2
                end                                              lv_numval2,  -- 0/1 = Hide/Show.  2 = Conditionally hide based on PII rules.
                lk.lv_charval1,
                lk.lv_charval2,
                lk.lv_dateval1,
                lk.lv_dateval2,
                lk.lv_sortorder,
                v_start_ts                                       lv_createtime,
                lk.lv_charval3,
                lk.lv_limit_to_process,
                lk.lv_limit_to_group,
                lk.lv_factorylocked,
                lk.lv_numval3,
                lk.lv_charval4,
                'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS' lv_charval5,
                lk.lv_charval6,
                lk.lv_charval7,
                lk.lv_is_factory,
                lk.lv_requirement,
                lk.lv_numval4,
                v_start_ts                                       last_modified_date
            from
                gom_lv lk
            where
                    lk.lv_refid = 103
                and upper(lk.lv_charval5) = 'MIR_REPORTER_DETAILS'
        ) src on ( ( src.lv_refid = tgt.lv_refid )
                   and ( src.lv_charval5 = tgt.lv_charval5 )
                   and ( src.lv_charval6 = tgt.lv_charval6 ) )
        when matched then update
        set tgt.lv_numval2 = src.lv_numval2,
            tgt.last_modified_date = src.last_modified_date
        when not matched then
        insert (
            tgt.lv_id,
            tgt.lv_lastchanged,
            tgt.lv_refname,
            tgt.lv_refid,
            tgt.lv_numval1,
            tgt.lv_numval2,
            tgt.lv_charval1,
            tgt.lv_charval2,
            tgt.lv_dateval1,
            tgt.lv_dateval2,
            tgt.lv_sortorder,
            tgt.lv_createtime,
            tgt.lv_charval3,
            tgt.lv_limit_to_process,
            tgt.lv_limit_to_group,
            tgt.lv_factorylocked,
            tgt.lv_numval3,
            tgt.lv_charval4,
            tgt.lv_charval5,
            tgt.lv_charval6,
            tgt.lv_charval7,
            tgt.lv_is_factory,
            tgt.lv_requirement,
            tgt.lv_numval4,
            tgt.last_modified_date )
        values
            ( gom_lv_seq.nextval,
              v_start_ts,
              src.lv_refname,
              src.lv_refid,
              src.lv_numval1,
              src.lv_numval2,
              src.lv_charval1,
              src.lv_charval2,
              src.lv_dateval1,
              src.lv_dateval2,
              src.lv_sortorder,
              v_start_ts,
              src.lv_charval3,
              src.lv_limit_to_process,
              src.lv_limit_to_group,
              src.lv_factorylocked,
              src.lv_numval3,
              src.lv_charval4,
              src.lv_charval5,
              src.lv_charval6,
              src.lv_charval7,
              src.lv_is_factory,
              src.lv_requirement,
              src.lv_numval4,
              v_start_ts );

        commit;

      -- Auto-Register Automators, automatically!   What a world.
        register_automators;
        log_debug('SET_DEFAULTS', 'END p_Tier=' || p_tier);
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
    procedure set_defaults_mhra (
        p_tier in varchar2
    ) is
    begin
        log_debug('SET_DEFAULTS_MHRA', 'BEGIN p_Tier=' || p_tier);

      -- Always start with environment defaults
        set_defaults(p_tier);

      -- Core config override
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => k_key_environment_name,
            p_value       => 'MHRA',
            p_description => 'Environment name descriptor',
            p_visible     => 1
        );

      -- MIR Pages
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'P242_SHOW_GMDN_LABELLED_MODE_CHECKBOX',
            p_value       => 'FALSE',
            p_description => 'Should the GMDN CT Labelled Mode checkbox be shown on P242?  (TRUE/FALSE)',
            p_visible     => 1
        );   -- P242: Show the GMDN CT mode checkbox?  TRUE=Show, FALSE=Hide
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'P242_USE_GMDN_LABELLED_MODE_DEFAULT',
            p_value       => 'TRUE',
            p_description => 'Should the GMDN CT selector use Labelled Mode by default on P242?  (TRUE/FALSE)',
            p_visible     => 1
        );   -- P242: Use GMDN CT Labelled mode?  TRUE=Labelled, FALSE=Std. Dictionary
        set_value(
            p_parameter   => 'Obfuscation',
            p_key         => 'Obfuscation Mode',
            p_value       => 'Word',
            p_description => 'Which method of Obfuscation should be used?  Smart, Character or Word?  (Default = Smart)',
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Obfuscation',
            p_key         => 'Obfuscation Char',
            p_value       => 'X',
            p_description => 'Which Character should be used to Obfuscate letters?  E.g. X  (Applies when Obfuscation Mode = Character)'
            ,
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Obfuscation',
            p_key         => 'Obfuscation Number',
            p_value       => '9',
            p_description => 'Which Number should be used to Obfuscate numeric digits?  E.g. 9  (Applies when Obfuscation Mode = Character)'
            ,
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Obfuscation',
            p_key         => 'Obfuscation Word',
            p_value       => 'PRIVACY',
            p_description => 'Which Character should be used to Obfuscate?  E.g. PRIVACY  (Applies when Obfuscation Mode = Word)',
            p_visible     => 1
        );

      -- ICSR Coding
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_AUGMENT_SUBSTANCES',
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding add the coded Drug''s Ingredients as Substances in the report, if the Drug is not a specific Medicinal/Pharmaceutical Product? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- DKMA cant understand aggregate terms
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_DIRECT_USING_EU_NAME_PART_FIELDS',
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding code directly to an MP using the new EU Drug Name Part field extensions? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Use EU Drug Name Part extensions
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_USE_REPORTED_NAME_CN',
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding use the value in the Drug Name China extension field (G.k.2.2.CN)? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_SUBSTITUTE_MISSPELLINGS',
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding substitute misspellings for standard terms? (TRUE/FALSE)',
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_USE_SCIENTIFIC_PRODUCT',
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding build and use the Scientific Product from the reported child Substances (G.k.2.3.r.*)? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_ICSR_DRUG_USE_AUTH_NUM',
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use the value in the reported Authorisation Number field ()? (TRUE/FALSE)',
            p_visible     => 1
        ); 

      -- MIR Coding
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE',
            p_value       => 'FALSE',
            p_description => 'Should we copy the coded Device info Trademark/Name etc. details back to the case Device Info?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Should we copy the coded Device info Trademark/Name etc. details back to the case Device Info?
        set_value(
            p_parameter   => 'Coding',
            p_key         => 'CODING_MIR_COPY_MFR_DETAILS_TO_CASE',
            p_value       => 'TRUE',
            p_description => 'Should we copy the coded Device Manufacturer details back to the case Reporter Details?  (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should we copy the coded Device Manufacturer details back to the case Reporter Details?

      -- Name Variation Types
      -- LV_NUMVAL1  = LK_MPD_NAME_VARIATION_TYPE_ID
      -- LV_NUMVAL2  = LK_MPD_NAME_VARIATION_TYPE_GENERATE
      -- LV_CHARVAL2 = LK_MPD_NAME_VARIATION_TYPE_CODE
      -- LV_CHARVAL1 = LK_MPD_NAME_VARIATION_TYPE_NAME
      
      -- Lookup lists:  Rename Sci. Ing. Group to NPCG
        update gom_lv tgt
        set
            tgt.lv_charval1 = 'Non-Proprietery Combination Generic (NPCG) 1:1',
            tgt.lv_charval2 = mpd_pi_sp.k_pi_nvt_spn_sig_code,
            tgt.lv_numval2 = 1
        where
                tgt.lv_refid = mpd_lookups.k_gom_lv_ref_id_pi_nvt
            and tgt.lv_numval1 = mpd_pi_sp.k_pi_nvt_spn_sig_id;

        commit;

      -- Lookup lists:  Rename Product Group to PBG
        update gom_lv tgt
        set
            tgt.lv_charval1 = 'Product Brand Group (PBG) 1:1',
            tgt.lv_charval2 = mpd_pi_sp.k_pi_nvt_grp_pgr_code,
            tgt.lv_numval2 = 1
        where
                tgt.lv_refid = mpd_lookups.k_gom_lv_ref_id_pi_nvt
            and tgt.lv_numval1 = mpd_pi_sp.k_pi_nvt_grp_pgr_id;

        commit;

      -- Enable the Generation of Name Variation Types
        update gom_lv tgt
        set
            tgt.lv_numval2 = 1
        where
                tgt.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt
            and tgt.lv_numval1 in ( halo.mpd_pi_sp.k_pi_nvt_spn_sig_id, halo.mpd_pi_sp.k_pi_nvt_grp_pgr_id );

        commit;
        log_debug('SET_DEFAULTS_MHRA', 'END p_Tier=' || p_tier);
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
    procedure set_defaults_dkma (
        p_tier in varchar2
    ) is
    begin
        log_debug('SET_DEFAULTS_DKMA', 'BEGIN p_Tier=' || p_tier);

      -- Always start with environment defaults
        set_defaults(p_tier);

      -- Fix Oracle Wallet path
        set_value(
            p_parameter   => 'Oracle Wallet',
            p_key         => 'Path',
            p_value       => 'file://rdsdbdata/userdirs/01',
            p_description => 'Oracle Wallet path for DKMA is 01'
        );

      -- Core config override
        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => k_key_environment_name,
            p_value       => 'DKMA',
            p_description => 'Environment name descriptor',
            p_visible     => 1
        );

        set_value(
            p_parameter   => k_parameter_core_config,
            p_key         => 'SMTP Disabled',
            p_value       => 'TRUE',
            p_description => 'Should Halo Mail / SMTP be disabled? (TRUE/FALSE)'
        );

        log_debug('SET_DEFAULTS_DKMA', 'END p_Tier=' || p_tier);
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

   -- Config for Superuser
    procedure set_defaults_superuser (
        p_tier in varchar2
    ) is
    begin
        log_debug('SET_DEFAULTS_SUPERUSER', 'BEGIN p_Tier=' || p_tier);

      -- Always start with environment defaults
        set_defaults(p_tier);

      -- Fix Oracle Wallet path
        set_value(
            p_parameter   => 'Oracle Wallet',
            p_key         => 'Path',
            p_value       => 'file://rdsdbdata/userdirs/01',
            p_description => 'Oracle Wallet path for DKMA is 01'
        );

      -- Set PI/SP Name Variation Types to superuser mode
        mpd_pi_sp.set_defaults_superuser;
        log_debug('SET_DEFAULTS_SUPERUSER', 'END p_Tier=' || p_tier);
    exception
        when others then
         -- Log Error
            log_error('SET_DEFAULTS_SUPERUSER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_defaults_superuser;

end global_config;
/

