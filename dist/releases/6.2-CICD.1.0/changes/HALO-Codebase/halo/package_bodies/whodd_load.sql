-- liquibase formatted sql
-- changeset HALO:1764246432579 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\whodd_load.sql
-- sqlcl_snapshot src/database/halo/package_bodies/whodd_load.sql:null:bb8ef66036a1ba0ae6cc7e3b9eca3e0d6b7ed672:create

create or replace package body halo.whodd_load is
/******************************************************************************
   NAME:       WHODD_LOAD
   PURPOSE:    Tenant specific logic for WHO Drug Dictionary.
               Since all of the WHODD Dictionary loading logic is now in HALODB.WHODD_LOAD_ROOT,
               this package is concerned with user activities on WHODD Collections for the
               "labelling module".
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.7        2025/10/07  lomaxd     22. Replaced remaining CONNECT BY expressions with recursive WITH, and added cycle check.
   2.61       2025/10/03  lomaxd     21. Minor fix to the function GET_SHORT_VERSION_NUM (datatype mismatch).
   2.6        2025/09/23  lomaxd     20. Moved Scenario enabled constants to Scenario disabled flags in config.
   2.5        2025/09/17  lomaxd     19. Moved code lookups (decodes) into package for writing to physical table because P115 was too slow doing it.
   2.41       2025/09/18  lomaxd     18. Fix metadata Page ID datatype.
   2.4        2025/09/11  lomaxd     17. HLP-15206: Added GOM_COLLECTION_PRD_LAST_APPROVED_REVISION to be used to get correct revision per WHODD version.
   2.3        2025/09/08  lomaxd     16. Added GET_COLLECTION_VERSION_ID.  Convert SDG Version ID to C3 Version ID when creating Halo Collections for SDGs.
   2.2        2025/07/30  lomaxd     15. HLP-14592: Added overload for FLATTEN_SDG_COLLECTIONS to process specific versions.
   2.1        2025/07/17  lomaxd     14. Added Get Latest/Current Version functions.
   2.0        2025/07/01  lomaxd     13. Added Version converter functions.
   1.9        2025/06/18  lomaxd     12. Added GET_DEFAULT_VERSION for common population of default WHODD Version.
   1.8        2025/06/18  lomaxd     11. Added INIT_GPC for common population of GOM_PROCESS_CHILD initial attributes.
   1.7        2025/06/10  lomaxd     10. HLP-13414: Moved GET_SHORT_VERSION_NUM from WHODD_LOAD_ROOT to here.
   1.6        2025/06/10  lomaxd     9. HLP-13414: Added Impact Assessment Report (IAR) on Collections for dictionary upgrades.
   1.5        2025/05/22  lomaxd     8. HLP-12931: Handle WHODD Versions.
   1.42       2025/03/27  lomaxd     7. HLP-12722: Fix Clone Collection - fixed Cartesian by language bug.
   1.41       2025/03/27  lomaxd     6. HLP-12722: Fix Clone Collection - never delete old/source data.
   1.4        2025/03/21  lomaxd     5. HLP-12848: Clone Collection for new Master ID too.
   1.3        2025/03/05  lomaxd     4. HLP-12722: All SDG Collections must be created before all are flattened.  Reordered procs.
   1.2        2025/03/04  lomaxd     3. HLP-12392: Clone Collection for new Revision.
   1.1        2025/03/03  lomaxd     2. Split include/exclude into separate procs.  Tidy up.  Use MASTER_APPROVED_REVISION instead of CURRENT_REVISION.
   1.0        2025/01/28  lomaxd     1. HLP-12377: Create Halo collections from WHODD SDGs.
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

    procedure recompile_me is
    begin
      -- Avoid crash
        halodb.halo_db_logger.recompile_me;
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- Get WHO Latest Versions

    function get_latest_whodd_b_version (
        p_lang_code in varchar2
    ) return varchar2 is

        v_lang_code varchar2(10 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_b_version v
                where
                    nvl(v.language_code, k_default_language) = v_lang_code
                order by
                    decode(v.language_code, v_lang_code, 1, k_default_language, 2,
                           'EN', 3, 4),
                    v.whodd_b_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_B_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_b_version;

    function get_latest_whodd_b_link_kr_version return varchar2 is
        v_result varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_b_link_korea_version v
                order by
                    v.whodd_b_link_korea_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_B_LINK_KR_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_b_link_kr_version;

    function get_latest_whodd_c_version (
        p_lang_code in varchar2
    ) return varchar2 is

        v_lang_code varchar2(10 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_c_version v
                where
                    nvl(v.language_code, k_default_language) = v_lang_code
                order by
                    decode(v.language_code, v_lang_code, 1, k_default_language, 2,
                           'EN', 3, 4),
                    v.whodd_c_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_C_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_c_version;

    function get_latest_whodd_c_link_kr_version return varchar2 is
        v_result varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_c_link_korea_version v
                order by
                    v.whodd_c_link_korea_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_C_LINK_KR_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_c_link_kr_version;

    function get_latest_whodd_crt_jp_version (
        p_lang_code in varchar2
    ) return varchar2 is

        v_lang_code varchar2(10 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_crt_jp_version v
                where
                    nvl(v.language_code, k_default_language) = v_lang_code
                order by
                    decode(v.language_code, v_lang_code, 1, k_default_language, 2,
                           'EN', 3, 4),
                    v.whodd_crt_jp_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_CRT_JP_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_crt_jp_version;

    function get_latest_whodd_sdg_version (
        p_lang_code in varchar2
    ) return varchar2 is

        v_lang_code varchar2(10 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(100 char);
    begin

      -- Keep aligned with P299
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_sdg_version v
                where
                    nvl(v.language_code, k_default_language) = v_lang_code
                order by
                    decode(v.language_code, v_lang_code, 1, k_default_language, 2,
                           'EN', 3, 4),
                    v.whodd_sdg_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_SDG_VERSION',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_sdg_version;

    function get_latest_whodd_sdg_version_id (
        p_lang_code in varchar2
    ) return number is

        v_lang_code varchar2(10 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    number;
    begin

      -- Keep aligned with P299
        select
            src.whodd_sdg_version_id
        into v_result
        from
            (
                select
                    v.whodd_sdg_version_id
                from
                    whodd_sdg_version v
                where
                    nvl(v.language_code, k_default_language) = v_lang_code
                order by
                    decode(v.language_code, v_lang_code, 1, k_default_language, 2,
                           'EN', 3, 4),
                    v.whodd_sdg_version_id desc
            ) src
        where
            rownum = 1;

        return v_result;
    exception
        when others then
            log_error('GET_LATEST_WHODD_SDG_VERSION_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_latest_whodd_sdg_version_id;

   -- Get WHO System configured Versions

    function get_current_whodd_b_version (
        p_lang_code in varchar2
    ) return varchar2 is
    begin
        return global_config.get_value(
            p_parameter     => 'Dictionaries',
            p_key           => 'WHODD_B_VERSION_ID',
            p_language_code => p_lang_code
        );
    end get_current_whodd_b_version;

    function get_current_whodd_b_link_kr_version return varchar2 is
    begin
        return global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODD_B_LINK_KOREA_VERSION_ID'
        );
    end get_current_whodd_b_link_kr_version;

    function get_current_whodd_c_version (
        p_lang_code in varchar2
    ) return varchar2 is
    begin
        return global_config.get_value(
            p_parameter     => 'Dictionaries',
            p_key           => 'WHODD_C_VERSION_ID',
            p_language_code => p_lang_code
        );
    end get_current_whodd_c_version;

    function get_current_whodd_c_link_kr_version return varchar2 is
    begin
        return global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODD_C_LINK_KOREA_VERSION_ID'
        );
    end get_current_whodd_c_link_kr_version;

    function get_current_whodd_crt_jp_version (
        p_lang_code in varchar2
    ) return varchar2 is
    begin
        return global_config.get_value(
            p_parameter     => 'Dictionaries',
            p_key           => 'WHODD_CRT_JP_VERSION_ID',
            p_language_code => p_lang_code
        );
    end get_current_whodd_crt_jp_version;

    function get_current_whodd_sdg_version (
        p_lang_code in varchar2
    ) return varchar2 is
    begin
        return global_config.get_value(
            p_parameter     => 'Dictionaries',
            p_key           => 'WHODD_SDG_VERSION_ID',
            p_language_code => p_lang_code
        );
    end get_current_whodd_sdg_version;

   -- Other

   -- Get Collection Version (based off contents version, I.E. C3 Version is expected, rather than SDG Version)
    function get_collection_version_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v.whodd_c_version_id
        into v_version_fk
        from
                 gom_process_master gpm
            join gom_process_child gpc on gpm.master_id = gpc.child_id
                                          and gpm.revision = gpc.child_revision
            join whodd_c_version   v on gpc.child_char255_12 = v.short_version
                                      and v.language_code = nvl(gpm.local_language_code, k_default_language)
        where
                gpm.master_id = p_master_id
            and gpm.revision = p_revision
            and gpc.page_id = k_metadata_page_id;

        return v_version_fk;
    exception
        when no_data_found then
         -- Try to convert SDG version
            select
                v.whodd_c_version_id
            into v_version_fk
            from
                     gom_process_master gpm
                join gom_process_child gpc on gpm.master_id = gpc.child_id
                                              and gpm.revision = gpc.child_revision
                join whodd_c_version   v on replace(gpc.child_char255_12, 'SDG', 'C3') = v.short_version
                                          and v.language_code = nvl(gpm.local_language_code, k_default_language)
            where
                    gpm.master_id = p_master_id
                and gpm.revision = p_revision
                and gpc.page_id = k_metadata_page_id;

            return v_version_fk;
        when others then
            log_error('GET_COLLECTION_VERSION_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_collection_version_id;

    function convert_b3_ver_id_to_sdg_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_sdg_version_id
        into v_version_fk
        from
                 whodd_b_version v1
            join whodd_sdg_version v2 on replace(v1.short_version, 'B3', 'SDG') = v2.short_version
                                         and v1.language_code = v2.language_code
        where
            v1.whodd_b_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_B3_VER_ID_TO_SDG_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_b3_ver_id_to_sdg_ver_id;

    function convert_sdg_ver_id_to_b3_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_b_version_id
        into v_version_fk
        from
                 whodd_sdg_version v1
            join whodd_b_version v2 on replace(v1.short_version, 'SDG', 'B3') = v2.short_version
                                       and v1.language_code = v2.language_code
        where
            v1.whodd_sdg_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_SDG_VER_ID_TO_B3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_sdg_ver_id_to_b3_ver_id;

    function convert_c3_ver_id_to_sdg_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_sdg_version_id
        into v_version_fk
        from
                 whodd_c_version v1
            join whodd_sdg_version v2 on replace(v1.short_version, 'C3', 'SDG') = v2.short_version
                                         and v1.language_code = v2.language_code
        where
            v1.whodd_c_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_C3_VER_ID_TO_SDG_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_c3_ver_id_to_sdg_ver_id;

    function convert_sdg_ver_id_to_c3_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_c_version_id
        into v_version_fk
        from
                 whodd_sdg_version v1
            join whodd_c_version v2 on replace(v1.short_version, 'SDG', 'C3') = v2.short_version
                                       and v1.language_code = v2.language_code
        where
            v1.whodd_sdg_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_SDG_VER_ID_TO_C3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_sdg_ver_id_to_c3_ver_id;

    function convert_b3_ver_id_to_crt_jp_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_crt_jp_version_id
        into v_version_fk
        from
                 whodd_b_version v1
            join whodd_crt_jp_version v2 on ( replace(v2.short_version, 'CRTJ', '') like replace(v1.short_version, 'GLOBALB3', '')
                                                                                         || '%' )
                                            and v1.language_code = v2.language_code
        where
            v1.whodd_b_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_B3_VER_ID_TO_CRT_JP_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_b3_ver_id_to_crt_jp_ver_id;

    function convert_crt_jp_ver_id_to_b3_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_b_version_id
        into v_version_fk
        from
                 whodd_crt_jp_version v1
            join whodd_b_version v2 on ( replace(v1.short_version, 'CRTJ', '') like replace(v2.short_version, 'GLOBALB3', '')
                                                                                    || '%' )
                                       and v1.language_code = v2.language_code
        where
            v1.whodd_crt_jp_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_CRT_JP_VER_ID_TO_B3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_crt_jp_ver_id_to_b3_ver_id;

    function convert_c3_ver_id_to_crt_jp_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_crt_jp_version_id
        into v_version_fk
        from
                 whodd_c_version v1
            join whodd_crt_jp_version v2 on ( replace(v2.short_version, 'CRTJ', '') like replace(v1.short_version, 'GLOBALC3', '')
                                                                                         || '%' )
                                            and v1.language_code = v2.language_code
        where
            v1.whodd_c_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_C3_VER_ID_TO_CRT_JP_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_c3_ver_id_to_crt_jp_ver_id;

    function convert_crt_jp_ver_id_to_c3_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_c_version_id
        into v_version_fk
        from
                 whodd_crt_jp_version v1
            join whodd_c_version v2 on ( replace(v1.short_version, 'CRTJ', '') like replace(v2.short_version, 'GLOBALC3', '')
                                                                                    || '%' )
                                       and v1.language_code = v2.language_code
        where
            v1.whodd_crt_jp_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_CRT_JP_VER_ID_TO_C3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_crt_jp_ver_id_to_c3_ver_id;

    function convert_b3_ver_id_to_linkkorea_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_b_link_korea_version_id
        into v_version_fk
        from
                 whodd_b_version v1
            join whodd_b_link_korea_version v2 on replace(v1.short_version, 'B3', 'LINKKOREA') = v2.short_version
        where
            v1.whodd_b_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_B3_VER_ID_TO_LINKKOREA_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_b3_ver_id_to_linkkorea_ver_id;

    function convert_linkkorea_ver_id_to_b3_ver_id (
        p_version_id in number,
        p_lang_code  in varchar2
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_b_version_id
        into v_version_fk
        from
                 whodd_b_link_korea_version v1
            join whodd_b_version v2 on replace(v1.short_version, 'LINKKOREA', 'B3') = v2.short_version
        where
                v1.whodd_b_link_korea_version_id = p_version_id
            and v2.language_code = upper(trim(p_lang_code));

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_LINKKOREA_VER_ID_TO_B3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_linkkorea_ver_id_to_b3_ver_id;

    function convert_c3_ver_id_to_linkkorea_ver_id (
        p_version_id in number
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_c_link_korea_version_id
        into v_version_fk
        from
                 whodd_c_version v1
            join whodd_c_link_korea_version v2 on replace(v1.short_version, 'C3', 'LINKKOREA') = v2.short_version
        where
            v1.whodd_c_version_id = p_version_id;

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_C3_VER_ID_TO_LINKKOREA_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_c3_ver_id_to_linkkorea_ver_id;

    function convert_linkkorea_ver_id_to_c3_ver_id (
        p_version_id in number,
        p_lang_code  in varchar2
    ) return number is
        v_version_fk number;
    begin

      -- Get Collection Version ID
        select
            v2.whodd_c_version_id
        into v_version_fk
        from
                 whodd_c_link_korea_version v1
            join whodd_c_version v2 on replace(v1.short_version, 'LINKKOREA', 'C3') = v2.short_version
        where
                v1.whodd_c_link_korea_version_id = p_version_id
            and v2.language_code = upper(trim(p_lang_code));

        return v_version_fk;
    exception
        when others then
            log_error('CONVERT_LINKKOREA_VER_ID_TO_C3_VER_ID',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end convert_linkkorea_ver_id_to_c3_ver_id;

   -- This converts a WHODD Short Version into a number for ordering/sorting only
    function get_short_version_num (
        p_short_name in varchar2
    ) return number is

        v_short_name varchar2(2000 char) := upper(trim(p_short_name));
        v_result_tmp varchar2(2000 char);
        v_result     number;
    begin
        log_debug('GET_SHORT_VERSION_NUM', 'BEGIN p_Short_Name=' || p_short_name);

      -- WHODD_B_VERSION
      --   WHODRUG GLOBAL B3 September 1, 2024	GLOBALB3Sep24
      --   WHODRUG GLOBAL B3 September 1, 2024	GLOBALB3Sep24
      --   WHODRUG GLOBAL B3 March 1, 2025	   GLOBALB3Mar25
      --   WHODRUG GLOBAL B3 March 1, 2025	   GLOBALB3Mar25

      -- WHODD_C_VERSION
      --   WHODRUG GLOBAL C3 March 1, 2025	     GLOBALC3Mar25
      --   WHODRUG GLOBAL C3 March 1, 2025	     GLOBALC3Mar25
      --   WHODRUG GLOBAL C3 September 1, 2024	  GLOBALC3Sep24
      --   WHODRUG GLOBAL C3 September 1, 2024	  GLOBALC3Sep24

      -- WHODD_B_LINK_KOREA_VERSION
      --   WHODRUG LINK KOREA B3 March 1, 2025	      LINKKOREAB3Mar25
      --   WHODRUG LINK KOREA B3 September 1, 2024	   LINKKOREAB3Sep24

      -- WHODD_C_LINK_KOREA_VERSION
      --   WHODRUG LINK KOREA C3 September 1, 2024	   LINKKOREAC3Sep24
      --   WHODRUG LINK KOREA C3 March 1, 2025	      LINKKOREAC3Mar25

      -- WHODD_CRT_JP_VERSION
      --   WHODRUG GLOBAL CRTJ March 1, 2024 ver20231024	      CRTJMar24ver20231024
      --   WHODRUG GLOBAL CRTJ September 1, 2023 ver20230424	CRTJSep23ver20230424
      --   WHODRUG GLOBAL CRTJ September 1, 2024 ver20240418	CRTJSep24ver20240418

      -- WHODD_SDG_VERSION
      --   WHODRUG GLOBAL SDG March 1, 2025	     GLOBALSDGMar25
      --   WHODRUG GLOBAL SDG September 1, 2024	  GLOBALSDGSep24

      -- Eliminate constant prefixes
        v_short_name := replace(v_short_name, 'LINKKOREAB3', '');
        v_short_name := replace(v_short_name, 'LINKKOREAC3', '');
        v_short_name := replace(v_short_name, 'GLOBALSDG', '');
        v_short_name := replace(v_short_name, 'GLOBALB3', '');
        v_short_name := replace(v_short_name, 'GLOBALC3', '');
        v_short_name := replace(v_short_name, 'CRTJ', '');

      -- Result is now:
      -- CRT JP = SEP24VER20240418
      -- OTHERS = SEP24

      -- Extract Month + Year
        v_result_tmp := 
         -- Grab Year
         '20'
                        || substr(v_short_name, 4, 2)
                        ||
         -- Grab Month
            case upper(substr(v_short_name, 1, 3))
                when 'JAN' then
                    '01'
                when 'FEB' then
                    '02'
                when 'MAR' then
                    '03'
                when 'APR' then
                    '04'
                when 'MAY' then
                    '05'
                when 'JUN' then
                    '06'
                when 'JUL' then
                    '07'
                when 'AUG' then
                    '08'
                when 'SEP' then
                    '09'
                when 'OCT' then
                    '10'
                when 'NOV' then
                    '11'
                when 'DEC' then
                    '12'
            end;

        v_short_name := substr(v_short_name, 6);
      
      -- Disregard remaining CRT Version for now, because we need alignment with the other versions

      -- Convert string to number
        v_result := to_number ( v_result_tmp );
        log_debug('GET_SHORT_VERSION_NUM', 'END p_Short_Name='
                                           || p_short_name
                                           || ', Result string='
                                           || v_result_tmp);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SHORT_VERSION_NUM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_short_version_num;

   -- This converts a WHODD Short Version into a number for ordering/sorting only
    function get_version_id (
        p_short_name    in varchar2,
        p_language_code in varchar2
    ) return number is

        v_short_name    varchar2(2000 char) := upper(trim(p_short_name));
        v_language_code varchar2(2000 char) := upper(trim(p_language_code));
        v_result        number;
    begin
        log_debug('GET_VERSION_ID', 'BEGIN p_Short_Name=' || p_short_name);

      -- WHODD_B_VERSION
      --   WHODRUG GLOBAL B3 September 1, 2024	GLOBALB3Sep24
      --   WHODRUG GLOBAL B3 September 1, 2024	GLOBALB3Sep24
      --   WHODRUG GLOBAL B3 March 1, 2025	   GLOBALB3Mar25
      --   WHODRUG GLOBAL B3 March 1, 2025	   GLOBALB3Mar25

      -- WHODD_C_VERSION
      --   WHODRUG GLOBAL C3 March 1, 2025	     GLOBALC3Mar25
      --   WHODRUG GLOBAL C3 March 1, 2025	     GLOBALC3Mar25
      --   WHODRUG GLOBAL C3 September 1, 2024	  GLOBALC3Sep24
      --   WHODRUG GLOBAL C3 September 1, 2024	  GLOBALC3Sep24

      -- WHODD_B_LINK_KOREA_VERSION
      --   WHODRUG LINK KOREA B3 March 1, 2025	      LINKKOREAB3Mar25
      --   WHODRUG LINK KOREA B3 September 1, 2024	   LINKKOREAB3Sep24

      -- WHODD_C_LINK_KOREA_VERSION
      --   WHODRUG LINK KOREA C3 September 1, 2024	   LINKKOREAC3Sep24
      --   WHODRUG LINK KOREA C3 March 1, 2025	      LINKKOREAC3Mar25

      -- WHODD_CRT_JP_VERSION
      --   WHODRUG GLOBAL CRTJ March 1, 2024 ver20231024	      CRTJMar24ver20231024
      --   WHODRUG GLOBAL CRTJ September 1, 2023 ver20230424	CRTJSep23ver20230424
      --   WHODRUG GLOBAL CRTJ September 1, 2024 ver20240418	CRTJSep24ver20240418

      -- WHODD_SDG_VERSION
      --   WHODRUG GLOBAL SDG March 1, 2025	     GLOBALSDGMar25
      --   WHODRUG GLOBAL SDG September 1, 2024	  GLOBALSDGSep24

      -- Compare known constant prefixes
        if instr(v_short_name, 'LINKKOREAB3') > 0 then
            select
                max(v.whodd_b_link_korea_version_id)
            into v_result
            from
                whodd_b_link_korea_version v
            where
                upper(v.short_version) = v_short_name;

        elsif instr(v_short_name, 'LINKKOREAC3') > 0 then
            select
                max(v.whodd_c_link_korea_version_id)
            into v_result
            from
                whodd_c_link_korea_version v
            where
                upper(v.short_version) = v_short_name;

        elsif instr(v_short_name, 'GLOBALSDG') > 0 then
            select
                max(v.whodd_sdg_version_id)
            into v_result
            from
                whodd_sdg_version v
            where
                    upper(v.short_version) = v_short_name
                and upper(v.language_code) = nvl(v_language_code,
                                                 upper(v.language_code));

        elsif instr(v_short_name, 'GLOBALB3') > 0 then
            select
                max(v.whodd_b_version_id)
            into v_result
            from
                whodd_b_version v
            where
                    upper(v.short_version) = v_short_name
                and upper(v.language_code) = nvl(v_language_code,
                                                 upper(v.language_code));

        elsif instr(v_short_name, 'GLOBALC3') > 0 then
            select
                max(v.whodd_c_version_id)
            into v_result
            from
                whodd_c_version v
            where
                    upper(v.short_version) = v_short_name
                and upper(v.language_code) = nvl(v_language_code,
                                                 upper(v.language_code));

        elsif instr(v_short_name, 'CRTJ') > 0 then
            select
                max(v.whodd_crt_jp_version_id)
            into v_result
            from
                whodd_crt_jp_version v
            where
                    upper(v.short_version) = v_short_name
                and upper(v.language_code) = nvl(v_language_code,
                                                 upper(v.language_code));

        else
            log_error('GET_VERSION_ID', 'Version p_Short_Name='
                                        || p_short_name
                                        || ' does not match known version pattern!');
        end if;

        log_debug('GET_VERSION_ID',
                  'END p_Short_Name='
                  || p_short_name
                  || ', Result='
                  || to_char(v_result));

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_VERSION_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_version_id;

   -- *************************************************** MAIN CODE ***************************************************

   -- Take a custom WHODD Collection and expand the SDGs and ATCs to a flat list of Products
    procedure flatten_incl_excl (
        p_master_id       in number,
        p_revision        in number,
        p_include_exclude in varchar2
    ) is
        v_version_fk number;
        v_ts         timestamp := current_timestamp;
        v_row_count  number;
        v_count      number;
    begin
        log_debug('FLATTEN_INCL_EXCL',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Include_Exclude='
                  || p_include_exclude);

      -- Get Collection Version ID
        v_version_fk := get_collection_version_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- 1. Single Drugs
        log_debug('FLATTEN_INCL_EXCL', '1/3 Inserting WHODD Drug Codes for single WHO Drugs... ');
        insert into gom_collection_x_prd_flat tgt (
            gom_collection_x_prd_flat_id,
            gom_collection_x_prd_id,
            master_id,
            revision,
            who_drug_code,
            selection_type,
            indiv_scope,
            orig_code,
            orig_level,
            last_modified_date
        )
            select
                seq_gom_collection_x_prd_flat_pk.nextval as gom_collection_x_prd_flat_id,
                src.gom_collection_x_prd_id              as gom_collection_x_prd_id,
                p_master_id                              as master_id,
                p_revision                               as revision,
                src.who_drug_code                        as who_drug_code,
                src.selection_type                       as selection_type,
                null                                     as indiv_scope,
                src.who_drug_code                        as orig_code,
                'DRG'                                    as orig_level,
                v_ts                                     as last_modified_date
            from
                (
                    select
                        x.gom_collection_x_prd_id,
                        x.master_id,
                        x.revision,
                        x.who_drug_code,
                        x.selection_type,
                        x.last_modified_date
                    from
                        gom_collection_x_prd x
                    where
                            x.master_id = p_master_id
                        and x.revision = p_revision
                        and x.who_drug_code is not null
                        and x.selection_type = p_include_exclude
                ) src;

        v_row_count := sql%rowcount;
        log_info('FLATTEN_INCL_EXCL',
                 '1/3 Inserting WHODD Drug Codes for single WHO Drugs...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records inserted.');

      -- 2. ATCs
        log_debug('FLATTEN_INCL_EXCL', '2/3 Inserting WHODD Drug Codes for ATCs to be excluded...');
        v_count := 0;
        for c_atc in (
         -- Process distinct ATC Codes in the collection
            select
                x.atc_code,
                min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
            from
                gom_collection_x_prd x
            where
                    x.master_id = p_master_id   -- Parameters
                and x.revision = p_revision   -- Parameters
                and x.atc_code is not null
                and nvl(x.selection_type, 'I') = p_include_exclude
            group by
                x.atc_code
            order by
                x.atc_code
        ) loop
         -- Exclusions
            insert into gom_collection_x_prd_flat tgt (
                gom_collection_x_prd_flat_id,
                gom_collection_x_prd_id,
                master_id,
                revision,
                who_drug_code,
                selection_type,
                indiv_scope,
                orig_code,
                orig_level,
                last_modified_date
            )
                select
                    seq_gom_collection_x_prd_flat_pk.nextval as gom_collection_x_prd_flat_id,
                    c_atc.gom_collection_x_prd_id            as gom_collection_x_prd_id,
                    p_master_id                              as master_id,
                    p_revision                               as revision,
                    mps.who_drug_code                        as who_drug_code,
                    p_include_exclude                        as selection_type,
                    null                                     as indiv_scope,
                    mps.atc_code                             as orig_code,
                    'ATC'                                    as orig_level,
                    v_ts                                     as last_modified_date
                from
                    (
            -- All products from all of the above ATCs
                        select
                            mp.drug_code_l3    as who_drug_code,
                            min(grps.atc_code) as atc_code
                        from
                                 (
               -- ATCs and child ATCs, cascaded from selection in collection
                                select
                                    a.atc_code,
                                    a.language_code,
                                    a.whodd_c_version_id   -- A.ATC_LEVEL, LEVEL AS DERIVED_LEVEL, LTRIM(SYS_CONNECT_BY_PATH(A.ATC_CODE, ' / '), ' / ') AS DERIVED_PATH
                                from
                                    whodd_c_atc a
                                where
                                    a.whodd_c_version_id = v_version_fk
                                start with
                                    a.atc_code = c_atc.atc_code   -- Parameters
                                connect by nocycle prior a.atc_code = a.parent_atc_code
                                                   and prior a.whodd_c_version_id = a.whodd_c_version_id
                            ) grps
                            join whodd_c_thg_grp  tg on grps.atc_code = tg.atc_code
                                                       and grps.whodd_c_version_id = tg.whodd_c_version_id
                            join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                        and tg.whodd_c_version_id = mp.whodd_c_version_id
                        where
                                mp.generic = 'Y'
                            and mp.seq_num2 = '001'
                            and not exists (
               -- Avoid inserting duplicate MPs in the target table for the same Collection
                                select
                                    1
                                from
                                    gom_collection_x_prd_flat f
                                where
                                        f.master_id = p_master_id
                                    and f.revision = p_revision
                                    and f.who_drug_code = mp.drug_code_l3
                                    and nvl(f.selection_type, 'I') = p_include_exclude
                            )
                        group by
                            mp.drug_code_l3
                    ) mps;

            v_row_count := sql%rowcount;
            v_count := v_count + v_row_count;
        end loop;

        log_info('FLATTEN_INCL_EXCL',
                 '2/3 Inserting WHODD Drug Codes for ATCs to be excluded...   ...done!  '
                 || halo_db_util.format_number(v_count)
                 || ' records inserted.');

      -- 3. Drug Groups
        log_debug('FLATTEN_INCL_EXCL', '3/3 Inserting WHODD Drug Codes for SDGs/Collections...');
        insert into gom_collection_x_prd_flat tgt (
            gom_collection_x_prd_flat_id,
            gom_collection_x_prd_id,
            master_id,
            revision,
            who_drug_code,
            selection_type,
            indiv_scope,
            orig_code,
            orig_level,
            last_modified_date
        )
            with grps as (
         -- Members of member Collections
                select
                    gpm.master_id,
                    gpm.revision,
                    gpm.master_title,
                    x.selection_type,
                    level as sdg_level,
                    ltrim(
                        sys_connect_by_path(gpm.master_title, ' / '),
                        ' / '
                    )     as sdg_path
                from
                         gom_collection_x_prd x
                    join gom_process_master gpm on x.member_collection_master_id = gpm.master_id
                                                   and gpm.master_approved_revision = 1
         -- Do not filter by MASTER_ID + REVISION here - we want all child/connected rows
                where
                    x.member_collection_master_id is not null
                    and nvl(x.selection_type, 'I') = p_include_exclude 
         --START WITH X.MASTER_ID = 34837539 AND X.REVISION = 2   -- 'Anti-infectives'
         --START WITH X.MASTER_ID = 34837866 AND X.REVISION = 2   -- 'Drugs for treatment of HIV infections'
                start with x.master_id = p_master_id
                           and x.revision = p_revision   -- Parameters
                            connect by nocycle
                    prior x.member_collection_master_id = x.master_id
            ), prds as (
         -- Get all Products
         -- Start with all products from all groups
                select
                    x.gom_collection_x_prd_id,
                    x.who_drug_code,
                    nvl(gpm.source_system_ref,
                        'COL-' || to_char(gpm.master_id)) as orig_code,
                    nvl(x.selection_type, 'I')            as selection_type
                from
                         gom_collection_x_prd x
                    join gom_process_master gpm on x.master_id = gpm.master_id
                                                   and gpm.revision = x.revision
                                                   and gpm.master_approved_revision = 1
         -- Do not filter by MASTER_ID + REVISION here - we want all product records from all connections - filtered below
                where
                    x.who_drug_code is not null
                    and nvl(x.selection_type, 'I') = p_include_exclude
                    and exists (
            -- The product belongs to a group being included
                        select
                            1
                        from
                            grps
                        where
                                grps.master_id = x.master_id
                            and grps.revision = x.revision
                    )
            )
      -- Top-level select with Sequence for the Insert
            select
                seq_gom_collection_x_prd_flat_pk.nextval as gom_collection_x_prd_flat_id,
                prds.gom_collection_x_prd_id             as gom_collection_x_prd_id,
                p_master_id                              as master_id,
                p_revision                               as revision,
                prds.who_drug_code                       as who_drug_code,
                prds.selection_type                      as selection_type,
                null                                     as indiv_scope,
                prds.orig_code                           as orig_code,
                'COL'                                    as orig_level,
                v_ts                                     as last_modified_date
            from
                prds
            where
                not exists (
         -- Avoid inserting duplicate MPs in the target table for the same Collection
                    select
                        1
                    from
                        gom_collection_x_prd_flat f
                    where
                            f.master_id = p_master_id
                        and f.revision = p_revision
                        and f.who_drug_code = prds.who_drug_code
                        and nvl(f.selection_type, 'I') = p_include_exclude
                );

        v_row_count := sql%rowcount;
        log_info('FLATTEN_INCL_EXCL',
                 '3/3 Inserting WHODD Drug Codes for SDGs/Collections...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records inserted.');
        log_debug('FLATTEN_INCL_EXCL', 'END');
    end flatten_incl_excl;

   -- This is the real flattener
   -- Take a custom WHODD Collection and expand the SDGs and ATCs to a flat list of Products
    procedure flatten_collection (
        p_master_id in number,
        p_revision  in number
    ) is
        v_row_count number;
    begin
        log_debug('FLATTEN_COLLECTION',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        savepoint before_flatten;

      -- Copy all records to the *_DELETE_LOG table en-Bulk, prior to delete.
      -- Trigger is deadly slow.  Trigger is disabled by HALODB.WHODD_LOAD_ROOT before this is run.  Or ideally trigger is dropped.
        log_debug('FLATTEN_COLLECTION', '1/3 Copying old flattened contents of Collection from GOM_COLLECTION_X_PRD_FLAT into GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG...'
        );
        insert into gom_collection_x_prd_flat_delete_log tgt (
            pk,
            gom_collection_x_prd_flat_id,
            deleted_rowid,
            deleted_by,
            session_id,
            deleted_timestamp
        )
            select
                halo.seq_gom_collection_x_prd_flat_delete_log_pk.nextval as pk,
                src.gom_collection_x_prd_flat_id,
                src.rowid                                                as rid,
                v('APP_USER')                                            as deleted_by,
                dbms_session.unique_session_id                           as session_id,
                current_timestamp                                        as deleted_timestamp
            from
                gom_collection_x_prd_flat src
            where
                    src.master_id = p_master_id
                and src.revision = p_revision;

        v_row_count := sql%rowcount;
        log_info('FLATTEN_COLLECTION',
                 '1/3 Copying old flattened contents of Collection from GOM_COLLECTION_X_PRD_FLAT into GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records inserted.');

      -- Delete any existing flattened contents already in the collection
        log_debug('FLATTEN_COLLECTION', '1/3 Deleting flattened contents of Collection...');
        delete /*+ INDEX(TGT,IDX_GOM_COLLECTION_X_PRD_FLAT_ID_REV) */ from gom_collection_x_prd_flat tgt
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        v_row_count := sql%rowcount;
        log_info('FLATTEN_COLLECTION',
                 '1/3 Deleting flattened contents of Collection...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records deleted.');

      -- Reprocess inclusions and exclusions
      --FLATTEN_INCLUDES (p_Master_ID => p_Master_ID, p_Revision => p_Revision);
      --FLATTEN_EXCLUDES (p_Master_ID => p_Master_ID, p_Revision => p_Revision);
        flatten_incl_excl(
            p_master_id       => p_master_id,
            p_revision        => p_revision,
            p_include_exclude => 'I'
        );
        flatten_incl_excl(
            p_master_id       => p_master_id,
            p_revision        => p_revision,
            p_include_exclude => 'E'
        );

      -- Really delete excluded terms
        log_debug('FLATTEN_COLLECTION', '2/3 Deleting WHODD Drug Codes to be excluded...');
        delete from gom_collection_x_prd_flat tgt
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and nvl(tgt.selection_type, 'I') = 'I'
            and exists (
         -- Delete the row if there is an E record for the same WHO_DRUG_CODE, in the same Collection.
         -- (also deletes the E record)
                select
                    1
                from
                    gom_collection_x_prd_flat f
                where
                        f.master_id = tgt.master_id
                    and f.revision = tgt.revision
                    and f.who_drug_code = tgt.who_drug_code
                    and f.selection_type = 'E'
            );

        v_row_count := sql%rowcount;
        log_info('FLATTEN_COLLECTION',
                 '2/3 Deleting WHODD Drug Codes to be excluded...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records deleted.');

      -- Delete the exclusions
        log_debug('FLATTEN_COLLECTION', '3/3 Deleting exclusion from GOM_COLLECTION_X_PRD_FLAT...');
        delete from gom_collection_x_prd_flat tgt
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.selection_type = 'E';

        v_row_count := sql%rowcount;
        log_info('FLATTEN_COLLECTION',
                 '3/3 Deleting exclusion from GOM_COLLECTION_X_PRD_FLAT...   ...done!  '
                 || halo_db_util.format_number(v_row_count)
                 || ' records deleted.');
        commit;
        log_debug('FLATTEN_COLLECTION', 'END');
    exception
        when others then
            rollback to before_flatten;
            log_error('FLATTEN_COLLECTION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end flatten_collection;

--   -- Wrapper for Backwards compatibility
--   PROCEDURE FLATTEN_SDG_COLLECTION (p_Master_ID IN NUMBER, p_Revision IN NUMBER) IS
--   BEGIN
--      FLATTEN_COLLECTION (p_Master_ID => p_Master_ID, p_Revision => p_Revision);
--   END FLATTEN_SDG_COLLECTION;

   -- Flatten SDG collections
   -- Accept Version ID refererence so that the loader can control the versions to flatten
    procedure flatten_sdg_collections (
        p_whodd_sdg_version_id in number
    ) is
        v_count       number;
        v_count_total number;
    begin
        log_debug('FLATTEN_SDG_COLLECTIONS', 'BEGIN');

      -- Process SDGs into Halo Collections
        log_debug('FLATTEN_SDG_COLLECTIONS', 'Flattening Collections for all Versions...');
        for c_ver in (
         -- Get all versions
            select distinct
                v.whodd_sdg_version_id,
                v.version_date_number,
                v.short_version,
                v.language_code
            from
                whodd_sdg_version v
            where
                    v.whodd_sdg_version_id = nvl(p_whodd_sdg_version_id, v.whodd_sdg_version_id)   -- Process all versions if not specified
                and exists (
                    select
                        1
                    from
                        whodd_sdg g
                    where
                        g.whodd_sdg_version_id = v.whodd_sdg_version_id
                )
            order by
                v.version_date_number,
                v.whodd_sdg_version_id   -- Process versions in order
        ) loop
         -- How many will we process for this Version?
         -- Query should match the below loop exactly
            select
                count(1)
            into v_count_total
            from
                     gom_process_master gpm   -- Start with all Collections
                join gom_process_child gpc on gpm.master_id = gpc.child_id
                                              and gpm.revision = gpc.child_revision
                                              and gpc.page_id = k_metadata_page_id   -- Get Metadata/Attributes for WHODD Version
                join whodd_sdg         sdg on ( ( gpm.source_system_ref = k_gpm_source_system_ref_prefix_sdg || to_char(sdg.group_id)
                )
                                        and ( gpm.local_language_code = sdg.language_code ) )   -- Get matching SDG (same Lang only)
            where
                    gpm.master_wf_id = master.k_wf_whodd_sdg_id   -- Only process SDG Collections
                and gpc.child_char255_12 = c_ver.short_version   -- Only process Collections for this corresponding version
                and sdg.whodd_sdg_version_id = c_ver.whodd_sdg_version_id;   -- Only process Collections for this corresponding version

         -- Process SDGs for a given Version
            log_debug('FLATTEN_SDG_COLLECTIONS',
                      'Flattening all ('
                      || halo_db_util.format_number(v_count_total)
                      || ') SDG Collections for Version='
                      || c_ver.short_version
                      || ', Language='
                      || c_ver.language_code
                      || ' into Collections...');

            v_count := 0;
            for c_sdg in (
                select
                    gpm.master_id,
                    gpm.revision
                from
                         gom_process_master gpm   -- Start with all Collections
                    join gom_process_child gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id   -- Get Metadata/Attributes for WHODD Version
                    join whodd_sdg         sdg on ( ( gpm.source_system_ref = k_gpm_source_system_ref_prefix_sdg || to_char(sdg.group_id
                    ) )
                                            and ( gpm.local_language_code = sdg.language_code ) )   -- Get matching SDG (same Lang only)
                where
                        gpm.master_wf_id = master.k_wf_whodd_sdg_id   -- Only process SDG Collections
                    and gpc.child_char255_12 = c_ver.short_version   -- Only process Collections for this corresponding version
                    and sdg.whodd_sdg_version_id = c_ver.whodd_sdg_version_id   -- Only process Collections for this corresponding version
                order by
                    sdg.parent_group_id nulls first,
                    sdg.group_id,
                    gpm.master_id,
                    gpm.revision   -- Process SDGs in Dependency order, then in Collection order
            ) loop
                begin
                    log_debug('FLATTEN_SDG_COLLECTIONS',
                              'Flattening Collection '
                              || halo_db_util.format_number(v_count)
                              || '/'
                              || halo_db_util.format_number(v_count_total)
                              || ' for Master ID='
                              || c_sdg.master_id
                              || ', Revision='
                              || to_char(c_sdg.revision)
                              || '...');

                    v_count := v_count + 1;

               -- Really create a collection for this SDG
                    flatten_collection(
                        p_master_id => c_sdg.master_id,
                        p_revision  => c_sdg.revision
                    );
                    log_info('FLATTEN_SDG_COLLECTIONS',
                             'Flattening Collection '
                             || halo_db_util.format_number(v_count)
                             || '/'
                             || halo_db_util.format_number(v_count_total)
                             || ' for Master ID='
                             || c_sdg.master_id
                             || ', Revision='
                             || to_char(c_sdg.revision)
                             || '...   ...done!');

                exception
                    when others then
                        log_error('FLATTEN_SDG_COLLECTIONS',
                                  'Error invoking HALO.FLATTEN_COLLECTION for Version='
                                  || c_ver.short_version
                                  || ', Language='
                                  || c_ver.language_code
                                  || ': '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                        raise;
                end;
            end loop;

            log_info('FLATTEN_SDG_COLLECTIONS',
                     'Flattening all SDG Collections for Version='
                     || c_ver.short_version
                     || '...  '
                     || halo_db_util.format_number(v_count)
                     || ' processed!');

        end loop;

        log_info('FLATTEN_SDG_COLLECTIONS', 'Flattening SDG Collections for all Versions...   ...all Versions processed!');
        log_debug('FLATTEN_SDG_COLLECTIONS', 'END');
    exception
        when others then
            log_error('FLATTEN_SDG_COLLECTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end flatten_sdg_collections;

   -- Wrapper for backwards compatibility
    procedure flatten_sdg_collections is
    begin
      -- Just process all versions (no filter)
        flatten_sdg_collections(p_whodd_sdg_version_id => null);
    end flatten_sdg_collections;

   -- Flatten CDG collections
    procedure flatten_cdg_collections is
        v_count       number;
        v_count_total number;
    begin
        log_debug('FLATTEN_CDG_COLLECTIONS', 'BEGIN');

      -- How many will we process for this Version?
      -- Query should match the below loop exactly
        select
            count(1)
        into v_count_total
        from
            gom_process_master gpm
        where
                gpm.master_wf_id = master.k_wf_whodd_cdg_id
            and gpm.master_approved_revision = 1;

      -- Process CDGs into Halo Collections
        log_debug('FLATTEN_CDG_COLLECTIONS', 'Flattening all CDG Collections...');
        v_count := 0;
        for c_cdg in (
            select
                gpm.master_id,
                gpm.revision
            from
                gom_process_master gpm
            where
                    gpm.master_wf_id = master.k_wf_whodd_cdg_id
                and gpm.master_approved_revision = 1
            order by
                gpm.master_id,
                gpm.revision   -- In order of creation just in case
        ) loop
            begin
                log_debug('FLATTEN_CDG_COLLECTIONS',
                          'Flattening Collection '
                          || halo_db_util.format_number(v_count)
                          || '/'
                          || halo_db_util.format_number(v_count_total)
                          || ' for Master ID='
                          || c_cdg.master_id
                          || ', Revision='
                          || to_char(c_cdg.revision)
                          || '...');

                v_count := v_count + 1;

            -- Really create a collection for this CDG
                flatten_collection(
                    p_master_id => c_cdg.master_id,
                    p_revision  => c_cdg.revision
                );
                log_info('FLATTEN_CDG_COLLECTIONS',
                         'Flattening Collection '
                         || halo_db_util.format_number(v_count)
                         || '/'
                         || halo_db_util.format_number(v_count_total)
                         || ' for Master ID='
                         || c_cdg.master_id
                         || ', Revision='
                         || to_char(c_cdg.revision)
                         || '...   ...done!');

            exception
                when others then
                    log_error('FLATTEN_CDG_COLLECTIONS',
                              'Error invoking HALO.FLATTEN_CDG_COLLECTION for Master ID='
                              || c_cdg.master_id
                              || ', Revision='
                              || to_char(c_cdg.revision)
                              || ': '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;
        end loop;

        log_info('FLATTEN_CDG_COLLECTIONS',
                 'Flattening all CDG Collections...   ...all '
                 || halo_db_util.format_number(v_count)
                 || ' processed!');
        log_debug('FLATTEN_CDG_COLLECTIONS', 'END');
    exception
        when others then
            log_error('FLATTEN_CDG_COLLECTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end flatten_cdg_collections;

   -- Flatten all Drug collections
    procedure flatten_all_collections is
    begin
        log_debug('FLATTEN_ALL_COLLECTIONS', 'BEGIN');

      -- Simplest solution is to call both - because the strategy is subtly different for SDGs.
        flatten_sdg_collections;
        flatten_cdg_collections;
        log_debug('FLATTEN_ALL_COLLECTIONS', 'END');
    exception
        when others then
            log_error('FLATTEN_ALL_COLLECTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end flatten_all_collections;

   -- Create a Halo Collection from a WHODD Standard Drug Grouping (SDG)
    procedure create_sdg_collection (
        p_sdg_group_id          in number,
        p_upversion_if_complete in number,   /* set to 1 to up-revision the target records (IF existing record workflow is complete) */
        p_include_sdg_content   in number,   /* set to 0 to load the SDG list without any content */
        p_whodd_sdg_version_str in varchar2,
        p_language_code         in varchar2
    ) is

        v_col_type_sdg_fk      number;
        v_count                number;
        v_name                 varchar2(2000 char);
        v_name_concat          varchar2(2000 char);
        v_description          varchar2(2000 char);
        v_notes                varchar2(2000 char);
        v_language_code        varchar2(3 char);
        v_col_sdg_version      varchar2(100 char);
        v_whodd_sdg_version    varchar2(100 char);
        v_whodd_sdg_version_id number;
        v_whodd_version        varchar2(100 char);
        v_whodd_version_id     number;
        v_sdg_master_id        number;
        v_sdg_revision         number;
        v_sdg_reference        varchar2(20 char);
        v_approved             number;
        v_cp_id                number;
        v_wf_id                number;
    begin
        log_debug('CREATE_SDG_COLLECTION',
                  'BEGIN p_SDG_Group_ID='
                  || to_char(p_sdg_group_id)
                  || ', p_upversion_if_complete='
                  || to_char(p_upversion_if_complete)
                  || ', p_include_sdg_content='
                  || to_char(p_include_sdg_content)
                  || ', p_Language_Code='
                  || p_language_code);

      -- Get Field defaults
        v_language_code := nvl(p_language_code, 'EN');
        v_sdg_reference := k_gpm_source_system_ref_prefix_sdg || to_char(p_sdg_group_id);   -- Prefix added to record name + used in source_system_ref
        v_cp_id := k_cp_dictionaries_id;
        v_wf_id := k_wf_whodd_sdg_id;

      -- Lookup SDG Version ID
        v_whodd_sdg_version := nvl(p_whodd_sdg_version_str,
                                   get_current_whodd_sdg_version(p_lang_code => v_language_code));
        v_whodd_sdg_version_id := get_version_id(
            p_short_name    => v_whodd_sdg_version,
            p_language_code => v_language_code
        );
      
      -- Translate the SDG Version to C3 version for the GOM_PROCESS_CHILD attribute CHILD_CHAR255_12
      -- Needed for interoperability with Custom Drug Groups
        v_whodd_version_id := convert_sdg_ver_id_to_c3_ver_id(v_whodd_sdg_version_id);
      -- Get Short version (for GPC attribute)
        begin
            select
                short_version,
                nvl(v_language_code, v.language_code)
            into
                v_whodd_version,
                v_language_code
            from
                whodd_c_version v
            where
                v.whodd_c_version_id = v_whodd_version_id;

        exception
            when others then
                v_whodd_version := v_whodd_sdg_version;
                v_language_code := nvl(v_language_code, 'EN');
        end;

      -- Get Name from Group (if not overridden)
        log_debug('CREATE_SDG_COLLECTION',
                  'Fetching Name (+ Name Concat) for SDG Group ID: '
                  || to_char(p_sdg_group_id)
                  || '...');
        begin
            select
                g.group_name                as sdg_name,
                halo_db_util.trim_elipsis(g.group_name,
                                          255 - length(k_concat_name_suffix_sdg))
                || k_concat_name_suffix_sdg as sdg_name_concat,
                g.description               as sdg_description,
                v_notes
            into
                v_name,
                v_name_concat,
                v_description,
                v_notes
            from
                whodd_sdg g
            where
                    g.group_id = p_sdg_group_id
                and g.whodd_sdg_version_id = v_whodd_sdg_version_id
                and rownum = 1;

        exception
            when others then
                null;
        end;

        log_info('CREATE_SDG_COLLECTION',
                 'Fetching Name (+ Name Concat) for SDG Group ID: '
                 || to_char(p_sdg_group_id)
                 || '...   ...Done!   (Name='
                 || v_name
                 || ')');

      -- Get Type for SDG
        begin
            select
                lk.lv_numval1
            into v_col_type_sdg_fk
            from
                gom_lv lk
            where
                    lk.lv_refid = k_col_type_lv_ref_id   -- Collection Type
                and upper(lk.lv_charval1) = 'SDG'
                and rownum = 1;

        exception
            when others then
                null;
        end;

      -------------------------------------------
      -- #1 Build / update the list of SDGs (master cases)
      -------------------------------------------      

      -- Check if this SDG already exists as a Mastered Collection
        v_sdg_master_id := null;
        log_debug('CREATE_SDG_COLLECTION', 'Checking if Mastered Collection exists...');
        begin
            select
                m.master_id,
                m.master_approved_revision,
                m.revision
            into
                v_sdg_master_id,
                v_approved,
                v_sdg_revision
            from
                gom_process_master m
            where
                    m.source_system_ref = v_sdg_reference
                and m.master_wf_id = v_wf_id
                and m.current_revision = 1
                and nvl(m.local_language_code, k_default_language) = v_language_code
                and rownum = 1;

        exception
            when no_data_found then
                v_sdg_master_id := null;
        end;

        log_info('CREATE_SDG_COLLECTION',
                 'Checking if Mastered Collection exists...   ...done!  (Result v_SDG_Master_ID='
                 || to_char(v_sdg_master_id)
                 || ', v_SDG_Revision='
                 || to_char(v_sdg_revision)
                 || ')');

      -- Create Master record, if not exists...
        if v_sdg_master_id is null then

         -- Create new Master record for the SDG Collection
            log_debug('CREATE_SDG_COLLECTION',
                      'Creating initial GPM record for SDG Group ID: '
                      || to_char(p_sdg_group_id)
                      || '...');
            v_sdg_revision := 1;
         -- N.B. This does not set LOCAL_LANGUAGE_CODE
            gom_create_new_record(
                p_wf_coreprocess => v_cp_id,
                p_title          => v_name,
                p_wf_id          => v_wf_id,
                p_description    => v_description,
                p_type           => null,   -- Master Type not used
                p_new_record     => v_sdg_master_id,
                p_source_id      => v_sdg_reference,   -- Looks like SDG-1
                p_tag            => null
            );

            log_info('CREATE_SDG_COLLECTION',
                     'Creating initial GPM record for SDG Group ID: '
                     || to_char(p_sdg_group_id)
                     || '...   ...done!   (Result v_SDG_Master_ID='
                     || to_char(v_sdg_master_id)
                     || ')');

        else
         -- A Mastered record (Collection) exists already.
         -- Reactivate it (whether we upversion or not, the current version was deactivated but should be live)
            update gom_process_master tgt
            set
                tgt.master_deactivated = 0
            where
                    tgt.master_id = v_sdg_master_id
                and tgt.revision = v_sdg_revision
                and tgt.master_deactivated = 1;

         -- But does it correspond to the same version?
            begin
                select
                    gpc.child_char255_12 as whodd_version
                into v_col_sdg_version
                from
                    gom_process_child gpc
                where
                        gpc.child_id = v_sdg_master_id
                    and gpc.child_revision = v_sdg_revision
                    and gpc.page_id = k_metadata_page_id;

            exception
                when others then
                    v_col_sdg_version := null;
            end;

         -- Check if the existing Collection is the same WHODD Version as the new one we're processing
            if v_col_sdg_version = v_whodd_sdg_version then
                log_debug('CREATE_SDG_COLLECTION',
                          'Reusing existing GPM record (not upversioning) for SDG Group ID: '
                          || to_char(p_sdg_group_id)
                          || ', Master ID: '
                          || to_char(v_sdg_master_id)
                          || ', Revision: '
                          || to_char(v_sdg_revision)
                          || ', because the WHODD Version matches!');
            else
            -- Version is different - create a new revision
            -- Peters original condition:  If WF Approved / Record Closed, and if we should upversion...
                if
                    v_approved = 1
                    and p_upversion_if_complete = 1
                then  -- CASE is already present AND approved > Upversion the CASE to prepare FOR the load

               -- Upversion and update GPM details
                    log_debug('CREATE_SDG_COLLECTION',
                              'Upversioning existing [approved] GPM record for SDG Group ID: '
                              || to_char(p_sdg_group_id)
                              || ', Master ID: '
                              || to_char(v_sdg_master_id)
                              || ', Revision: '
                              || to_char(v_sdg_revision)
                              || '...');
               --GOM_RESTART_WORKFLOW (p_master_id => v_SDG_Master_ID, p_new_revision => v_SDG_Revision);   -- Fails if WF has no tasks!
                    v_sdg_revision := master.create_new_revision(p_master_id => v_sdg_master_id);
                    log_info('CREATE_SDG_COLLECTION',
                             'Upversioning existing [approved] GPM record for SDG Group ID: '
                             || to_char(p_sdg_group_id)
                             || ', Master ID: '
                             || to_char(v_sdg_master_id)
                             || ', Revision: '
                             || to_char(v_sdg_revision)
                             || '...   ...done!');

                end if;
            end if;

        end if;

      -- Update GPM details
        log_debug('CREATE_SDG_COLLECTION',
                  'Upversioning existing [approved] GPM record for SDG Group ID: '
                  || to_char(p_sdg_group_id)
                  || ', Master ID: '
                  || to_char(v_sdg_master_id)
                  || ', Revision: '
                  || to_char(v_sdg_revision)
                  || '...');

        update gom_process_master tgt
        set
            tgt.master_title = v_name,
            tgt.master_description = v_description,
            tgt.source_system_ref = v_sdg_reference,
            tgt.master_deactivated = 0,
            tgt.local_language_code = v_language_code
        where
                tgt.master_id = v_sdg_master_id
            and tgt.revision = v_sdg_revision;

        log_info('CREATE_SDG_COLLECTION',
                 'Upversioning existing [approved] GPM record for SDG Group ID: '
                 || to_char(p_sdg_group_id)
                 || ', Master ID: '
                 || to_char(v_sdg_master_id)
                 || ', Revision: '
                 || to_char(v_sdg_revision)
                 || '...   ...done!');

      -- Insert/Update metadata/attributes into GOM_PROCESS_CHILD
        log_debug('CREATE_SDG_COLLECTION',
                  'Merging in GPC record for SDG Group ID: '
                  || to_char(p_sdg_group_id)
                  || ', Master ID: '
                  || to_char(v_sdg_master_id)
                  || ', Revision: '
                  || to_char(v_sdg_revision)
                  || '...');

        merge into gom_process_child tgt
        using (
            select
                v_sdg_master_id    as master_id,
                v_sdg_revision     as revision,
                v_name             as child_char255_1,    -- Name
                v_name_concat      as child_char255_2,    -- Concatenated Name
                v_language_code    as child_char255_10,   -- Language Code
            --v_WHODD_SDG_Version   AS CHILD_CHAR255_12,   -- WHODD SDG Version (SHORT_VERSION)
                v_whodd_version_id as child_char255_12,   -- WHODD Version (SHORT_VERSION) -- *** Needs to be C3 version for IAR and interoperability with Custom Drug Groups (CDGs) / Halo WHODD Product Term Collections
                v_description      as child_char4000_1,   -- Description
                v_notes            as child_char4000_3,   -- Notes
                p_sdg_group_id     as child_num_5,        -- Source Record ID
                v_col_type_sdg_fk  as child_num_9,        -- Custom Collection Type for SDG
                k_metadata_page_id as page_id
            from
                dual
        ) src on ( ( src.master_id = tgt.child_id )
                   and ( src.revision = tgt.child_revision ) )
        when not matched then
        insert (
            tgt.child_unique_id,    -- PK
            tgt.child_id,           -- MASTER_ID
            tgt.child_revision,     -- REVISION
            tgt.child_char255_1,    -- Name
            tgt.child_char255_2,    -- Concatenated Name
            tgt.child_char255_10,   -- Language Code
            tgt.child_char255_12,   -- WHODD SDG Version (SHORT_VERSION)
            tgt.child_char4000_1,   -- Description
            tgt.child_char4000_3,   -- Notes
            tgt.child_num_5,        -- Source Record ID
            tgt.child_num_9,        -- Custom Collection Type
            tgt.page_id             -- Metadata Attributes of WHO Drug Collection Page ID for GPC
             )
        values
            ( gom_process_child_unique_id_seq.nextval,   -- PK
              src.master_id,          -- MASTER_ID
              src.revision,           -- REVISION
              src.child_char255_1,    -- Name
              src.child_char255_2,    -- Concatenated Name
              src.child_char255_10,   -- Language Code
              src.child_char255_12,   -- WHODD SDG Version (SHORT_VERSION)
              src.child_char4000_1,   -- Description
              src.child_char4000_3,   -- Notes
              src.child_num_5,        -- Source Record ID
              src.child_num_9,        -- Custom Collection Type for SDG
              src.page_id             -- Metadata Attributes of WHO Drug Collection Page ID for GPC
               )
        when matched then update
        set tgt.child_char255_1 = src.child_char255_1,    -- Name
            tgt.child_char255_2 = src.child_char255_2,    -- Concatenated Name
            tgt.child_char255_10 = src.child_char255_10,   -- Language Code
            tgt.child_char255_12 = src.child_char255_12,   -- WHODD SDG Version (SHORT_VERSION)
            tgt.child_char4000_1 = src.child_char4000_1,   -- Description
            tgt.child_char4000_3 = src.child_char4000_3,   -- Notes
            tgt.child_num_5 = src.child_num_5,        -- Source Record ID
            tgt.child_num_9 = src.child_num_9,        -- Custom Collection Type for SDG
            tgt.page_id = src.page_id;            -- Metadata Attributes of WHO Drug Collection Page ID for GPC
        log_info('CREATE_SDG_COLLECTION',
                 'Merging in GPC record for SDG Group ID: '
                 || to_char(p_sdg_group_id)
                 || ', Master ID: '
                 || to_char(v_sdg_master_id)
                 || ', Revision: '
                 || to_char(v_sdg_revision)
                 || '...   ...Done!');

        commit;
      
      -- Track latest revision in GOM_COLLECTION_PRD_LAST_APPROVED_REVISION
      -- assume that this collection will go WF Complete and Approved
        merge into gom_collection_prd_last_approved_revision tgt
        using (
            select
                v_sdg_master_id   as master_id,
                v_language_code   as language_code,
                v_whodd_version   as whodd_version,
                v_sdg_revision    as latest_revision,
                current_timestamp as last_modified_date
            from
                dual
        ) src on ( src.master_id = tgt.master_id )
        when not matched then
        insert (
            tgt.master_id,
            tgt.language_code,
            tgt.whodd_version,
            tgt.latest_revision,
            tgt.last_modified_date )
        values
            ( src.master_id,
              src.language_code,
              src.whodd_version,
              src.latest_revision,
              src.last_modified_date )
        when matched then update
        set tgt.latest_revision = src.latest_revision;

        commit;
      

      -------------------------------------------
      -- #2 Add SDG content (this has to be done once all SDGs master records are available, as the SDGs refer to each other)
      -------------------------------------------
        if p_include_sdg_content = 1 then

         -- Check if the Collection exists already
            if v_sdg_master_id is not null then 

            -- Sync. SDG content
            -- Clear existing data - IF any
                log_debug('CREATE_SDG_COLLECTION',
                          'Deleting existing child data under Collection for SDG Group ID: ' || to_char(p_sdg_group_id));
                delete from gom_collection_x_prd tgt
                where
                        tgt.master_id = v_sdg_master_id
                    and tgt.revision = v_sdg_revision;

                v_count := sql%rowcount;
                delete from gom_collection_x_prd_flat tgt
                where
                        tgt.master_id = v_sdg_master_id
                    and tgt.revision = v_sdg_revision;

                v_count := v_count + sql%rowcount;
                delete from gom_process_child tgt
                where
                        tgt.child_id = v_sdg_master_id
                    and tgt.child_revision = v_sdg_revision
                    and tgt.page_id = 223; /* XML structured collection data - DELETE to make sure they are refreshed WHEN a user enters the browser */
                v_count := v_count + sql%rowcount;
                log_info('CREATE_SDG_COLLECTION',
                         'Deleting existing child data under Collection for SDG Group ID: '
                         || to_char(p_sdg_group_id)
                         || '...   '
                         || halo_db_util.format_number(v_count)
                         || ' deleted!');

            -- Add SDG member Drugs into the Halo Collection
                log_debug('CREATE_SDG_COLLECTION',
                          'Adding SDG member Drugs under Collection for SDG Group ID: ' || to_char(p_sdg_group_id));
                insert into gom_collection_x_prd tgt (
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.who_drug_code,
                    tgt.scope,
                    tgt.selection_type,
                    tgt.last_modified_date
                )
                    (
                        select
                            seq_gom_collection_x_prd_pk.nextval as gom_collection_x_prd_id,
                            v_sdg_master_id                     as master_id,
                            v_sdg_revision                      as revision,
                            c.drug_record_num
                            || ' '
                            || c.seq_num1
                            || ' '
                            || c.seq_num2                       as who_drug_code,
                            s.scope_name                        as scope,
                            'I'                                 as selection_type,   -- Always include
                            current_timestamp                   as last_modified_date
                        from
                                 whodd_sdg_content c
                            join whodd_sdg_scope_lx s on c.scope_lx_id = s.scope_lx_id
                                                         and c.whodd_sdg_version_id = s.whodd_sdg_version_id
                        where
                                c.group_id = p_sdg_group_id   -- Ref. to outer cursor
                            and c.whodd_sdg_version_id = v_whodd_sdg_version_id
                    );

                v_count := sql%rowcount;
                log_info('CREATE_SDG_COLLECTION',
                         'Adding SDG member Drugs under Collection for SDG Group ID: '
                         || to_char(p_sdg_group_id)
                         || '...   '
                         || halo_db_util.format_number(v_count)
                         || ' inserted!');

            -- Add SDG member Collections into the Halo Collection
            -- DL: Check - is there a dependency issue here?  Should all of the Halo collections have first been created before the parent member collection references are added?  YES.  See CG_GPM line.
                log_debug('CREATE_SDG_COLLECTION',
                          'Adding SDG member SDGs under Collection for SDG Group ID: ' || to_char(p_sdg_group_id));
                insert into gom_collection_x_prd tgt (
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.member_collection_master_id,
                    tgt.selection_type,
                    tgt.last_modified_date
                )
                    (
               -- Fetch last approved Master ID + Revision for member collections
                        select
                            seq_gom_collection_x_prd_pk.nextval as gom_collection_x_prd_id,
                            pg_gpm.master_id                    as master_id,
                            pg_gpm.revision                     as revision,
                            cg_gpm.master_id                    as member_collection_master_id,
                            'I'                                 as selection_type, -- Always include
                            current_timestamp                   as last_modified_date
                        from
                                 whodd_sdg pg
                            join gom_process_master                        pg_gpm on pg_gpm.source_system_ref = 'SDG-' || to_char(pg.group_id
                            )
                                                              and pg.language_code = pg_gpm.local_language_code
                                                              and pg_gpm.master_wf_id = k_wf_whodd_sdg_id
                            join gom_collection_prd_last_approved_revision lar on pg_gpm.master_id = lar.master_id
                                                                                  and pg_gpm.revision = lar.latest_revision
                                                                                  and lar.whodd_version = v_whodd_version
                            join whodd_sdg                                 cg on pg.group_id = cg.parent_group_id
                                                 and pg.whodd_sdg_version_id = cg.whodd_sdg_version_id
                            join gom_process_master                        cg_gpm on cg_gpm.source_system_ref = 'SDG-' || to_char(cg.group_id
                            )
                                                              and cg.language_code = cg_gpm.local_language_code
                                                              and cg_gpm.master_wf_id = k_wf_whodd_sdg_id
                            join gom_collection_prd_last_approved_revision ch_lar on cg_gpm.master_id = ch_lar.master_id
                                                                                     and cg_gpm.revision = ch_lar.latest_revision
                                                                                     and ch_lar.whodd_version = v_whodd_version
                        where
                                pg.group_id = p_sdg_group_id   -- Ref. to outer cursor
                            and pg.whodd_sdg_version_id = v_whodd_sdg_version_id
                            and pg.group_id <> cg.group_id   -- Exclude self-recursion
                    );

                v_count := sql%rowcount;
                log_info('CREATE_SDG_COLLECTION',
                         'Adding SDG member SDGs under Collection for SDG Group ID: '
                         || to_char(p_sdg_group_id)
                         || '...   '
                         || halo_db_util.format_number(v_count)
                         || ' inserted!');

            else
                rollback;
                raise_application_error(-20001,
                                        'GPM record is missing for SDG ' || to_char(p_sdg_group_id));
            end if; -- master_id does not exist (unexpected)

            commit; -- Store the SDG content
        end if; -- Include content

      -- Complete workflow (If not already)
        if gom_wf_current_task_inst_id(v_sdg_master_id) is not null then
            log_debug('CREATE_SDG_COLLECTION',
                      'Completing WF for Collection for SDG Group ID: '
                      || to_char(p_sdg_group_id)
                      || '...');
            gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(v_sdg_master_id));
            log_info('CREATE_SDG_COLLECTION',
                     'Completing WF for Collection for SDG Group ID: '
                     || to_char(p_sdg_group_id)
                     || '...   ...done!');
        end if;

      -- In case collection has not advanced to approved - it must be for the flatteners to consume them.
      -- Above seems to not work because there are no Tasks - they were deleted to hide the WF.
        log_debug('CREATE_SDG_COLLECTION',
                  'Ensuring Collection for SDG Group ID: '
                  || to_char(p_sdg_group_id)
                  || ' is APPROVED...');
        update gom_process_master tgt
        set
            tgt.master_workflow_complete = 1,
            tgt.master_approved_revision = 1,
            tgt.current_revision = 1
        where
                tgt.master_id = v_sdg_master_id
            and tgt.revision = v_sdg_revision;

        v_count := sql%rowcount;
        log_info('CREATE_SDG_COLLECTION',
                 'Ensuring Collection for SDG Group ID: '
                 || to_char(p_sdg_group_id)
                 || ' is APPROVED...   '
                 || halo_db_util.format_number(v_count)
                 || ' ...row updated!');

        commit;
        log_debug('CREATE_SDG_COLLECTION', 'END');
    exception
        when others then
         --LOG_ERROR ('CREATE_SDG_COLLECTION', 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            log_error('CREATE_SDG_COLLECTION',
                      'Error processing SDG Group ID: '
                      || to_char(p_sdg_group_id)
                      || ', Name: '
                      || v_name
                      || ', Name Concat: '
                      || v_name_concat
                      || ', Description: '
                      || v_description
                      || ', Lang Code: '
                      || v_language_code
                      || ', Reference: '
                      || v_sdg_reference
                      || ', Notes: '
                      || v_notes);

            raise;
    end create_sdg_collection;

   -- Create a Halo Collection from for all WHODD Standard Drug Groupings (SDG) loaded
   -- Accept Version ID refererence so that the loader can control the versions to create
    procedure create_sdg_collections (
        p_whodd_sdg_version_id in number
    ) is
        v_count       number;
        v_count_total number;
    begin
        log_debug('CREATE_SDG_COLLECTIONS', 'BEGIN');

      -- Nullify all SDG Collections
        log_debug('CREATE_SDG_COLLECTIONS', 'Nullifying SDG Collections...');
        update gom_process_master tgt
        set
            tgt.master_deactivated = 1
        where
                tgt.master_wf_id = master.k_wf_whodd_sdg_id
            and tgt.current_revision = 1
            and nvl(tgt.master_deactivated, 0) = 0;

        v_count := sql%rowcount;
        log_info('CREATE_SDG_COLLECTIONS',
                 'Nullifying SDG Collections...   '
                 || halo_db_util.format_number(v_count)
                 || ' updated!');

      -- Process SDGs into Halo Collections
        log_debug('CREATE_SDG_COLLECTIONS', 'Creating Collections for all Versions...');
        for c_ver in (
            select distinct
                v.whodd_sdg_version_id,
                v.version_date_number,
                v.short_version,
                v.language_code
            from
                whodd_sdg_version v
            where
                    v.whodd_sdg_version_id = nvl(p_whodd_sdg_version_id, v.whodd_sdg_version_id)   -- Process all versions if not specified
                and exists (
                    select
                        1
                    from
                        whodd_sdg g
                    where
                        g.whodd_sdg_version_id = v.whodd_sdg_version_id
                )
            order by
                v.version_date_number,
                v.whodd_sdg_version_id   -- Process versions in order
        ) loop
         -- How many will we process for this Version?
            select
                count(1)
            into v_count_total
            from
                whodd_sdg sdg
            where
                sdg.whodd_sdg_version_id = c_ver.whodd_sdg_version_id;

         -- Process SDGs for a given Version
            log_debug('CREATE_SDG_COLLECTIONS', 'Creating Collections for all SDGs for Version='
                                                || c_ver.short_version
                                                || ', Language Code='
                                                || c_ver.language_code
                                                || ' into Collections...');

            v_count := 0;
            for c_sdg in (
                select
                    sdg.group_id,
                    sdg.group_name,
                    sdg.description,
                    sdg.notes
                from
                    whodd_sdg sdg
                where
                    sdg.whodd_sdg_version_id = c_ver.whodd_sdg_version_id
                order by
                    sdg.parent_group_id nulls first,
                    sdg.group_id   -- Dependency order
            ) loop
                begin
                    log_debug('CREATE_SDG_COLLECTIONS',
                              'Creating Collection '
                              || halo_db_util.format_number(v_count)
                              || '/'
                              || halo_db_util.format_number(v_count_total)
                              || ' for Language Code='
                              || c_ver.language_code
                              || ', Group ID='
                              || to_char(c_sdg.group_id)
                              || '...');

                    v_count := v_count + 1;

               -- Really create a collection for this SDG
                    create_sdg_collection(
                        p_sdg_group_id          => c_sdg.group_id,
                        p_upversion_if_complete => 1,   /* set to 1 to up-revision the target records (IF existing record workflow is complete) */
                        p_include_sdg_content   => 1,   /* set to 0 to load the SDG list without any content */
                        p_whodd_sdg_version_str => c_ver.short_version,
                        p_language_code         => c_ver.language_code
                    );

                    log_info('CREATE_SDG_COLLECTIONS',
                             'Creating Collection '
                             || halo_db_util.format_number(v_count)
                             || '/'
                             || halo_db_util.format_number(v_count_total)
                             || ' for Language Code='
                             || c_ver.language_code
                             || ', Group ID='
                             || to_char(c_sdg.group_id)
                             || '...   ...done!');

                exception
                    when others then
                        log_error('CREATE_SDG_COLLECTIONS',
                                  'Error invoking HALO.CREATE_SDG_COLLECTION for Language Code='
                                  || c_ver.language_code
                                  || ', Group ID='
                                  || to_char(c_sdg.group_id)
                                  || ': '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                        raise;
                end;
            end loop;

            log_info('CREATE_SDG_COLLECTIONS',
                     'Creating Collections for all SDGs for Version='
                     || c_ver.short_version
                     || ', Language Code='
                     || c_ver.language_code
                     || ' into Collections...  '
                     || halo_db_util.format_number(v_count)
                     || ' collections created!');

        end loop;

        log_info('CREATE_SDG_COLLECTIONS', 'Creating Collections for all Versions...   ...all Versions processed!');
        log_debug('CREATE_SDG_COLLECTIONS', 'END');
    exception
        when others then
            log_error('CREATE_SDG_COLLECTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_sdg_collections;

   -- Wrapper for backwards compatibility
    procedure create_sdg_collections is
    begin
      -- Just process all versions (no filter)
        create_sdg_collections(p_whodd_sdg_version_id => null);
    end create_sdg_collections;

    procedure add_missing_sdg_nested_groups is
    begin
        for c_col in (
            select
                g.group_id,
                g.whodd_sdg_version_id,
                gpm.source_system_ref
            from
                     whodd_sdg g
                join gom_process_master gpm on gpm.source_system_ref = 'SDG-' || to_char(g.group_id)
                                               and g.language_code = gpm.local_language_code
                                               and gpm.master_wf_id = k_wf_whodd_sdg_id
                                               and gpm.current_revision = 1   -- DEPENDENCY
            where
                    gpm.master_wf_id = k_wf_whodd_sdg_id
                and gpm.current_revision = 1
        ) loop
            insert into gom_collection_x_prd tgt (
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.member_collection_master_id,
                tgt.selection_type,
                tgt.last_modified_date
            )
                select
                    seq_gom_collection_x_prd_pk.nextval as gom_collection_x_prd_id,
                    pg_gpm.master_id                    as master_id,
                    pg_gpm.revision                     as revision,
                    cg_gpm.master_id                    as member_collection_master_id,
                    'I'                                 as selection_type, -- Always include
                    current_timestamp                   as last_modified_date
                from
                         whodd_sdg pg
                    join gom_process_master pg_gpm on pg_gpm.source_system_ref = c_col.source_system_ref
                                                      and pg.language_code = pg_gpm.local_language_code
                                                      and pg_gpm.master_wf_id = k_wf_whodd_sdg_id
                                                      and pg_gpm.current_revision = 1
                    join whodd_sdg          cg on pg.group_id = cg.parent_group_id
                                         and pg.whodd_sdg_version_id = cg.whodd_sdg_version_id
                    join gom_process_master cg_gpm on cg_gpm.source_system_ref = 'SDG-' || to_char(cg.group_id)
                                                      and cg.language_code = cg_gpm.local_language_code
                                                      and cg_gpm.master_wf_id = k_wf_whodd_sdg_id
                                                      and cg_gpm.current_revision = 1   -- DEPENDENCY
                where
                        pg.group_id = c_col.group_id   -- Ref. to outer cursor
                    and pg.whodd_sdg_version_id = c_col.whodd_sdg_version_id
                    and pg.group_id <> cg.group_id   -- Exclude self-recursion
                    and not exists (
                        select
                            1
                        from
                            gom_collection_x_prd tgt2
                        where
                                tgt2.master_id = pg_gpm.master_id
                            and tgt2.revision = pg_gpm.revision
                            and tgt2.member_collection_master_id = cg_gpm.master_id
                    );

        end loop;
    end add_missing_sdg_nested_groups;

   -- Clone/copy the contents of a Collection to a new version (for upversioning)
    procedure clone_collection_content (
        p_old_master_id in number,
        p_new_master_id in number,
        p_old_revision  in number,
        p_new_revision  in number
    ) is
        v_count number;
    begin
        log_debug('CLONE_COLLECTION_CONTENT', 'BEGIN');

      -- Check source GPM records exist
        select
            count(1)
        into v_count
        from
            gom_process_master gpm
        where
                gpm.master_id = p_old_master_id
            and gpm.revision = p_old_revision;

        savepoint before_clone;

      -- Source exists
        if v_count > 0 then

         -- Delete any existing members
            log_debug('CLONE_COLLECTION_CONTENT', 'Deleting any pre-existing members in target Revision...');
            delete from gom_collection_x_prd tgt
            where
                    tgt.master_id = p_new_master_id
                and tgt.revision = p_new_revision;

            v_count := sql%rowcount;
            log_info('CLONE_COLLECTION_CONTENT',
                     'Deleting any pre-existing members in target Revision...   ...done! '
                     || halo_db_util.format_number(v_count)
                     || ' records deleted!');

         -- Delete any flattened content
            log_debug('CLONE_COLLECTION_CONTENT', 'Deleting any pre-existing flattened content in target Revision...');
            delete from gom_collection_x_prd_flat tgt
            where
                    tgt.master_id = p_new_master_id
                and tgt.revision = p_new_revision;

            v_count := sql%rowcount;
            log_info('CLONE_COLLECTION_CONTENT',
                     'Deleting any pre-existing flattened content in target Revision...   ...done! '
                     || halo_db_util.format_number(v_count)
                     || ' records deleted!');

         -- Copy content from old revision to new
            log_debug('CLONE_COLLECTION_CONTENT', 'Copying WHO Drug Collection members to new Revision...');
            insert into gom_collection_x_prd tgt (
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.member_collection_master_id,
                tgt.who_drug_code,
                tgt.atc_code,
                tgt.selection_type,
                tgt.path,
                tgt.category,
                tgt.scope,
                tgt.weight,
                tgt.last_modified_date
            )
                select
                    seq_gom_collection_x_prd_pk.nextval,
                    nvl(p_new_master_id, p_old_master_id),
                    p_new_revision,
                    src.member_collection_master_id,
                    src.who_drug_code,
                    src.atc_code,
                    src.selection_type,
                    src.path,
                    src.category,
                    src.scope,
                    src.weight,
                    src.last_modified_date
                from
                    gom_collection_x_prd src
                where
                        src.master_id = p_old_master_id
                    and src.revision = p_old_revision;

            v_count := sql%rowcount;
            log_info('CLONE_COLLECTION_CONTENT',
                     'Copying WHO Drug Collection members to new Revision...   ...done! '
                     || halo_db_util.format_number(v_count)
                     || ' records inserted!');
        else
            log_debug('CLONE_COLLECTION_CONTENT', 'Source GPM records missing - aborting!  (p_Old_Master_ID='
                                                  || p_old_master_id
                                                  || ', p_Old_Revision='
                                                  || p_old_revision);
        end if;

        commit;
        log_debug('CLONE_COLLECTION_CONTENT', 'END');
    exception
        when others then
            rollback to before_clone;
            log_error('CLONE_COLLECTION_CONTENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end clone_collection_content;

    procedure fix_gpc_dups is
        v_rows_affected number;
    begin
        log_debug('FIX_GPC_DUPS', 'BEGIN Cleaning duplicates in GOM_PROCESS_CHILD...');
        delete from gom_process_child tgt
        where
            exists (
                with dups as (
            -- Identify rows to keep from duplicate sets
                    select
                        child_id,
                        child_revision,
                        max(rowid) as rid
                    from
                        gom_process_child gpc
                    where
                        exists (
               -- Only records relating to Prd Term Collections
                            select
                                1
                            from
                                gom_process_master gpm
                            where
                                    gpm.master_id = gpc.child_id
                                and gpm.revision = gpc.child_revision
                                and gpm.master_wf_id in ( k_wf_whodd_cdg_id, k_wf_whodd_sdg_id )
                        )
                    group by
                        child_id,
                        child_revision
                    having
                        count(1) > 1
                )
         -- Records which have a duplicate
                select
                    1
                from
                    gom_process_child gpc2
                where
                    exists (
                        select
                            1
                        from
                            dups d2
                        where
                                d2.child_id = gpc2.child_id
                            and d2.child_revision = gpc2.child_revision
                            and d2.rid <> gpc2.rowid
                    )
                    and gpc2.rowid = tgt.rowid
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_GPC_DUPS',
                 'END Cleaning duplicates in GOM_PROCESS_CHILD...   '
                 || halo_db_util.format_number(v_rows_affected)
                 || '...rows deleted!');
    end fix_gpc_dups;

    procedure fix_gpc_sdg_data is
        v_rows_affected number;
    begin
        log_debug('FIX_GPC_SDG_DATA', 'BEGIN');
        log_debug('FIX_GPC_SDG_DATA', 'Deleting SDG metadata from GOM_PROCESS_CHILD...');
        delete from gom_process_child tgt
        where
            exists (
                select
                    gpm.master_id,
                    gpm.revision,
                    gpm.master_title,
                    gpm.source_system_ref,
                    gpc.child_char255_1  as c_name,
                    gpc.child_char255_2  as c_name_concat,
                    gpc.child_char255_10 as c_lang_code,
                    gpc.child_char4000_1 as c_desc,
                    gpc.child_char4000_3 as c_notes,
                    gpc.child_num_5      as c_source_rec_id,
                    gpc.child_num_9      as c_type_fk,
                    gpc.page_id
                from
                         gom_process_master gpm
                    join gom_process_child gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                where
                        gpc.child_unique_id = tgt.child_unique_id
                    and gpc.child_id = tgt.child_id
                    and gpc.child_revision = tgt.child_revision
                    and gpm.master_wf_id = k_wf_whodd_sdg_id
                    and gpm.master_approved_revision = 1   -- Old versions dont matter (leave unfixed)
                    and ( ( nvl(gpm.master_title, '0') like '% SDG' )
                          or ( nvl(gpm.source_system_ref, '0') like 'SDG-%' ) )   -- Find SDGs only
                    and nvl(gpm.master_title, '0') not like '% CDG'   -- Dont delete CDGs (protection)
                    and nvl(gpc.child_char255_2, '0') not like '% CDG'   -- Dont delete CDGs (protection)
                    and nvl(gpc.page_id, k_metadata_page_id) in ( k_metadata_page_id, 291 )   -- Some old data was wrongly kept against P291 (MedDRA)
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_GPC_SDG_DATA',
                 'Deleting SDG metadata from GOM_PROCESS_CHILD...   '
                 || halo_db_util.format_number(v_rows_affected)
                 || '...rows deleted!');
        log_debug('FIX_GPC_SDG_DATA', 'Reinserting SDG metadata from GOM_PROCESS_CHILD...');
        insert into gom_process_child tgt (
            tgt.child_unique_id,   -- PK
            tgt.child_id,   -- MASTER_ID
            tgt.child_revision,   -- REVISION
            tgt.child_char255_1,   -- Name
            tgt.child_char255_2,   -- Concatenated Name
            tgt.child_char255_10,   -- Language Code
            tgt.child_char4000_1,   -- Description
            tgt.child_char4000_3,   -- Notes
            tgt.child_num_5,   -- Source Record ID
            tgt.child_num_9,   -- Custom Collection Type
            tgt.page_id   -- Metadata Attributes of WHO Drug Collection Page ID for GPC
        )
            select
                halo.gom_process_child_unique_id_seq.nextval as pk,   -- PK
                gpm.master_id                                as master_id,   -- MASTER_ID
                gpm.revision                                 as revision,   -- REVISION
                null                                         as col_name,   -- Name
                src.group_name || ' SDG'                     as col_name_concat,   -- Concatenated Name
                src.language_code                            as language_code,   -- Language Code
                src.description                              as col_description,   -- Description
                src.notes                                    as col_notes,   -- Notes
                to_char(src.group_id)                        as source_rec_id,   -- Source Record ID
                1                                            as col_type,   -- Custom Collection Type for SDG
                k_metadata_page_id                           as page_id   -- Metadata Attributes of WHO Drug Collection Page ID for GPC
            from
                     whodd_sdg src
                join gom_process_master gpm on 'SDG-' || to_char(src.group_id) = gpm.source_system_ref
                                               and src.language_code = nvl(gpm.local_language_code, k_default_language)
            where
                    gpm.master_wf_id = k_wf_whodd_sdg_id
                and gpm.master_approved_revision = 1
                and src.whodd_sdg_version_id = get_latest_whodd_sdg_version_id(nvl(gpm.local_language_code, k_default_language));

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_GPC_SDG_DATA',
                 'Reinserting SDG metadata from GOM_PROCESS_CHILD...   '
                 || halo_db_util.format_number(v_rows_affected)
                 || '...rows deleted!');
        log_debug('FIX_GPC_SDG_DATA', 'END');
    end fix_gpc_sdg_data;

    function get_col_category (
        p_cat_num in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_COL_CATEGORY',
                  'BEGIN p_Cat_Num=' || to_char(p_cat_num));

      -- Lookup Category
        select
            src.cat_name as a
        into v_result
        from
            (
                select
                    lk.lv_charval1 as cat_name
                from
                    gom_lv lk
                where
                        lk.lv_refid = k_col_category_lv_ref_id   -- Category
                    and lk.lv_numval1 = p_cat_num
                order by
                    lk.entity_id desc,
                    lk.nullified_date desc nulls first,
                    lk.last_modified_date desc,
                    lk.lv_createtime desc
            ) src
        where
            rownum = 1;

        log_debug('GET_COL_CATEGORY',
                  'END v_Result=' || to_char(v_result));
        return v_result;
    exception
        when others then
            log_error('GET_COL_CATEGORY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_col_category;

    function get_col_type (
        p_type_num in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_COL_TYPE',
                  'BEGIN lookup Type for p_Type_Num=' || to_char(p_type_num));

      -- Lookup Collection Type
        select
            src.type_name as a
        into v_result
        from
            (
                select
                    lk.lv_charval1 as type_name
                from
                    gom_lv lk
                where
                        lk.lv_refid = k_col_type_lv_ref_id   -- Collection Type
                    and lk.lv_numval1 = p_type_num
                order by
                    lk.entity_id desc,
                    lk.nullified_date desc nulls first,
                    lk.last_modified_date desc,
                    lk.lv_createtime desc
            ) src
        where
            rownum = 1;

        log_debug('GET_COL_TYPE',
                  'END v_Result=' || to_char(v_result));
        return v_result;
    exception
        when others then
            log_error('GET_COL_TYPE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_col_type;

    function get_col_type (
        p_type_num       in number,
        p_wf_is_complete in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_COL_TYPE',
                  'BEGIN lookup Type for p_Type_Num='
                  || to_char(p_type_num)
                  || ', p_WF_is_complete='
                  || to_char(p_wf_is_complete));

      -- Lookup Collection Type
        select
            src.type_name as a
        into v_result
        from
            (
                select
                    lk.lv_charval1 as type_name
                from
                    gom_lv lk
                where
                        lk.lv_refid = k_col_type_lv_ref_id   -- Collection Type
                    and lk.lv_numval1 = p_type_num
                    and ( ( p_wf_is_complete = 1 )
                          or ( nvl(lk.lv_numval5, 1) != 0 ) )
                order by
                    lk.entity_id desc,
                    lk.nullified_date desc nulls first,
                    lk.last_modified_date desc,
                    lk.lv_createtime desc
            ) src
        where
            rownum = 1;

        log_debug('GET_COL_TYPE',
                  'END v_Result=' || to_char(v_result));
        return v_result;
    exception
        when others then
            log_error('GET_COL_TYPE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_col_type;

    function build_concatenated_name (
        p_title    in varchar2,
        p_category in varchar2,
        p_type     in varchar2
    ) return varchar2 is
    begin
      -- Really concatenate!
        return trim(regexp_replace(p_title
                                   || ' '
                                   ||
            case
                when p_category is not null then
                    '('
                    || p_category
                    || ')'
            end
                                   || ' '
                                   || p_type, '\s+', ' '));
    end build_concatenated_name;

    function get_concatenated_name (
        p_master_id in number,
        p_revision  in number
    ) return varchar2 is

        v_master_title varchar2(4000 char);
        v_type_id      number;
        v_type_name    varchar2(4000 char);
        v_category_id  number;
        v_cat_name     varchar2(4000 char);
        v_concat_name  varchar2(4000 char);
    begin
        log_debug('GET_CONCATENATED_NAME',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

      -- Get Title, Type ID and Category ID
        select
            gpm.master_title,
            gpc.child_num_9,
            gpc.child_num_20
        into
            v_master_title,
            v_type_id,
            v_category_id
        from
                 gom_process_master gpm
            join gom_process_child gpc on gpm.master_id = gpc.child_id
                                          and gpm.revision = gpc.child_revision
        where
                gpm.master_id = p_master_id
            and gpm.revision = p_revision
            and nvl(gpc.page_id, k_metadata_page_id) = k_metadata_page_id;

      -- Decode Type ID + Category ID
        v_type_name := get_col_type(v_type_id);
        v_cat_name := get_col_category(v_category_id);

      -- Build Concatenated name
        v_concat_name := build_concatenated_name(
            p_title    => v_master_title,
            p_category => v_cat_name,
            p_type     => v_type_name
        );

        return v_concat_name;
    exception
        when others then
            log_error('GET_CONCATENATED_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_concatenated_name;

   -- To be used by P299
    function get_default_version (
        p_master_id in number,
        p_revision  in number,
        p_lang_code in varchar2
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_DEFAULT_VERSION',
                  'BEGIN for Master_ID='
                  || to_char(p_master_id)
                  || ', Revision='
                  || to_char(p_revision));

      -- Keep aligned with P297
        select
            src.short_version
        into v_result
        from
            (
                select
                    v.short_version
                from
                    whodd_c_version v
                where
                    nvl(v.language_code, k_default_language) = coalesce((
                        select
                            gpm.local_language_code
                        from
                            gom_process_master gpm
                        where
                                gpm.master_id = p_master_id
                            and gpm.revision = p_revision
                    ), p_lang_code, k_default_language)
                order by
                    decode(v.language_code, k_default_language, 1, 2),
                    v.whodd_c_version_id desc
            ) src
        where
            rownum = 1;

        log_debug('GET_DEFAULT_VERSION',
                  'END v_Result=' || to_char(v_result));
        return v_result;
    end get_default_version;

   -- To be used by P299
    procedure init_gpc (
        p_master_id in number,
        p_revision  in number
    ) is

        v_count        number;
        v_master_title varchar2(2000 char);
        v_wf_complete  number;
        v_is_cr        number;
        v_version      varchar2(2000 char);
        v_cat_id       varchar2(2000 char);
        v_cat_name     varchar2(2000 char);
        v_type_id      varchar2(2000 char);
        v_type_name    varchar2(2000 char);
        v_concat_name  varchar2(2000 char);
    begin
        log_debug('INIT_GPC',
                  'BEGIN for Master_ID='
                  || to_char(p_master_id)
                  || ', Revision='
                  || to_char(p_revision));

      -- Check if GPC already populated
        select
            count(1)
        into v_count
        from
            gom_process_child gpc
        where
                gpc.child_id = p_master_id
            and gpc.child_revision = p_revision
            and gpc.page_id = k_metadata_page_id;

      -- Only initialize if no record exists
        if v_count = 0 then

         -- Get Collection attributes dependencies up front
            select
                gpm.master_title,
                gpm.master_workflow_complete,
                gpm.current_revision
            into
                v_master_title,
                v_wf_complete,
                v_is_cr
            from
                gom_process_master gpm
            where
                    gpm.master_id = p_master_id
                and gpm.revision = p_revision; 

         -- Get default version
            v_version := get_default_version(
                p_master_id => p_master_id,
                p_revision  => p_revision,
                p_lang_code => k_default_language
            );

         -- Get default Category
            v_cat_id := gom_field_default_value(
                p_itemname  => 'P299_COL_CATEGORY',
                p_master_id => p_master_id
            );

         -- Lookup category name
            v_cat_name := get_col_category(p_cat_num => v_cat_id);

         -- Get default Type
            v_type_id := gom_field_default_value(
                p_itemname  => 'P299_COL_TYPE_NUM_9',
                p_master_id => p_master_id
            );

         -- Get Type name
            v_type_name := get_col_type(
                p_type_num       => v_type_id,
                p_wf_is_complete => v_wf_complete
            );

         -- Build Concatenated name
            v_concat_name := build_concatenated_name(
                p_title    => v_master_title,
                p_category => v_cat_name,
                p_type     => v_type_name
            );

         -- Populate attributes in GPC if missing 
            insert into gom_process_child tgt (
                child_id,
                child_revision,
                child_current_revision,
                child_char255_1,
                child_num_9,
                page_id,
                child_char255_2,
                child_char255_10,
                child_char255_12,
                child_num_20,
                child_unique_id,
                child_sequence_no,
                last_modified_date
            ) values ( p_master_id,                                 -- MASTER_ID
                       p_revision,                                  -- REVSION
                       v_is_cr,                                     -- CHILD_CURRENT_REVISION
                       v_master_title,                              -- CHILD_CHAR255_1 / Name (“Name partial”)
                       v_type_id,                                   -- CHILD_NUM_9 / Type
                       k_metadata_page_id,                 -- PAGE_ID
                       v_concat_name,                               -- CHILD_CHAR255_2 / Concatenated Name
                       k_default_language,                          -- CHILD_CHAR255_10 / CHILD_CHAR255_10
                       v_version,                                   -- CHILD_CHAR255_12 / WHO Drug Version
                       v_cat_id,                                    -- CHILD_NUM_20 / Category
                       seq_gom_process_child_pk.nextval,            -- CHILD_UNIQUE_ID
                       gom_process_child_sequence_no_seq.nextval,   -- CHILD_SEQUENCE_NO
                       current_timestamp                            -- LAST_MODIFIED_DATE
                        );

        else
            log_debug('INIT_GPC',
                      'GPC is already populated for Master_ID='
                      || to_char(p_master_id)
                      || ', Revision='
                      || to_char(p_revision));
        end if;

        log_debug('INIT_GPC', 'END');
    end init_gpc;

   -- This is the real Impact Assessment Report for a Collection.
   -- p_Master_ID and p_Revision correspond to the Collection for the OLD dictionary version.
   -- p_New_Version_PK is the PK from WHODD_C_VERSION.
    procedure do_collection_cd (
        p_master_id      in number,
        p_revision       in number,
        p_new_version_pk in number
    ) is

        v_new_revision         number;   -- New Revision of this Collection (if upversioned) for the new Dict version. 
        v_old_version_pk       number;   -- Old Dictionary Version ID (PK from WHODD_C_VERSION)
        v_row_count            number;
        v_total_count          number;
         
      -- Scenarios switches
        v_scenario_01_disabled boolean := false;   -- An ATC directly added in my TC has it's name changed
        v_scenario_02_disabled boolean := false;   -- An ATC Code directly added in my TC was removed
        v_scenario_03_disabled boolean := false;   -- An ATC Code (or descendent of one) in my TC was removed
        v_scenario_04_disabled boolean := false;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated
        v_scenario_05_disabled boolean := false;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG modified
        v_scenario_06_disabled boolean := false;   -- A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC
        v_scenario_07_disabled boolean := false;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG associated
        v_scenario_08_disabled boolean := false;   -- A Drug Code in my TC has a member Drug Name changed
        v_scenario_09_disabled boolean := false;   -- A Drug Code in my TC has lost a MED_PROD_ID member
        v_scenario_10_disabled boolean := false;   -- A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced; Drug Code is different
        v_scenario_11_disabled boolean := false;   -- A Drug Code in my TC (or member TCs) has been removed
        v_scenario_12_disabled boolean := false;   -- A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same]
        v_scenario_13_disabled boolean := false;   -- A Collection in my TC (or member TCs) has been renamed
        v_scenario_14_disabled boolean := false;   -- A Collection in my TC (or member TCs) contains a Drug Name which has been renamed
        v_scenario_15_disabled boolean := false;   -- A Collection in my TC (or member TCs) has been removed
        v_scenario_16_disabled boolean := false;    -- A Collection in my TC (or member TCs) have had member drugs removed
        v_scenario_17_disabled boolean := false;   -- A Collection in my TC (or member TCs) have had member drugs added
        v_scenario_18_disabled boolean := false;   -- A Collection in my TC (or member TCs) has been added (new member collection)
        v_scenario_19_disabled boolean := false;   -- A Drug Code in my TC has gained a MED_PROD_ID member
        v_scenario_20_disabled boolean := false;   -- A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced. Drug Code is the same
    begin
        log_debug('DO_COLLECTION_CD',
                  'IAR Invoked for Master_ID='
                  || to_char(p_master_id)
                  || ', Revision='
                  || to_char(p_revision)
                  || ' and p_New_Version_PK='
                  || to_char(p_new_version_pk)
                  || '...');

      -- Make sure GPC is populated with the required attributes!
        init_gpc(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        commit;

      -- Get Collection Old Dictionary Version ID
        v_old_version_pk := get_collection_version_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        log_debug('DO_COLLECTION_CD',
                  'Old Version PK deemed to be v_Old_Version_PK=' || to_char(v_old_version_pk));

      -- Get Scenarios enabled config
        v_scenario_01_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_01_disabled_key
        );
        v_scenario_02_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_02_disabled_key
        );
        v_scenario_03_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_03_disabled_key
        );
        v_scenario_04_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_04_disabled_key
        );
        v_scenario_05_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_05_disabled_key
        );
        v_scenario_06_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_06_disabled_key
        );
        v_scenario_07_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_07_disabled_key
        );
        v_scenario_08_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_08_disabled_key
        );
        v_scenario_09_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_09_disabled_key
        );
        v_scenario_10_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_10_disabled_key
        );
        v_scenario_11_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_11_disabled_key
        );
        v_scenario_12_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_12_disabled_key
        );
        v_scenario_13_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_13_disabled_key
        );
        v_scenario_14_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_14_disabled_key
        );
        v_scenario_15_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_15_disabled_key
        );
        v_scenario_16_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_16_disabled_key
        );
        v_scenario_17_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_17_disabled_key
        );
        v_scenario_18_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_18_disabled_key
        );
        v_scenario_19_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_19_disabled_key
        );
        v_scenario_20_disabled := global_config.get_value_boolean(
            p_parameter => k_config_parameter_whodd,
            p_key       => k_scenario_20_disabled_key
        );

      -- *********************************************** REVISIONS CACHE FOR PERFORMANCE ***********************************************

      -- Delete this Collection from table of last approved revisions
        log_debug('DO_COLLECTION_CD', 'Delete table of last approved revisions GOM_COLLECTION_PRD_LAST_APPROVED_REVISION...');
        delete from gom_collection_prd_last_approved_revision tgt
        where
            tgt.master_id = p_master_id;

        v_row_count := sql%rowcount;
        commit;
        log_info('DO_COLLECTION_CD',
                 'Delete table of last approved revisions GOM_COLLECTION_PRD_LAST_APPROVED_REVISION...   ...done ('
                 || to_char(v_row_count)
                 || ' rows deleted!)!');

      -- Regenerate this Collection in table of last approved revisions
      -- Needed because RDS is slow and subqueries with aggregation become too complex and perform badly
        log_debug('DO_COLLECTION_CD', 'Generating GOM_COLLECTION_PRD_LAST_APPROVED_REVISION...');
        merge into gom_collection_prd_last_approved_revision tgt
        using (
         -- New Collection expansion block 2025-10-07
            with cols (
                master_id,
                revision,
                the_path
            ) as (
            -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                select
                    gpm.master_id,
                    gpm.revision,
                    to_char(gpm.master_id) as the_path
                from
                    gom_process_master gpm
                where
                    gpm.master_id = p_master_id
                union all
            -- Recursive step get member collections (old dictionary version)
                select
                    gpm2.master_id             as master_id,
                    gpm2.revision              as revision,
                    oc.the_path
                    || ' / '
                    || to_char(gpm2.master_id) as the_path
                from
                         cols oc
                    join gom_collection_x_prd x on oc.master_id = x.master_id
                                                   and oc.revision = x.revision
                    join gom_process_master   gpm2 on x.member_collection_master_id = gpm2.master_id
                where
                    instr(' / '
                          || oc.the_path
                          || ' / ',
                          ' / '
                          || to_char(gpm2.master_id)
                          || ' / ') = 0   -- NOCYCLE
            ), cols_vers as (
            -- Determine preferred Approved Revision for every relevant collection
                select
                    c.master_id,
                    c.revision,
                    nvl(gpm.local_language_code, gpc.child_char255_10) as language_code,
                    gpc.child_char255_12                               as whodd_version,
                    row_number()
                    over(partition by c.master_id,
                               nvl(gpm.local_language_code, gpc.child_char255_10),
                                      gpc.child_char255_12
                         order by
                             nvl(gpm.master_approved_revision, 0) desc,
                             nvl(gpm.current_revision, 0) desc,
                             gpm.revision desc
                    )                                                  as rn
                from
                         cols c
                    join gom_process_master gpm on c.master_id = gpm.master_id
                                                   and c.revision = gpm.revision
                    join gom_process_child  gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
            )
            select
                v.master_id,
                v.language_code,
                v.whodd_version,
                v.revision as latest_revision
            from
                cols_vers v
            where
                v.rn = 1
        ) src on ( ( tgt.master_id = src.master_id )
                   and ( tgt.language_code = src.language_code )
                   and ( tgt.whodd_version = src.whodd_version ) )
        when matched then update
        set tgt.latest_revision = src.latest_revision
        when not matched then
        insert (
            tgt.master_id,
            tgt.language_code,
            tgt.whodd_version,
            tgt.latest_revision )
        values
            ( src.master_id,
              src.language_code,
              src.whodd_version,
              src.latest_revision );

        v_row_count := sql%rowcount;
        commit;
        log_info('DO_COLLECTION_CD',
                 'Generating GOM_COLLECTION_PRD_LAST_APPROVED_REVISION...   ...done ('
                 || to_char(v_row_count)
                 || ' rows inserted!)!');

      -- Get New dictionary revision of collection, if exists.
      -- This can only be used for the flattened comparison at the end.
      -- Sadly it's of no use for the connect-by subquery for all member collections and their new versions.
        log_debug('DO_COLLECTION_CD',
                  'Determining collection revision (for Master_ID='
                  || to_char(p_master_id)
                  || ') for new dictionary version...');
        begin
            select
                lar.latest_revision
            into v_new_revision
            from
                     gom_collection_prd_last_approved_revision lar
                join whodd_c_version v on lar.whodd_version = v.short_version
            where
                    lar.master_id = p_master_id
                and v.whodd_c_version_id = p_new_version_pk;

            log_info('DO_COLLECTION_CD',
                     'Determining collection revision (for Master_ID='
                     || to_char(p_master_id)
                     || ') for new dictionary version...   New Revision deemed to be v_New_Revision='
                     || to_char(v_new_revision));

        exception
            when others then
                log_info('DO_COLLECTION_CD',
                         'Determining collection revision (for Master_ID='
                         || to_char(p_master_id)
                         || ') for new dictionary version...   No new Revision found (expected)');
        end;

      -- *********************************************** GENERATE CHANGE DETECTION REPORT ***********************************************

      -- Delete existing change detection data
        log_debug('DO_COLLECTION_CD',
                  'Deleting records from GOM_COLLECTION_X_PRD_CD for Master_ID='
                  || to_char(p_master_id)
                  || ' and Revision='
                  || to_char(p_revision)
                  || '...');

        delete from gom_collection_x_prd_cd tgt
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        v_row_count := sql%rowcount;
        commit;
        log_info('DO_COLLECTION_CD',
                 'Deleting records from GOM_COLLECTION_X_PRD_CD for Master_ID='
                 || to_char(p_master_id)
                 || ' and Revision='
                 || to_char(p_revision)
                 || '...   '
                 || halo_db_util.format_number(v_row_count)
                 || ' records deleted.');

      -- Num.  Status   Scenario description                                                                           Top-level type   What changed?
      --                    
      --    1  Draft    An ATC directly added in my TC has it's name changed.                                          ATC              ATC Name/Text changed.
      --    2  Draft    An ATC Code directly added in my TC was removed.                                               ATC              ATC Code dropped.
      --    3  Draft    An ATC Code (or descendent of one) in my TC was removed.                                       ATC              ATC Code dropped.
      --    4  Draft    An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated.                       ATC              ThG links removed.
      --    5  Draft    An ATC Code (or descendent of one), had Drugs via ATC ThG modified.                            ATC              Drugs via ThG modified.
      --    6  Draft    A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC.               ATC              ATC Code added.
      --    7  Draft    An ATC Code (or descendent of one), had Drugs via ATC ThG associated.                          ATC              ThG links added.
      --    8  Draft    A Drug Code in my TC has a member Drug Name changed.                                           Drug             Drug Preferred Name changed.
      --    9  Draft    A Drug Code in my TC has lost a MED_PROD_ID member.                                                             
      --   10  Draft    A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced; Drug Code is different.    Drug             MED_PROD_ID replaced + Drug Code different.
      --   11  Draft    A Drug Code in my TC (or member TCs) has been removed.                                         Drug             Drug removed.
      --   12  Draft    A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same].    Drug             Drug remapped.
      --   13  Draft    A Collection in my TC (or member TCs) has been renamed.                                        Group            Group renamed.
      --   14  Draft    A Collection in my TC (or member TCs) contains a Drug Name which has been renamed.             Group            Member drug renamed.
      --   15  Draft    A Collection in my TC (or member TCs) has been removed.                                        Group            Member Group removed.
      --   16  Draft    A Collection in my TC (or member TCs) have had member drugs removed.                           Group            Member drug removed.
      --   17  Draft    A Collection in my TC (or member TCs) have had member drugs added.                             Group            Member drug added.
      --   18  Draft    A Collection in my TC (or member TCs) has been added (new member collection).                  Group            Member Group added.
      --   19  Draft    A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced. Drug Code is the same.     Drug             Drug MED_PROD_ID replaced + Drug Code same.

      --   + Compare flattened lists.

      -- Scenario #1: An ATC added in my TC (or member TC) has been renamed
      -- Dont flag parent or child ATC changes
        if not v_scenario_01_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #1: An ATC added in my TC (or member TC) has been renamed...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    x.gom_collection_x_prd_id                   as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    1                                           as scenario,
                    cd.cd_type                                  as cd_type,
                    x.selection_type                            as selection_type,
                    x.atc_code                                  as selected_code,
                    'ATC'                                       as selected_code_type,
                    x.atc_code                                  as affected_code,
                    'ATC'                                       as affected_code_type,
                    x.master_id                                 as parent_code,
                    'COL'                                       as parent_code_type,
                    'ATC_TEXT'                                  as field_name,
                    a1.atc_text                                 as old_value,
                    a2.atc_text                                 as new_value,
                    'ATC text modified'                         as change_comment,
                    current_timestamp                           as last_modified_date
                from
                         (
            -- Member Collections and child Collections, cascaded from selection in collection
            -- New Collection expansion block 2025-10-07
                        with old_cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            old_cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                    join whodd_c_atc_cd       cd on x.atc_code = cd.atc_code
                    join whodd_c_atc          a1 on x.atc_code = a1.atc_code
                                           and a1.whodd_c_version_id = v_old_version_pk   -- ATC Before
                    join whodd_c_atc          a2 on x.atc_code = a2.atc_code
                                           and a2.whodd_c_version_id = p_new_version_pk   -- ATC After
                where
                        x.master_id = p_master_id
                    and x.revision = p_revision
         --AND    X.SELECTION_TYPE = 'I'
                    and cd.whodd_c_old_version_id = v_old_version_pk
                    and cd.whodd_c_new_version_id = p_new_version_pk
                    and cd.cd_type = 'M'
                    and a1.atc_text <> a2.atc_text;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #1: An ATC added in my TC (or member TC) has been renamed...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario [#2 +] #3: An ATC Code (or descendent of one) in my TC was removed.
      -- Insert counterpart is scenario #6.
      -- No real data exists (no ATC Codes were dropped from WHODD).
        if not v_scenario_03_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #3: An ATC Code (or descendent of one) in my TC was deleted...');
            v_total_count := 0;
            for c_atc in (
            -- Process distinct ATC Codes in the collection (or child collections)
                select
                    x.atc_code,
                    x.selection_type,
                    min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
                from
                         (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                        with old_cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
                  -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            old_cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                where
                        x.master_id = p_master_id   -- Parameters
                    and x.revision = p_revision   -- Parameters
                    and x.atc_code is not null
            --AND    NVL(X.SELECTION_TYPE, 'I') = 'I'
                group by
                    x.atc_code,
                    x.selection_type
                order by
                    x.atc_code,
                    x.selection_type
            ) loop
                insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                    tgt.gom_collection_x_prd_cd_id,
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.whodd_c_old_version_id,
                    tgt.whodd_c_new_version_id,
                    tgt.scenario,
                    tgt.cd_type,
                    tgt.selection_type,
                    tgt.selected_code,
                    tgt.selected_code_type,
                    tgt.affected_code,
                    tgt.affected_code_type,
                    tgt.parent_code,
                    tgt.parent_code_type,
                    tgt.field_name,
                    tgt.old_value,
                    tgt.new_value,
                    tgt.change_comment,
                    tgt.last_modified_date
                )
                    select /*+ ORDERED */
                        halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                        c_atc.gom_collection_x_prd_id               as gom_collection_x_prd_id,
                        p_master_id                                 as master_id,
                        p_revision                                  as revision,
                        v_old_version_pk                            as whodd_c_old_version_id,
                        p_new_version_pk                            as whodd_c_new_version_id,
                        3                                           as scenario,
                        'D'                                         as cd_type,
                        c_atc.selection_type                        as selection_type,
                        c_atc.atc_code                              as selected_code,
                        'ATC'                                       as selected_code_type,
                        src.atc_codes                               as affected_code,
                        'ATC'                                       as affected_code_type,
                        null                                        as parent_code,   -- TODO
                        null                                        as parent_code_type,   -- TODO
                        'ATC_CODE'                                  as field_name,
                        src.atc_codes                               as old_value,
                        null                                        as new_value,
                        'ATC or descendant deleted'                 as change_comment,
                        current_timestamp                           as last_modified_date
                    from
                        (
                            select
                                atcs.atc_code,
                                listagg(distinct atcs.atc_code, '; ' on overflow truncate '...') within group(
                                order by
                                    atcs.atc_code
                                )        as atc_codes,
                                count(1) as c
                            from
                                     (
                  -- ATCs and child ATCs, cascaded from selection in collection
                                    select distinct
                                        a.atc_code,
                                        a.whodd_c_version_id
                                    from
                                        whodd_c_atc a
                                    where
                                        a.whodd_c_version_id = v_old_version_pk
                                    start with
                                        a.atc_code = c_atc.atc_code
                                    connect by nocycle
                                        prior a.atc_code = a.parent_atc_code  -- TODO: REPLACE WITH RECURSIVE SUBQUERY
                                ) atcs
                                join whodd_c_atc_cd cd on atcs.atc_code = cd.atc_code
                            where
                                    cd.whodd_c_old_version_id = v_old_version_pk
                                and cd.whodd_c_new_version_id = p_new_version_pk
                                and cd.cd_type = 'D'
                            group by
                                atcs.atc_code
                        ) src
                    where
                        src.c > 0;

                v_row_count := sql%rowcount;
                v_total_count := v_total_count + v_row_count;
                commit;
            end loop;

            log_info('DO_COLLECTION_CD',
                     'Scenario #3: An ATC Code (or descendent of one) in my TC was deleted...   ...done!  '
                     || halo_db_util.format_number(v_total_count)
                     || ' records inserted.');
        end if;
      

      -- Scenario #4: An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated.
      -- counterpart Scenario #7.
        if not v_scenario_04_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #4: An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated....')
            ;
            v_total_count := 0;
            for c_atc in (
            -- Process distinct ATC Codes in the collection (or child collections)
                select
                    x.atc_code,
                    x.selection_type,
                    min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
                from
                         (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                        with cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
                  -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                where
                        x.master_id = p_master_id   -- Parameters
                    and x.revision = p_revision   -- Parameters
                    and x.atc_code is not null
            --AND    NVL(X.SELECTION_TYPE, 'I') = 'I'
                group by
                    x.atc_code,
                    x.selection_type
                order by
                    x.atc_code,
                    x.selection_type
            ) loop
                insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                    tgt.gom_collection_x_prd_cd_id,
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.whodd_c_old_version_id,
                    tgt.whodd_c_new_version_id,
                    tgt.scenario,
                    tgt.cd_type,
                    tgt.selection_type,
                    tgt.selected_code,
                    tgt.selected_code_type,
                    tgt.affected_code,
                    tgt.affected_code_type,
                    tgt.parent_code,
                    tgt.parent_code_type,
                    tgt.field_name,
                    tgt.old_value,
                    tgt.new_value,
                    tgt.change_comment,
                    tgt.last_modified_date
                )
                    select /*+ ORDERED */
                        halo.seq_gom_collection_x_prd_cd_pk.nextval          as gom_collection_x_prd_cd_id,
                        c_atc.gom_collection_x_prd_id                        as gom_collection_x_prd_id,
                        p_master_id                                          as master_id,
                        p_revision                                           as revision,
                        v_old_version_pk                                     as whodd_c_old_version_id,
                        p_new_version_pk                                     as whodd_c_new_version_id,
                        4                                                    as scenario,
                        'D'                                                  as cd_type,
                        c_atc.selection_type                                 as selection_type,
                        c_atc.atc_code                                       as selected_code,
                        'ATC'                                                as selected_code_type,
                        src.med_prod_ids                                     as affected_code,
                        'WDC'                                                as affected_code_type,
                        parent_atc_code                                      as parent_code,
                        'ATC'                                                as parent_code_type,
                        'MED_PROD_ID'                                        as field_name,
                        src.med_prod_ids                                     as old_value,
                        null                                                 as new_value,
                        to_char(c)
                        || ' Medicinal Product(s) via ATC ThG disassociated' as change_comment,
                        current_timestamp                                    as last_modified_date
                    from
                        (
                            select
                                min(atcs.parent_atc_code)      as parent_atc_code,  -- TODO - FIX
                                listagg(distinct mp.med_prod_id, '; ' on overflow truncate '...') within group(
                                order by
                                    mp.med_prod_id
                                )                              as med_prod_ids,
                                count(distinct mp.med_prod_id) as c
                            from
                                     (
                  -- ATCs and child ATCs, cascaded from selection in collection
                                    select distinct
                                        a.atc_code,
                                        a.whodd_c_version_id,
                                        a.parent_atc_code
                                    from
                                        whodd_c_atc a
                                    where
                                        a.whodd_c_version_id = v_old_version_pk   -- Against the OLD ATC hierarchy - this scenario is about ThG disassociations
                                    start with
                                        a.atc_code = c_atc.atc_code
                                    connect by nocycle
                                        prior a.atc_code = a.parent_atc_code  -- TODO: REPLACE WITH RECURSIVE SUBQUERY
                                ) atcs
                                join whodd_c_thg_grp    tg on atcs.atc_code = tg.atc_code
                                                           and atcs.whodd_c_version_id = tg.whodd_c_version_id
                                join whodd_c_med_prod   mp on tg.med_prod_id = mp.med_prod_id
                                                            and tg.whodd_c_version_id = mp.whodd_c_version_id
                                                            and mp.generic = 'Y'
                                                            and mp.seq_num2 = '001'   -- Get Drug Code
                                join whodd_c_thg_grp_cd cd on tg.thg_grp_id = cd.thg_grp_id
                                                              and mp.whodd_c_version_id = cd.whodd_c_old_version_id   -- Detect every drug disassociated
                            where
                                    cd.whodd_c_old_version_id = v_old_version_pk
                                and cd.whodd_c_new_version_id = p_new_version_pk
                                and cd.cd_type = 'D'
                        ) src
                    where
                        src.c > 0;

                v_row_count := sql%rowcount;
                v_total_count := v_total_count + v_row_count;
                commit;
            end loop;

            log_info('DO_COLLECTION_CD',
                     'Scenario #4: An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated....   ...done!  '
                     || halo_db_util.format_number(v_total_count)
                     || ' records inserted.');
        end if;

      -- Scenario #5: An ATC Code (or descendent of one), had Drugs via ATC ThG modified
        if not v_scenario_05_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #5: An ATC Code (or descendent of one), had Drugs via ATC ThG modified....');
            v_total_count := 0;
            for c_atc in (
            -- Process distinct ATC Codes in the collection (or child collections)
                select
                    x.atc_code,
                    x.selection_type,
                    min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
                from
                         (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                        with cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
                  -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                where
                        x.master_id = p_master_id   -- Parameters
                    and x.revision = p_revision   -- Parameters
                    and x.atc_code is not null
            --AND    NVL(X.SELECTION_TYPE, 'I') = 'I'
                group by
                    x.atc_code,
                    x.selection_type
                order by
                    x.atc_code,
                    x.selection_type
            ) loop
                insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                    tgt.gom_collection_x_prd_cd_id,
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.whodd_c_old_version_id,
                    tgt.whodd_c_new_version_id,
                    tgt.scenario,
                    tgt.cd_type,
                    tgt.selection_type,
                    tgt.selected_code,
                    tgt.selected_code_type,
                    tgt.affected_code,
                    tgt.affected_code_type,
                    tgt.parent_code,
                    tgt.parent_code_type,
                    tgt.field_name,
                    tgt.old_value,
                    tgt.new_value,
                    tgt.change_comment,
                    tgt.last_modified_date
                )
                    select /*+ ORDERED */
                        halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                        c_atc.gom_collection_x_prd_id               as gom_collection_x_prd_id,
                        p_master_id                                 as master_id,
                        p_revision                                  as revision,
                        v_old_version_pk                            as whodd_c_old_version_id,
                        p_new_version_pk                            as whodd_c_new_version_id,
                        5                                           as scenario,
                        'M'                                         as cd_type,
                        c_atc.selection_type                        as selection_type,
                        c_atc.atc_code                              as selected_code,
                        'ATC'                                       as selected_code_type,
                        src.med_prod_ids                            as affected_code,
                        'WDC'                                       as affected_code_type,
                        src.parent_code                             as parent_code,
                        'ATC'                                       as parent_code_type,
                        'MED_PROD_ID'                               as field_name,
                        src.med_prod_ids                            as old_value,
                        null                                        as new_value,
                        to_char(c)
                        || ' Medicinal Product(s) via ATC modified' as change_comment,
                        current_timestamp                           as last_modified_date
                    from
                        (
                            select
                                min(atcs.atc_code)             as parent_code,  -- TODO: Fix
                                listagg(distinct mp.med_prod_id, '; ' on overflow truncate '...') within group(
                                order by
                                    mp.med_prod_id
                                )                              as med_prod_ids,
                                count(distinct mp.med_prod_id) as c
                            from
                                     (
                  -- ATCs and child ATCs, cascaded from selection in collection
                                    select distinct
                                        a.atc_code,
                                        a.whodd_c_version_id  --, A.LANGUAGE_CODE, A.PARENT_ATC_CODE
                                    from
                                        whodd_c_atc a
                                    where
                                        a.whodd_c_version_id = v_old_version_pk
                                    start with
                                        a.atc_code = c_atc.atc_code
                                    connect by nocycle
                                        prior a.atc_code = a.parent_atc_code  -- TODO: REPLACE WITH RECURSIVE SUBQUERY
                                ) atcs
                                join whodd_c_thg_grp     tg on atcs.atc_code = tg.atc_code
                                                           and atcs.whodd_c_version_id = tg.whodd_c_version_id
                                join whodd_c_med_prod    mp on tg.med_prod_id = mp.med_prod_id
                                                            and tg.whodd_c_version_id = mp.whodd_c_version_id
                                                            and mp.generic = 'Y'
                                                            and mp.seq_num2 = '001'   -- Get Drug Code
                                join whodd_c_med_prod_cd cd on mp.med_prod_id = cd.med_prod_id
                                                               and mp.whodd_c_version_id = cd.whodd_c_old_version_id   -- Every Drug modified
                            where
                                    cd.whodd_c_old_version_id = v_old_version_pk
                                and cd.whodd_c_new_version_id = p_new_version_pk
                                and cd.cd_type = 'M'
               --AND    X.WHO_DRUG_CODE IS NOT NULL   -- Only consider members which are Drug references
                        ) src
                    where
                        src.c > 0;

                v_row_count := sql%rowcount;
                v_total_count := v_total_count + v_row_count;
                commit;
            end loop;

            log_info('DO_COLLECTION_CD',
                     'Scenario #5: An ATC Code (or descendent of one), had Drugs via ATC ThG modified...   ...done!  '
                     || halo_db_util.format_number(v_total_count)
                     || ' records inserted.');
        end if;

      -- Scenario #6: A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC.
      -- Delete counterpart is scenario #3.
        if not v_scenario_06_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #6: A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC....'
            );
            v_total_count := 0;
            for c_atc in (
            -- Process distinct ATC Codes in the collection (or child collections)
                select
                    x.atc_code,
                    x.selection_type,
                    min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
                from
                         (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                        with cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
                  -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                where
                        x.master_id = p_master_id   -- Parameters
                    and x.revision = p_revision   -- Parameters
                    and x.atc_code is not null
            --AND    NVL(X.SELECTION_TYPE, 'I') = 'I'
                group by
                    x.atc_code,
                    x.selection_type
                order by
                    x.atc_code,
                    x.selection_type
            ) loop
                insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                    tgt.gom_collection_x_prd_cd_id,
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.whodd_c_old_version_id,
                    tgt.whodd_c_new_version_id,
                    tgt.scenario,
                    tgt.cd_type,
                    tgt.selection_type,
                    tgt.selected_code,
                    tgt.selected_code_type,
                    tgt.affected_code,
                    tgt.affected_code_type,
                    tgt.parent_code,
                    tgt.parent_code_type,
                    tgt.field_name,
                    tgt.old_value,
                    tgt.new_value,
                    tgt.change_comment,
                    tgt.last_modified_date
                )
                    select /*+ ORDERED */
                        halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                        c_atc.gom_collection_x_prd_id               as gom_collection_x_prd_id,
                        p_master_id                                 as master_id,
                        p_revision                                  as revision,
                        v_old_version_pk                            as whodd_c_old_version_id,
                        p_new_version_pk                            as whodd_c_new_version_id,
                        6                                           as scenario,
                        'N'                                         as cd_type,
                        c_atc.selection_type                        as selection_type,
                        c_atc.atc_code                              as selected_code,
                        'ATC'                                       as selected_code_type,
                        src.atc_codes                               as affected_code,
                        'ATC'                                       as affected_code_type,
                        src.parent_atc_code                         as parent_code,
                        'ATC'                                       as parent_code_type,
                        'ATC_CODE'                                  as field_name,
                        null                                        as old_value,
                        src.atc_codes                               as new_value,
                        to_char(c)
                        || ' New ATC(s) created under hierarchy'    as change_comment,
                        current_timestamp                           as last_modified_date
                    from
                        (
               -- Aggregate all of the new ATC Codes
                            select
                                min(atcs.parent_atc_code) as parent_atc_code,
                                listagg(distinct cd.atc_code, '; ' on overflow truncate '...') within group(
                                order by
                                    cd.atc_code
                                )                         as atc_codes,
                                count(cd.atc_code)        as c
                            from
                                     (
                  -- ATCs and child ATCs, cascaded from selection in collection
                                    select distinct
                                        a.atc_code,
                                        a.whodd_c_version_id,
                                        a.parent_atc_code
                                    from
                                        whodd_c_atc a
                                    where
                                        a.whodd_c_version_id = p_new_version_pk   -- Expand hierarchy of new version to see new ATC Codes
                                    start with
                                        a.atc_code = c_atc.atc_code
                                    connect by nocycle
                                        prior a.atc_code = a.parent_atc_code  -- TODO: REPLACE WITH RECURSIVE SUBQUERY
                                ) atcs
                                join whodd_c_atc_cd cd on atcs.atc_code = cd.atc_code
                                                          and atcs.whodd_c_version_id = cd.whodd_c_new_version_id   -- One row per ATC inserted
                            where
                                    cd.whodd_c_new_version_id = p_new_version_pk   -- DL: CHECK REPEAT FILTER
                                and cd.cd_type = 'N'
                        ) src
                    where
                        src.c > 0;

                v_row_count := sql%rowcount;
                v_total_count := v_total_count + v_row_count;
                commit;
            end loop;

            log_info('DO_COLLECTION_CD',
                     'Scenario #6: A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC....   ...done!  '
                     || halo_db_util.format_number(v_total_count)
                     || ' records inserted.');
        end if;

      -- Scenario #7: An ATC Code (or descendent of one), had Drugs via ATC ThG associated.
      -- counterpart of Scenario #4.
        if not v_scenario_07_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #7: An ATC Code (or descendent of one), had Drugs via ATC ThG associated....');
            v_total_count := 0;
            for c_atc in (
            -- Process distinct ATC Codes in the collection (or child collections)
                select
                    x.atc_code,
                    x.selection_type,
                    min(x.gom_collection_x_prd_id) as gom_collection_x_prd_id
                from
                         (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                        with cols (
                            master_id,
                            revision,
                            the_path
                        ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
                  -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id             as master_id,
                                gpm2.revision              as revision,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id) as the_path
                            from
                                     cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select distinct
                            c.master_id,
                            c.revision
                        from
                            cols c
                    ) cols
                    join gom_collection_x_prd x on cols.master_id = x.master_id
                                                   and cols.revision = x.revision
                where
                        x.master_id = p_master_id   -- Parameters
                    and x.revision = p_revision   -- Parameters
                    and x.atc_code is not null
            --AND    NVL(X.SELECTION_TYPE, 'I') = 'I'
                group by
                    x.atc_code,
                    x.selection_type
                order by
                    x.atc_code,
                    x.selection_type
            ) loop
                insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                    tgt.gom_collection_x_prd_cd_id,
                    tgt.gom_collection_x_prd_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.whodd_c_old_version_id,
                    tgt.whodd_c_new_version_id,
                    tgt.scenario,
                    tgt.cd_type,
                    tgt.selection_type,
                    tgt.selected_code,
                    tgt.selected_code_type,
                    tgt.affected_code,
                    tgt.affected_code_type,
                    tgt.parent_code,
                    tgt.parent_code_type,
                    tgt.field_name,
                    tgt.old_value,
                    tgt.new_value,
                    tgt.change_comment,
                    tgt.last_modified_date
                )
                    select /*+ ORDERED */
                        halo.seq_gom_collection_x_prd_cd_pk.nextval       as gom_collection_x_prd_cd_id,
                        c_atc.gom_collection_x_prd_id                     as gom_collection_x_prd_id,
                        p_master_id                                       as master_id,
                        p_revision                                        as revision,
                        v_old_version_pk                                  as whodd_c_old_version_id,
                        p_new_version_pk                                  as whodd_c_new_version_id,
                        7                                                 as scenario,
                        'N'                                               as cd_type,
                        c_atc.selection_type                              as selection_type,
                        c_atc.atc_code                                    as selected_code,
                        'ATC'                                             as selected_code_type,
                        src.med_prod_ids                                  as affected_code,
                        'WDC'                                             as affected_code_type,
                        src.parent_atc_code                               as parent_code,
                        'ATC'                                             as parent_code_type,
                        'MED_PROD_ID'                                     as field_name,
                        null                                              as old_value,
                        src.med_prod_ids                                  as new_value,
                        to_char(c)
                        || ' Medicinal Product(s) via ATC ThG associated' as change_comment,
                        current_timestamp                                 as last_modified_date
                    from
                        (
                            select
                                min(atcs.parent_atc_code)      as parent_atc_code,
                                listagg(distinct mp.med_prod_id, '; ' on overflow truncate '...') within group(
                                order by
                                    mp.med_prod_id
                                )                              as med_prod_ids,
                                count(distinct mp.med_prod_id) as c
                            from
                                     (
                  -- ATCs and child ATCs, cascaded from selection in collection
                                    select distinct
                                        a.atc_code,
                                        a.whodd_c_version_id,
                                        a.parent_atc_code
                                    from
                                        whodd_c_atc a
                                    where
                                        a.whodd_c_version_id = p_new_version_pk   -- Against the NEW hierarchy - detect new ThG associations even under new child ATCs.
                                    start with
                                        a.atc_code = c_atc.atc_code
                                    connect by nocycle
                                        prior a.atc_code = a.parent_atc_code  -- TODO: REPLACE WITH RECURSIVE SUBQUERY
                                ) atcs
                                join whodd_c_thg_grp    tg on atcs.atc_code = tg.atc_code
                                                           and atcs.whodd_c_version_id = tg.whodd_c_version_id
                                join whodd_c_med_prod   mp on tg.med_prod_id = mp.med_prod_id
                                                            and tg.whodd_c_version_id = mp.whodd_c_version_id
                                                            and mp.generic = 'Y'
                                                            and mp.seq_num2 = '001'   -- Get Drug Code
                                join whodd_c_thg_grp_cd cd on tg.thg_grp_id = cd.thg_grp_id
                                                              and mp.whodd_c_version_id = cd.whodd_c_new_version_id   -- Detect every new Drug associated
                            where
                                    cd.whodd_c_old_version_id = v_old_version_pk
                                and cd.whodd_c_new_version_id = p_new_version_pk   -- DL: CHECK REPEAT FILTER
                                and cd.cd_type = 'N'
                        ) src
                    where
                        src.c > 0;

                v_row_count := sql%rowcount;
                v_total_count := v_total_count + v_row_count;
                commit;
            end loop;

            log_info('DO_COLLECTION_CD',
                     'Scenario #7: An ATC Code (or descendent of one), had Drugs via ATC ThG associated....   ...done!  '
                     || halo_db_util.format_number(v_total_count)
                     || ' records inserted.');
        end if;

      -- Scenario #8: A Medicinal Product in my TC has a Drug Name changed.
        if not v_scenario_08_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #8: A Medicinal Product in my TC has a Drug Name changed....');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                 as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    8                                           as scenario,
                    'M'                                         as cd_type,
                    src.selection_type                          as selection_type,
                    src.selected_code                           as selected_code,
                    'WDC'                                       as selected_code_type,
                    affected_mps                                as affected_code,
                    'MP'                                        as affected_code_type,
                    to_char(src.parent_code)                    as parent_code,
                    'COL'                                       as parent_code_type,
                    'DRUG_NAME'                                 as field_name,
                    src.drug_names_old                          as old_value,
                    src.drug_names_new                          as new_value,
                    to_char(src.c)
                    || ' Medicinal Product(s) name(s) changed'  as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
                        select
                            x.gom_collection_x_prd_id,
                            x.who_drug_code                 as selected_code,
                            x.selection_type,
                            min(cols.master_id)             as parent_code,
                            listagg(distinct mp2.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp2.drug_name
                            )                               as affected_mps,
                            listagg(distinct mp1.drug_name, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.drug_name
                            )                               as drug_names_old,
                            listagg(distinct mp2.drug_name, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.drug_name
                            )                               as drug_names_new,
                            count(distinct mp1.med_prod_id) as c
                        from
                                 (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                                with old_cols (
                                    master_id,
                                    revision,
                                    the_path
                                ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                                    select
                                        p_master_id          as master_id,
                                        p_revision           as revision,
                                        to_char(p_master_id) as the_path
                                    from
                                        dual
                                    union all
                  -- Recursive step get member collections (old dictionary version)
                                    select
                                        gpm2.master_id             as master_id,
                                        gpm2.revision              as revision,
                                        oc.the_path
                                        || ' / '
                                        || to_char(gpm2.master_id) as the_path
                                    from
                                             old_cols oc
                                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                                       and oc.revision = x.revision
                                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                               and gpm2.revision = lar2.latest_revision
                                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                                   and v2.whodd_c_version_id = v_old_version_pk
                                    where
                                        instr(' / '
                                              || oc.the_path
                                              || ' / ',
                                              ' / '
                                              || to_char(gpm2.master_id)
                                              || ' / ') = 0   -- NOCYCLE
                                )
                                select distinct
                                    c.master_id,
                                    c.revision
                                from
                                    old_cols c
                            ) cols
                            join gom_collection_x_prd x on cols.master_id = x.master_id
                                                           and cols.revision = x.revision
                            join whodd_c_med_prod     mp1 on mp1.drug_code_l5 like x.who_drug_code || '%'
                                                         and mp1.whodd_c_version_id = v_old_version_pk
                                                         and mp1.generic = 'Y'
                                                         and mp1.seq_num2 = '001'   -- Get Drug Code
                            join whodd_c_med_prod     mp2 on mp1.med_prod_id = mp2.med_prod_id
                                                         and mp2.whodd_c_version_id = p_new_version_pk
                            join whodd_c_med_prod_cd  cd on mp1.med_prod_id = cd.med_prod_id
                                                           and mp1.whodd_c_version_id = cd.whodd_c_old_version_id
                                                           and mp2.whodd_c_version_id = cd.whodd_c_new_version_id
                        where
                                cd.whodd_c_old_version_id = v_old_version_pk
                            and cd.whodd_c_new_version_id = p_new_version_pk
                            and cd.cd_type = 'M'
                            and x.who_drug_code is not null   -- Only consider members which are Drug references
                            and mp1.drug_name <> mp2.drug_name
                        group by
                            x.gom_collection_x_prd_id,
                            x.selection_type,
                            x.who_drug_code   -- 1 row per selected WHO_DRUG_CODE
                    ) src
                where
                    src.c > 0;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #8: A Medicinal Product in my TC has a Drug Name changed....   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #9: A Drug Code in my TC has lost a MED_PROD_ID member.
      -- counterpart Scenario #19 (for gains)
      -- reworked, retested 2025-09-16
        if not v_scenario_09_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #9: A Drug Code in my TC has lost a MED_PROD_ID member...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
         -- New Collection expansion block 2025-10-07
                with old_cols (
                    master_id,
                    revision,
                    the_path
                ) as (
            -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                    select
                        p_master_id          as master_id,
                        p_revision           as revision,
                        to_char(p_master_id) as the_path
                    from
                        dual
                    union all
            -- Recursive step get member collections (old dictionary version)
                    select
                        gpm2.master_id             as master_id,
                        gpm2.revision              as revision,
                        oc.the_path
                        || ' / '
                        || to_char(gpm2.master_id) as the_path
                    from
                             old_cols oc
                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                       and oc.revision = x.revision
                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                               and gpm2.revision = lar2.latest_revision
                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                   and v2.whodd_c_version_id = v_old_version_pk
                    where
                        instr(' / '
                              || oc.the_path
                              || ' / ',
                              ' / '
                              || to_char(gpm2.master_id)
                              || ' / ') = 0   -- NOCYCLE
                )
                select
                    halo.seq_gom_collection_x_prd_cd_pk.nextval               as gom_collection_x_prd_cd_id,
                    x.gom_collection_x_prd_id                                 as gom_collection_x_prd_id,
                    p_master_id                                               as master_id,
                    p_revision                                                as revision,
                    v_old_version_pk                                          as whodd_c_old_version_id,
                    p_new_version_pk                                          as whodd_c_new_version_id,
                    9                                                         as scenario,
                    cd.cd_type                                                as cd_type,
                    x.selection_type                                          as selection_type,
                    x.who_drug_code                                           as selected_code,
                    'WDC'                                                     as selected_code_type,
                    mp.med_prod_id                                            as affected_code,
                    'MPID'                                                    as affected_code_type,
                    to_char(x.master_id)                                      as parent_code,
                    'COL'                                                     as parent_code_type,
                    'MED_PROD_ID'                                             as field_name,
                    null                                                      as old_value,
                    to_char(mp.med_prod_id)                                   as new_value,
                    'Medicinal Product record lost under selected Drug Code.' as change_comment,
                    current_timestamp                                         as last_modified_date
                from
                         old_cols o
                    join gom_collection_x_prd x on o.master_id = x.master_id
                                                   and o.revision = x.revision
                    join whodd_c_med_prod     mp on mp.drug_code_l5 like x.who_drug_code || '%'
                    join whodd_c_med_prod_cd  cd on mp.med_prod_id = cd.med_prod_id
                                                   and cd.whodd_c_old_version_id = v_old_version_pk
                                                   and cd.whodd_c_new_version_id = p_new_version_pk
                where
                    x.who_drug_code is not null
                    and mp.whodd_c_version_id = v_old_version_pk
                    and not exists (
                        select
                            1
                        from
                            whodd_c_med_prod mp2
                        where
                                mp2.med_prod_id = mp.med_prod_id
                            and mp2.drug_code_l3 = mp.drug_code_l3
                            and mp2.whodd_c_version_id = p_new_version_pk
                    );

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #9: A Drug Code in my TC has lost a MED_PROD_ID member...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #10: A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced; Drug Code is different
      -- counterpart of #12
        if not v_scenario_10_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #10: A Drug Code in my TC (or member TCs) has it''s MED_PROD_ID replaced; Drug Code is different...'
            );
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval              as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                              as gom_collection_x_prd_id,
                    p_master_id                                              as master_id,
                    p_revision                                               as revision,
                    v_old_version_pk                                         as whodd_c_old_version_id,
                    p_new_version_pk                                         as whodd_c_new_version_id,
                    10                                                       as scenario,
                    'R'                                                      as cd_type,
                    src.selection_type                                       as selection_type,
                    src.selected_code                                        as selected_code,
                    'WDC'                                                    as selected_code_type,
                    src.med_prod_ids_old                                     as affected_code,
                    'MP'                                                     as affected_code_type,
                    to_char(src.parent_code)                                 as parent_code,
                    'COL'                                                    as parent_code_type,
                    'MED_PROD_ID'                                            as field_name,
                    src.med_prod_ids_old                                     as old_value,
                    src.med_prod_ids_new                                     as new_value,
                    to_char(src.c)
                    || ' Medicinal Product(s) replaced, Drug Code different' as change_comment,
                    current_timestamp                                        as last_modified_date
                from
                    (
                        select
                            x.gom_collection_x_prd_id         as gom_collection_x_prd_id,
                            x.selection_type                  as selection_type,
                            x.who_drug_code                   as selected_code,
                            min(cols.master_id)               as parent_code,
                            listagg(distinct r.med_prod_id_old, '; ' on overflow truncate '...') within group(
                            order by
                                r.med_prod_id_old
                            )                                 as med_prod_ids_old,
                            listagg(distinct r.med_prod_id_new, '; ' on overflow truncate '...') within group(
                            order by
                                r.med_prod_id_old
                            )                                 as med_prod_ids_new,   -- Order by OLD too, so they could be paired up
                            count(distinct r.med_prod_id_old) as c
                        from
                                 (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                                with old_cols (
                                    master_id,
                                    revision,
                                    the_path
                                ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                                    select
                                        p_master_id          as master_id,
                                        p_revision           as revision,
                                        to_char(p_master_id) as the_path
                                    from
                                        dual
                                    union all
                  -- Recursive step get member collections (old dictionary version)
                                    select
                                        gpm2.master_id             as master_id,
                                        gpm2.revision              as revision,
                                        oc.the_path
                                        || ' / '
                                        || to_char(gpm2.master_id) as the_path
                                    from
                                             old_cols oc
                                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                                       and oc.revision = x.revision
                                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                               and gpm2.revision = lar2.latest_revision
                                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                                   and v2.whodd_c_version_id = v_old_version_pk
                                    where
                                        instr(' / '
                                              || oc.the_path
                                              || ' / ',
                                              ' / '
                                              || to_char(gpm2.master_id)
                                              || ' / ') = 0   -- NOCYCLE
                                )
                                select distinct
                                    c.master_id,
                                    c.revision
                                from
                                    old_cols c
                            ) cols
                            join gom_collection_x_prd         x on cols.master_id = x.master_id
                                                           and cols.revision = x.revision
                            join whodd_c_med_prod             mp1 on mp1.drug_code_l5 like x.who_drug_code || '%'
                                                         and mp1.whodd_c_version_id = v_old_version_pk
                                                         and mp1.generic = 'Y'
                                                         and mp1.seq_num2 = '001'   -- Get Drug Codes matching
                            join whodd_c_med_prod_replacement r on mp1.med_prod_id = r.med_prod_id_old
                                                                   and r.whodd_c_version_id = p_new_version_pk
                                                                   and rownum = 1  -- Multiple prior versions?
                            join whodd_c_med_prod             mp2 on r.med_prod_id_new = mp2.med_prod_id
                                                         and r.whodd_c_version_id = mp2.whodd_c_version_id   -- Replacement data is from new version 
                            join whodd_c_med_prod_cd          cd on mp1.med_prod_id = cd.med_prod_id
                        where
                                cd.whodd_c_old_version_id = v_old_version_pk
                            and cd.whodd_c_new_version_id = p_new_version_pk
                            and cd.cd_type = 'D'
                            and x.who_drug_code is not null   -- Only consider members which are Drug references
                            and mp1.drug_code_l3 <> mp2.drug_code_l3   -- Drug Code is the different
                            and r.med_prod_id_new <> r.med_prod_id_old   -- MED_PROD_ID is different.
                        group by
                            x.gom_collection_x_prd_id,
                            x.selection_type,
                            x.who_drug_code   -- 1 row per selected WHO_DRUG_CODE
                    ) src
                where
                    src.c > 0;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #10: A Drug Code in my TC (or member TCs) has it''s MED_PROD_ID replaced; Drug Code is different...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #11: A Drug Code in my TC (or member TCs) has been removed
        if not v_scenario_11_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #11: A Drug Code in my TC (or member TCs) has been deleted...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                 as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    11                                          as scenario,
                    'D'                                         as cd_type,
                    src.selection_type                          as selection_type,
                    src.selected_code                           as selected_code,
                    'WDC'                                       as selected_code_type,
                    med_prod_ids                                as affected_code,
                    'MP'                                        as affected_code_type,
                    to_char(src.parent_code)                    as parent_code,
                    'COL'                                       as parent_code_type,
                    'MED_PROD_ID'                               as field_name,
                    src.med_prod_ids                            as old_value,
                    null                                        as new_value,
                    to_char(c)
                    || ' Medicinal Product(s) deleted'          as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
                        select
                            x.gom_collection_x_prd_id       as gom_collection_x_prd_id,
                            x.selection_type                as selection_type,
                            x.who_drug_code                 as selected_code,
                            min(cols.master_id)             as parent_code,
                            listagg(distinct mp1.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.med_prod_id
                            )                               as med_prod_ids,
                            count(distinct mp1.med_prod_id) as c
                        from
                                 (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                                with old_cols (
                                    master_id,
                                    revision,
                                    the_path
                                ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                                    select
                                        p_master_id          as master_id,
                                        p_revision           as revision,
                                        to_char(p_master_id) as the_path
                                    from
                                        dual
                                    union all
                  -- Recursive step get member collections (old dictionary version)
                                    select
                                        gpm2.master_id             as master_id,
                                        gpm2.revision              as revision,
                                        oc.the_path
                                        || ' / '
                                        || to_char(gpm2.master_id) as the_path
                                    from
                                             old_cols oc
                                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                                       and oc.revision = x.revision
                                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                               and gpm2.revision = lar2.latest_revision
                                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                                   and v2.whodd_c_version_id = v_old_version_pk
                                    where
                                        instr(' / '
                                              || oc.the_path
                                              || ' / ',
                                              ' / '
                                              || to_char(gpm2.master_id)
                                              || ' / ') = 0   -- NOCYCLE
                                )
                                select distinct
                                    c.master_id,
                                    c.revision
                                from
                                    old_cols c
                            ) cols
                            join gom_collection_x_prd x on cols.master_id = x.master_id
                                                           and cols.revision = x.revision
                            join whodd_c_med_prod     mp1 on mp1.drug_code_l5 like x.who_drug_code || '%'
                                                         and mp1.whodd_c_version_id = v_old_version_pk
                                                         and mp1.generic = 'Y'
                                                         and mp1.seq_num2 = '001'   -- Get Drug Codes matching
                            join whodd_c_med_prod_cd  cd on mp1.med_prod_id = cd.med_prod_id
                                                           and mp1.whodd_c_version_id = cd.whodd_c_old_version_id
                        where
                                cd.whodd_c_old_version_id = v_old_version_pk
                            and cd.whodd_c_new_version_id = p_new_version_pk
                            and cd.cd_type = 'D'
                            and x.who_drug_code is not null   -- Only consider members which are Drug references
                        group by
                            x.gom_collection_x_prd_id,
                            x.selection_type,
                            x.who_drug_code   -- 1 row per selected WHO_DRUG_CODE
                    ) src
                where
                    src.c > 0;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #11: A Drug Code in my TC (or member TCs) has been deleted...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #12: A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same].
      -- counterpart of #10
        if not v_scenario_12_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #12: A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same]...'
            );
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval         as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                         as gom_collection_x_prd_id,
                    p_master_id                                         as master_id,
                    p_revision                                          as revision,
                    v_old_version_pk                                    as whodd_c_old_version_id,
                    p_new_version_pk                                    as whodd_c_new_version_id,
                    12                                                  as scenario,
                    'D'                                                 as cd_type,
                    src.selection_type                                  as selection_type,
                    src.selected_code                                   as selected_code,
                    'WDC'                                               as selected_code_type,
                    med_prod_ids_old                                    as affected_code,
                    'MP'                                                as affected_code_type,
                    to_char(src.parent_code)                            as parent_code,
                    'COL'                                               as parent_code_type,
                    'MED_PROD_ID'                                       as field_name,
                    src.med_prod_ids_old                                as old_value,
                    src.med_prod_ids_new                                as new_value,
                    to_char(c)
                    || ' Medicinal Product(s) replaced, Drug Code same' as change_comment,
                    current_timestamp                                   as last_modified_date
                from
                    (
                        select
                            x.gom_collection_x_prd_id       as gom_collection_x_prd_id,
                            x.selection_type                as selection_type,
                            x.who_drug_code                 as selected_code,
                            min(cols.master_id)             as parent_code,
                            listagg(distinct mp1.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.med_prod_id
                            )                               as med_prod_ids_old,
                            listagg(distinct mp2.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.med_prod_id
                            )                               as med_prod_ids_new,
                            count(distinct mp1.med_prod_id) as c
                        from
                                 (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                                with old_cols (
                                    master_id,
                                    revision,
                                    the_path
                                ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                                    select
                                        p_master_id          as master_id,
                                        p_revision           as revision,
                                        to_char(p_master_id) as the_path
                                    from
                                        dual
                                    union all
                  -- Recursive step get member collections (old dictionary version)
                                    select
                                        gpm2.master_id             as master_id,
                                        gpm2.revision              as revision,
                                        oc.the_path
                                        || ' / '
                                        || to_char(gpm2.master_id) as the_path
                                    from
                                             old_cols oc
                                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                                       and oc.revision = x.revision
                                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                               and gpm2.revision = lar2.latest_revision
                                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                                   and v2.whodd_c_version_id = v_old_version_pk
                                    where
                                        instr(' / '
                                              || oc.the_path
                                              || ' / ',
                                              ' / '
                                              || to_char(gpm2.master_id)
                                              || ' / ') = 0   -- NOCYCLE
                                )
                                select distinct
                                    c.master_id,
                                    c.revision
                                from
                                    old_cols c
                            ) cols
                            join gom_collection_x_prd         x on cols.master_id = x.master_id
                                                           and cols.revision = x.revision
                            join whodd_c_med_prod             mp1 on mp1.drug_code_l5 like x.who_drug_code || '%'
                                                         and mp1.whodd_c_version_id = v_old_version_pk
                                                         and mp1.generic = 'Y'
                                                         and mp1.seq_num2 = '001'   -- Get Drug Codes matching
                            join whodd_c_med_prod_replacement r on mp1.med_prod_id = r.med_prod_id_old
                                                                   and r.whodd_c_version_id = p_new_version_pk
                                                                   and rownum = 1  -- Multiple prior versions?
                            join whodd_c_med_prod             mp2 on r.med_prod_id_new = mp2.med_prod_id
                                                         and r.whodd_c_version_id = mp2.whodd_c_version_id
                            join whodd_c_med_prod_cd          cd on mp1.med_prod_id = cd.med_prod_id
                                                           and mp1.whodd_c_version_id = cd.whodd_c_old_version_id
                                                           and mp2.whodd_c_version_id = cd.whodd_c_new_version_id
                        where
                                cd.whodd_c_old_version_id = v_old_version_pk
                            and cd.whodd_c_new_version_id = p_new_version_pk
                            and cd.cd_type = 'D'
                            and x.who_drug_code is not null   -- Only consider members which are Drug references
                            and mp1.drug_code_l3 = mp2.drug_code_l3   -- Drug Code is the same
                            and r.med_prod_id_new <> r.med_prod_id_old   -- MED_PROD_ID is different.
                        group by
                            x.gom_collection_x_prd_id,
                            x.selection_type,
                            x.who_drug_code
                    ) src
                where
                    src.c > 0;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #12: A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same]...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #13: A Collection in my TC (or member TCs) has been renamed.
        if not v_scenario_13_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #13: A Collection in my TC (or member TCs) has been renamed...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.orig_x_id                               as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    13                                          as scenario,
                    'M'                                         as cd_type,
                    src.orig_selection_type                     as selection_type,
                    src.orig_selected_code                      as selected_code,
                    'COL'                                       as selected_code_type,
                    src.affected_code                           as affected_code,
                    'COL'                                       as affected_code_type,
                    src.parent_code                             as parent_code,
                    'COL'                                       as parent_code_type,
                    'MASTER_TITLE'                              as field_name,
                    src.master_title_old                        as old_value,
                    src.master_title_new                        as new_value,
                    '1 Collection(s) renamed'                   as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
            -- MAGICAL NEW QUERY 2 (+ Parent code logic)
                        with old_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            the_level,
                            parent_code
                        ) as (
               -- Anchor: start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id as master_id,
                                p_revision  as revision,
                                null        as orig_x_id,
                                null        as orig_selected_code,
                                null        as orig_selection_type,
                                0           as the_level,
                                null        as parent_code
                            from
                                dual
                            union all
               -- Recursive step: get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(oc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(oc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(oc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                oc.the_level + 1                                          as the_level,
                                oc.master_id                                              as parent_code
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                        ), new_cols as (
               -- Get equivalent nodes in the new dictionary version
                            select
                                lar.master_id,
                                lar.latest_revision as revision,
                                o.orig_x_id,
                                o.orig_selected_code,
                                o.orig_selection_type
                            from
                                     old_cols o
                                join gom_collection_prd_last_approved_revision lar on o.master_id = lar.master_id
                                join whodd_c_version                           v on lar.whodd_version = v.short_version
                            where
                                    v.whodd_c_version_id = p_new_version_pk
                                and o.the_level > 0   -- Exclude top-level user collection
                        )
                        select
                            o.orig_x_id,
                            o.orig_selected_code,
                            o.orig_selection_type,
                            gpm1.master_id    as affected_code,
                            o.parent_code,
                            gpm1.master_title as master_title_old,
                            gpm2.master_title as master_title_new
                        from
                                 old_cols o
                            join gom_process_master gpm1 on o.master_id = gpm1.master_id
                                                            and o.revision = gpm1.revision
                            join new_cols           n on o.master_id = n.master_id
                            join gom_process_master gpm2 on n.master_id = gpm2.master_id
                                                            and n.revision = gpm2.revision
                        where
                            gpm1.master_title <> gpm2.master_title
                    ) src;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #13: A Collection in my TC (or member TCs) has been renamed...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #15: A Collection in my TC (or member TCs) has been removed
      -- No instances of removed SDGs from WHODD 2024-09 to 2025-03 (not testable for SDGs)
      -- Counterpart of #18 (member added)
      -- reworked, retested 2025-09-16
        if not v_scenario_15_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #15: A Collection in my TC (or member TCs) has been removed...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.orig_x_id                               as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    15                                          as scenario,
                    'D'                                         as cd_type,
                    src.orig_selection_type                     as selection_type,
                    to_char(src.orig_selected_code)             as selected_code,
                    'COL'                                       as selected_code_type,
                    src.affected_code                           as affected_code,
                    'COL'                                       as affected_code_type,
                    src.parent_code                             as parent_code,
                    'COL'                                       as parent_code_type,
                    'MEMBER_COLLECTION_MASTER_ID'               as field_name,
                    src.affected_code                           as old_value,
                    null                                        as new_value,
                    'Member Collection(s) removed'              as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
            -- MAGICAL NEW QUERY v3
            -- Member Collections and child Collections, cascaded from selection in collection OLD version
                        with old_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Anchor: start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step: get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(oc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(oc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(oc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                oc.the_level + 1                                          as the_level,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select
                            o.orig_x_id,
                            o.orig_selected_code,
                            o.orig_selection_type,
                            o.affected_code,
                            o.parent_code,
                            o.the_level,
                            o.the_path
                        from
                            old_cols o
                        where
                                the_level > 0
                            and not exists (
               -- Same Collection Master ID in NEW version of the collection against NEW dictionary revision
                                select
                                    1
                                from
                                         gom_collection_prd_last_approved_revision lar
                                    join whodd_c_version v on lar.whodd_version = v.short_version
                                where
                                        o.affected_code = lar.master_id
                                    and v.whodd_c_version_id = p_new_version_pk
                            )
                    ) src;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #15: A Collection in my TC (or member TCs) has been removed...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #16: A Collection in my TC (or member TCs) have had member drugs removed.  (Think SDGs losing members across Halo revisions of their Collections)
      -- counterpart to #17
      -- reworked, retested 2025-09-16
        if not v_scenario_16_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #16: Drug Code(s) removed from Colection...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                 as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    16                                          as scenario,
                    'D'                                         as cd_type,
                    src.selection_type                          as selection_type,
                    src.selected_code                           as selected_code,
                    src.selected_code_type                      as selected_code_type,
                    src.affected_code,
                    src.affected_code_type,
                    to_char(src.parent_code)                    as parent_code,
                    'COL'                                       as parent_code_type,
                    'DRUG_CODE'                                 as field_name,
                    src.affected_code                           as old_value,
                    null                                        as new_value,
                    'Drug Code removed from Collection'         as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
            -- MAGICAL NEW QUERY
                        with old_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(oc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(oc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(oc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                oc.the_level + 1                                          as the_level,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        ), old_cols_drugs as (
                            select --X.MASTER_ID, X.WHO_DRUG_CODE
                                o.master_id,
                                o.revision,
                                o.orig_x_id,
                                o.orig_selected_code,
                                o.orig_selection_type,
                                x.who_drug_code as affected_code,
                                x.master_id     as parent_code,
                                o.the_level,
                                o.the_path
                            from
                                     old_cols o
                                join gom_collection_x_prd x on o.master_id = x.master_id
                                                               and o.revision = x.revision
                            where
                                x.who_drug_code is not null
                        ), new_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Get equivalent nodes in the new dictionary version
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(nc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(nc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(nc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                nc.the_level + 1                                          as the_level,
                                nc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     new_cols nc
                                join gom_collection_x_prd                      x on nc.master_id = x.master_id
                                                               and nc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = p_new_version_pk
                            where
                                instr(' / '
                                      || nc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        ), new_cols_drugs as (
                            select
                                x.master_id,
                                x.who_drug_code
                            from
                                     new_cols n
                                join gom_collection_x_prd x on n.master_id = x.master_id
                                                               and n.revision = x.revision
                            where
                                x.who_drug_code is not null
                        )   
            -- Get Drugs lost
            --SELECT OD.MASTER_ID, OD.REVISION, OD.ORIG_X_ID, OD.ORIG_SELECTED_CODE, OD.ORIG_SELECTION_TYPE, OD.AFFECTED_CODE, OD.PARENT_CODE, OD.THE_LEVEL, OD.THE_PATH
                        select
                            od.master_id,
                            od.revision,
                            od.orig_x_id            as gom_collection_x_prd_id,
                            od.orig_selection_type  as selection_type,
                            od.orig_selected_code   as selected_code,
                            'COL'                   as selected_code_type,
                            od.affected_code,
                            'WDC'                   as affected_code_type,
                            to_char(od.parent_code) as parent_code,
                            'COL'                   as parent_code_type,
                            'DRUG_CODE'             as field_name,
                            od.affected_code        as old_value,
                            null                    as new_value,
                            od.the_level,
                            od.the_path
                        from
                            old_cols_drugs od
                        where
                            not exists (
                                select
                                    1
                                from
                                    new_cols_drugs nd
                                where
                                        od.master_id = nd.master_id
                                    and od.affected_code = nd.who_drug_code
                            )
                    ) src;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #16: Drug Code(s) removed from Colection...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #17: A Collection in my TC (or member TCs) have had member drugs added (newly created)
      -- counterpart to #16
      -- reworked, retested 2025-09-16
        if not v_scenario_17_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #17: My Collection (or member TCs) has had new member drugs created under the selected Drug Code...'
            );
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                 as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    17                                          as scenario,
                    'N'                                         as cd_type,
                    src.selection_type                          as selection_type,
                    src.selected_code                           as selected_code,
                    src.selected_code_type                      as selected_code_type,
                    src.affected_code,
                    src.affected_code_type,
                    to_char(src.parent_code)                    as parent_code,
                    'COL'                                       as parent_code_type,
                    'DRUG_CODE'                                 as field_name,
                    src.affected_code                           as old_value,
                    null                                        as new_value,
                    'Drug Code added to Collection'             as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
            -- MAGICAL NEW QUERY
                        with old_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(oc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(oc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(oc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                oc.the_level + 1                                          as the_level,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        ), old_cols_drugs as (
                            select
                                x.master_id,
                                x.who_drug_code
                      --O.MASTER_ID, O.REVISION, O.ORIG_X_ID, O.ORIG_SELECTED_CODE, O.ORIG_SELECTION_TYPE, X.WHO_DRUG_CODE AS AFFECTED_CODE, X.MASTER_ID AS PARENT_CODE, O.THE_LEVEL, O.THE_PATH
                            from
                                     old_cols o
                                join gom_collection_x_prd x on o.master_id = x.master_id
                                                               and o.revision = x.revision
                            where
                                x.who_drug_code is not null
                        ), new_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Get equivalent nodes in the new dictionary version
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(nc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(nc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(nc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                nc.the_level + 1                                          as the_level,
                                nc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     new_cols nc
                                join gom_collection_x_prd                      x on nc.master_id = x.master_id
                                                               and nc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = p_new_version_pk
                            where
                                instr(' / '
                                      || nc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        ), new_cols_drugs as (
                            select --X.MASTER_ID, X.WHO_DRUG_CODE
                                n.master_id,
                                n.revision,
                                n.orig_x_id,
                                n.orig_selected_code,
                                n.orig_selection_type,
                                x.who_drug_code as affected_code,
                                x.master_id     as parent_code,
                                n.the_level,
                                n.the_path
                            from
                                     new_cols n
                                join gom_collection_x_prd x on n.master_id = x.master_id
                                                               and n.revision = x.revision
                            where
                                x.who_drug_code is not null
                        )   
            -- Get Drugs gained
            --SELECT ND.MASTER_ID, ND.REVISION, ND.ORIG_X_ID, ND.ORIG_SELECTED_CODE, ND.ORIG_SELECTION_TYPE, ND.AFFECTED_CODE, ND.PARENT_CODE, ND.THE_LEVEL, ND.THE_PATH
                        select
                            nd.master_id,
                            nd.revision,
                            nd.orig_x_id            as gom_collection_x_prd_id,
                            nd.orig_selection_type  as selection_type,
                            nd.orig_selected_code   as selected_code,
                            'COL'                   as selected_code_type,
                            nd.affected_code,
                            'WDC'                   as affected_code_type,
                            to_char(nd.parent_code) as parent_code,
                            'COL'                   as parent_code_type,
                            'DRUG_CODE'             as field_name,
                            null                    as old_value,
                            nd.affected_code        as new_value,
                            nd.the_level,
                            nd.the_path
                        from
                            new_cols_drugs nd
                        where
                            not exists (
                                select
                                    1
                                from
                                    old_cols_drugs od
                                where
                                        nd.master_id = od.master_id
                                    and nd.affected_code = od.who_drug_code
                            )
                    ) src;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #17: My Collection (or member TCs) has had new member drugs created under the selected Drug Code...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #18: A Collection in my TC (or member TCs) has been added (new member collection)
      -- counterpart to #15 (member removed)
      -- reworked, retested 2025-09-16
        if not v_scenario_18_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #18: A Collection in my TC (or member TCs) has been added (new member collection)...'
            );
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    src.orig_x_id                               as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    18                                          as scenario,
                    'N'                                         as cd_type,
                    src.orig_selection_type                     as selection_type,
                    src.orig_selected_code                      as selected_code,
                    'COL'                                       as selected_code_type,
                    src.affected_code,
                    'COL'                                       as affected_code_type,
                    src.parent_code,
                    'COL'                                       as parent_code_type,
                    'MEMBER_COLLECTION_MASTER_ID'               as field_name,
                    null                                        as old_value,
                    to_char(src.affected_code)                  as new_value,
                    'Member collection added'                   as change_comment,
                    current_timestamp                           as last_modified_date
                from
                    (
            -- MAGICAL NEW QUERY v3
            -- Get collections under old dictionary version 
                        with old_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(oc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(oc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(oc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                oc.the_level + 1                                          as the_level,
                                oc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     old_cols oc
                                join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                               and oc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = v_old_version_pk
                            where
                                instr(' / '
                                      || oc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        ), new_cols (
                            master_id,
                            revision,
                            orig_x_id,
                            orig_selected_code,
                            orig_selection_type,
                            affected_code,
                            parent_code,
                            the_level,
                            the_path
                        ) as (
               -- Get equivalent nodes in the new dictionary version
               -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                            select
                                p_master_id          as master_id,
                                p_revision           as revision,
                                null                 as orig_x_id,
                                null                 as orig_selected_code,
                                null                 as orig_selection_type,
                                null                 as affected_code,
                                null                 as parent_code,
                                0                    as the_level,
                                to_char(p_master_id) as the_path
                            from
                                dual
                            union all
               -- Recursive step get member collections (old dictionary version)
                            select
                                gpm2.master_id                                            as master_id,
                                gpm2.revision                                             as revision,
                                nvl(nc.orig_x_id, x.gom_collection_x_prd_id)              as orig_x_id,   -- Highest level value
                                nvl(nc.orig_selected_code, x.member_collection_master_id) as orig_selected_code,   -- Highest level value
                                nvl(nc.orig_selection_type, x.selection_type)             as orig_selection_type,   -- Highest level value
                                gpm2.master_id                                            as affected_code,
                                x.master_id                                               as parent_code,
                                nc.the_level + 1                                          as the_level,
                                nc.the_path
                                || ' / '
                                || to_char(gpm2.master_id)                                as the_path
                            from
                                     new_cols nc
                                join gom_collection_x_prd                      x on nc.master_id = x.master_id
                                                               and nc.revision = x.revision
                                join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                       and gpm2.revision = lar2.latest_revision
                                join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                           and v2.whodd_c_version_id = p_new_version_pk
                            where
                                instr(' / '
                                      || nc.the_path
                                      || ' / ',
                                      ' / '
                                      || to_char(gpm2.master_id)
                                      || ' / ') = 0   -- NOCYCLE
                        )
                        select
                            n.master_id,
                            n.revision,
                            n.orig_x_id,
                            n.orig_selected_code,
                            n.orig_selection_type,
                            n.affected_code,
                            n.parent_code,
                            n.the_level,
                            n.the_path
                        from
                            new_cols n
                        where
                                n.the_level > 0
                            and not exists (
               -- Same Collection Master ID in OLD version of the collection against OLD dictionary revision
                                select
                                    1
                                from
                                    old_cols o
                                where
                                    o.affected_code = n.affected_code
                            )
                    ) src;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #18: A Collection in my TC (or member TCs) has been added (new member collection)...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #19: A Drug Code in my TC has gained a MED_PROD_ID member (by reassignment of EXISTING products' Drug Code)
      -- counterpart Scenario #9 (for losses)
      -- reworked, retested 2025-09-16
        if not v_scenario_19_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #19: A Drug Code in my TC has gained a MED_PROD_ID member...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                with old_cols (
                    master_id,
                    revision,
                    the_path
                ) as (
            -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                    select
                        p_master_id          as master_id,
                        p_revision           as revision,
                        to_char(p_master_id) as the_path
                    from
                        dual
                    union all
            -- Recursive step get member collections (old dictionary version)
                    select
                        gpm2.master_id             as master_id,
                        gpm2.revision              as revision,
                        oc.the_path
                        || ' / '
                        || to_char(gpm2.master_id) as the_path
                    from
                             old_cols oc
                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                       and oc.revision = x.revision
                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                               and gpm2.revision = lar2.latest_revision
                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                   and v2.whodd_c_version_id = v_old_version_pk
                    where
                        instr(' / '
                              || oc.the_path
                              || ' / ',
                              ' / '
                              || to_char(gpm2.master_id)
                              || ' / ') = 0   -- NOCYCLE
                )
                select
                    halo.seq_gom_collection_x_prd_cd_pk.nextval                 as gom_collection_x_prd_cd_id,
                    x.gom_collection_x_prd_id                                   as gom_collection_x_prd_id,
                    p_master_id                                                 as master_id,
                    p_revision                                                  as revision,
                    v_old_version_pk                                            as whodd_c_old_version_id,
                    p_new_version_pk                                            as whodd_c_new_version_id,
                    19                                                          as scenario,
                    cd.cd_type                                                  as cd_type,
                    x.selection_type                                            as selection_type,
                    x.who_drug_code                                             as selected_code,
                    'WDC'                                                       as selected_code_type,
                    mp.med_prod_id                                              as affected_code,
                    'MPID'                                                      as affected_code_type,
                    to_char(x.master_id)                                        as parent_code,
                    'COL'                                                       as parent_code_type,
                    'MED_PROD_ID'                                               as field_name,
                    null                                                        as old_value,
                    to_char(mp.med_prod_id)                                     as new_value,
                    'Medicinal Product record gained under selected Drug Code.' as change_comment,
                    current_timestamp                                           as last_modified_date
                from
                         old_cols o
                    join gom_collection_x_prd x on o.master_id = x.master_id
                                                   and o.revision = x.revision
                    join whodd_c_med_prod     mp on mp.drug_code_l5 like x.who_drug_code || '%'
                    join whodd_c_med_prod_cd  cd on mp.med_prod_id = cd.med_prod_id
                                                   and cd.whodd_c_old_version_id = v_old_version_pk
                                                   and cd.whodd_c_new_version_id = p_new_version_pk
                where
                    x.who_drug_code is not null
                    and mp.whodd_c_version_id = p_new_version_pk
                    and not exists (
                        select
                            1
                        from
                            whodd_c_med_prod mp2
                        where
                                mp2.med_prod_id = mp.med_prod_id
                            and mp2.drug_code_l3 = mp.drug_code_l3
                            and mp2.whodd_c_version_id = v_old_version_pk
                    );

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #19: A Drug Code in my TC has gained a MED_PROD_ID member...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- Scenario #20: A Drug Code in my TC (or member TCs) has been soft-remapped; the Drug Code is the same - but not in the Replacement table!
      -- Similar to #10 / #12
        if not v_scenario_20_disabled then
            log_debug('DO_COLLECTION_CD', 'Scenario #20: A Drug Code in my TC (or member TCs) has been soft-remapped; the Drug Code is the same - but not in the Replacement table...'
            );
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval                as gom_collection_x_prd_cd_id,
                    src.gom_collection_x_prd_id                                as gom_collection_x_prd_id,
                    p_master_id                                                as master_id,
                    p_revision                                                 as revision,
                    v_old_version_pk                                           as whodd_c_old_version_id,
                    p_new_version_pk                                           as whodd_c_new_version_id,
                    20                                                         as scenario,
                    src.cd_type                                                as cd_type,
                    src.selection_type                                         as selection_type,
                    src.selected_code                                          as selected_code,
                    'WDC'                                                      as selected_code_type,
                    src.selected_code                                          as affected_code,
                    'WDC'                                                      as affected_code_type,
                    to_char(src.parent_code)                                   as parent_code,
                    'COL'                                                      as parent_code_type,
                    'MED_PROD_ID'                                              as field_name,
                    src.med_prod_ids_old                                       as old_value,
                    src.med_prod_ids_new                                       as new_value,
                    to_char(c)
                    || ' Medicinal Product(s) moved under selected Drug Code.' as change_comment,
                    current_timestamp                                          as last_modified_date
                from
                    (
                        select
                            x.gom_collection_x_prd_id       as gom_collection_x_prd_id,
                            max(cd.cd_type)                 as cd_type,   -- Priority to be decided!
                            x.selection_type                as selection_type,
                            x.who_drug_code                 as selected_code,
                            min(cols.master_id)             as parent_code,
                            listagg(distinct mp1.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.med_prod_id
                            )                               as med_prod_ids_old,
                            listagg(distinct mp2.med_prod_id, '; ' on overflow truncate '...') within group(
                            order by
                                mp1.med_prod_id
                            )                               as med_prod_ids_new,
                            count(distinct mp1.med_prod_id) as c
                        from
                                 (
               -- Member Collections and child Collections, cascaded from selection in collection
               -- New Collection expansion block 2025-10-07
                                with old_cols (
                                    master_id,
                                    revision,
                                    the_path
                                ) as (
                  -- Anchor start from the user Collection initial members for CD Master + Revision (old dictionary version)
                                    select
                                        p_master_id          as master_id,
                                        p_revision           as revision,
                                        to_char(p_master_id) as the_path
                                    from
                                        dual
                                    union all
                  -- Recursive step get member collections (old dictionary version)
                                    select
                                        gpm2.master_id             as master_id,
                                        gpm2.revision              as revision,
                                        oc.the_path
                                        || ' / '
                                        || to_char(gpm2.master_id) as the_path
                                    from
                                             old_cols oc
                                        join gom_collection_x_prd                      x on oc.master_id = x.master_id
                                                                       and oc.revision = x.revision
                                        join gom_process_master                        gpm2 on x.member_collection_master_id = gpm2.master_id
                                        join gom_collection_prd_last_approved_revision lar2 on gpm2.master_id = lar2.master_id
                                                                                               and gpm2.revision = lar2.latest_revision
                                        join whodd_c_version                           v2 on lar2.whodd_version = v2.short_version
                                                                   and v2.whodd_c_version_id = v_old_version_pk
                                    where
                                        instr(' / '
                                              || oc.the_path
                                              || ' / ',
                                              ' / '
                                              || to_char(gpm2.master_id)
                                              || ' / ') = 0   -- NOCYCLE
                                )
                                select distinct
                                    c.master_id,
                                    c.revision
                                from
                                    old_cols c
                            ) cols
                            join gom_collection_x_prd x on cols.master_id = x.master_id
                                                           and cols.revision = x.revision
                            join whodd_c_med_prod     mp1 on x.who_drug_code = mp1.drug_code_l3
                                                         and mp1.generic = 'Y'
                                                         and mp1.seq_num2 = '001'
                                                         and mp1.whodd_c_version_id = v_old_version_pk
                            join whodd_c_med_prod     mp2 on mp1.drug_code_l3 = mp2.drug_code_l3
                                                         and mp2.generic = 'Y'
                                                         and mp2.seq_num2 = '001'
                                                         and mp2.whodd_c_version_id = p_new_version_pk
                                                         and mp1.med_prod_id <> mp2.med_prod_id
                            join whodd_c_med_prod_cd  cd on mp2.med_prod_id = cd.med_prod_id
                                                           and mp1.whodd_c_version_id = cd.whodd_c_old_version_id
                                                           and mp2.whodd_c_version_id = cd.whodd_c_new_version_id
                        where
                            cd.cd_type in ( 'N', 'M' )
                            and cd.whodd_c_old_version_id = v_old_version_pk
                            and cd.whodd_c_new_version_id = p_new_version_pk
            --AND    MP2.MED_PROD_ID = 5777648   -- TEST CASE
                            and not exists (
                                select
                                    1
                                from
                                    whodd_c_med_prod_replacement r
                                where
                                        r.med_prod_id_old = mp1.med_prod_id
                                    and r.med_prod_id_new = mp2.med_prod_id
                                    and r.whodd_c_version_id = cd.whodd_c_new_version_id
                            )
                        group by
                            x.gom_collection_x_prd_id,
                            x.selection_type,
                            x.who_drug_code
                    ) src
                where
                    src.c > 0;

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Scenario #20: A Drug Code in my TC (or member TCs) has been soft-remapped; the Drug Code is the same - but not in the Replacement table...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;

      -- N.B. If the above Scenarios have successfully covered everything, then all of the results should be present in GOM_COLLECTION_X_PRD_CD.
      -- Just in case a Scenario has been missed, we can compare as well the flattened output of the OLD collection revision with the NEW.
      -- BUT, this requires the Collections to have already been upversioned and flattened!
      -- Check that the new revision exists - otherwise all of the content will seem to have been lost, and this would be a false alarm.
        if v_new_revision is not null then

         -- Compare flattened output for Drug members lost
            log_debug('DO_COLLECTION_CD', 'Comparing flattened output for Drug members lost...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
         -- Drug members in this Collection revision (old dict version)
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    x.gom_collection_x_prd_id                   as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    null                                        as scenario,
                    'D'                                         as cd_type,
                    x.selection_type                            as selection_type,
                    null                                        as selected_code,   -- TODO?
                    null                                        as selected_code_type,
                    null                                        as affected_code,
                    null                                        as affected_code_type,
                    x.master_id                                 as parent_code,
                    null                                        as parent_code_type,
                    'WHO_DRUG_CODE'                             as field_name,
                    f.who_drug_code                             as old_value,
                    null                                        as new_value,
                    'Member drug lost'                          as change_comment,
                    current_timestamp                           as last_modified_date
                from
                         gom_collection_x_prd x
                    join gom_collection_x_prd_flat f on f.gom_collection_x_prd_id = x.gom_collection_x_prd_id
                where
                        x.master_id = p_master_id
                    and x.revision = p_revision
                    and not exists (
            -- WHO_DRUG_CODEs missing from the new revision dictionary version flattened
                        select
                            1
                        from
                                 gom_process_master gpm2
                            join gom_collection_x_prd      x2 on gpm2.master_id = x2.master_id
                                                            and gpm2.revision = x2.revision
                            join gom_collection_x_prd_flat f2 on x2.gom_collection_x_prd_id = f2.gom_collection_x_prd_id
                        where
                                x2.master_id = x.master_id     -- Same Collection
                            and x2.revision = v_new_revision   -- New Revision for new version of dictionary (calculated at top)
                            and f2.who_drug_code = f.who_drug_code
                            and f2.selection_type = f.selection_type
                    );

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Comparing flattened output for Drug members lost...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');

         -- Compare flattened output for Drug members gained
            log_debug('DO_COLLECTION_CD', 'Comparing flattened output for Drug members gained...');
            insert /*+ APPEND */ into gom_collection_x_prd_cd tgt (
                tgt.gom_collection_x_prd_cd_id,
                tgt.gom_collection_x_prd_id,
                tgt.master_id,
                tgt.revision,
                tgt.whodd_c_old_version_id,
                tgt.whodd_c_new_version_id,
                tgt.scenario,
                tgt.cd_type,
                tgt.selection_type,
                tgt.selected_code,
                tgt.selected_code_type,
                tgt.affected_code,
                tgt.affected_code_type,
                tgt.parent_code,
                tgt.parent_code_type,
                tgt.field_name,
                tgt.old_value,
                tgt.new_value,
                tgt.change_comment,
                tgt.last_modified_date
            )
         -- Find WHO_DRUG_CODEs in the NEW version flattened
                select /*+ ORDERED */
                    halo.seq_gom_collection_x_prd_cd_pk.nextval as gom_collection_x_prd_cd_id,
                    x.gom_collection_x_prd_id                   as gom_collection_x_prd_id,
                    p_master_id                                 as master_id,
                    p_revision                                  as revision,
                    v_old_version_pk                            as whodd_c_old_version_id,
                    p_new_version_pk                            as whodd_c_new_version_id,
                    null                                        as scenario,
                    'N'                                         as cd_type,
                    x.selection_type                            as selection_type,
                    null                                        as selected_code,   -- TODO
                    null                                        as selected_code_type,
                    null                                        as affected_code,
                    null                                        as affected_code_type,
                    x.master_id                                 as parent_code,
                    null                                        as parent_code_type,
                    'WHO_DRUG_CODE'                             as field_name,
                    null                                        as old_value,
                    f.who_drug_code                             as new_value,
                    'Member drug gained'                        as change_comment,
                    current_timestamp                           as last_modified_date
                from
                         gom_collection_x_prd x
                    join gom_collection_x_prd_flat f on f.gom_collection_x_prd_id = x.gom_collection_x_prd_id
                where
                        x.master_id = p_master_id     -- This collection
                    and x.revision = v_new_revision   -- New Revision for new version of dictionary (calculated at top)
                    and not exists (
            -- WHO_DRUG_CODEs missing from the OLD version flattened
                        select
                            1
                        from
                                 gom_process_master gpm2
                            join gom_collection_x_prd      x2 on gpm2.master_id = x2.master_id
                                                            and gpm2.revision = x2.revision
                            join gom_collection_x_prd_flat f2 on x2.gom_collection_x_prd_id = f2.gom_collection_x_prd_id
                        where
                                x2.master_id = x.master_id     -- Same Collection
                            and x2.revision = p_revision   -- Old version of collection
                            and f2.who_drug_code = f.who_drug_code
                            and f2.selection_type = f.selection_type
                    );

            v_row_count := sql%rowcount;
            commit;
            log_info('DO_COLLECTION_CD',
                     'Comparing flattened output for Drug members gained...   ...done!  '
                     || halo_db_util.format_number(v_row_count)
                     || ' records inserted.');
        end if;
      
      
      -- *********************************************** DECODES FOR PERFORMANCE ***********************************************
      
      -- Only needed because the report in the interactive report is too slow!  (RDS)
      
      -- Add decodes for SELECTED_CODE
      
      -- Decode SELECTED_CODE for WHO Drug Code (WDC)
      -- Lookup the generic name in the old WHODD Dictionary version for a Drug Code beginning with the one specified
        log_debug('DO_COLLECTION_CD', 'Precalculating SELECTED_CODE_DECODE for WDC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.selected_code_decode = (
                select
                    min(mp.drug_name)
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like tgt.selected_code || '%'
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
                    and mp.generic = 'Y'
                    and mp.seq_num2 = '001'
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.selected_code is not null
            and tgt.selected_code_type = 'WDC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating SELECTED_CODE_DECODE for WDC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode SELECTED_CODE for ATC Code (ATC)
      -- Lookup the ATC Code in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating SELECTED_CODE_DECODE for ATC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.selected_code_decode = (
                select
                    min(a.atc_text)
                from
                    whodd_c_atc a
                where
                        a.atc_code = tgt.selected_code
                    and a.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.selected_code is not null
            and tgt.selected_code_type = 'ATC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating SELECTED_CODE_DECODE for ATC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode SELECTED_CODE for Halo Collection / Master ID (COL)
      -- Lookup the Master Title from Halo GOM_PROCESS_MASTER, by finding the last approved revision for the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating SELECTED_CODE_DECODE for Collection...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.selected_code_decode = (
                select
                    min(nvl(gpc.child_char255_2, gpm.master_title)) as concatenated_name
                from
                         gom_process_master gpm
                    join gom_process_child                         gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
                    join gom_collection_prd_last_approved_revision lar on gpm.master_id = lar.master_id
                    join whodd_c_version                           v on lar.whodd_version = v.short_version
                where
                        gpm.master_id = case
                                            when validate_conversion(tgt.selected_code as
                                                number
                                            ) = 1 then
                                                to_number(tgt.selected_code)
                                        end
                    and v.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.selected_code is not null
            and tgt.selected_code_type = 'COL';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating SELECTED_CODE_DECODE for Collection...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;

      
      -- Add decodes for PARENT_CODE
      
      -- Decode PARENT_CODE for WHO Drug Code (WDC)
      -- Lookup the generic name in the old WHODD Dictionary version for a Drug Code beginning with the one specified
        log_debug('DO_COLLECTION_CD', 'Precalculating PARENT_CODE_DECODE for WDC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.parent_code_decode = (
                select
                    min(mp.drug_name)
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like tgt.parent_code || '%'
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
                    and mp.generic = 'Y'
                    and mp.seq_num2 = '001'
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.parent_code is not null
            and tgt.parent_code_type = 'WDC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating PARENT_CODE_DECODE for WDC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode PARENT_CODE for ATC Code (ATC)
      -- Lookup the ATC Code in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating PARENT_CODE_DECODE for ATC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.parent_code_decode = (
                select
                    min(a.atc_text)
                from
                    whodd_c_atc a
                where
                        a.atc_code = tgt.parent_code
                    and a.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.parent_code is not null
            and tgt.parent_code_type = 'ATC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating PARENT_CODE_DECODE for ATC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode PARENT_CODE for Halo Collection / Master ID (COL)
      -- Lookup the Master Title from Halo GOM_PROCESS_MASTER, by finding the last approved revision for the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating PARENT_CODE_DECODE for Collection...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.parent_code_decode = (
                select
                    min(nvl(gpc.child_char255_2, gpm.master_title)) as concatenated_name
                from
                         gom_process_master gpm
                    join gom_process_child                         gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
                    join gom_collection_prd_last_approved_revision lar on gpm.master_id = lar.master_id
                    join whodd_c_version                           v on lar.whodd_version = v.short_version
                where
                        gpm.master_id = case
                                            when validate_conversion(tgt.parent_code as
                                                number
                                            ) = 1 then
                                                to_number(tgt.parent_code)
                                        end
                    and v.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.parent_code is not null
            and tgt.parent_code_type = 'COL';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating PARENT_CODE_DECODE for Collection...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;

      
      -- Add decodes for AFFECTED_CODE
      
      -- Decode AFFECTED_CODE for WHO Drug Code (WDC)
      -- Lookup the generic name in the old WHODD Dictionary version for a Drug Code beginning with the one specified
        log_debug('DO_COLLECTION_CD', 'Precalculating AFFECTED_CODE_DECODE for WDC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.affected_code_decode = (
                select
                    min(mp.drug_name)
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like tgt.affected_code || '%'
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
                    and mp.generic = 'Y'
                    and mp.seq_num2 = '001'
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.affected_code is not null
            and tgt.affected_code_type = 'WDC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating AFFECTED_CODE_DECODE for WDC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode AFFECTED_CODE for ATC Code (ATC)
      -- Lookup the ATC Code in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating AFFECTED_CODE_DECODE for ATC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.affected_code_decode = (
                select
                    min(a.atc_text)
                from
                    whodd_c_atc a
                where
                        a.atc_code = tgt.affected_code
                    and a.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.affected_code is not null
            and tgt.affected_code_type = 'ATC';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating AFFECTED_CODE_DECODE for ATC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode AFFECTED_CODE for Halo Collection / Master ID (COL)
      -- Lookup the Master Title from Halo GOM_PROCESS_MASTER, by finding the last approved revision for the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating AFFECTED_CODE_DECODE for Collection...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.affected_code_decode = (
                select
                    min(nvl(gpc.child_char255_2, gpm.master_title)) as concatenated_name
                from
                         gom_process_master gpm
                    join gom_process_child                         gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
                    join gom_collection_prd_last_approved_revision lar on gpm.master_id = lar.master_id
                    join whodd_c_version                           v on lar.whodd_version = v.short_version
                where
                        gpm.master_id = case
                                            when validate_conversion(tgt.affected_code as
                                                number
                                            ) = 1 then
                                                to_number(tgt.affected_code)
                                        end
                    and v.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.affected_code is not null
            and tgt.affected_code_type = 'COL';

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating AFFECTED_CODE_DECODE for Collection...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;

      -- Add decodes for OLD_VALUE
      
      -- Decode OLD_VALUE for WHO Drug Code (WDC)
      -- Lookup the generic name in the old WHODD Dictionary version for a Drug Code beginning with the one specified
        log_debug('DO_COLLECTION_CD', 'Precalculating OLD_VALUE_DECODE for WDC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.old_value_decode = (
                select
                    min(mp.drug_name)
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like tgt.old_value || '%'
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
                    and mp.generic = 'Y'
                    and mp.seq_num2 = '001'
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.old_value is not null
            and tgt.field_name in ( 'WDC', 'WHO_DRUG_CODE' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating OLD_VALUE_DECODE for WDC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode OLD_VALUE for WHO MED_PROD_ID (MED_PROD_ID)
      -- Lookup unique Drug name in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating OLD_VALUE_DECODE for MED_PROD_ID...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.old_value_decode = (
                select
                    mp.drug_name
                from
                    whodd_c_med_prod mp
                where
                        mp.med_prod_id = tgt.old_value
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.old_value is not null
            and tgt.field_name in ( 'MPID', 'MED_PROD_ID' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating OLD_VALUE_DECODE for MED_PROD_ID...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode OLD_VALUE for ATC Code (ATC)
      -- Lookup the ATC Code in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating OLD_VALUE_DECODE for ATC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.old_value_decode = (
                select
                    min(a.atc_text)
                from
                    whodd_c_atc a
                where
                        a.atc_code = tgt.old_value
                    and a.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.old_value is not null
            and tgt.field_name in ( 'ATC', 'ATC_CODE' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating OLD_VALUE_DECODE for ATC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode OLD_VALUE for Halo Collection / Master ID (COL)
      -- Lookup the Master Title from Halo GOM_PROCESS_MASTER, by finding the last approved revision for the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating OLD_VALUE_DECODE for Collection...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.old_value_decode = (
                select
                    min(nvl(gpc.child_char255_2, gpm.master_title)) as concatenated_name
                from
                         gom_process_master gpm
                    join gom_process_child                         gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
                    join gom_collection_prd_last_approved_revision lar on gpm.master_id = lar.master_id
                    join whodd_c_version                           v on lar.whodd_version = v.short_version
                where
                        gpm.master_id = case
                                            when validate_conversion(tgt.old_value as
                                                number
                                            ) = 1 then
                                                to_number(tgt.old_value)
                                        end
                    and v.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.old_value is not null
            and tgt.field_name in ( 'COL', 'MID', 'SDG', 'CDG', 'MASTER_ID',
                                    'MEMBER_COLLECTION_MASTER_ID' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating OLD_VALUE_DECODE for Collection...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;

      -- Add decodes for NEW_VALUE
      
      -- Decode NEW_VALUE for WHO Drug Code (WDC)
      -- Lookup the generic name in the old WHODD Dictionary version for a Drug Code beginning with the one specified
        log_debug('DO_COLLECTION_CD', 'Precalculating NEW_VALUE_DECODE for WDC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.new_value_decode = (
                select
                    min(mp.drug_name)
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like tgt.new_value || '%'
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
                    and mp.generic = 'Y'
                    and mp.seq_num2 = '001'
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.new_value is not null
            and tgt.field_name in ( 'WDC', 'WHO_DRUG_CODE' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating NEW_VALUE_DECODE for WDC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode NEW_VALUE for WHO MED_PROD_ID (MED_PROD_ID)
      -- Lookup unique Drug name in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating OLD_VALUE_DECODE for MED_PROD_ID...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.new_value_decode = (
                select
                    mp.drug_name
                from
                    whodd_c_med_prod mp
                where
                        mp.med_prod_id = tgt.new_value
                    and mp.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.new_value is not null
            and tgt.field_name in ( 'MPID', 'MED_PROD_ID' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating OLD_VALUE_DECODE for MED_PROD_ID...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode NEW_VALUE for ATC Code (ATC)
      -- Lookup the ATC Code in the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating NEW_VALUE_DECODE for ATC...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.new_value_decode = (
                select
                    min(a.atc_text)
                from
                    whodd_c_atc a
                where
                        a.atc_code = tgt.new_value
                    and a.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.new_value is not null
            and tgt.field_name in ( 'ATC', 'ATC_CODE' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating NEW_VALUE_DECODE for ATC...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      
      -- Decode NEW_VALUE for Halo Collection / Master ID (COL)
      -- Lookup the Master Title from Halo GOM_PROCESS_MASTER, by finding the last approved revision for the old WHODD Dictionary version
        log_debug('DO_COLLECTION_CD', 'Precalculating NEW_VALUE_DECODE for Collection...');
        update gom_collection_x_prd_cd tgt
        set
            tgt.new_value_decode = (
                select
                    min(nvl(gpc.child_char255_2, gpm.master_title)) as concatenated_name
                from
                         gom_process_master gpm
                    join gom_process_child                         gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                                                  and gpc.page_id = k_metadata_page_id
                    join gom_collection_prd_last_approved_revision lar on gpm.master_id = lar.master_id
                    join whodd_c_version                           v on lar.whodd_version = v.short_version
                where
                        gpm.master_id = case
                                            when validate_conversion(tgt.new_value as
                                                number
                                            ) = 1 then
                                                to_number(tgt.new_value)
                                        end
                    and v.whodd_c_version_id = tgt.whodd_c_old_version_id
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.new_value is not null
            and tgt.field_name in ( 'COL', 'MID', 'SDG', 'CDG', 'MASTER_ID',
                                    'MEMBER_COLLECTION_MASTER_ID' );

        v_row_count := sql%rowcount;
        log_debug('DO_COLLECTION_CD',
                  'Precalculating NEW_VALUE_DECODE for Collection...   ...done! '
                  || halo_db_util.format_number(v_row_count)
                  || ' rows updated.');
        commit;
      

      -- *********************************************** FINISHED ***********************************************

      -- Record key/value pair to say when IAR was generated
      --GOM_ADD_KEYWORDS
      --GOM_ADD_TAG
      --INSERT INTO GOM_MASTER_METADATA ("ID", MASTER_ID, MASTER_REVISION, CREATE_TIME, DATAELEMENT_NAME, SCORE, SCORE_TYPE, LAST_MODIFIED_DATE)
      --VALUES (GOM_MASTER_METADATA_SEQ.nextVal, p_Master_ID, p_Revision, CURRENT_TIMESTAMP, NULL, NULL, NULL, CURRENT_TIMESTAMP);
        update gom_process_child tgt
        set
            tgt.child_timestamp_2 = current_timestamp
        where
                tgt.child_id = p_master_id
            and tgt.child_revision = p_revision
            and tgt.page_id = k_metadata_page_id;

        commit;
        log_info('DO_COLLECTION_CD',
                 'IAR Invoked for Master_ID='
                 || to_char(p_master_id)
                 || ', Revision='
                 || to_char(p_revision)
                 || ' and p_New_Version_PK='
                 || to_char(p_new_version_pk)
                 || '...   ...IAR complete!');

    end do_collection_cd;

   -- Overload wrapper: This is for the button on the UI
    procedure do_collection_cd (
        p_master_id     in number,
        p_short_version in varchar2,
        p_language_code in varchar2
    ) is

        v_revision    number;
        v_new_version varchar2(20 char) := upper(trim(p_short_version));
        v_lang_code   varchar2(20 char) := upper(trim(p_language_code));
        v_version_id  number;
    begin

      -- Get the Approved revision
        select
            src.revision,
            coalesce(src.language_code, v_lang_code, k_default_language) as language_code
        into
            v_revision,
            v_lang_code
        from
            (
                select
                    gpm.revision,
                    nvl(gpm.local_language_code, gpc.child_char255_10) as language_code
                from
                         gom_process_master gpm
                    join gom_process_child gpc on gpm.master_id = gpc.child_id
                                                  and gpm.revision = gpc.child_revision
                where
                        gpm.master_id = p_master_id
                    and gpm.master_approved_revision = 1
                order by
                    gpm.revision desc
            ) src
        where
            rownum = 1;

      -- Get the Version ID (PK) needed for DO_COLLECTION_CD
        v_version_id := get_version_id(v_new_version, v_lang_code);

      -- Call the Main proc
        do_collection_cd(
            p_master_id      => p_master_id,
            p_revision       => v_revision,
            p_new_version_pk => v_version_id
        );
    end do_collection_cd;
   
   -- Overload wrapper: As above without Language - not needed as it's stored against the collection
    procedure do_collection_cd (
        p_master_id     in number,
        p_short_version in varchar2
    ) is
    begin
      -- Call the wrapper above
        do_collection_cd(
            p_master_id     => p_master_id,
            p_short_version => p_short_version,
            p_language_code => null
        );
    end do_collection_cd;

    procedure do_collections_cd (
        p_old_version_pk in number,
        p_new_version_pk in number
    ) is
    begin
      -- Loop through all collections on the specified version (p_Old_Version_PK)
        for c_col in (
            select
                gpm.master_id,
                gpm.revision
            from
                     gom_process_master gpm
                join gom_process_child gpc on gpm.master_id = gpc.child_id
                                              and gpm.revision = gpc.child_revision
                                              and gpc.page_id = k_metadata_page_id
                join whodd_c_version   v on gpc.child_char255_12 = v.short_version
            where
                    gpm.current_revision = 1
                and nvl(gpm.master_deactivated, 0) = 0
                and v.whodd_c_version_id = p_old_version_pk
                and exists (
            -- Has members
                    select
                        1
                    from
                        gom_collection_x_prd x
                    where
                            x.master_id = gpm.master_id
                        and x.revision = gpm.revision
                )
            order by
                nvl2(gpc.child_timestamp_2, 1, 0),
                gpm.master_id,
                gpm.revision
        ) loop
            do_collection_cd(
                p_master_id      => c_col.master_id,
                p_revision       => c_col.revision,
                p_new_version_pk => p_new_version_pk
            );
        end loop;
    end do_collections_cd;

end whodd_load;
/

