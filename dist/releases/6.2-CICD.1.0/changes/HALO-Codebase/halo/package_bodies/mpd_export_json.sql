-- liquibase formatted sql
-- changeset HALO:1764324794755 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mpd_export_json.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mpd_export_json.sql:null:5e0329148c0caba3a835e64aaed91f5f16fcf47e:create

create or replace package body halo.mpd_export_json as
/******************************************************************************
   NAME:       MPD_EXPORT_JSON
   PURPOSE:    Export of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.4        2024/11/04  lomaxd     29. HLP-5886: Added tags MASTER_TYPE_ID + MASTER_TITLE + MASTER_DESCRIPTION.
   2.3        2024/01/11  lomaxd     28. Fixed SENDER_LOCAL_CODE to be original value in exports.
   2.2        2024/01/10  lomaxd     27. Consistency updates for documentation.
   2.1        2024/01/09  lomaxd     26. All Mastered records should return MASTER_ID + REVISION (agreed with Peter).
   2.01       2023/12/31  lomaxd     25. Fixed all JSON_ARRAYAGG instances for PostGres consumption - return [ ] if array result is empty.
   2.0        2023/12/29  lomaxd     24. Revamp for API Security.  Use single entry point API_PROCESS_REQUEST.  Replaced resume Master ID for resume HALO_CODE for consistency.
   1.932      2023/10/23  lomaxd     23. HLP-6717: ProHalo version uses MODIFIED_DATE as it should be, not as MHRA patch.
   1.931      2023/10/23  lomaxd     22. HLP-6717: Only if target is not nullified too.
   1.93       2023/10/16  lomaxd     21. HLP-6660: Align and make date fields consistent - BUGFIX3! Use HALO_DB_UTIL.GREATEST_TIMESTAMP_IGNORE_NULL instead of GREATEST.
   1.9        2023/10/16  lomaxd     21. HLP-6660: Align and make date fields consistent.
   1.86       2023/09/25  lomaxd     20. Corrected/Renamed MPD_PHARM_FORM_ID to MPD_ST_PHARM_FORM_ID, and HALO_CODE_PHARMFORM to HALO_CODE_PHARM_FORM.
   1.85       2023/08/18  lomaxd     19. Added SUPPRESS_CODING_FLAG
   1.84       2023/07/28  VK         18. HLP-5891: Added last_modified_date to GET_SUB_GROUP_JSON_BY_PK
   1.83       2023/02/26  lomaxd     17. HLP-3190: Remove references to MPD_MP_GROUP.GROUP_NAME.
   1.82       2023/01/19  lomaxd     16. HLP-3179: Added OWNER_ORG_CODE to all entities.
   1.81       2022/08/16  lomaxd     15. Added missing MAH_ORG_CODE to MP.
   1.8        2022/08/15  lomaxd     14. Renamed DEVICES --> DEVICE, and LICENSES -> LICENSE for consistency with Import.
   1.72       2022/08/11  lomaxd     13. Drop HALO_CODE_ADMIN_ROUTE from column MPD_MP_PP_ROA, as part of fixing form issues in Apex.  Also column rename of MPD_ADMIN_ROUTE_ID -> MPD_ST_ADMIN_ROUTE_ID.
   1.71       2022/08/10  lomaxd     12. Fix high level tag name inconsistencies bourne out of aligning documentation.
   1.7        2022/08/09  lomaxd     11. HLP-1881: Bugfix - List APIs for Mastered entities need to check MASTER_LASTCHANGED, or if null then MASTER_CREATETIME.
   1.6        2022/07/26  lomaxd     10. Added missing APIs, Fetch MP Group [list] + Fetch Sci Ing Group [list].  Fixes for Unit testing.
   1.51       2022/07/22  lomaxd     9. Fixed Source lookup in Fetch License.  Renamed COMMENT_PRODUCT -> COMMENT in Fetch MP.
   1.5        2022/07/12  lomaxd     8. Added missing NAME_VARIATION_TYPE_CODE attribute in Get Substance API for CVW
   1.4        2022/07/08  lomaxd     7. Added missing Device Product API
   1.33       2022/07/11  lomaxd     8. HLP-1737: Express empty array for HALO_CODE_SUB_GRP as [ ] instead of null
   1.32       2022/06/06  lomaxd     6. Added ING_COUNT in response of Get_SP
   1.31       2022/05/09  lomaxd     5. Added Substance Preferred Name, at Substance level.
   1.3        2022/04/26  lomaxd     4. Changed Substance Name HALO_CODE_SOURCE from redundant to derived.
   1.2        2021/12/13  lomaxd     3. Made dates consistent everywhere, fixed format.
   1.1        2021/12/10  lomaxd     2. Paginated results from list APIs
   1.0        2021/10/13  lomaxd     1. Created this package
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

    function get_unique_mpid_for_pi (
        p_pi_id in number
    ) return varchar2 is
        v_mpid mpd_mp_mpid.public_mpid%type;
    begin
        log_debug('GET_UNIQUE_MPID_FOR_PI', 'BEGIN p_PI_ID=' || p_pi_id);
        select distinct
            mpid.public_mpid
        into v_mpid
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
            join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
        where
                lnk.mpd_pi_id = p_pi_id
            and lnk.nullified_date is null
            and nvl(gpm_mp.master_deactivated, 0) = 0;

        return v_mpid;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_MPID_FOR_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_mpid_for_pi;

   -- GET_UNIQUE_MPID_FOR_PI - Wrapper which accepts HALO_CODE
    function get_unique_mpid_for_pi (
        p_halo_code in varchar2
    ) return varchar2 is
        v_pi_id  number;
        v_result mpd_mp_mpid.public_mpid%type;
    begin
        log_debug('GET_UNIQUE_MPID_FOR_PI', 'BEGIN p_HALO_CODE="'
                                            || p_halo_code
                                            || '"');
        select
            mpd_pi_id
        into v_pi_id
        from
            mpd_pi pi
        where
            pi.halo_code = upper(trim(p_halo_code));

        v_result := get_unique_mpid_for_pi(p_pi_id => v_pi_id);
        return v_result;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_MPID_FOR_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_mpid_for_pi;

    function get_unique_phpid_for_pi (
        p_pi_id in number
    ) return varchar2 is
        v_phpid mpd_mp_pp_phpid.public_phpid%type;
    begin
        log_debug('GET_UNIQUE_PHPID_FOR_PI', 'BEGIN p_PI_ID=' || p_pi_id);
        select distinct
            phpid.public_phpid
        into v_phpid
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
            join mpd_mp_pp_phpid    phpid on pp.mpd_mp_pp_id = phpid.mpd_mp_pp_id
        where
                lnk.mpd_pi_id = p_pi_id
            and lnk.nullified_date is null
            and nvl(gpm_mp.master_deactivated, 0) = 0;

        return v_phpid;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_PHPID_FOR_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_phpid_for_pi;

   -- GET_UNIQUE_PHPID_FOR_PI - Wrapper which accepts HALO_CODE
    function get_unique_phpid_for_pi (
        p_halo_code in varchar2
    ) return varchar2 is
        v_pi_id  number;
        v_result mpd_mp_pp_phpid.public_phpid%type;
    begin
        log_debug('GET_UNIQUE_PHPID_FOR_PI', 'BEGIN p_HALO_CODE="'
                                             || p_halo_code
                                             || '"');
        select
            mpd_pi_id
        into v_pi_id
        from
            mpd_pi pi
        where
            pi.halo_code = upper(trim(p_halo_code));

        v_result := get_unique_phpid_for_pi(p_pi_id => v_pi_id);
        return v_result;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_PHPID_FOR_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_phpid_for_pi;

    function get_unique_mp_for_mpid (
        p_mpid in varchar2
    ) return number is
        v_mp_id number;
    begin
        log_debug('GET_UNIQUE_MP_FOR_MPID', 'BEGIN p_MPID=' || p_mpid);
        select distinct
            mp.mpd_mp_id
        into v_mp_id
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
            join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
        where
                upper(mpid.public_mpid) = upper(trim(p_mpid))
            and lnk.nullified_date is null
            and nvl(gpm_mp.master_deactivated, 0) = 0;

        return v_mp_id;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_MP_FOR_MPID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_mp_for_mpid;

    function get_unique_pp_for_phpid (
        p_phpid in varchar2
    ) return number is
        v_mp_pp_id number;
    begin
        log_debug('GET_UNIQUE_PP_FOR_PHPID', 'BEGIN p_MPID=' || p_phpid);
        select distinct
            pp.mpd_mp_pp_id
        into v_mp_pp_id
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
            join mpd_mp_pp_phpid    phpid on pp.mpd_mp_pp_id = phpid.mpd_mp_pp_id
        where
                upper(phpid.public_phpid) = upper(trim(p_phpid))
            and lnk.nullified_date is null
            and nvl(gpm_mp.master_deactivated, 0) = 0;

        return v_mp_pp_id;
    exception
        when too_many_rows then
         -- This will happen a lot
            return '<MULTIPLE>';
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNIQUE_PP_FOR_PHPID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unique_pp_for_phpid;

--   FUNCTION GET_UNIQUE_PP_FOR_DEVID (p_DEVID IN VARCHAR2) RETURN NUMBER IS
--
--      v_MP_PP_ID   NUMBER;
--
--   BEGIN
--      LOG_DEBUG('GET_UNIQUE_PP_FOR_DEVID', 'BEGIN p_MPID=' || p_DEVID);
--      
--      SELECT DISTINCT PP.MPD_MP_PP_ID
--      INTO  v_MP_PP_ID
--      FROM  MPD_PI_LINK_MP LNK
--      JOIN  MPD_MP MP ON LNK.MPD_MP_ID = MP.MPD_MP_ID
--      JOIN  MPD_MP_PP PP ON MP.MPD_MP_ID = PP.MPD_MP_ID
--      JOIN  MPD_DEVICE DEV ON PP.MPD_MP_PP_ID = DEV.MPD_MP_PP_ID
--      JOIN  MPD_DEVICE_DEVID DEVID ON DEV.MPD_DEVICE_ID = DEVID.MPD_DEVICE_ID
--      WHERE UPPER(DEVID.DEVICE_NOMENCLATURE_VALUE) = UPPER(TRIM(p_DEVID))
--      AND   LNK.NULLIFIED_DATE IS NULL
--      AND   MP.NULLIFIED_DATE IS NULL
--      AND   MP.REPLACED_DATE IS NULL;
--      
--      RETURN v_MP_PP_ID;
--      
--   EXCEPTION
--      WHEN TOO_MANY_ROWS THEN
--         -- This will happen a lot
--         RETURN '<MULTIPLE>';
--      WHEN NO_DATA_FOUND THEN
--         -- This will happen a lot
--         RETURN NULL;
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_UNIQUE_PP_FOR_DEVID', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--
--         -- Make the caller aware
--         RAISE;   
--   END GET_UNIQUE_PP_FOR_DEVID;

   -- Wrap GET_TEMPLATE_ACK as GET_TEMPLATE_ERROR_ACK, as a reminder!
   -- Decision is; to raise the exception to the caller.  The API level can build the Ack, and then its one single handler to build the error Ack.
    function get_template_error_ack (
        p_status  in varchar2,
        p_code    in varchar2,
        p_message in varchar2
    ) return clob is
    begin
        return halo_messaging.get_template_ack(
            p_status  => p_status,
            p_code    => p_code,
            p_message => p_message
        );
    end get_template_error_ack;

   -- *************************************************** MAIN CODE TO DESCRIBE A SUBSTANCE ***************************************************

   -- GET_SUB_GRP_JSON_BY_PK
    function get_sub_group_json_by_pk (
        p_sub_grp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUB_GROUP_JSON_BY_PK', 'BEGIN p_SUBSTANCE_GROUP_ID=' || p_sub_grp_id);
        select
            json_object(
                'HALO_CODE' value g.halo_code,
                        'MASTER_ID' value g.master_id,
                        'REVISION' value g.revision,
                        'SUBSTANCE_GROUP_NAME' value gpm.master_title,
            --'SUBSTANCE_GROUP_CODE'      VALUE NULL,  -- TODO
                        'SUBSTANCE_GROUP_TYPE_CODE' value mpd_lookups.get_sub_grp_type_code(g.substance_group_type_id),   -- TODO: Replace with SQL
                        'HALO_CODE_BASE_SUBSTANCE' value g.base_substance_halo_code,
                        'SENDER_LOCAL_CODE' value nvl(g.sender_local_code, gpm.source_system_ref),
                        'COMMENT' value g.comment_sub_grp,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
            --'STATUS' VALUE  DECODE(GPM.MASTER_DEACTIVATED, 1, 'Nullified', 'Active'),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CURRENT_REVISION' value
                    case
                        when gpm.current_revision = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'APPROVED_REVISION' value
                    case
                        when nvl(gpm.master_approved_revision, 1) = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(g.last_modified_date, 'rrrr-mm-dd hh24:mi:ss')   -- New
            returning clob)
        into v_result
        from
                 mpd_substance_group g
            join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                             and ( g.revision = gpm.revision ) )
        where
            g.mpd_substance_group_id = p_sub_grp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GROUP_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sub_group_json_by_pk;

   -- GET_1SUB_GROUP_JSON - Wrapper which accepts HALO_CODE
    function get_1sub_group_json (
        p_halo_code in varchar2
    ) return clob is
        v_sg_id  number;
        v_result clob;
    begin
        log_debug('GET_1SUB_GROUP_JSON', 'BEGIN p_HALO_CODE="'
                                         || p_halo_code
                                         || '"');
      
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(mpd_substance_group_id)
        into v_sg_id
        from
                 mpd_substance_group sg
            join gom_process_master gpm on ( ( sg.master_id = gpm.master_id )
                                             and ( sg.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 ) )
        where
            sg.halo_code = upper(trim(p_halo_code));

        v_result := get_sub_group_json_by_pk(p_sub_grp_id => v_sg_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_1SUB_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1sub_group_json;

   -- GET_SUB_GROUP_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchsubstancegroupjson
    function get_sub_group_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUB_GROUP_JSON', 'BEGIN p_HALO_Code_List="'
                                        || p_halo_code_list
                                        || '"');

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SUBSTANCE_GROUPS' value nvl(
                                    json_arrayagg(get_1sub_group_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sub_group_json;

   -- Wrapper to get by Master ID + Revision
    function get_sub_group_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_SUB_GROUP_JSON', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);

      -- Get the Substance Group ID for this Master + Revision (even if nullified)
        select
            g.mpd_substance_group_id
        into v_pk
        from
            mpd_substance_group g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

      -- Pass to above function
        v_result := get_sub_group_json_by_pk(p_sub_grp_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sub_group_json;

   -- GET_SUBSTANCE_NAMES_JSON
    function get_substance_names_json (
        p_substance_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUBSTANCE_NAMES_JSON', 'BEGIN p_SUBSTANCE_ID=' || p_substance_id);

      -- MPD_SUBSTANCE_NAME
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'SUBSTANCE_NAME' value sn.substance_name,
                                'HALO_CODE_SOURCE' value src.halo_code,
                                'LANGUAGE_CODE' value sn.language_code,
                                'SUBSTANCE_NAME_TYPE_CODE' value mpd_lookups.get_sub_name_type_code(sn.substance_name_type_id),   -- TODO: Replace with SQL
                                'DEPRECATED_FLAG' value
                            case sn.deprecated_flag
                                when 1 then
                                    'TRUE'
                                else
                                    'FALSE'
                            end,
                                'SENDER_LOCAL_CODE' value sn.mpd_substance_name_id,
                                'MISSPELLINGS' value nvl(
                            get_substance_name_misspellings_json(p_substance_name_id => sn.mpd_substance_name_id),
                            '[ ]'
                        )
                    format json returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_substance_name sn
            left join mpd_st_source      src on sn.mpd_st_source_id = src.mpd_st_source_id
        where
            sn.mpd_substance_id = p_substance_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_NAMES_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_names_json;

   -- GET_SUBSTANCE_NAME_MISSPELLINGS_JSON
    function get_substance_name_misspellings_json (
        p_substance_name_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUBSTANCE_NAME_MISSPELLINGS_JSON', 'BEGIN p_SUBSTANCE_NAME_ID=' || p_substance_name_id);

      -- MPD_SUBSTANCE_NAME_MISSPELLING
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'MISSPELLING_NAME' value m.misspelling_name,
                        'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_substance s
            join mpd_substance_name             sn on sn.mpd_substance_id = s.mpd_substance_id
            join mpd_substance_name_misspelling m on upper(sn.substance_name) = upper(m.standard_name)
        where
                sn.mpd_substance_name_id = p_substance_name_id
            and s.replaced_date is null
            and s.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_NAME_MISSPELLINGS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_name_misspellings_json;

   -- GET_SUBSTANCE_SUBIDS_JSON
    function get_substance_subids_json (
        p_substance_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUBSTANCE_SUBIDS_JSON', 'BEGIN p_SUBSTANCE_ID=' || p_substance_id);

      -- MPD_SUBSTANCE_SUBID
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'SUBID' value subid.public_subid,
                        'HALO_CODE_SOURCE' value st_src.halo_code,
                        'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_substance s
            join mpd_substance_subid subid on s.mpd_substance_id = subid.mpd_substance_id
            left join mpd_st_source       st_src on subid.mpd_st_source_id = st_src.mpd_st_source_id
        where
            subid.mpd_substance_id = p_substance_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_SUBIDS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_subids_json;

   -- GET_SUB_GRPS_FOR_SUB
    function get_sub_grps_for_sub (
        p_substance_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SUB_GRPS_FOR_SUB', 'BEGIN p_Substance_ID=' || p_substance_id);

      -- Simplified array 2
        select
            nvl(
                json_arrayagg(sg.halo_code returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_substance_group_substance l
            join mpd_substance_group sg on l.mpd_substance_group_id = sg.mpd_substance_group_id
            join gom_process_master  gpm on ( ( sg.master_id = gpm.master_id )
                                             and ( sg.revision = gpm.revision ) )
        where
                l.mpd_substance_id = p_substance_id
            and nvl(gpm.master_deactivated, 0) = 0;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRPS_FOR_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_sub_grps_for_sub;

   -- GET_SUB_PARENT_CODE
    function get_sub_parent_code (
        p_substance_id in number
    ) return varchar2 is
        v_result mpd_substance.halo_code%type;
    begin
        log_debug('GET_SUB_PARENT_CODE', 'BEGIN p_Substance_ID=' || p_substance_id);

      -- Could be many, but hopefully 1
      -- Note that event for non-Variants, the Substances may belong to a group, and thus return their own HALO_CODE
        select distinct
            sg.base_substance_halo_code
        into v_result
        from
                 halo.mpd_substance s
            join halo.mpd_substance_group_substance sgs on s.mpd_substance_id = sgs.mpd_substance_id
            join halo.mpd_substance_group           sg on sgs.mpd_substance_group_id = sg.mpd_substance_group_id
            join halo.gom_process_master            gpm on ( ( sg.master_id = gpm.master_id )
                                                  and ( sg.revision = gpm.revision ) )
        where
                s.mpd_substance_id = p_substance_id
            and nvl(gpm.master_deactivated, 0) = 0;

        return v_result;
    exception
        when no_data_found then
         -- Expected
            null;
            return null;
        when too_many_rows then
         -- Kinda Expected
            null;
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_PARENT_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_sub_parent_code;

   -- GET_SUBSTANCE_JSON_BY_PK
    function get_substance_json_by_pk (
        p_substance_id in number
    ) return clob is
        v_halo_code_parent varchar2(60 char);
        v_result           clob;
    begin
        log_debug('GET_SUBSTANCE_JSON_BY_PK', 'BEGIN p_SUBSTANCE_ID=' || p_substance_id);

      -- Look up the parent Substance code (in case of a Variant)
        v_halo_code_parent := get_sub_parent_code(p_substance_id);  -- Will be NULL if none or many

        select
            json_object(
                'HALO_CODE' value s.halo_code,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'HALO_CODE_SUB_GRP' value nvl(
                    get_sub_grps_for_sub(s.mpd_substance_id),
                    '[ ]'
                )
            format json,  -- List of Substance Groups it belongs to
                        'HALO_CODE_PARENT' value
                    case
                        when upper(s.halo_code) = upper(v_halo_code_parent) then
                            null
                        else
                            v_halo_code_parent
                    end,   -- If parent=self, make null in JSON
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,
                        'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code,
                        'SUBSTANCE_PREFERRED_NAME' value s.substance_preferred_name,
                        'CAS_NUMBER' value s.cas_number,
                        'MOLECULAR_FORMULA' value s.molecular_formula,
                        'CLASSIFICATION' value to_char(s.classification),
                        'CBD' value s.cbd,
                        'DEPRECATED_FLAG' value
                    case s.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'SUBIDS' value nvl(
                    get_substance_subids_json(p_substance_id => s.mpd_substance_id),
                    '[ ]'
                )
            format json,
                        'NAMES' value nvl(
                    get_substance_names_json(p_substance_id => s.mpd_substance_id),
                    '[ ]'
                )
            format json,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(s2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_substance s2
                    where
                        s2.halo_code = s.halo_code
                ),
                        'UPDATED_DATE' value to_char(s.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(s.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(s.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(s.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = s.owner_org_id
                        and o.halo_code is not null
                ),
                        'COMMENT' value s.comment_substance,
                        'SENDER_LOCAL_CODE' value s.mpd_substance_id
            returning clob)
        into v_result
        from
            mpd_substance                 s
            left join vw_lk_mpd_term_type           lk_tt on s.term_type_id = lk_tt.lk_mpd_term_type_id
            left join vw_lk_mpd_name_variation_type lk_nvt on s.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
            left join mpd_st_source                 lk_src on s.mpd_st_source_id = lk_src.mpd_st_source_id
        where
            s.mpd_substance_id = p_substance_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_SUBSTANCE_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_json_by_pk;

   -- GET_1SUBSTANCE_JSON - Wrapper which accepts HALO_CODE
    function get_1substance_json (
        p_halo_code in varchar2
    ) return clob is
        v_sub_id number;
        v_result clob;
    begin
        log_debug('GET_1SUBSTANCE_JSON', 'BEGIN p_HALO_CODE="'
                                         || p_halo_code
                                         || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_substance_id)
        into v_sub_id
        from
            mpd_substance s
        where
                s.halo_code = upper(trim(p_halo_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_substance_json_by_pk(p_substance_id => v_sub_id);
        return v_result;
    end get_1substance_json;

   -- Wrapper to get by a list of Substance HALO Code
   -- API: product/fetchsubstancejson
    function get_substance_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_SUBSTANCE_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SUBSTANCE' value nvl(
                                    json_arrayagg(get_1substance_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_json;

--   FUNCTION GET_SUBSTANCE_BY_NAME (p_Substance_Name_Variation IN VARCHAR2) RETURN VARCHAR2 IS
--
--      v_result_FK          NUMBER;
--      v_result_HALO_CODE   VARCHAR2(60 CHAR);
--
--   BEGIN
--
--      -- 1st try normal PI name
--      v_result_FK := ICSR_CODING.GET_SUBSTANCE_BY_ANY_NAME (p_Substance_Name => p_Substance_Name_Variation, p_Exclude_Suppressed => 0);
--      
--      -- 2nd try misspelling
--      IF v_result_FK IS NULL THEN
--         v_result_FK := ICSR_CODING.GET_SUBSTANCE_BY_MISSPELLING (p_Substance_Name_Variation => p_Substance_Name_Variation, p_Exclude_Suppressed => 0);
--      END IF;
--      
--      -- Get the HALO code
--      v_result_HALO_CODE := MPD_LOOKUPS.GET_SUB_CODE (v_result_FK);   -- TODO: Replace with SQL
--      
--      RETURN v_result_HALO_CODE;
--      
--   END GET_SUBSTANCE_BY_NAME;

   -- Wrapper to get by a list of Substance HALO Code
   -- API: product/fetchsubstancebyname
    function get_substance_by_name_json (
        p_substance_name_variation in varchar2
    ) return clob is

        v_result clob := null;
        v_snv    varchar2(2000 char) := upper(trim(p_substance_name_variation));
    begin
        log_debug('GET_SUBSTANCE_BY_NAME_JSON', 'BEGIN p_Substance_Name_Variation=' || p_substance_name_variation);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SUB_list' value nvl(
                                    json_arrayagg(
                                        json_object(
                                            'HALO_CODE' value src.halo_code,
                                                    'SENDER_LOCAL_CODE' value src.sender_local_code,
                                                    'SUBSTANCE_PREFERRED_NAME' value src.substance_preferred_name,
                                                    'DEPRECATED_FLAG' value src.deprecated_flag,
                                                    'LANGUAGE_CODE' value src.language_code,
                                                    'SUBSTANCE_NAME_TYPE_CODE' value mpd_lookups.get_sub_name_type_code(src.substance_name_type_id
                                                    )   -- TODO: Replace with SQL
                                        )
                                    returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    s.halo_code,
                    s.sender_local_code,
                    s.substance_preferred_name,
                    lk_df.lk_boolean_code deprecated_flag,
                    sn.language_code,
                    sn.substance_name_type_id
                from
                         mpd_substance s
                    join mpd_substance_name sn on s.mpd_substance_id = sn.mpd_substance_id
                    left join vw_lk_boolean_type lk_df on s.deprecated_flag = lk_df.lk_boolean_type_id
                where
                    s.replaced_date is null
                    and s.nullified_date is null
                    and upper(sn.substance_name) = v_snv
                order by
                    sn.substance_name_type_id,
                    nvl(s.deprecated_flag, 0),
                    case sn.language_code
                            when 'EN' then
                                '1'
                            else
                                sn.language_code
                    end
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_BY_NAME_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_substance_by_name_json;

   -- ************************************************* STANDARD TERMINOLOGY *************************************************

   -- GET_ADMIN_ROUTE_JSON_BY_PK
    function get_admin_route_json_by_pk (
        p_admin_route_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ADMIN_ROUTE_JSON_BY_PK', 'BEGIN p_ADMIN_ROUTE_ID=' || p_admin_route_id);
        select
            json_object(
                'HALO_CODE' value a.halo_code,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,
                        'ADMIN_ROUTE_NAME' value a.admin_route_name,
                        'DEPRECATED_FLAG' value
                    case a.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(a2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_st_admin_route a2
                    where
                        a2.halo_code = a.halo_code
                ),
                        'UPDATED_DATE' value to_char(a.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(a.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                        'NULLIFIED_DATE' value to_char(a.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(a.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COMMENT' value a.comment_admroute,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = a.owner_org_id
                        and o.halo_code is not null
                ),
                        'PARENT_ADMIN_ROUTE_CODE' value mpd_lookups.get_admin_route_code(a.parent_st_admin_route_id),   -- TODO: Replace with SQL
                        'SENDER_LOCAL_CODE' value a.mpd_st_admin_route_id
            returning clob)
        into v_result
        from
            mpd_st_admin_route  a
            left join mpd_st_source       lk_src on a.mpd_st_source_id = lk_src.mpd_st_source_id
            left join vw_lk_mpd_term_type lk_tt on a.term_type_id = lk_tt.lk_mpd_term_type_id
        where
            a.mpd_st_admin_route_id = p_admin_route_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_ADMIN_ROUTE_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_admin_route_json_by_pk;

   -- GET_1ADMIN_ROUTE_JSON - Wrapper which accepts HALO_CODE
    function get_1admin_route_json (
        p_halo_code in varchar2
    ) return clob is
        v_admin_route_id number;
        v_result         clob;
    begin
        log_debug('GET_1ADMIN_ROUTE_JSON', 'BEGIN p_HALO_CODE="'
                                           || p_halo_code
                                           || '"');
      
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(mpd_st_admin_route_id)
        into v_admin_route_id
        from
            mpd_st_admin_route s
        where
                s.halo_code = upper(trim(p_halo_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_admin_route_json_by_pk(p_admin_route_id => v_admin_route_id);
        return v_result;
    end get_1admin_route_json;

   -- Wrapper to get by a list of Admin Route HALO Code
   -- API: product/fetchadminroutejson
    function get_admin_route_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_ADMIN_ROUTE_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'ADMIN_ROUTE' value nvl(
                                    json_arrayagg(get_1admin_route_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_admin_route_json;

   -- Get ADMIN_ROUTE list
   -- API: product/fetchadminroutelistjson
    function get_admin_route_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_ADMIN_ROUTE_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'ADMIN_ROUTE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'ADMIN_ROUTE_NAME' value src.admin_route_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(a2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_admin_route a2
                                        where
                                            a2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_admin_route_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    a.mpd_st_admin_route_id,
                    a.halo_code,
                    s.halo_code halo_code_source,
                    a.admin_route_name,
                    a.created_date,
                    a.nullified_date,
                    a.last_modified_date,
                    a.api_modified_date,
                    a.api_last_modified_date,
                    lk_at.lk_mpd_term_type_code,
                    a.sender_local_code
                from
                    mpd_st_admin_route  a
                    left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_term_type lk_at on a.term_type_id = lk_at.lk_mpd_term_type_id
                where
                        a.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and a.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and a.halo_code >= v_resume_halo_code
                    and a.replaced_date is null
                    and a.nullified_date is null
                order by
                    a.halo_code   -- Must match 
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_admin_route_list_json;

   -- Lookup ADMIN_ROUTE by Sender Local Code (return list)
   -- API: product/lookupadminroute
    function lookup_admin_route_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_st_admin_route.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_ADMIN_ROUTE_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'ADMIN_ROUTE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'ADMIN_ROUTE_NAME' value src.admin_route_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(a2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_admin_route a2
                                        where
                                            a2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_admin_route_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            a.mpd_st_admin_route_id,
                            a.halo_code,
                            s.halo_code halo_code_source,
                            lk_at.lk_mpd_term_type_code,
                            a.admin_route_name,
                            a.created_date,
                            a.nullified_date,
                            a.last_modified_date,
                            a.api_modified_date,
                            a.api_last_modified_date,
                            a.sender_local_code,
                            row_number()
                            over(
                                order by
                                    a.halo_code, a.mpd_st_admin_route_id
                            )           match_rank
                        from
                            mpd_st_admin_route  a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk_at on a.term_type_id = lk_at.lk_mpd_term_type_id
                        where
                                nvl(a.sender_local_code, '-1') = coalesce(v_sender_local_code, a.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and a.replaced_date is null
                            and a.nullified_date is null
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_ADMIN_ROUTE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_admin_route_list_json;
  
   -- GET_PHARM_FORM_JSON_BY_PK
    function get_pharm_form_json_by_pk (
        p_pharm_form_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_PHARM_FORM_JSON_BY_PK', 'BEGIN p_PHARM_FORM_ID=' || p_pharm_form_id);
        select
            json_object(
                'HALO_CODE' value pf.halo_code,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,
                        'PHARM_FORM_NAME' value pf.pharm_form_name,
                        'DEPRECATED_FLAG' value
                    case pf.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(pf2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_st_pharm_form pf2
                    where
                        pf2.halo_code = pf.halo_code
                ),
                        'UPDATED_DATE' value to_char(pf.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(pf.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                        'NULLIFIED_DATE' value to_char(pf.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(pf.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COMMENT' value pf.comment_pharmform,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = pf.owner_org_id
                        and o.halo_code is not null
                ),
                        'SENDER_LOCAL_CODE' value pf.mpd_st_pharm_form_id
            returning clob)
        into v_result
        from
            mpd_st_pharm_form   pf
            left join mpd_st_source       lk_src on pf.mpd_st_source_id = lk_src.mpd_st_source_id
            left join vw_lk_mpd_term_type lk_tt on pf.term_type_id = lk_tt.lk_mpd_term_type_id
        where
            pf.mpd_st_pharm_form_id = p_pharm_form_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_PHARM_FORM_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pharm_form_json_by_pk;

   -- GET_1PHARM_FORM_JSON - Wrapper which accepts HALO_CODE
    function get_1pharm_form_json (
        p_halo_code in varchar2
    ) return clob is
        v_pharm_form_id number;
        v_result        clob;
    begin
        log_debug('GET_1PHARM_FORM_JSON', 'BEGIN p_HALO_CODE="'
                                          || p_halo_code
                                          || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_st_pharm_form_id)
        into v_pharm_form_id
        from
            mpd_st_pharm_form s
        where
                s.halo_code = upper(trim(p_halo_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_pharm_form_json_by_pk(p_pharm_form_id => v_pharm_form_id);
        return v_result;
    end get_1pharm_form_json;

   -- Wrapper to get by a list of Pharm Form HALO Code
   -- API: product/fetchpharmformjson
    function get_pharm_form_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_PHARM_FORM_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'PHARM_FORM' value nvl(
                                    json_arrayagg(get_1pharm_form_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pharm_form_json;

   -- Get PHARM_FORM list
   -- API: product/fetchpharmformlistjson
    function get_pharm_form_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_PHARM_FORM_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'PHARM_FORM_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'PHARM_FORM_NAME' value src.pharm_form_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(pf2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_pharm_form pf2
                                        where
                                            pf2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_pharm_form_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    pf.mpd_st_pharm_form_id,
                    pf.halo_code,
                    s.halo_code halo_code_source,
                    pf.pharm_form_name,
                    pf.created_date,
                    pf.nullified_date,
                    pf.sender_local_code,
                    pf.last_modified_date,
                    pf.api_modified_date,
                    pf.api_last_modified_date,
                    lk_at.lk_mpd_term_type_code
                from
                    mpd_st_pharm_form   pf
                    left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_term_type lk_at on pf.term_type_id = lk_at.lk_mpd_term_type_id
                where
                        pf.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and pf.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and pf.halo_code >= v_resume_halo_code
                    and pf.replaced_date is null
                    and pf.nullified_date is null
                order by
                    pf.halo_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pharm_form_list_json;

   -- Lookup PHARM_FORM by Sender Local Code (return list)
   -- API: product/lookuppharmform
    function lookup_pharm_form_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_st_pharm_form.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_PHARM_FORM_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'PHARM_FORM_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'PHARM_FORM_NAME' value src.pharm_form_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(pf2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_pharm_form pf2
                                        where
                                            pf2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_pharm_form_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            pf.mpd_st_pharm_form_id,
                            pf.halo_code,
                            s.halo_code halo_code_source,
                            lk_at.lk_mpd_term_type_code,
                            pf.pharm_form_name,
                            pf.sender_local_code,
                            pf.created_date,
                            pf.nullified_date,
                            pf.last_modified_date,
                            pf.api_modified_date,
                            pf.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    pf.halo_code, pf.mpd_st_pharm_form_id
                            )           match_rank
                        from
                            mpd_st_pharm_form   pf
                            left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk_at on pf.term_type_id = lk_at.lk_mpd_term_type_id
                        where
                                nvl(pf.sender_local_code, '-1') = coalesce(v_sender_local_code, pf.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and pf.replaced_date is null
                            and pf.nullified_date is null
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_PHARM_FORM_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_pharm_form_list_json;
   
   -- GET_ATC_JSON_BY_PK
    function get_atc_json_by_pk (
        p_atc_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ATC_JSON_BY_PK', 'BEGIN p_ATC_ID=' || p_atc_id);
        select
            json_object(
                'ATC_CODE' value a.atc_code,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,
                        'ATC_LEVEL' value a.atc_level,
                        'ATC_DESC' value a.atc_code_desc,
                        'DEPRECATED_FLAG' value
                    case a.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(a2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_st_atc a2
                    where
                        a2.atc_code = a.atc_code
                ),
                        'UPDATED_DATE' value to_char(a.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(a.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                        'NULLIFIED_DATE' value to_char(a.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(a.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COMMENT' value a.comment_atccode,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = a.owner_org_id
                        and o.halo_code is not null
                ),
                        'SENDER_LOCAL_CODE' value a.mpd_st_atc_id
            returning clob)
        into v_result
        from
            mpd_st_atc          a
            left join mpd_st_source       lk_src on a.mpd_st_source_id = lk_src.mpd_st_source_id
            left join vw_lk_mpd_term_type lk_tt on a.term_type_id = lk_tt.lk_mpd_term_type_id
        where
            a.mpd_st_atc_id = p_atc_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_ATC_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_atc_json_by_pk;

   -- GET_1ATC_JSON - Wrapper which accepts ATC_CODE
   -- API: product/fetchatcjson
    function get_1atc_json (
        p_atc_code in varchar2
    ) return clob is
        v_atc_id number;
        v_result clob;
    begin
        log_debug('GET_1ATC_JSON', 'BEGIN p_ATC_CODE="'
                                   || p_atc_code
                                   || '"');
      
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(mpd_st_atc_id)
        into v_atc_id
        from
            mpd_st_atc s
        where
                s.atc_code = upper(trim(p_atc_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_atc_json_by_pk(p_atc_id => v_atc_id);
        return v_result;
    end get_1atc_json;

   -- Wrapper to get by a list of ATC HALO Code
    function get_atc_json (
        p_atc_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_ATC_JSON', 'BEGIN p_ATC_Code_List=' || p_atc_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'ATC' value nvl(
                                    json_arrayagg(get_1atc_json(p_atc_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_atc_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ATC_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_atc_json;

   -- Get ATC list
    function get_atc_list_json (
        p_date_from       in date,
        p_date_to         in date,
        p_resume_atc_code in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_ATC_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_ATC_Code='
                  || to_char(p_resume_atc_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'ATC_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'ATC_CODE' value src.atc_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(a2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_atc a2
                                        where
                                            a2.atc_code = src.atc_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_atc_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    a.mpd_st_atc_id,
                    a.atc_code,
                    s.halo_code as halo_code_source,
                    a.sender_local_code,
                    a.created_date,
                    a.nullified_date,
                    a.last_modified_date,
                    a.api_modified_date,
                    a.api_last_modified_date,
                    lk_at.lk_mpd_term_type_code
                from
                    mpd_st_atc          a
                    left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_term_type lk_at on a.term_type_id = lk_at.lk_mpd_term_type_id
                where
                        a.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and a.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and a.atc_code >= nvl(p_resume_atc_code, '0')
                    and a.replaced_date is null
                    and a.nullified_date is null
                order by
                    a.atc_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ATC_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_atc_list_json;

   -- GET_MFL_JSON_BY_PK
    function get_mfl_json_by_pk (
        p_mfl_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MFL_JSON_BY_PK', 'BEGIN p_MFL_ID=' || p_mfl_id);
        select
            json_object(
                'HALO_CODE' value m.halo_code,
                        'HALO_CODE_SOURCE' value mpd_lookups.get_source_code(m.mpd_st_source_id),   -- TODO: Replace with SQL
                        'COMPANY_NAME' value m.company_name,
                        'DEPARTMENT' value m.department,
                        'BUILDING' value m.building,
                        'STREET' value m.street,
                        'CITY' value m.city,
                        'STATE' value m.state,
                        'POSTCODE' value m.postcode,
                        'COUNTRY_CODE' value m.country_iso2_code,
                        'DEPRECATED_FLAG' value
                    case m.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(m2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_st_mfl m2
                    where
                        m2.halo_code = m.halo_code
                ),
                        'UPDATED_DATE' value to_char(m.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(m.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                        'NULLIFIED_DATE' value to_char(m.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(m.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COMMENT' value m.comment_mfl,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = m.owner_org_id
                        and o.halo_code is not null
                ),
                        'SENDER_LOCAL_CODE' value m.mpd_st_mfl_id
            returning clob)
        into v_result
        from
            mpd_st_mfl m
        where
            m.mpd_st_mfl_id = p_mfl_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_MFL_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfl_json_by_pk;

   -- GET_1MFL_JSON - Wrapper which accepts HALO_CODE
    function get_1mfl_json (
        p_halo_code in varchar2
    ) return clob is
        v_mfl_id number;
        v_result clob;
    begin
        log_debug('GET_1MFL_JSON', 'BEGIN p_HALO_CODE="'
                                   || p_halo_code
                                   || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_st_mfl_id)
        into v_mfl_id
        from
            mpd_st_mfl s
        where
                s.halo_code = upper(trim(p_halo_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_mfl_json_by_pk(p_mfl_id => v_mfl_id);
        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_1MFL_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1mfl_json;

   -- Wrapper to get by a list of MFL HALO Code
   -- API: product/fetchmfljson
    function get_mfl_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_MFL_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'MFL' value nvl(
                                    json_arrayagg(get_1mfl_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFL_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfl_json;

   -- Get GET_MFL_LIST_JSON list
   -- API: product/fetchmfllistjson
    function get_mfl_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_MFL_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MFL_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(m2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_mfl m2
                                        where
                                            m2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_mfl_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    mfl.mpd_st_mfl_id,
                    mfl.halo_code,
                    s.halo_code halo_code_source,
                    mfl.sender_local_code,
                    mfl.created_date,
                    mfl.nullified_date,
                    mfl.last_modified_date,
                    mfl.api_modified_date,
                    mfl.api_last_modified_date
                from
                    mpd_st_mfl    mfl
                    left join mpd_st_source s on mfl.mpd_st_source_id = s.mpd_st_source_id
                where
                        mfl.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and mfl.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and mfl.halo_code >= v_resume_halo_code
                    and mfl.replaced_date is null
                    and mfl.nullified_date is null
                order by
                    mfl.halo_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFL_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfl_list_json;

   -- Lookup MFL by Sender Local Code (return list)
   -- API: product/lookupmfl
    function lookup_mfl_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_st_mfl.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_MFL_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MFL_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(m2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_mfl m2
                                        where
                                            m2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_mfl_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            mfl.mpd_st_mfl_id,
                            mfl.halo_code,
                            s.halo_code halo_code_source,
                            mfl.sender_local_code,
                            mfl.created_date,
                            mfl.nullified_date,
               --LK_AT.LK_MPD_TERM_TYPE_CODE,
                            mfl.last_modified_date,
                            mfl.api_modified_date,
                            mfl.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    mfl.halo_code, mfl.mpd_st_mfl_id
                            )           match_rank
                        from
                            mpd_st_mfl    mfl
                            left join mpd_st_source s on mfl.mpd_st_source_id = s.mpd_st_source_id
                        where
                                nvl(mfl.sender_local_code, '-1') = coalesce(v_sender_local_code, mfl.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and mfl.replaced_date is null
                            and mfl.nullified_date is null
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_MFL_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_mfl_list_json;
   
   -- GET_SOURCE_JSON_BY_PK
    function get_source_json_by_pk (
        p_source_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SOURCE_JSON_BY_PK', 'BEGIN p_SOURCE_ID=' || p_source_id);
        select
            json_object(
                'HALO_CODE' value s.halo_code,
                        'SOURCE_NAME' value s.source_name,
                        'DEPRECATED_FLAG' value
                    case s.deprecated_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'CREATED_DATE' value(
                    select
                        to_char(
                            min(s2.created_date),
                            'rrrr-mm-dd hh24:mi:ss'
                        )
                    from
                        mpd_st_source s2
                    where
                        s2.halo_code = s.halo_code
                ),
                        'UPDATED_DATE' value to_char(s.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MODIFIED_DATE' value to_char(s.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                        'NULLIFIED_DATE' value to_char(s.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(s.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COUNTRY_ISO3_CODE' value s.country_iso2_code,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = s.owner_org_id
                        and o.halo_code is not null
                ),
                        'COMMENT' value s.comment_source,
                        'SENDER_LOCAL_CODE' value s.mpd_st_source_id
            returning clob)
        into v_result
        from
            mpd_st_source s
        where
            s.mpd_st_source_id = p_source_id;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_SOURCE_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_source_json_by_pk;

   -- GET_1SOURCE_JSON - Wrapper which accepts HALO_CODE
    function get_1source_json (
        p_halo_code in varchar2
    ) return clob is
        v_source_id number;
        v_result    clob;
    begin
        log_debug('GET_1SOURCE_JSON', 'BEGIN p_HALO_CODE="'
                                      || p_halo_code
                                      || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_st_source_id)
        into v_source_id
        from
            mpd_st_source s
        where
                s.halo_code = upper(trim(p_halo_code))
            and s.replaced_date is null
            and s.nullified_date is null;

        v_result := get_source_json_by_pk(p_source_id => v_source_id);
        return v_result;
    end get_1source_json;

   -- Wrapper to get by a list of Source HALO Code
   -- API: product/fetchsourcejson
    function get_source_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_SOURCE_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SOURCE' value nvl(
                                    json_arrayagg(get_1source_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_source_json;

   -- Get GET_SOURCE_LIST_JSON list
   -- API: product/fetchsourcelistjson
    function get_source_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_SOURCE_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SOURCE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'SOURCE_NAME' value src.source_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(src2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_source src2
                                        where
                                            src2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_source_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    s.mpd_st_source_id,
                    s.halo_code,
                    s.source_name,
                    s.sender_local_code,
                    s.created_date,
                    s.nullified_date,
                    s.last_modified_date,
                    s.api_modified_date,
                    s.api_last_modified_date
                from
                    mpd_st_source s
                where
                        s.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and s.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and s.halo_code >= v_resume_halo_code
                    and s.replaced_date is null
                    and s.nullified_date is null
                order by
                    s.halo_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_source_list_json;

   -- Lookup SOURCE by Sender Local Code (return list)
   -- API: product/lookupsource
    function lookup_source_list_json (
        p_sender_local_code in varchar2
    ) return clob is
        v_sender_local_code mpd_st_source.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_SOURCE_LIST_JSON',
                  'BEGIN p_Sender_Local_Code=' || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SOURCE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'SOURCE_NAME' value src.source_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(src2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_st_source src2
                                        where
                                            src2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_st_source_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            s.mpd_st_source_id,
                            s.halo_code,
                            s.source_name,
                            s.sender_local_code,
                            s.created_date,
                            s.nullified_date,
                            s.last_modified_date,
                            s.api_modified_date,
                            s.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    s.mpd_st_source_id
                            ) match_rank
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = v_sender_local_code
                            and s.replaced_date is null
                            and s.nullified_date is null
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_SOURCE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_source_list_json;

   -- *************************************************** MAIN CODE TO DESCRIBE A SP ***************************************************

   -- GET_SP_INGS_JSON_BY_PK
    function get_sp_ings_json_by_pk (
        p_sp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SP_INGS_JSON_BY_PK', 'BEGIN p_SP_ID=' || p_sp_id);

      -- MPD_SP_ING
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'HALO_CODE_SUBSTANCE' value ing.halo_code_substance,
                                'INGREDIENT_ROLE_CODE' value mpd_lookups.get_ing_role_code(ing.ingredient_role_id),   -- TODO: Replace with SQL
                                'CONCENTRATION_TYPE_ID' value to_char(ing.concentration_type_id),  -- DECODE NEEDED!
                                'LOW_AMOUNT_NUMER_VALUE' value to_char(ing.low_amount_numer_value),
                                'LOW_AMOUNT_NUMER_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.low_amount_numer_prefix_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_NUMER_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.low_amount_numer_unit_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_DENOM_VALUE' value to_char(ing.low_amount_denom_value),
                                'LOW_AMOUNT_DENOM_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.low_amount_denom_prefix_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_DENOM_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.low_amount_denom_unit_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_NUMER_VALUE' value to_char(ing.high_amount_numer_value),
                                'HIGH_AMOUNT_NUMER_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.high_amount_numer_prefix_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_NUMER_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.high_amount_numer_unit_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_DENOM_VALUE' value to_char(ing.high_amount_denom_value),
                                'HIGH_AMOUNT_DENOM_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.high_amount_denom_prefix_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_DENOM_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.high_amount_denom_unit_id
                                ),   -- TODO: Replace with SQL
                                'SENDER_LOCAL_CODE' value ing.mpd_sp_ing_id
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_sp_ing ing
        where
            mpd_sp_id = p_sp_id;

        return v_result;
    end get_sp_ings_json_by_pk;

   -- GET_SP_JSON_BY_PK
    function get_sp_json_by_pk (
        p_sp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SP_JSON_BY_PK', 'BEGIN p_SP_ID=' || p_sp_id);
        select
            json_object(
                'HALO_CODE' value sp.halo_code,
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,   -- New
                        'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code,
                        'HALO_CODE_PHARMFORM' value sp.halo_code_pharm_form,   -- Column renamed from HALO_CODE_PHARMFORM to HALO_CODE_PHARM_FORM
                        'HALO_CODE_SP_SUBS' value mpd_pi_sp.get_sp_code(sp.mpd_sp_subs_sp_id),
                        'HALO_CODE_SP_SUBS_STR' value mpd_pi_sp.get_sp_code(sp.mpd_sp_subs_str_sp_id),
                        'HALO_CODE_SP_SUBS_PHF' value mpd_pi_sp.get_sp_code(sp.mpd_sp_subs_phf_sp_id),
                        'HALO_CODE_SP_SUBS_STR_PHF' value mpd_pi_sp.get_sp_code(sp.mpd_sp_subs_str_phf_sp_id),
            -- TODO: ADD HALO_CODE_MPS
            -- TODO: ADD HALO_CODE_PIS
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = sp.owner_org_id
                        and o.halo_code is not null
                ),
                        'SCIENTIFIC_CODE' value sp.scientific_code,
                        'SCIENTIFIC_NAME' value sp.scientific_name,
                        'SUBSTANCE_FLAG' value
                    case(nvl2(sp.mpd_substance_id, 1, 0))
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'ING_COUNT' value sp.ing_count,
                        'INGREDIENTS' value nvl(
                    get_sp_ings_json_by_pk(p_sp_id => sp.mpd_sp_id),
                    '[ ]'
                )
            format json,
                        'CREATED_DATE' value to_char(sp.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'UPDATED_DATE' value to_char(
                    nvl(sp.updated_date, sp.created_date),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(sp.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(sp.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(sp.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'SENDER_LOCAL_CODE' value sp.mpd_sp_id
            returning clob)
        into v_result
        from
            mpd_sp                        sp
            left join vw_lk_mpd_product_type        lk_pt on sp.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_term_type           lk_tt on sp.term_type_id = lk_tt.lk_mpd_term_type_id   -- Added to show the TERM_TYPE for SPs
            left join vw_lk_mpd_name_variation_type lk_nvt on sp.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
        where
            sp.mpd_sp_id = p_sp_id;

        return v_result;
    end get_sp_json_by_pk;

   -- Wrapper to get by Product HALO Code
    function get_1sp_json (
        p_halo_code in varchar2
    ) return clob is
        v_sp_id  number;
        v_result clob;
    begin
        log_debug('GET_1SP_JSON', 'BEGIN p_HALO_Code=' || p_halo_code);

      -- Get the MP ID for this HALO Code
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(sp.mpd_sp_id)
        into v_sp_id
        from
            mpd_sp sp
        where
            sp.halo_code = upper(trim(p_halo_code));

      -- Pass to above function
        v_result := get_sp_json_by_pk(p_sp_id => v_sp_id);
        return v_result;
    exception
        when no_data_found then
         -- Don't throw exception to GET_MP_JSON list, otherwise they all fail
            return null;
        when others then
         -- Log Error
            log_error('GET_1SP_JSON',
                      'Get SP For HALO_CODE='
                      || p_halo_code
                      || ', Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1sp_json;

   -- Wrapper to get by a list of Product HALO Code
   -- API: product/fetchspjson
    function get_sp_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_SP_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SPS' value nvl(
                                    json_arrayagg(get_1sp_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sp_json;

   -- Used by GET_PI_JSON_BY_PK + GET_SP_FOR_PI_JSON_BY_PK
    function get_sp_for_pi_list_only_by_pk (
        p_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SP_FOR_PI_LIST_ONLY_BY_PK', 'BEGIN p_PI_ID=' || p_pi_id);
        select
            nvl(
                json_arrayagg(lnk.halo_code_sp returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_sp_link_pi lnk
            join mpd_sp sp on lnk.mpd_sp_id = sp.mpd_sp_id
        where
                lnk.mpd_pi_id = p_pi_id
            and lnk.nullified_date is null
            and sp.nullified_date is null;   -- HLP-6717: Only if target is not nullified too   
        return v_result;
    end get_sp_for_pi_list_only_by_pk;

   -- GET_SP_FOR_PI_JSON_BY_PK
    function get_sp_for_pi_json_by_pk (
        p_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SP_FOR_PI_JSON_BY_PK', 'BEGIN p_PI_ID=' || p_pi_id);

      -- Simplified array 2
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SP_FOR_PI_list' value
                                    json_object(
                                        'HALO_CODE_SP' value nvl(
                                            get_sp_for_pi_list_only_by_pk(p_pi_id => p_pi_id),
                                            '[ ]'
                                        )
                                    format json)
                            returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            dual;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_FOR_PI_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sp_for_pi_json_by_pk;

   -- GET_SP_FOR_PI_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchspforpijson
    function get_sp_for_pi_json (
        p_halo_code in varchar2
    ) return clob is
        v_pi_id  number;
        v_result clob;
    begin
        log_debug('GET_SP_FOR_PI_JSON', 'BEGIN p_HALO_CODE="'
                                        || p_halo_code
                                        || '"');
        select
            mpd_pi_id
        into v_pi_id
        from
            mpd_pi pi
        where
                pi.halo_code = upper(trim(p_halo_code))
            and pi.nullified_date is null;

        v_result := get_sp_for_pi_json_by_pk(p_pi_id => v_pi_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_FOR_PI_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sp_for_pi_json;

   -- Fragment
    function get_sp_for_mp_pp_json_by_pk (
        p_mp_pp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SP_FOR_MP_PP_JSON_BY_PK', 'BEGIN p_MP_PP_ID=' || p_mp_pp_id);

      -- Simplified array
        select
            json_object(
                'HALO_CODE_SP' value nvl(
                    json_arrayagg(lnk.halo_code_sp returning clob),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
            mpd_sp_link_mp_pp lnk
        where
                lnk.mpd_mp_pp_id = p_mp_pp_id
            and lnk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_FOR_MP_PP_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_sp_for_mp_pp_json_by_pk;

   -- GET_SP_FOR_MP_PP_JSON - Wrapper which accepts HALO_CODE
   -- Fragment
    function get_sp_for_mp_pp_json (
        p_halo_code in varchar2
    ) return clob is
        v_mp_pp_id number;
        v_result   clob;
    begin
        log_debug('GET_SP_FOR_MP_PP_JSON', 'BEGIN p_HALO_CODE="'
                                           || p_halo_code
                                           || '"');
        select
            mpd_mp_pp_id
        into v_mp_pp_id
        from
            mpd_mp_pp pp
        where
            pp.halo_code = upper(trim(p_halo_code));

        v_result := get_sp_for_mp_pp_json_by_pk(p_mp_pp_id => v_mp_pp_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_FOR_MP_PP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_sp_for_mp_pp_json;
   
   -- *************************************************** MAIN CODE TO DESCRIBE A PI ***************************************************

   -- GET_PI_FOR_SP_JSON_BY_PK
    function get_pi_for_sp_json_by_pk (
        p_sp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_PI_FOR_SP_JSON_BY_PK', 'BEGIN p_SP_ID=' || p_sp_id);
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'PI_FOR_SP_list' value
                                    json_object(
                                        'HALO_CODE_PI' value nvl(
                                            json_arrayagg(lnk.halo_code_pi returning clob),
                                            '[ ]'
                                        )
                                    format json returning clob)
                                format json
                            returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            mpd_sp_link_pi lnk
        where
                lnk.mpd_sp_id = p_sp_id
            and lnk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_for_sp_json_by_pk;

   -- GET_PI_FOR_SP_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchpiforspjson
    function get_pi_for_sp_json (
        p_halo_code in varchar2
    ) return clob is
        v_sp_id  number;
        v_result clob;
    begin
        log_debug('GET_PI_FOR_SP_JSON', 'BEGIN p_HALO_CODE="'
                                        || p_halo_code
                                        || '"');
        select
            mpd_sp_id
        into v_sp_id
        from
            mpd_sp sp
        where
            sp.halo_code = upper(trim(p_halo_code));

        v_result := get_pi_for_sp_json_by_pk(p_sp_id => v_sp_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_FOR_SP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_for_sp_json;

   -- Used by GET_PI_JSON_BY_PK + GET_MP_FOR_PI_JSON_BY_PK
    function get_mp_for_pi_list_only_by_pk (
        p_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_FOR_PI_LIST_ONLY_BY_PK', 'BEGIN p_PI_ID=' || p_pi_id);
        select /*+ ORDERED LEADING(LNK) */
            nvl(
                json_arrayagg(lnk.halo_code_mp returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm on mp.master_id = gpm.master_id
                                           and mp.revision = gpm.revision
        where
                lnk.mpd_pi_id = p_pi_id
            and lnk.nullified_date is null
            and nvl(gpm.master_deactivated, 0) = 0;   -- HLP-6717: Only if target is not nullified too
        return v_result;
    end get_mp_for_pi_list_only_by_pk;

   -- GET_PI_JSON
    function get_pi_json_by_pk (
        p_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_PI_JSON_BY_PK', 'BEGIN p_PI_ID=' || p_pi_id);
        select
            json_object(
                'HALO_CODE' value pi.halo_code,
                        'HALO_CODE_PARENT' value
                    case
                        when pi.mpd_pi_parent_id is not null then
                            (
                                select
                                    par.halo_code
                                from
                                    mpd_pi par
                                where
                                    par.mpd_pi_id = pi.mpd_pi_parent_id
                            )
                        else
                            null
                    end,
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'TERM_TYPE_CODE' value lk_tt.lk_mpd_term_type_code,
                        'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code,
                        'PRODUCT_NAME_VARIATION' value pi.product_name_variation,
                        'CREATED_DATE' value to_char(pi.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'UPDATED_DATE' value to_char(
                    nvl(pi.updated_date, pi.created_date),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(pi.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(pi.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(pi.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'HIDDEN_FLAG' value
                    case pi.hidden_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'OWNER_ORG_ID' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = pi.owner_org_id
                        and o.halo_code is not null
                ),
                        'SENDER_LOCAL_CODE' value pi.mpd_pi_id,
                        'HALO_CODE_MP' value nvl(
                    get_mp_for_pi_list_only_by_pk(p_pi_id => pi.mpd_pi_id),
                    '[ ]'
                )
            format json,
                        'HALO_CODE_SP' value nvl(
                    get_sp_for_pi_list_only_by_pk(p_pi_id => pi.mpd_pi_id),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
            mpd_pi                        pi
            left join vw_lk_mpd_product_type        lk_pt on pi.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_term_type           lk_tt on pi.term_type_id = lk_tt.lk_mpd_term_type_id
            left join vw_lk_mpd_name_variation_type lk_nvt on pi.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
        where
            pi.mpd_pi_id = p_pi_id;

        return v_result;
    end get_pi_json_by_pk;

   -- GET_1PI_JSON - Wrapper which accepts HALO_CODE
    function get_1pi_json (
        p_halo_code in varchar2
    ) return clob is
        v_pi_id  number;
        v_result clob;
    begin
        log_debug('GET_1PI_JSON', 'BEGIN p_HALO_CODE="'
                                  || p_halo_code
                                  || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_pi_id)
        into v_pi_id
        from
            mpd_pi pi
        where
            pi.halo_code = upper(trim(p_halo_code));

        v_result := get_pi_json_by_pk(p_pi_id => v_pi_id);
        return v_result;
    end get_1pi_json;

   -- Wrapper to get by a list of Product HALO Code
   -- API: product/fetchpijson
    function get_pi_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_PI_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'PIS' value nvl(
                                    json_arrayagg(get_1pi_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_json;

   -- GET_MP_FOR_PI_JSON_BY_PK
    function get_mp_for_pi_json_by_pk (
        p_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_FOR_PI_JSON_BY_PK', 'BEGIN p_PI_ID=' || p_pi_id);
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'MP_FOR_PI_list' value
                                    json_object(
                                        'HALO_CODE_MP' value nvl(
                                            get_mp_for_pi_list_only_by_pk(p_pi_id => p_pi_id),
                                            '[ ]'
                                        )
                                    format json)
                            returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            dual;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_FOR_PI_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_for_pi_json_by_pk;

   -- GET_MP_FOR_PI_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchmpforpi
    function get_mp_for_pi_json (
        p_halo_code in varchar2
    ) return clob is
        v_pi_id  number;
        v_result clob;
    begin
        log_debug('GET_MP_FOR_PI_JSON', 'BEGIN p_HALO_CODE="'
                                        || p_halo_code
                                        || '"');
        select
            mpd_pi_id
        into v_pi_id
        from
            mpd_pi pi
        where
                pi.halo_code = upper(trim(p_halo_code))
            and pi.nullified_date is null;

        v_result := get_mp_for_pi_json_by_pk(p_pi_id => v_pi_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_FOR_PI_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_for_pi_json;
   

   -- GET_PI_FOR_MP_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchpiformp
    function get_pi_for_mp_json (
        p_halo_code in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_PI_FOR_MP_JSON', 'BEGIN p_HALO_CODE_PI="'
                                        || p_halo_code
                                        || '"');

      -- Simplified array
        select /*+ LEADING(MP) */
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'PI_FOR_MP_list' value
                                    json_object(
                                        'HALO_CODE_PI' value nvl(
                                            json_arrayagg(lnk.halo_code_pi returning clob),
                                            '[ ]'
                                        )
                                    format json returning clob)
                                format json
                            returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
                 mpd_mp mp
            join mpd_pi_link_mp     lnk on mp.mpd_mp_id = lnk.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision ) )
        where
                mp.halo_code = upper(trim(p_halo_code))
            and nvl(gpm_mp.master_deactivated, 0) = 0
            and gpm_mp.current_revision = 1
            and lnk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_FOR_MP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_for_mp_json;

--   -- Get PI by Name
--   FUNCTION GET_PI_BY_NAME (p_Product_Name_Variation IN VARCHAR2) RETURN VARCHAR2 IS
--
--      v_result_FK          NUMBER;
--      v_result_HALO_CODE   VARCHAR2(60 CHAR);
--
--   BEGIN
--
--      -- 1st try normal PI name
--      v_result_FK := ICSR_CODING.GET_PI_BY_NAME (p_Product_Name_Variation, MPD_LOOKUPS.k_PRODUCT_TYPE_MP_ID);
--      
--      -- 2nd try misspelling
--      IF v_result_FK IS NULL THEN
--         v_result_FK := ICSR_CODING.GET_PI_BY_MISSPELLING (p_Product_Name_Variation);
--      END IF;
--      
--      -- Get the HALO code
--      v_result_HALO_CODE := MPD_PI_SP.GET_PI_CODE (v_result_FK);
--      
--      RETURN v_result_HALO_CODE;
--      
--   END GET_PI_BY_NAME;

   -- Wrapper to get by a list of PI HALO Code
   -- API: product/fetchpibyname
    function get_pi_by_name_json (
        p_product_name_variation in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_PI_BY_NAME_JSON', 'BEGIN p_Product_Name_Variation=' || p_product_name_variation);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'PI_list' value nvl(
                                    json_arrayagg(
                                        json_object(
                                            'HALO_CODE' value pi.halo_code,
                                            'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code
                                        )
                                    returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            mpd_pi                        pi
            left join vw_lk_mpd_name_variation_type lk_nvt on pi.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
        where
                pi.product_name_variation_display = upper(trim(p_product_name_variation))
            and pi.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_BY_NAME_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_by_name_json;

   -- *************************************************** MAIN CODE TO DESCRIBE A MP ***************************************************

   -- Get GET_MP_MPIDS_JSON
    function get_mp_mpids_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_MPIDS_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- Simplified array
        select
            json_object(
                'MPID' value nvl(
                    json_arrayagg(mpid.public_mpid returning clob),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
            mpd_mp_mpid mpid
        where
            mpid.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_MPIDS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_mpids_json;

   -- Get GET_MP_PREV_DEV_PRD_JSON
    function get_mp_prev_dev_prd_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PREV_DEV_PRD_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP_PREV_DEV_PRD
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'HALO_CODE_SOURCE' value st_src.halo_code,
                        'OTHER_MPDID' value prev_id.other_mpdid,
                        'OTHER_MPDID_TYPE' value prev_id.other_mpdid_type,   -- TODO: NEEDS DECODE
                        'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_mp_prev_dev_prd prev_id
            join mpd_mp        mp on prev_id.mpd_mp_id = mp.mpd_mp_id
            left join mpd_st_source st_src on prev_id.mpd_st_source_id = st_src.mpd_st_source_id
        where
            mp.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PREV_DEV_PRD_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_prev_dev_prd_json;

   -- Get GET_MP_IND_JSON
    function get_mp_ind_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_IND_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP_IND
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'MEDDRA_VERSION' value to_char(ind.meddra_version),
                                'MEDDRA_LEVEL' value to_char(ind.meddra_level),
                                'MEDDRA_CODE' value to_char(ind.meddra_code),
                                'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_mp_ind ind
            join mpd_mp mp on ind.mpd_mp_id = mp.mpd_mp_id
        where
                mp.mpd_mp_id = p_mp_id
            and ind.meddra_code is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_IND_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_ind_json;

   -- Get GET_MP_ATC_JSON
    function get_mp_atc_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_ATC_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- Simplified array
--      SELECT
--         JSON_OBJECT ('ATC_CODE' VALUE
--            JSON_ARRAYAGG (ATC.ATC_CODE RETURNING CLOB)
--               FORMAT JSON
--            RETURNING CLOB
--         )
      -- Should be an array of objects
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'ATC_CODE' value to_char(atc.atc_code),
                                'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_mp_atc atc
            join mpd_mp mp on atc.mpd_mp_id = mp.mpd_mp_id
        where
                mp.mpd_mp_id = p_mp_id
            and atc.atc_code is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_ATC_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_atc_json;

   -- Get GET_MP_PACKAGE_JSON
    function get_mp_package_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PACKAGE_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- GET_MP_PACKAGE
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'PACKAGE_DESCRIPTION' value pkg.package_description,
                        'PCID' value pkg.pcid,
                        'BAID1' value pkg.baid1,
                        'BAID2' value pkg.baid2,
                        'SERIAL_NUMBER' value pkg.serial_number,
                                'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_mp_package pkg
        where
            pkg.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PACKAGE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_package_json;

   -- Get GET_LICENSE_JSON_BY_PK - independent of Medicinal Product
    function get_license_json_by_pk (
        p_mpd_license_pk in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_LICENSE_JSON_BY_PK', 'BEGIN p_MPD_LICENSE_PK=' || p_mpd_license_pk);

      -- MPD_MP_LICENSE
        select /*+ ORDERED */
            json_object(
                'HALO_CODE' value l.halo_code,
                        'MASTER_ID' value l.master_id,
                        'REVISION' value l.revision,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'TITLE' value gpm.master_title,
                        'APPLICATION_NUM' value l.application_num,
                        'APPLICATION_TYPE_CODE' value to_char(l.application_type_id),   -- NEEDS DECODE
                        'APPLICATION_DATE' value to_char(l.application_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'AUTH_COUNTRY_CODE' value l.auth_country_code,
                        'AUTH_DATE' value to_char(l.auth_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'AUTH_NUM' value l.auth_num,
                        'AUTH_PROCEDURE_CODE' value mpd_lookups.get_auth_proc_code(l.auth_procedure_id),   -- TODO: Replace with SQL
                        'AUTH_PROCEDURE' value l.auth_procedure,
                        'AUTH_PROCEDURE_START_DATE' value to_char(l.auth_procedure_start_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'AUTH_PROCEDURE_END_DATE' value to_char(l.auth_procedure_end_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'AUTH_STATUS_CODE' value mpd_lookups.get_auth_status_code(l.auth_status_id),   -- TODO: Replace with SQL
                        'AUTH_JURISDICTION' value l.auth_jurisdiction,
                        'TRADE_NAME' value l.trade_name,
                        'LEGAL_BASIS_CODE' value mpd_lookups.get_legal_basis_code(l.legal_basis_id),   -- TODO: Replace with SQL
                        'VALIDITY_PERIOD_START_DATE' value to_char(l.validity_period_start_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'VALIDITY_PERIOD_END_DATE' value to_char(l.validity_period_end_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'EXCLUSIVITY_START_DATE' value to_char(l.exclusivity_start_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'EXCLUSIVITY_END_DATE' value to_char(l.exclusivity_end_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'FIRST_AUTHORISED_DATE' value to_char(l.first_authorised_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'INTERNATIONAL_BIRTH_DATE' value to_char(l.international_birth_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MAH_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = l.mah_org_id
                        and o.halo_code is not null
                ),
                        'MARKETING_STATUS_CODE' value to_char(l.marketing_status_id),   -- TODO: NEEDS DECODE
                        'MARKETING_START_DATE' value to_char(l.marketing_start_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'MARKETING_STOP_DATE' value to_char(l.marketing_stop_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'RISK_OF_SUPPLY_SHORTAGE_FLAG' value
                    case l.risk_of_supply_shortage_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'RISK_OF_SUPPLY_SHORTAGE_COMMENTS' value l.risk_of_supply_shortage_comments,
                        'WITHDRAWAL_DATE' value to_char(l.withdrawal_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'SENDER_LOCAL_CODE' value l.mpd_mp_license_id,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(l.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COMMENT' value l.comment_license
            returning clob)
        into v_result
        from
                 mpd_mp_license l
            join gom_process_master gpm on l.master_id = gpm.master_id
                                           and l.revision = gpm.revision
            left join mpd_st_source      lk_src on l.mpd_st_source_id = lk_src.mpd_st_source_id
        where
            l.mpd_mp_license_id = p_mpd_license_pk;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LICENSE_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_license_json_by_pk;

   -- Wrapper to get by License HALO Code
    function get_1license_json (
        p_halo_code in varchar2
    ) return clob is
        v_license_pk number;
        v_result     clob;
    begin
        log_debug('GET_1LICENSE_JSON', 'BEGIN p_HALO_Code=' || p_halo_code);

      -- Get the LICENSE ID for this HALO Code
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(l.mpd_mp_license_id)
        into v_license_pk
        from
                 mpd_mp_license l
            join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                             and ( l.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 ) )
        where
            l.halo_code = upper(trim(p_halo_code));

      -- Pass to above function
        v_result := get_license_json_by_pk(p_mpd_license_pk => v_license_pk);
        return v_result;
    exception
        when no_data_found then
         -- Don't throw exception to GET_LICENSE_JSON list, otherwise they all fail
            return null;
        when others then
         -- Log Error
            log_error('GET_1LICENSE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1license_json;

   -- Wrapper to get by Master ID + Revision
    function get_license_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_license_pk number;
        v_result     clob;
    begin
        log_debug('GET_LICENSE_JSON', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Revision='
                                      || p_revision);

      -- Get the LICENSE ID for this Master + Revision (even if nullified)
        select
            l.mpd_mp_license_id
        into v_license_pk
        from
            mpd_mp_license l
        where
                l.master_id = p_master_id
            and l.revision = p_revision;

      -- Pass to above function
        v_result := get_license_json_by_pk(p_mpd_license_pk => v_license_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LICENSE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_license_json;

   -- Wrapper to get by a list of Licenses
   -- API: product/fetchlicensejson
    function get_license_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_LICENSE_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'LICENSE' value nvl(
                                    json_arrayagg(get_1license_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LICENSE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_license_json;

   -- Get License list
   -- API product/fetchlicenselistjson - RENAME
    function get_license_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is

        v_date_from         date := p_date_from;
        v_date_to           date := p_date_to;
        v_approved_rev_only number := nvl(p_approved_revision, 0);
        v_resume_master_id  number;
        v_result            clob := null;
    begin
        log_debug('GET_LICENSE_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Approved_Revision='
                  || to_char(p_approved_revision)
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'LICENSE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'AUTH_COUNTRY_CODE' value src.auth_country_code,
                                            'AUTH_NUM' value src.auth_num,
                     --'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_license_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(L) */
                    l.mpd_mp_license_id,
                    gpm.master_id,
                    gpm.revision,
                    l.halo_code                                     halo_code,
                    s.halo_code                                     halo_code_source,
                    l.auth_country_code,
                    l.auth_num,
                    nvl(l.sender_local_code, gpm.source_system_ref) as sender_local_code,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_modified_date,
                    gpm.api_nullified_date,
                    l.last_modified_date
                from
                         mpd_mp_license l
                    join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                                     and ( l.revision = gpm.revision ) )
                    left join mpd_st_source      s on l.mpd_st_source_id = s.mpd_st_source_id
                where
                        l.last_modified_date >= v_date_from
                    and l.last_modified_date <= v_date_to
                    and l.master_id >= v_resume_master_id
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and gpm.master_deactivated = 0
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LICENSE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_license_list_json;

   -- Lookup LICENSE by Sender Local Code (return list)
   -- API: product/lookuplicense
    function lookup_license_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_mp_license.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_LICENSE_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'LICENSE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'AUTH_COUNTRY_CODE' value src.auth_country_code,
                                            'AUTH_NUM' value src.auth_num,
                     --'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_license_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            l.mpd_mp_license_id,
                            l.master_id,
                            l.revision,
                            l.halo_code,
                            s.halo_code                                     halo_code_source,
                            l.auth_country_code,
                            l.auth_num,
                            nvl(l.sender_local_code, gpm.source_system_ref) as sender_local_code,
                            gpm.master_createtime,
                            gpm.master_lastchanged,
                            gpm.master_deactivated,
                            gpm.current_revision,
                            gpm.master_approved_revision,
                            gpm.api_modified_date,
                            gpm.api_nullified_date,
                            gpm.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    nvl(gpm.master_deactivated, 0),
                                    l.master_id,
                                    l.revision
                            )                                               as match_rank
                        from
                                 mpd_mp_license l
                            join gom_process_master gpm on ( l.master_id = gpm.master_id )
                                                           and ( l.revision = gpm.revision )
                                                           and ( gpm.current_revision = 1 )
                            left join mpd_st_source      s on l.mpd_st_source_id = s.mpd_st_source_id
                        where
                                nvl(l.sender_local_code, '-1') = coalesce(v_sender_local_code, l.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_LICENSE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_license_list_json;

   -- Used by GET_MP_JSON
    function get_mp_licenses_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_LICENSES_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- Get all associated License entities
        select /*+ ORDERED */
            json_object(
                'HALO_CODE_LICENSE' value nvl(
                    json_arrayagg(l.halo_code returning clob),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
                 mpd_mp mp
            join gom_process_master_linked_records x on mp.master_id = x.master_id
                                                        and mp.revision = x.revision
            join mpd_mp_license                    l on x.linked_master_id = l.master_id
            join gom_process_master                gpm_l on l.master_id = gpm_l.master_id
                                             and l.revision = gpm_l.revision
        where
                mp.mpd_mp_id = p_mp_id
            and x.link_type_id = master.k_gpm_lr_lt_child_rec
            and x.reason = master.k_gpm_lr_reason_mp_to_license
            and gpm_l.current_revision = 1;

        return v_result;
    exception
        when others then
         -- Log
            log_error('GET_MP_LICENSES_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_licenses_json;

   -- Independent links fetch
   -- not needed - get links with Product
--   FUNCTION GET_MP_LICENSES_LINKS_JSON (p_MP_ID IN NUMBER) RETURN CLOB IS
--
--      v_halo_code_parent   VARCHAR2(60 CHAR);
--      v_result             CLOB;
--
--   BEGIN
--      LOG_DEBUG('GET_MP_LICENSES_LINKS_JSON', 'BEGIN p_MP_ID=' || p_MP_ID);
--
--      -- Get all associated License entities
--      SELECT /*+ ORDERED */
--         JSON_OBJECT ('HALO_CODE_LICENSE' VALUE
--            NVL(JSON_ARRAYAGG (L.HALO_CODE RETURNING CLOB), '[ ]') FORMAT JSON
--            RETURNING CLOB
--         )
--      INTO      v_result                
--      FROM      MPD_MP MP
--      JOIN      GOM_PROCESS_MASTER_LINKED_RECORDS X ON MP.MASTER_ID = X.MASTER_ID AND MP.REVISION = X.REVISION
--      JOIN      MPD_MP_LICENSE L ON X.LINKED_MASTER_ID = L.MASTER_ID
--      JOIN      GOM_PROCESS_MASTER GPM_L ON L.MASTER_ID = GPM_L.MASTER_ID AND L.REVISION = GPM_L.REVISION 
--      WHERE     MP.MPD_MP_ID = p_MP_ID
--      AND       X.LINK_TYPE_ID = MASTER.k_GPM_LR_LT_CHILD_REC
--      AND       X.REASON = MASTER.k_GPM_LR_REASON_MP_TO_LICENSE
--      AND       GPM_L.CURRENT_REVISION = 1;
--
--      RETURN v_result;
--      
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log
--         LOG_ERROR ('GET_MP_LICENSES_LINKS_JSON', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--
--         -- Make the caller aware
--         RAISE;
--   END GET_MP_LICENSES_LINKS_JSON;

   -- GET_MP_CUSTOM_FIELDS_JSON
    function get_mp_custom_fields_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_CUSTOM_FIELDS_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP_FIELD
        select
         -- Dirty and filthy
            to_clob(
                listagg(replace(
                    json_object(
                        '~FIELD_NAME~' value dataelement_value
                    ),
                    '~FIELD_NAME~',
                    dataelement_name
                ),
                        ','
                        || chr(13) || chr(10)) within group(
                order by
                    dataelement_name
                )
            )
        into v_result
        from
                 mpd_mp mp
            join gom_master_metadata gmm on ( ( mp.master_id = gmm.master_id )
                                              and ( mp.revision = gmm.master_revision ) )
        where
                mp.mpd_mp_id = p_mp_id
            and gmm.score_type = 3;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_CUSTOM_FIELDS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_custom_fields_json;

   -- Get GET_MP_PP_ROA_JSON
    function get_mp_pp_roa_json (
        p_mp_pp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PP_ROA_JSON', 'BEGIN p_MP_PP_ID=' || p_mp_pp_id);

      -- Simplified array
        select
            json_object(
                'HALO_CODE_ADMIN_ROUTE' value nvl(
                    json_arrayagg(lk.halo_code returning clob),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
                 mpd_mp_pp_roa roa
            join mpd_st_admin_route lk on roa.mpd_st_admin_route_id = lk.mpd_st_admin_route_id
        where
            roa.mpd_mp_pp_id = p_mp_pp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PP_ROA_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_pp_roa_json;

   -- Get GET_MP_PP_INGS_JSON
    function get_mp_pp_ings_json (
        p_mp_pp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PP_INGS_JSON', 'BEGIN p_MP_PP_ID=' || p_mp_pp_id);

      -- MPD_MP_PP_ING
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'HALO_CODE_SUBSTANCE' value ing.halo_code_substance,
                                'INGREDIENT_ROLE_CODE' value mpd_lookups.get_ing_role_code(ing.ingredient_role_id),   -- TODO: Replace with SQL
                                'CONCENTRATION_TYPE_ID' value to_char(ing.concentration_type_id),   -- NEEDS DECODE
                                'LOW_AMOUNT_NUMER_VALUE' value to_char(ing.low_amount_numer_value),
                                'LOW_AMOUNT_NUMER_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.low_amount_numer_prefix_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_NUMER_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.low_amount_numer_unit_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_DENOM_VALUE' value to_char(ing.low_amount_denom_value),
                                'LOW_AMOUNT_DENOM_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.low_amount_denom_prefix_id
                                ),   -- TODO: Replace with SQL
                                'LOW_AMOUNT_DENOM_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.low_amount_denom_unit_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_NUMER_VALUE' value to_char(ing.high_amount_numer_value),
                                'HIGH_AMOUNT_NUMER_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.high_amount_numer_prefix_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_NUMER_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.high_amount_numer_unit_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_DENOM_VALUE' value to_char(ing.high_amount_denom_value),
                                'HIGH_AMOUNT_DENOM_PREFIX_CODE' value mpd_lookups.get_concentration_prefix_code(ing.high_amount_denom_prefix_id
                                ),   -- TODO: Replace with SQL
                                'HIGH_AMOUNT_DENOM_UNIT_CODE' value mpd_lookups.get_concentration_unit_code(ing.high_amount_denom_unit_id
                                ),   -- TODO: Replace with SQL
                                'SENDER_LOCAL_CODE' value ing.mpd_mp_pp_ing_id
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_mp_pp_ing ing
        where
            ing.mpd_mp_pp_id = p_mp_pp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PP_INGS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_pp_ings_json;

   -- Get GET_MP_PP_PHPIDS_JSON
    function get_mp_pp_phpids_json (
        p_mp_pp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PP_PHPIDS_JSON', 'BEGIN p_MP_PP_ID=' || p_mp_pp_id);

      -- Simplified array
        select
            json_object(
                'PHPID' value nvl(
                    json_arrayagg(phpid.public_phpid returning clob),
                    '[ ]'
                )
            format json returning clob)
        into v_result
        from
            mpd_mp_pp_phpid phpid
        where
            phpid.mpd_mp_pp_phpid_id = p_mp_pp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PP_PHPIDS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_pp_phpids_json;

   -- Get GET_DEVICE_DEVIDS_JSON
    function get_device_devids_json (
        p_device_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DEVICE_DEVIDS_JSON', 'BEGIN p_MP_PP_ID=' || p_device_id);

      -- MPD_DEVICE_DEVID
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'HALO_CODE_SOURCE' value st_src.halo_code,
                        'DEVICE_NOMENCLATURE_CODE_SYSTEM' value devid.device_nomenclature_code_system,
                        'DEVICE_NOMENCLATURE_VALUE' value devid.device_nomenclature_value,
                        'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_device_devid devid
            left join mpd_st_source    st_src on devid.mpd_st_source_id = st_src.mpd_st_source_id
        where
            devid.mpd_device_id = p_device_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_DEVIDS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_devids_json;

   -- Get GET_DEVICE_BATCHES_JSON
    function get_device_batches_json (
        p_device_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DEVICE_BATCHES_JSON', 'BEGIN p_MP_PP_ID=' || p_device_id);

      -- MPD_DEVICE_DEVID
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'BATCH_NUM' value b.batch_num,
                                'EXPIRATION_DATE' value to_char(b.expiration_date, 'rrrr-mm-dd hh24:mi:ss'),
                                'SENDER_LOCAL_CODE' value rownum
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_device_batch b
        where
            b.mpd_device_id = p_device_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_BATCHES_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_batches_json;

   -- Get GET_DEVICE_JSON
    function get_device_json_by_pk (
        p_device_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DEVICE_JSON_BY_PK', 'BEGIN p_Device_ID=' || p_device_id);

      -- MPD_DEVICE - fields checked 2022/07/11
        select /*+ ORDERED LEADING(D) */
            json_object(
                'HALO_CODE' value d.halo_code,
                        'MASTER_ID' value d.master_id,
                        'REVISION' value d.revision,
                        'HALO_CODE_SOURCE' value lk_src.halo_code,
                        'HALO_CODE_PI' value pi.halo_code,
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'AUTH_TYPE_CODE' value lk_at.lk_mpd_auth_type_code,
                        'DEVICE_TYPE_ID' value to_char(d.device_type_id),   -- NEEDS DECODE
                        'DEVICE_TYPE_CODE' value d.device_type_code,
                        'DEVICE_TYPE_DESC' value d.device_type_desc,
                        'DEVICE_SUB_TYPE_ID' value to_char(d.device_sub_type_id),   -- NEEDS DECODE
                        'DEVICE_SUB_TYPE_CODE' value d.device_sub_type_code,
                        'DEVICE_SUB_TYPE_DESC' value d.device_sub_type_desc,
                        'DEVICE_IDENTIFIER' value d.device_identifier,
                        'UDI' value d.udi,
                        'MODEL_NUM' value d.model_num,
                        'LISTING_NUM' value d.listing_num,
                        'TRADEMARK_NAME' value d.trademark_name,
                        'TITLE' value nvl(gpm.master_title, d.trademark_name),         -- Now Product Full Presentation Name
            --'DESCRIPTION'                       VALUE NVL(GPM.MASTER_DESCRIPTION, NVL(D.TRADEMARK_NAME, GPM.MASTER_TITLE) || ' ' || D.MODEL_NUM),   -- Now Device Description
                        'REGISTRATION_STATUS_CODE' value d.registration_status_id,   -- NEEDS DECODE
                        'DEVICE_RISK_CLASSIFICATION_CODE' value to_char(d.device_risk_classification_id),   -- NEEDS DECODE
                        'QUANTITY_PER_PKG' value to_char(d.quantity_per_pkg),
                        'DEV_USAGE_COUNT' value to_char(d.dev_usage_count),
                        'AVAILABILITY' value d.availability,
                        'DATE_RETURNED_TO_MFR' value to_char(d.date_returned_to_mfr, 'rrrr-mm-dd hh24:mi:ss'),
                        'MEASURING_FLAG' value lk_bool_mf.lk_boolean_code,
                        'ACTIVE_FLAG' value lk_bool_af.lk_boolean_code,
                        'CUSTOM_MADE_FLAG' value lk_bool_cmf.lk_boolean_code,
                        'IMPLANTABLE_FLAG' value
                    case d.implantable_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'SUPPRESS_CODING_FLAG' value
                    case d.suppress_coding_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'STERILITY_INDICATOR_FLAG' value lk_bool_sif.lk_boolean_code,
                        'STERILISATION_REQ_FLAG' value lk_bool_srf.lk_boolean_code,
                        'STERILISATION_METHOD' value d.sterilisation_method,   -- Free text = not coded
                        'MFR_ORG_CODE' value nvl2(d.mah_org_id,
                                                  'ORG' || to_char(d.mah_org_id),
                                                  null),
                        'COMMENT' value d.comment_device,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                             gom_orgentities o
                        join gom_process_master gpm on((o.orgentities_id = gpm.master_id)
                                                       and(o.revision = gpm.revision))
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(d.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
            -- Child sections                   
                        'DEVIDS' value nvl(
                    get_device_devids_json(d.mpd_device_id),
                    '[ ]'
                )
            format json,
                        'BATCHES' value nvl(
                    get_device_batches_json(d.mpd_device_id),
                    '[ ]'
                )
            format json,
                        'SENDER_LOCAL_CODE' value d.mpd_device_id
            returning clob)
        into v_result
        from
                 mpd_device d
            join gom_process_master     gpm on ( ( d.master_id = gpm.master_id )
                                             and ( d.revision = gpm.revision ) )
            left join mpd_st_source          lk_src on d.mpd_st_source_id = lk_src.mpd_st_source_id
            left join mpd_pi                 pi on d.mpd_pi_id = pi.mpd_pi_id
            left join vw_lk_mpd_product_type lk_pt on d.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_auth_type    lk_at on d.auth_type_id = lk_at.lk_mpd_auth_type_id
            left join vw_lk_boolean_type     lk_bool_mf on d.measuring_flag = lk_bool_mf.lk_boolean_type_id
            left join vw_lk_boolean_type     lk_bool_af on d.active_flag = lk_bool_af.lk_boolean_type_id
            left join vw_lk_boolean_type     lk_bool_cmf on d.custom_made_flag = lk_bool_cmf.lk_boolean_type_id
            left join vw_lk_boolean_type     lk_bool_sif on d.sterility_indicator_flag = lk_bool_sif.lk_boolean_type_id
            left join vw_lk_boolean_type     lk_bool_srf on d.sterilisation_req_flag = lk_bool_srf.lk_boolean_type_id
            left join mpd_st_source          st_src on d.mpd_st_source_id = st_src.mpd_st_source_id
        where
            d.mpd_device_id = p_device_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_json_by_pk;

   -- GET_1DEVICE_JSON - Wrapper which accepts HALO_CODE
    function get_1device_json (
        p_halo_code in varchar2
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_1DEVICE_JSON', 'BEGIN p_HALO_CODE="'
                                      || p_halo_code
                                      || '"');
      
      -- Get the Device ID for this HALO Code
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(dev.mpd_device_id)
        into v_pk
        from
                 mpd_device dev
            join gom_process_master gpm_dev on ( ( dev.master_id = gpm_dev.master_id )
                                                 and ( dev.revision = gpm_dev.revision )
                                                 and ( gpm_dev.current_revision = 1 ) )
        where
            dev.halo_code = upper(trim(p_halo_code));

      -- Pass to above function
        v_result := get_device_json_by_pk(p_device_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_1DEVICE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1device_json;

   -- GET_DEVICE_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchdevicejson
    function get_device_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DEVICE_JSON', 'BEGIN p_HALO_Code_List="'
                                     || p_halo_code_list
                                     || '"');

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'DEVICE' value nvl(
                                    json_arrayagg(get_1device_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_json;

   -- Wrapper to get by Master ID + Revision
    function get_device_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_DEVICE_JSON', 'BEGIN p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision);

      -- Get the Device ID for this Master + Revision (even if nullified)
        select
            d.mpd_device_id
        into v_pk
        from
            mpd_device d
        where
                d.master_id = p_master_id
            and d.revision = p_revision;

      -- Pass to above function
        v_result := get_device_json_by_pk(p_device_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_json;

   -- Get MP list
   -- API: product/fetchdevicelistjson - RENAME
    function get_device_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is
        v_date_from         date;
        v_date_to           date;
        v_approved_rev_only number;
        v_resume_master_id  number;
        v_result            clob;
    begin
        log_debug('GET_DEVICE_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Approved_Revision='
                  || to_char(p_approved_revision)
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_approved_rev_only := nvl(p_approved_revision, 0);
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'DEVICE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value s.halo_code,
                                            'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                                            'AUTH_TYPE_CODE' value lk_at.lk_mpd_auth_type_code,
                                            'TRADEMARK_NAME' value src.trademark_name,
                     --'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_device_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(D) */
                    d.master_id,
                    d.revision,
                    d.mpd_device_id,
                    d.halo_code,
                    d.trademark_name,
                    d.product_type_id,
                    d.mpd_st_source_id,
                    d.auth_type_id,
                    nvl(d.sender_local_code, gpm.source_system_ref) as sender_local_code,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_nullified_date,
                    gpm.api_modified_date,
                    d.last_modified_date
                from
                         mpd_device d
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision ) )
                where
                        d.last_modified_date >= v_date_from
                    and d.last_modified_date <= v_date_to
                    and d.master_id >= v_resume_master_id
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and gpm.master_deactivated = 0
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            )                      src
            left join mpd_st_source          s on src.mpd_st_source_id = s.mpd_st_source_id
            left join vw_lk_mpd_auth_type    lk_at on src.auth_type_id = lk_at.lk_mpd_auth_type_id
            left join vw_lk_mpd_product_type lk_pt on src.product_type_id = lk_pt.lk_mpd_product_type_id
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_list_json;

   -- Lookup DEVICE by Sender Local Code (return list)
   -- API: product/lookupdevice
    function lookup_device_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_device.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_DEVICE_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'DEVICE_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'PRODUCT_TYPE_CODE' value src.lk_mpd_product_type_code,
                                            'AUTH_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'TRADEMARK_NAME' value src.trademark_name,
                     -- 'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_device_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            d.mpd_device_id,
                            d.master_id,
                            d.revision,
                            d.halo_code,
                            s.halo_code                                     halo_code_source,
                            lk_pt.lk_mpd_product_type_code,
                            lk_at.lk_mpd_term_type_code,
                            d.trademark_name,
                            nvl(d.sender_local_code, gpm.source_system_ref) as sender_local_code,
                            gpm.master_createtime,
                            gpm.master_lastchanged,
                            gpm.master_deactivated,
                            gpm.current_revision,
                            gpm.master_approved_revision,
                            gpm.api_modified_date,
                            gpm.api_nullified_date,
                            gpm.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    nvl(gpm.master_deactivated, 0),
                                    d.master_id,
                                    d.revision
                            )                                               as match_rank
                        from
                                 mpd_device d
                            join gom_process_master     gpm on d.master_id = gpm.master_id
                                                           and d.revision = gpm.revision
                            left join mpd_st_source          s on d.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_product_type lk_pt on d.product_type_id = lk_pt.lk_mpd_product_type_id
                            left join vw_lk_mpd_term_type    lk_at on d.auth_type_id = lk_at.lk_mpd_term_type_id
                        where
                                nvl(d.sender_local_code, '-1') = coalesce(v_sender_local_code, d.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and gpm.current_revision = 1
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_DEVICE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_device_list_json;

   -- GET_MP_PP_JSON
    function get_mp_pp_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_PP_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'HALO_CODE' value pp.halo_code,
                                'HALO_CODE_PHARM_FORM' value pp.halo_code_pharm_form,
                                'UNIT_OF_PRESENTATION' value pp.unit_of_presentation,
                                'PHPIDS' value get_mp_pp_phpids_json(p_mp_pp_id => pp.mpd_mp_pp_id)
                    format json,   -- [] done inside
                                'ROAS' value nvl(
                            get_mp_pp_roa_json(p_mp_pp_id => pp.mpd_mp_pp_id),
                            '[ ]'
                        )
                    format json,
                                'INGREDIENTS' value nvl(
                            get_mp_pp_ings_json(p_mp_pp_id => pp.mpd_mp_pp_id),
                            '[ ]'
                        )
                    format json,
                                'SPS' value nvl(
                            get_sp_for_mp_pp_json_by_pk(p_mp_pp_id => pp.mpd_mp_pp_id),
                            '[ ]'
                        )
                    format json,
                                'SENDER_LOCAL_CODE' value pp.mpd_mp_pp_id
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_mp_pp pp
        where
            pp.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_PP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_pp_json;

   -- Get GET_MP_NAMES_JSON
    function get_mp_names_json (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_NAMES_JSON', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP_NAME
        select
            nvl(
                json_arrayagg(
                    json_object(
                        'NAME_VARIATION' value mpn.name_variation,
                        'LANGUAGE_CODE' value mpn.language_code,
                        'HALO_CODE_SOURCE' value st_src.halo_code,
                        'SENDER_LOCAL_CODE' value mp.sender_local_code
                    returning clob)
                returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_mp_name mpn
            join mpd_mp        mp on mpn.mpd_mp_id = mp.mpd_mp_id
            left join mpd_st_source st_src on mpn.mpd_st_source_id = st_src.mpd_st_source_id
        where
            mp.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_NAMES_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_names_json;

   -- Get GET_MP_JSON
    function get_mp_json_by_pk (
        p_mp_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_JSON_BY_PK', 'BEGIN p_MP_ID=' || p_mp_id);

      -- MPD_MP
        select /*+ ORDERED */
            json_object(
                'HALO_CODE' value mp.halo_code,
                        'MASTER_ID' value mp.master_id,
                        'REVISION' value mp.revision,
            --'REVISION_DATE'              VALUE TO_CHAR(GPM.MASTER_CREATETIME, 'rrrr-mm-dd hh24:mi:ss'),  -- Superseded by CREATED_DATE
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'MASTER_TYPE_ID' value gpm.master_type,
                        'AUTH_TYPE_CODE' value lk_at.lk_mpd_auth_type_code,
                        'HALO_CODE_SOURCE' value st_src.halo_code,
                        'HALO_CODE_PI' value pi.halo_code,
            -- TODO: ADD HALO_CODE_PIS
            -- TODO: ADD HALO_CODE_SPS
                        'HALO_CODE_MFL' value mp.halo_code_mfl,
                        'INFO_DATE' value to_char(mp.info_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'PRODUCT_CODE' value mp.product_code,
                        'FULL_NAME' value gpm.master_title,
                        'INVENTED_NAME_PART' value mp.invented_name_part,
                        'SCIENTIFIC_NAME_PART' value mp.scientific_name_part,
                        'STRENGTH_PART' value mp.strength_part,
                        'PHARM_FORM_PART' value mp.pharm_form_part,
                        'FORMULATION_PART' value mp.formulation_part,
                        'INTENDED_USE_PART' value mp.intended_use_part,
                        'TARGET_POP_PART' value mp.target_pop_part,
                        'CONTAINER_PACK_PART' value mp.container_pack_part,
                        'DEVICE_PART' value mp.device_part,
                        'TRADEMARK_NAME_PART' value mp.trademark_name_part,
                        'TIME_PERIOD_PART' value mp.time_period_part,
                        'FLAVOUR_PART' value mp.flavour_part,
                        'DELIMITER_PART' value mp.delimiter_part,
                        'PRODUCT_OTHER_NAME' value mp.product_other_name,
                        'PRODUCT_SHORT_NAME' value mp.product_short_name,
                        'PRODUCT_GENERIC_NAME' value mp.product_generic_name,
                        'PRODUCT_COMPANY_NAME' value mp.product_company_name,
                        'ORPHAN_DESIGNATION_FLAG' value lk_bool_od.lk_boolean_code,
                        'ORPHAN_INDICATION_TYPE' value to_char(mp.orphan_indication_type),
                        'ORPHAN_PROCEDURE_NUM' value to_char(mp.orphan_procedure_num),
                        'ORPHAN_AUTH_STATUS' value to_char(mp.orphan_auth_status),
                        'ORPHAN_AUTH_DATE' value to_char(mp.orphan_auth_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'ORPHAN_DESIGNATION_NUM' value to_char(mp.orphan_designation_num),
                        'COMMENT' value mp.comment_product,
                        'EFFECTIVE_DATE' value to_char(mp.effective_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'ADDITIONAL_MONITORING' value
                    case mp.additional_monitoring
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,  -- AKA BLACK TRIANGLE
                        'SUPPRESS_CODING_FLAG' value
                    case mp.suppress_coding_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'SPECIAL_MEASURES' value to_char(mp.special_measures),
                        'PAEDIATRIC_USE_FLAG' value lk_bool_pu.lk_boolean_code,
                        'MAH_ORG_CODE' value nvl2(mp.mah_org_id,
                                                  'ORG' || to_char(mp.mah_org_id),
                                                  null),
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(mp.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'COUNTRY_ISO2_CODE' value mp.country_iso2_code,
            -- Child sections
                        'NAMES' value nvl(
                    get_mp_names_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MPIDS' value nvl(
                    get_mp_mpids_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'PREV_DEV_PRDS' value nvl(
                    get_mp_prev_dev_prd_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_INDS' value nvl(
                    get_mp_ind_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_ATC' value nvl(
                    get_mp_atc_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_PACKAGES' value nvl(
                    get_mp_package_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_LICENSES' value nvl(
                    get_mp_licenses_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_CUSTOM_FIELDS' value nvl(
                    get_mp_custom_fields_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'MP_PPS' value nvl(
                    get_mp_pp_json(p_mp_id => mp.mpd_mp_id),
                    '[ ]'
                )
            format json,
                        'SENDER_LOCAL_CODE' value mp.mpd_mp_id
            returning clob)
        into v_result
        from
                 mpd_mp mp
            join gom_process_master     gpm on ( ( mp.master_id = gpm.master_id )
                                             and ( mp.revision = gpm.revision ) )
            left join mpd_pi                 pi on mp.mpd_pi_id = pi.mpd_pi_id
            left join vw_lk_mpd_product_type lk_pt on mp.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_auth_type    lk_at on mp.auth_type_id = lk_at.lk_mpd_auth_type_id
            left join vw_lk_boolean_type     lk_bool_od on mp.orphan_designation_flag = lk_bool_od.lk_boolean_type_id
            left join vw_lk_boolean_type     lk_bool_pu on mp.paediatric_use_flag = lk_bool_pu.lk_boolean_type_id
            left join mpd_st_source          st_src on mp.mpd_st_source_id = st_src.mpd_st_source_id
        where
            mp.mpd_mp_id = p_mp_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_json_by_pk;

   -- Wrapper to get by Product HALO Code
    function get_1mp_json (
        p_halo_code in varchar2
    ) return clob is
        v_mp_id  number;
        v_result clob;
    begin
        log_debug('GET_1MP_JSON', 'BEGIN p_HALO_Code=' || p_halo_code);

      -- Get the MP ID for this HALO Code
      -- In case of duplicate, only get the earliest (deterministic fix)
        select
            min(mp.mpd_mp_id)
        into v_mp_id
        from
                 mpd_mp mp
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
        where
            mp.halo_code = upper(trim(p_halo_code));

      -- Pass to above function
        v_result := get_mp_json_by_pk(p_mp_id => v_mp_id);
        return v_result;
    exception
        when no_data_found then
         -- Don't throw exception to GET_MP_JSON list, otherwise they all fail
            return null;
        when others then
         -- Log Error
            log_error('GET_1MP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1mp_json;

   -- Wrapper to get by Master ID + Revision
    function get_mp_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_mp_id  number;
        v_result clob;
    begin
        log_debug('GET_MP_JSON', 'BEGIN p_Master_ID='
                                 || p_master_id
                                 || ', p_Revision='
                                 || p_revision);

      -- Get the MP ID for this Master + Revision (even if nullified)
        select
            mp.mpd_mp_id
        into v_mp_id
        from
            mpd_mp mp
        where
                mp.master_id = p_master_id
            and mp.revision = p_revision;

      -- Pass to above function
        v_result := get_mp_json_by_pk(p_mp_id => v_mp_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_json;

   -- Wrapper to get by a list of Product HALO Code
   -- API: product/fetchmpjson
    function get_mp_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob := null;
    begin
        log_debug('GET_MP_JSON', 'BEGIN p_HALO_Code_List=' || p_halo_code_list);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'MPS' value nvl(
                                    json_arrayagg(get_1mp_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_json;

   -- Get MP list
   -- API: product/fetchmplistjson - RENAME
    function get_mp_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is
        v_date_from         date;
        v_date_to           date;
        v_approved_rev_only number;
        v_resume_master_id  number;
        v_result            clob;
    begin
        log_debug('GET_MP_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Approved_Revision='
                  || to_char(p_approved_revision)
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_approved_rev_only := nvl(p_approved_revision, 0);
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value s.halo_code,
                                            'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                                            'AUTH_TYPE_CODE' value lk_at.lk_mpd_auth_type_code,
                                            'FULL_NAME' value src.full_name,
                     -- 'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(MP) */
                    mp.master_id,
                    mp.revision,
                    gpm.master_title                                 as full_name,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_nullified_date,
                    gpm.api_modified_date,
                    mp.last_modified_date,
                    mp.mpd_mp_id,
                    mp.halo_code,
                    mp.mpd_st_source_id,
                    mp.auth_type_id,
                    mp.product_type_id,
                    nvl(mp.sender_local_code, gpm.source_system_ref) as sender_local_code
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                        mp.last_modified_date >= v_date_from
                    and mp.last_modified_date <= v_date_to
                    and mp.master_id >= v_resume_master_id
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and gpm.master_deactivated = 0
         --AND   GPM.MASTER_WF_ID IN (721, 2328)
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            )                      src
            left join mpd_st_source          s on src.mpd_st_source_id = s.mpd_st_source_id
            left join vw_lk_mpd_auth_type    lk_at on src.auth_type_id = lk_at.lk_mpd_auth_type_id
            left join vw_lk_mpd_product_type lk_pt on src.product_type_id = lk_pt.lk_mpd_product_type_id
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_list_json;

   -- Lookup MP by Sender Local Code (return list)
   -- API: product/lookupmp
    function lookup_mp_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_mp.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_MP_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'AUTH_TYPE_CODE' value src.lk_mpd_auth_type_code,
                                            'FULL_NAME' value src.full_name,
                     --'STATUS'               VALUE CASE SRC.MASTER_DEACTIVATED WHEN 1 THEN 'Nullified' ELSE 'Active' END,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            mp.mpd_mp_id,
                            mp.master_id,
                            mp.revision,
                            mp.halo_code,
                            s.halo_code                                      halo_code_source,
                            nvl(mp.sender_local_code, gpm.source_system_ref) as sender_local_code,
                            lk_at.lk_mpd_auth_type_code,
                            gpm.master_title                                 as full_name,
                            gpm.master_createtime,
                            gpm.master_lastchanged,
                            gpm.master_deactivated,
                            gpm.current_revision,
                            gpm.master_approved_revision,
                            gpm.api_modified_date,
                            gpm.api_nullified_date,
                            gpm.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    nvl(gpm.master_deactivated, 0),
                                    mp.master_id,
                                    mp.revision
                            )                                                as match_rank
                        from
                                 mpd_mp mp
                            join gom_process_master  gpm on mp.master_id = gpm.master_id
                                                           and mp.revision = gpm.revision
                            left join mpd_st_source       s on mp.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_auth_type lk_at on mp.auth_type_id = lk_at.lk_mpd_auth_type_id
                        where
                                nvl(mp.sender_local_code, '-1') = coalesce(v_sender_local_code, mp.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and gpm.current_revision = 1
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_MP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_mp_list_json;

   -- Get PI list
   -- API: product/fetchpilistjson - RENAME
    function get_pi_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is
        v_date_from        date;
        v_date_to          date;
        v_resume_halo_code varchar2(60 char);
        v_result           clob;
    begin
        log_debug('GET_PI_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_resume_halo_code := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'PI_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'PRODUCT_TYPE_CODE' value src.lk_mpd_product_type_code,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,   -- New
                                            'PRODUCT_NAME_VARIATION' value src.product_name_variation,
                                            'CREATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.updated_date, src.created_date),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_pi_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select -- Let Oracle decide execution plan (it varies according to parameters)
                    pi.mpd_pi_id,
                    pi.halo_code,
                    pi.product_type_id,
                    pi.term_type_id,
                    pi.sender_local_code,
                    lk_pt.lk_mpd_product_type_code,
                    lk_tt.lk_mpd_term_type_code,
                    lk_nvt.lk_mpd_name_variation_type_code,
                    pi.product_name_variation,
                    pi.created_date,
                    pi.updated_date,
                    pi.nullified_date,
                    pi.last_modified_date,
                    pi.api_modified_date,
                    pi.api_last_modified_date
                from
                    mpd_pi                        pi
                    left join vw_lk_mpd_product_type        lk_pt on pi.product_type_id = lk_pt.lk_mpd_product_type_id
                    left join vw_lk_mpd_term_type           lk_tt on pi.term_type_id = lk_tt.lk_mpd_term_type_id
                    left join vw_lk_mpd_name_variation_type lk_nvt on pi.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                where
                        pi.last_modified_date >= v_date_from
                    and pi.last_modified_date <= v_date_to
                    and pi.halo_code >= v_resume_halo_code
         --AND   PI.NULLIFIED_DATE IS NULL  -- Agreed with Atin that nullified should be included
                order by
                    pi.halo_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pi_list_json;

   -- GET_MP_GROUP_MPS_JSON
    function get_mp_group_mps_json (
        p_mp_group_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_GROUP_MPS_JSON', 'BEGIN p_MP_GROUP_ID=' || p_mp_group_id);

      -- MPD_MP_GROUP MPs
        select
            nvl(
                json_arrayagg(mp.halo_code returning clob),
                '[ ]'
            )
        into v_result
        from
                 mpd_mp_group mpg
            join gom_process_master_linked_records x on mpg.master_id = x.master_id
                                                        and mpg.revision = x.revision
            join mpd_mp                            mp on x.linked_master_id = mp.master_id
            join gom_process_master                gpm on ( mp.master_id = gpm.master_id )
                                           and ( mp.revision = gpm.revision )
                                           and ( gpm.current_revision = 1 )
                                           and ( nvl(gpm.master_deactivated, 0) = 0 )
        where
            mpg.mpd_mp_group_id = p_mp_group_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MPS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_group_mps_json;

   -- GET_SUB_GRP_JSON_BY_PK
    function get_mp_group_json_by_pk (
        p_mp_group_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_GROUP_JSON_BY_PK', 'BEGIN p_MP_GROUP_ID=' || p_mp_group_id);
        select
            json_object(
                'HALO_CODE' value g.halo_code,
                        'MASTER_ID' value g.master_id,
                        'REVISION' value g.revision,
                        'HALO_CODE_SOURCE' value s.halo_code,
                        'HALO_CODE_PARENT' value sig_par.halo_code,
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code,
                        'GROUP_NAME' value gpm.master_title,
                        'HALO_CODE_MP' value get_mp_group_mps_json(p_mp_group_id)
            format json,
            -- 'STATUS'                    VALUE DECODE(NVL(GPM.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
            -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                        'CURRENT_REVISION' value
                    case
                        when gpm.current_revision = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'APPROVED_REVISION' value
                    case
                        when nvl(gpm.master_approved_revision, 1) = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(g.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'SUPPRESS_CODING_FLAG' value
                    case g.suppress_coding_flag
                        when 1 then
                            'TRUE'
                        else
                            'FALSE'
                    end,
                        'COMMENT' value g.comment_mp_group,
                        'SENDER_LOCAL_CODE' value g.mpd_mp_group_id
            returning clob)
        into v_result
        from
            mpd_mp_group                  g
            left join vw_lk_mpd_product_type        lk_pt on g.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_name_variation_type lk_nvt on g.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
            left join mpd_st_source                 s on g.mpd_st_source_id = s.mpd_st_source_id
            left join gom_process_master            gpm on ( ( g.master_id = gpm.master_id )
                                                  and ( g.revision = gpm.revision ) )
            left join gom_process_master            gpm_par on ( ( gpm.master_parent_id = gpm_par.master_id )
                                                      and ( gpm_par.current_revision = 1 ) )
            left join mpd_sci_ing_grp               sig_par on ( ( gpm_par.master_id = sig_par.master_id )
                                                   and ( gpm_par.revision = sig_par.revision ) )
        where
            g.mpd_mp_group_id = p_mp_group_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_group_json_by_pk;

   -- GET_1MP_GROUP_JSON - Wrapper which accepts HALO_CODE
    function get_1mp_group_json (
        p_halo_code in varchar2
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_1MP_GROUP_JSON', 'BEGIN p_HALO_CODE="'
                                        || p_halo_code
                                        || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_mp_group_id)
        into v_pk
        from
                 mpd_mp_group mpg
            join gom_process_master gpm on ( ( mpg.master_id = gpm.master_id )
                                             and ( mpg.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 ) )
        where
            mpg.halo_code = upper(trim(p_halo_code));

        v_result := get_mp_group_json_by_pk(p_mp_group_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_1MP_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1mp_group_json;

   -- GET_MP_GROUP_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchmpgroupjson
    function get_mp_group_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_MP_GROUP_JSON', 'BEGIN p_HALO_Code_List="'
                                       || p_halo_code_list
                                       || '"');

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'MP_GROUPS' value nvl(
                                    json_arrayagg(get_1mp_group_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_group_json;

   -- Wrapper to get by Master ID + Revision
    function get_mp_group_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_MP_GROUP_JSON', 'BEGIN p_Master_ID='
                                       || p_master_id
                                       || ', p_Revision='
                                       || p_revision);

      -- Get the Substance Group ID for this Master + Revision (even if nullified)
        select
            g.mpd_mp_group_id
        into v_pk
        from
            mpd_mp_group g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

      -- Pass to above function
        v_result := get_mp_group_json_by_pk(p_mp_group_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_group_json;

   -- TODO:  Missing API for Get MP Group List
   -- Get Substance Group list
   -- API: product/fetchmpgrouplistjson - RENAME
    function get_mp_group_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is
        v_date_from         date;
        v_date_to           date;
        v_approved_rev_only number;
        v_resume_master_id  number;
        v_result            clob;
    begin
        log_debug('GET_MP_GROUP_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_approved_rev_only := nvl(p_approved_revision, 0);
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MP_GROUP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'PRODUCT_TYPE_CODE' value src.lk_mpd_product_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'GROUP_NAME' value src.group_name,
                     -- 'STATUS'                     VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_group_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(G) */
                    g.mpd_mp_group_id                               mpd_mp_group_id,
                    g.master_id,
                    g.revision,
                    g.halo_code                                     halo_code,
                    s.halo_code                                     halo_code_source,
                    nvl(g.sender_local_code, gpm.source_system_ref) as sender_local_code,
                    lk_pt.lk_mpd_product_type_code,
                    lk_nvt.lk_mpd_name_variation_type_code,
                    gpm.master_title                                group_name,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_modified_date,
                    gpm.api_nullified_date,
                    g.last_modified_date
                from
                         mpd_mp_group g
                    join gom_process_master            gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision ) )
                    left join mpd_st_source                 s on g.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_product_type        lk_pt on g.product_type_id = lk_pt.lk_mpd_product_type_id
                    left join vw_lk_mpd_name_variation_type lk_nvt on g.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                where
                        g.last_modified_date >= v_date_from
                    and g.last_modified_date <= v_date_to
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and nvl(gpm.master_deactivated, 0) = 0
                    and g.master_id >= v_resume_master_id
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mp_group_list_json;

   -- Lookup MP_GROUP by Sender Local Code (return list)
   -- API: product/lookupmpgroup
    function lookup_mp_group_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_mp_group.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_MP_GROUP_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MP_GROUP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'GROUP_NAME' value src.group_name,
                     -- 'STATUS'               VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_mp_group_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            g.mpd_mp_group_id,
                            g.master_id,
                            g.revision,
                            g.halo_code,
                            s.halo_code                                     halo_code_source,
                            nvl(g.sender_local_code, gpm.source_system_ref) as sender_local_code,
                            gpm.master_title                                group_name,
                            gpm.master_createtime,
                            gpm.master_lastchanged,
                            gpm.master_deactivated,
                            gpm.current_revision,
                            gpm.master_approved_revision,
                            gpm.api_modified_date,
                            gpm.api_nullified_date,
                            gpm.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    nvl(gpm.master_deactivated, 0),
                                    g.master_id,
                                    g.revision
                            )                                               match_rank
                        from
                                 mpd_mp_group g
                            join gom_process_master gpm on g.master_id = gpm.master_id
                                                           and g.revision = gpm.revision
                            left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                        where
                                nvl(g.sender_local_code, '-1') = coalesce(v_sender_local_code, g.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and gpm.current_revision = 1
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_MP_GROUP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_mp_group_list_json;

   -- Get SP list
   -- API: product/fetchsplistjson RENAME
    function get_sp_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_SP_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || to_char(p_resume_halo_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'PRODUCT_TYPE_CODE' value src.lk_mpd_product_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'SCIENTIFIC_CODE' value src.scientific_code,
                                            'SCIENTIFIC_NAME' value src.scientific_name,
                                            'CREATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.updated_date, src.created_date),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_sp_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    sp.mpd_sp_id,
                    sp.halo_code,
                    lk_pt.lk_mpd_product_type_code,
                    lk_nvt.lk_mpd_name_variation_type_code,
                    sp.scientific_code,
                    sp.scientific_name,
                    sp.sender_local_code,
                    sp.created_date,
                    sp.nullified_date,
                    sp.updated_date,
                    sp.last_modified_date,
                    sp.api_modified_date,
                    sp.api_last_modified_date
                from
                    mpd_sp                        sp
                    left join vw_lk_mpd_product_type        lk_pt on sp.product_type_id = lk_pt.lk_mpd_product_type_id
                    left join vw_lk_mpd_name_variation_type lk_nvt on sp.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                where
                        sp.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and sp.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and sp.halo_code >= v_resume_halo_code
                    and sp.nullified_date is null
                order by
                    sp.halo_code   -- Must match      
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sp_list_json;

   -- GET_SCI_ING_GROUP_INGS_JSON
    function get_sci_ing_group_ings_json (
        p_sci_ing_group_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SCI_ING_GROUP_INGS_JSON', 'BEGIN p_SCI_ING_GROUP_ID=' || p_sci_ing_group_id);

      -- MPD_SCI_ING_GROUP_ING
        select
            nvl(
                json_arrayagg(s.halo_code returning clob),
                '[ ]'
            )
        into v_result
        from
            mpd_sci_ing_grp_ing sigi
            left join mpd_substance       s on sigi.mpd_substance_id = s.mpd_substance_id
        where
            sigi.mpd_sci_ing_grp_id = p_sci_ing_group_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_INGS_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sci_ing_group_ings_json;

   -- GET_SUB_GRP_JSON_BY_PK
    function get_sci_ing_group_json_by_pk (
        p_sci_ing_group_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SCI_ING_GROUP_JSON_BY_PK', 'BEGIN p_SCI_ING_GROUP_ID=' || p_sci_ing_group_id);
        select /*+ ORDERED */
            json_object(
                'HALO_CODE' value g.halo_code,
                        'MASTER_ID' value g.master_id,
                        'REVISION' value g.revision,
                        'HALO_CODE_SOURCE' value s.halo_code,
                        'HALO_CODE_PARENT' value sig_par.halo_code,
                        'PRODUCT_TYPE_CODE' value lk_pt.lk_mpd_product_type_code,
                        'NAME_VARIATION_TYPE_CODE' value lk_nvt.lk_mpd_name_variation_type_code,
                        'GROUP_NAME' value gpm.master_title,
                        'HALO_CODE_SUBSTANCE' value get_sci_ing_group_ings_json(g.mpd_sci_ing_grp_id)
            format json,
            -- 'STATUS'                    VALUE DECODE(NVL(GPM.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
            -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                        'CURRENT_REVISION' value
                    case
                        when gpm.current_revision = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'APPROVED_REVISION' value
                    case
                        when nvl(gpm.master_approved_revision, 1) = 1 then
                            'Y'
                        else
                            'N'
                    end,
                        'COMMENT' value g.comment_sci_ing_grp,
                        'OWNER_ORG_CODE' value(
                    select
                        min(o.halo_code)
                    from
                        gom_orgentities o
                    where
                            o.orgentities_id = gpm.master_orgentity_id
                        and o.halo_code is not null
                ),
                        'MASTER_TYPE' value master.get_master_type_code(p_master_type_id => gpm.master_type),
                        'MASTER_TITLE' value gpm.master_title,
                        'MASTER_DESCRIPTION' value gpm.master_description,
                        'CREATED_DATE' value to_char(gpm.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                        'UPDATED_DATE' value to_char(
                    nvl(gpm.master_lastchanged, gpm.master_createtime),
                    'rrrr-mm-dd hh24:mi:ss'
                ),
                        'MODIFIED_DATE' value to_char(gpm.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                        'NULLIFIED_DATE' value to_char(gpm.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                        'LAST_MODIFIED_DATE' value to_char(g.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                        'SENDER_LOCAL_CODE' value g.mpd_sci_ing_grp_id
            returning clob)
        into v_result
        from
                 mpd_sci_ing_grp g
            join gom_process_master            gpm on ( ( g.master_id = gpm.master_id )
                                             and ( g.revision = gpm.revision ) )
            left join gom_process_master            gpm_par on ( ( gpm.master_parent_id = gpm_par.master_id )
                                                      and ( gpm_par.current_revision = 1 ) )
            left join mpd_st_source                 s on g.mpd_st_source_id = s.mpd_st_source_id
            left join vw_lk_mpd_product_type        lk_pt on g.product_type_id = lk_pt.lk_mpd_product_type_id
            left join vw_lk_mpd_name_variation_type lk_nvt on g.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
            left join mpd_sci_ing_grp               sig_par on ( ( gpm_par.master_id = sig_par.master_id )
                                                   and ( gpm_par.revision = sig_par.revision ) )
        where
            g.mpd_sci_ing_grp_id = p_sci_ing_group_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_JSON_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sci_ing_group_json_by_pk;

   -- GET_1SCI_ING_GROUP_JSON - Wrapper which accepts HALO_CODE
    function get_1sci_ing_group_json (
        p_halo_code in varchar2
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_1SCI_ING_GROUP_JSON', 'BEGIN p_HALO_CODE="'
                                             || p_halo_code
                                             || '"');

      -- In case of duplicate, only get the earliest (deterministic fix)      
        select
            min(mpd_sci_ing_grp_id)
        into v_pk
        from
                 mpd_sci_ing_grp sig
            join gom_process_master gpm on ( ( sig.master_id = gpm.master_id )
                                             and ( sig.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 ) )
        where
            sig.halo_code = upper(trim(p_halo_code));

        v_result := get_sci_ing_group_json_by_pk(p_sci_ing_group_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_1SCI_ING_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_1sci_ing_group_json;

   -- GET_SCI_ING_GROUP_JSON - Wrapper which accepts HALO_CODE
   -- API: product/fetchsciinggroupjson
    function get_sci_ing_group_json (
        p_halo_code_list in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_SCI_ING_GROUP_JSON', 'BEGIN p_HALO_Code_List="'
                                            || p_halo_code_list
                                            || '"');

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'SCI_ING_GROUPS' value nvl(
                                    json_arrayagg(get_1sci_ing_group_json(p_halo_code => t.column_value) format json returning clob),
                                    '[ ]'
                                )
                            format json returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            table ( halo.halo_db_util.list_to_table(p_halo_code_list) ) t;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sci_ing_group_json;

   -- Wrapper to get by Master ID + Revision
    function get_sci_ing_group_json (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_pk     number;
        v_result clob;
    begin
        log_debug('GET_SCI_ING_GROUP_JSON', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision);

      -- Get the Substance Group ID for this Master + Revision (even if nullified)
        select
            g.mpd_sci_ing_grp_id
        into v_pk
        from
            mpd_sci_ing_grp g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

      -- Pass to above function
        v_result := get_sci_ing_group_json_by_pk(p_sci_ing_group_id => v_pk);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sci_ing_group_json;

   -- TODO:  Missing API for Get MP Group List
   -- Get Substance Group list
   -- API: product/fetchsciinggrouplistjson - RENAME
    function get_sci_ing_group_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is
        v_date_from         date;
        v_date_to           date;
        v_approved_rev_only number;
        v_resume_master_id  number;
        v_result            clob;
    begin
        log_debug('GET_SCI_ING_GROUP_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_approved_rev_only := nvl(p_approved_revision, 0);
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SCI_ING_GROUP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'PRODUCT_TYPE_CODE' value src.lk_mpd_product_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'GROUP_NAME' value src.group_name,
                     -- 'STATUS'                     VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_sci_ing_group_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(G) */
                    g.mpd_sci_ing_grp_id                            mpd_sci_ing_group_id,
                    g.master_id,
                    g.revision,
                    g.halo_code                                     halo_code,
                    s.halo_code                                     halo_code_source,
                    nvl(g.sender_local_code, gpm.source_system_ref) as sender_local_code,
                    lk_pt.lk_mpd_product_type_code,
                    lk_nvt.lk_mpd_name_variation_type_code,
                    gpm.master_title                                group_name,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_modified_date,
                    gpm.api_nullified_date,
                    gpm.api_last_modified_date
                from
                         mpd_sci_ing_grp g
                    join gom_process_master            gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision ) )
                    left join mpd_st_source                 s on g.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_product_type        lk_pt on g.product_type_id = lk_pt.lk_mpd_product_type_id
                    left join vw_lk_mpd_name_variation_type lk_nvt on g.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                where
                        g.last_modified_date >= v_date_from
                    and g.last_modified_date <= v_date_to
                    and g.master_id >= v_resume_master_id
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and nvl(gpm.master_deactivated, 0) = 0
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sci_ing_group_list_json;

   -- Lookup SCI_ING_GRP by Sender Local Code (return list)
   -- API: product/lookupsciinggrp
    function lookup_sci_ing_grp_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_sci_ing_grp.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_SCI_ING_GRP_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SCI_ING_GROUP_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'GROUP_NAME' value src.group_name,
                     --'STATUS'                     VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_sci_ing_grp_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            g.mpd_sci_ing_grp_id,
                            g.master_id,
                            g.revision,
                            g.halo_code,
                            s.halo_code                                     halo_code_source,
                            lk_nvt.lk_mpd_name_variation_type_code,
                            nvl(g.sender_local_code, gpm.source_system_ref) as sender_local_code,
                            gpm.master_title                                group_name,
                            gpm.master_createtime,
                            gpm.master_lastchanged,
                            gpm.master_deactivated,
                            gpm.current_revision,
                            gpm.master_approved_revision,
                            gpm.api_modified_date,
                            gpm.api_nullified_date,
                            gpm.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    nvl(gpm.master_deactivated, 0),
                                    g.master_id,
                                    g.revision
                            )                                               match_rank
                        from
                                 mpd_sci_ing_grp g
                            join gom_process_master            gpm on g.master_id = gpm.master_id
                                                           and g.revision = gpm.revision
                            left join mpd_st_source                 s on g.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_name_variation_type lk_nvt on g.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                        where
                                nvl(g.sender_local_code, '-1') = coalesce(v_sender_local_code, g.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and gpm.current_revision = 1
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_SCI_ING_GRP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_sci_ing_grp_list_json;

   -- Get Substance list
   -- API: product/fetchsubstancelistjson
    function get_sub_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob is

        v_resume_halo_code varchar2(60 char) := nvl(
            upper(trim(p_resume_halo_code)),
            '0'
        );
        v_result           clob := null;
    begin
        log_debug('GET_SUB_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SUB_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'SUBSTANCE_PREFERRED_NAME' value src.substance_preferred_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(s2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_substance s2
                                        where
                                            s2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),  -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_substance_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    sb.mpd_substance_id,
                    sb.halo_code,
                    s.halo_code halo_code_source,
                    sb.sender_local_code,
                    lk_at.lk_mpd_term_type_code,
                    lk_nvt.lk_mpd_name_variation_type_code,
                    sb.substance_preferred_name,
                    sb.created_date,
                    sb.nullified_date,
                    sb.last_modified_date,
                    sb.api_modified_date,
                    sb.api_last_modified_date
                from
                    mpd_substance                 sb
                    left join vw_lk_mpd_term_type           lk_at on sb.term_type_id = lk_at.lk_mpd_term_type_id
                    left join mpd_st_source                 s on sb.mpd_st_source_id = s.mpd_st_source_id
                    left join vw_lk_mpd_name_variation_type lk_nvt on sb.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                where
                        sb.api_last_modified_date >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and sb.api_last_modified_date <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr-mm-dd hh24:mi:ss'))
                    and sb.halo_code >= v_resume_halo_code
                    and sb.replaced_date is null
                    and sb.nullified_date is null
                order by
                    sb.halo_code   -- Must match
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sub_list_json;

   -- Lookup SUBSTANCE by Sender Local Code (return list)
   -- API: product/lookupsubstance
    function lookup_substance_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob is

        v_halo_code_source  mpd_st_source.halo_code%type := upper(trim(p_halo_code_source));
        v_sender_local_code mpd_substance.sender_local_code%type := trim(p_sender_local_code);
        v_result            clob := null;
    begin
        log_debug('LOOKUP_SUBSTANCE_LIST_JSON',
                  'BEGIN p_HALO_CODE_Source='
                  || p_halo_code_source
                  || ', p_Sender_Local_Code='
                  || to_char(p_sender_local_code));

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SUB_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'TERM_TYPE_CODE' value src.lk_mpd_term_type_code,
                                            'NAME_VARIATION_TYPE_CODE' value src.lk_mpd_name_variation_type_code,
                                            'SUBSTANCE_PREFERRED_NAME' value src.substance_preferred_name,
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value(
                                        select
                                            to_char(
                                                min(s2.created_date),
                                                'rrrr-mm-dd hh24:mi:ss'
                                            )
                                        from
                                            mpd_substance s2
                                        where
                                            s2.halo_code = src.halo_code
                                    ),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(src.created_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'SENDER_LOCAL_CODE' value src.mpd_substance_id,
                                            'MATCH_RANK' value src.match_rank
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    src1.*
                from
                    (
                        select
                            sb.mpd_substance_id,
                            sb.halo_code,
                            s.halo_code halo_code_source,
                            lk_at.lk_mpd_term_type_code,
                            lk_nvt.lk_mpd_name_variation_type_code,
                            sb.substance_preferred_name,
                            sb.sender_local_code,
                            sb.created_date,
                            sb.nullified_date,
                            sb.last_modified_date,
                            sb.api_modified_date,
                            sb.api_last_modified_date,
                            row_number()
                            over(
                                order by
                                    sb.halo_code, sb.mpd_substance_id
                            )           match_rank
                        from
                            mpd_substance                 sb
                            left join mpd_st_source                 s on sb.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type           lk_at on sb.term_type_id = lk_at.lk_mpd_term_type_id
                            left join vw_lk_mpd_name_variation_type lk_nvt on sb.name_variation_type_id = lk_nvt.lk_mpd_name_variation_type_id
                        where
                                nvl(sb.sender_local_code, '-1') = coalesce(v_sender_local_code, sb.sender_local_code, '-1')
                            and ( ( v_halo_code_source is null )
                                  or ( ( v_halo_code_source is not null )
                                       and ( s.halo_code = v_halo_code_source ) ) )
                            and sb.replaced_date is null
                            and sb.nullified_date is null
                    ) src1
                order by
                    match_rank
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_SUBSTANCE_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end lookup_substance_list_json;

   -- Get Substance Group list
   -- API: product/fetchsubstancegrouplistjson - RENAME
    function get_sub_grp_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob is
        v_date_from         date;
        v_date_to           date;
        v_approved_rev_only number;
        v_resume_master_id  number;
        v_result            clob;
    begin
        log_debug('GET_SUB_GRP_LIST_JSON',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr-mm-dd hh24:mi:ss')
                  || ', p_Resume_Halo_Code='
                  || p_resume_halo_code);

      -- Optimize incomining parameters
        v_date_from := nvl(v_date_from, to_date('1900-01-01', 'rrrr-mm-dd'));
        v_date_to := nvl(v_date_to, to_date('9999-12-31', 'rrrr-mm-dd'));
        v_approved_rev_only := nvl(p_approved_revision, 0);
        v_resume_master_id := nvl(to_number(regexp_substr(p_resume_halo_code, '\d+')),
                                  0);

      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'SBG_list' value nvl(
                            json_arrayagg(
                                json_object(
                                    'HALO_CODE' value src.halo_code,
                                            'MASTER_ID' value src.master_id,
                                            'REVISION' value src.revision,
                                            'HALO_CODE_SOURCE' value src.halo_code_source,
                                            'SUBSTANCE_GROUP_TYPE_CODE' value src.lk_mpd_sub_group_type_code,
                                            'GROUP_NAME' value src.group_name,
                     --'STATUS'                    VALUE DECODE(NVL(SRC.MASTER_DEACTIVATED, 0), 1, 'Nullified', 'Active'),
                     -- REVISION_DATE + STATUS dropped in favour of consistent dates below:
                                            'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                            'UPDATED_DATE' value to_char(
                                        nvl(src.master_lastchanged, src.master_createtime),
                                        'rrrr-mm-dd hh24:mi:ss'
                                    ),
                                            'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                            'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                            'LAST_MODIFIED_DATE' value to_char(src.api_last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                            'CURRENT_REVISION' value
                                        case
                                            when src.current_revision = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'APPROVED_REVISION' value
                                        case
                                            when nvl(src.master_approved_revision, 1) = 1 then
                                                'Y'
                                            else
                                                'N'
                                        end,
                                            'SENDER_LOCAL_CODE' value src.mpd_substance_group_id
                                returning clob)
                            returning clob),
                            '[ ]'
                        )
                    format json returning clob)
            returning clob)
        into v_result
        from
            (
                select /*+ ORDERED LEADING(G) */
                    g.mpd_substance_group_id                        mpd_substance_group_id,
                    g.halo_code                                     halo_code,
                    g.master_id,
                    g.revision,
                    s.halo_code                                     halo_code_source,
                    lk_sgt.lk_mpd_sub_group_type_code               lk_mpd_sub_group_type_code,
                    nvl(g.sender_local_code, gpm.source_system_ref) as sender_local_code,
                    gpm.master_title                                group_name,
                    gpm.master_createtime,
                    gpm.master_lastchanged,
                    gpm.master_deactivated,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.api_modified_date,
                    gpm.api_nullified_date,
                    gpm.api_last_modified_date
                from
                         mpd_substance_group g
                    join gom_process_master       gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision ) )
                    left join vw_lk_mpd_sub_group_type lk_sgt on g.substance_group_type_id = lk_sgt.lk_mpd_sub_group_type_id
                    left join mpd_st_source            s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        g.last_modified_date >= v_date_from
                    and g.last_modified_date <= v_date_to
                    and g.master_id >= v_resume_master_id
                    and gpm.master_approved_revision >= v_approved_rev_only
                    and gpm.current_revision = 1
                    and nvl(gpm.master_deactivated, 0) = 0
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match RESUME_HALO_CODE parameter to be continuous and consistent!
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_LIST_JSON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_sub_grp_list_json;

    function get_halo_code_list (
        p_json_msg in clob
    ) return varchar2 is

        v_result_array varchar2(32767 char);
        v_result_csv   varchar2(32767 char);
        v_result       varchar2(32767 char);
    begin
      -- Convert JSON Array to CSV
      -- '{
      --    "HALO_CODE" : ["PRD1", "PRD2", "PRD3"]
      -- }',
      -- '$.HALO_CODE[*]'
        begin
            select
                json_query(p_json_msg, '$.HALO_CODE') as mytag
            into v_result_array
            from
                dual;

        exception
            when others then
                log_warn('GET_HALO_CODE_LIST',
                         'Error while parsing HALO_CODE as a JSON Array: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Clean
        v_result_array := replace(v_result_array, '[', '');
        v_result_array := replace(v_result_array, ']', '');
        v_result_array := replace(v_result_array, '"', '');
        v_result_array := trim(v_result_array);
        log_debug('GET_HALO_CODE_LIST', 'BEGIN v_result_array=' || v_result_array);

      -- Get CSV from JSON Tag
      -- '{
      --    "HALO_CODE" : "PRD3, PRD4, PRD5"
      -- }',
      -- '$'
        begin
            select
                trim(mytag)
            into v_result_csv
            from
                json_table ( p_json_msg, '$' null on error
                    columns (
                        mytag varchar2 path '$.HALO_CODE'
                    )
                );

        exception
            when others then
                log_warn('GET_HALO_CODE_LIST',
                         'Error while parsing HALO_CODE as a JSON Tag: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('GET_HALO_CODE_LIST', 'BEGIN v_result_csv=' || v_result_csv);

      -- Combine results
        if
            v_result_array is not null
            and v_result_csv is not null
        then
            v_result := v_result_array
                        || ', '
                        || v_result_csv;
        elsif
            v_result_array is null
            and v_result_csv is not null
        then
            v_result := v_result_csv;
        elsif
            v_result_array is not null
            and v_result_csv is null
        then
            v_result := v_result_array;
        else
            v_result := null;
        end if;

        return v_result;

      -- List to table:
      --SELECT *
      --FROM   TABLE(HALO.HALO_DB_UTIL.LIST_TO_TABLE('PRD3, PRD4, PRD5'))
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_CODE_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_halo_code_list;

   -- API: product/fetchatclistjson
    function get_atc_code_list (
        p_json_msg in clob
    ) return varchar2 is

        v_result_array varchar2(32767 char);
        v_result_csv   varchar2(32767 char);
        v_result       varchar2(32767 char);
    begin
      -- Convert JSON Array to CSV
      -- '{
      --    "ATC_CODE" : ["PRD1", "PRD2", "PRD3"]
      -- }',
      -- '$.ATC_CODE[*]'
        begin
            select
                json_query(p_json_msg, '$.ATC_CODE') as mytag
            into v_result_array
            from
                dual;

        exception
            when others then
                log_warn('GET_ATC_CODE_LIST',
                         'Error while parsing ATC_CODE as a JSON Array: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Clean
        v_result_array := replace(v_result_array, '[', '');
        v_result_array := replace(v_result_array, ']', '');
        v_result_array := replace(v_result_array, '"', '');
        v_result_array := trim(v_result_array);
        log_debug('GET_ATC_CODE_LIST', 'BEGIN v_result_array=' || v_result_array);

      -- Get CSV from JSON Tag
      -- '{
      --    "ATC_CODE" : "PRD3, PRD4, PRD5"
      -- }',
      -- '$'
        begin
            select
                trim(mytag)
            into v_result_csv
            from
                json_table ( p_json_msg, '$' null on error
                    columns (
                        mytag varchar2 path '$.ATC_CODE'
                    )
                );

        exception
            when others then
                log_warn('GET_ATC_CODE_LIST',
                         'Error while parsing ATC_CODE as a JSON Tag: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('GET_ATC_CODE_LIST', 'BEGIN v_result_csv=' || v_result_csv);

      -- Combine results
        if
            v_result_array is not null
            and v_result_csv is not null
        then
            v_result := v_result_array
                        || ', '
                        || v_result_csv;
        elsif
            v_result_array is null
            and v_result_csv is not null
        then
            v_result := v_result_csv;
        elsif
            v_result_array is not null
            and v_result_csv is null
        then
            v_result := v_result_array;
        else
            v_result := null;
        end if;

        return v_result;

      -- List to table:
      --SELECT *
      --FROM   TABLE(HALO.HALO_DB_UTIL.LIST_TO_TABLE('PRD3, PRD4, PRD5'))
    exception
        when others then
         -- Log Error
            log_error('GET_ATC_CODE_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_atc_code_list;

    function get_product_name_variation_list (
        p_json_msg in clob
    ) return varchar2 is

        v_result_array varchar2(32767 char);
        v_result_csv   varchar2(32767 char);
        v_result       varchar2(32767 char);
    begin
      -- Convert JSON Array to CSV
      -- '{
      --    "PRODUCT_NAME_VARIATION" : ["PRD1", "PRD2", "PRD3"]
      -- }',
      -- '$.PRODUCT_NAME_VARIATION[*]'
        begin
            select
                json_query(p_json_msg, '$.PRODUCT_NAME_VARIATION') as mytag
            into v_result_array
            from
                dual;

        exception
            when others then
                log_warn('GET_PRODUCT_NAME_VARIATION_LIST',
                         'Error while parsing PRODUCT_NAME_VARIATION as a JSON Array: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Clean
        v_result_array := replace(v_result_array, '[', '');
        v_result_array := replace(v_result_array, ']', '');
        v_result_array := replace(v_result_array, '"', '');
        v_result_array := trim(v_result_array);
        log_debug('GET_PRODUCT_NAME_VARIATION_LIST', 'BEGIN v_result_array=' || v_result_array);

      -- Get CSV from JSON Tag
      -- '{
      --    "PRODUCT_NAME_VARIATION" : "PRD3, PRD4, PRD5"
      -- }',
      -- '$'
        begin
            select
                trim(mytag)
            into v_result_csv
            from
                json_table ( p_json_msg, '$' null on error
                    columns (
                        mytag varchar2 path '$.PRODUCT_NAME_VARIATION'
                    )
                );

        exception
            when others then
                log_warn('GET_PRODUCT_NAME_VARIATION_LIST',
                         'Error while parsing PRODUCT_NAME_VARIATION as a JSON Tag: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('GET_PRODUCT_NAME_VARIATION_LIST', 'BEGIN v_result_csv=' || v_result_csv);

      -- Combine results
        if
            v_result_array is not null
            and v_result_csv is not null
        then
            v_result := v_result_array
                        || ', '
                        || v_result_csv;
        elsif
            v_result_array is null
            and v_result_csv is not null
        then
            v_result := v_result_csv;
        elsif
            v_result_array is not null
            and v_result_csv is null
        then
            v_result := v_result_array;
        else
            v_result := null;
        end if;

        return v_result;

      -- List to table:
      --SELECT *
      --FROM   TABLE(HALO.HALO_DB_UTIL.LIST_TO_TABLE('PRD3, PRD4, PRD5'))
    exception
        when others then
         -- Log Error
            log_error('GET_PRODUCT_NAME_VARIATION_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_product_name_variation_list;

    function get_substance_name_variation_list (
        p_json_msg in clob
    ) return varchar2 is

        v_result_array varchar2(32767 char);
        v_result_csv   varchar2(32767 char);
        v_result       varchar2(32767 char);
    begin
      -- Convert JSON Array to CSV
      -- '{
      --    "SUBSTANCE_NAME_VARIATION" : ["PRD1", "PRD2", "PRD3"]
      -- }',
      -- '$.SUBSTANCE_NAME_VARIATION[*]'
        begin
            select
                json_query(p_json_msg, '$.SUBSTANCE_NAME_VARIATION') as mytag
            into v_result_array
            from
                dual;

        exception
            when others then
                log_warn('GET_SUBSTANCE_NAME_VARIATION_LIST',
                         'Error while parsing SUBSTANCE_NAME_VARIATION as a JSON Array: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Clean
        v_result_array := replace(v_result_array, '[', '');
        v_result_array := replace(v_result_array, ']', '');
        v_result_array := replace(v_result_array, '"', '');
        v_result_array := trim(v_result_array);
        log_debug('GET_SUBSTANCE_NAME_VARIATION_LIST', 'BEGIN v_result_array=' || v_result_array);

      -- Get CSV from JSON Tag
      -- '{
      --    "SUBSTANCE_NAME_VARIATION" : "PRD3, PRD4, PRD5"
      -- }',
      -- '$'
        begin
            select
                trim(mytag)
            into v_result_csv
            from
                json_table ( p_json_msg, '$' null on error
                    columns (
                        mytag varchar2 path '$.SUBSTANCE_NAME_VARIATION'
                    )
                );

        exception
            when others then
                log_warn('GET_SUBSTANCE_NAME_VARIATION_LIST',
                         'Error while parsing SUBSTANCE_NAME_VARIATION as a JSON Tag: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('GET_SUBSTANCE_NAME_VARIATION_LIST', 'BEGIN v_result_csv=' || v_result_csv);

      -- Combine results
        if
            v_result_array is not null
            and v_result_csv is not null
        then
            v_result := v_result_array
                        || ', '
                        || v_result_csv;
        elsif
            v_result_array is null
            and v_result_csv is not null
        then
            v_result := v_result_csv;
        elsif
            v_result_array is not null
            and v_result_csv is null
        then
            v_result := v_result_array;
        else
            v_result := null;
        end if;

        return v_result;

      -- List to table:
      --SELECT *
      --FROM   TABLE(HALO.HALO_DB_UTIL.LIST_TO_TABLE('PRD3, PRD4, PRD5'))
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_NAME_VARIATION_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_name_variation_list;

    procedure get_fetch_list_parameters (
        p_json_msg           in clob,
        p_modified_from_date out timestamp,
        p_modified_to_date   out timestamp,
        p_resume_halo_code   out varchar2,
        p_approved_revision  out number
    ) is

        v_modified_from_date varchar2(500 char);
        v_modified_to_date   varchar2(500 char);
        v_resume_halo_code   varchar2(500 char);
        v_approved_revision  number;
    begin
        begin
            select
                upper(trim(j.modified_from_date)),
                upper(trim(j.modified_to_date)),
                upper(trim(nvl(j.resume_halo_code, j.resume_atc_code))),
                upper(trim(j.approved_revision))
            into
                v_modified_from_date,
                v_modified_to_date,
                v_resume_halo_code,
                v_approved_revision
            from
                    json_table ( p_json_msg, '$' null on error
                        columns (
                            modified_from_date varchar2 path '$.MODIFIED_FROM_DATE',
                            modified_to_date varchar2 path '$.MODIFIED_TO_DATE',
                            resume_halo_code varchar2 path '$.RESUME_HALO_CODE',
                            resume_atc_code varchar2 path '$.RESUME_ATC_CODE',
                            approved_revision varchar2 path '$.APPROVED_REVISION'
                        )
                    )
                j;

        exception
            when others then
                log_warn('GET_FETCH_LIST_PARAMETERS',
                         'Error while parsing MODIFIED_FROM_DATE + MODIFIED_TO_DATE + RESUME_HALO_CODE/RESUME_ATC_CODE + APPROVED_REVISION as a JSON Tag: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        p_modified_from_date := halo_db_util.get_timestamp(nvl(v_modified_from_date, '1900-01-01'));
        p_modified_to_date := halo_db_util.get_timestamp(nvl(v_modified_to_date, '9999-12-31'));
        p_resume_halo_code := v_resume_halo_code;
        p_approved_revision :=
            case halo_db_util.char_to_boolean(v_approved_revision)
                when true then
                    1
                else
                    0
            end;
    exception
        when others then
         -- Log Error
            log_error('GET_FETCH_LIST_PARAMETERS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_fetch_list_parameters;

    procedure get_lookup_src_slc_parameters (
        p_json_msg          in clob,
        p_source_halo_code  out varchar2,
        p_sender_local_code out varchar2
    ) is
        v_source_halo_code  varchar2(500 char);
        v_sender_local_code varchar2(2000 char);
    begin
        begin
            select
                upper(trim(j.halo_code_source)),
                upper(trim(j.sender_local_code))
            into
                v_source_halo_code,
                v_sender_local_code
            from
                    json_table ( p_json_msg, '$' null on error
                        columns (
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j;

        exception
            when others then
                log_warn('GET_LOOKUP_SRC_SLC_PARAMETERS',
                         'Error while parsing HALO_CODE_SOURCE + SENDER_LOCAL_CODE as JSON Tags: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        p_source_halo_code := v_source_halo_code;
        p_sender_local_code := v_sender_local_code;
    exception
        when others then
         -- Log Error
            log_error('GET_LOOKUP_SRC_SLC_PARAMETERS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_lookup_src_slc_parameters;

    procedure api_process_request (
        p_json_msg_in     in clob,
        p_method_in       in varchar2,
        p_ack_out         out clob,
        p_status_code_out out number
    ) is

        v_predicate          varchar2(32767 char);
        v_modified_from_date timestamp;
        v_modified_to_date   timestamp;
        v_resume_halo_code   varchar2(500 char);
        v_source_halo_code   varchar2(500 char);
        v_sender_local_code  varchar2(2000 char);
        v_approved_revision  number;
        v_ack                clob;
        v_sqlcode            number;
    begin
        log_debug('API_PROCESS_REQUEST', 'BEGIN p_Method_In=' || p_method_in);
        case p_method_in

         -- FETCH LIST (Not Mastered)

         -- Fetch Admin Route List
            when 'product/fetchadminroutelistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_ADMIN_ROUTE_LIST_JSON...');
                v_ack := mpd_export_json.get_admin_route_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch ATC List
            when 'product/fetchatclistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_ATC_LIST_JSON...');
                v_ack := mpd_export_json.get_atc_list_json(
                    p_date_from       => v_modified_from_date,
                    p_date_to         => v_modified_to_date,
                    p_resume_atc_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch MFL List
            when 'product/fetchmfllistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MFL_LIST_JSON...');
                v_ack := mpd_export_json.get_mfl_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Pharm Form List
            when 'product/fetchpharmformlistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PHARM_FORM_LIST_JSON...');
                v_ack := mpd_export_json.get_pharm_form_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch PI List
            when 'product/fetchpilistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PI_LIST_JSON...');
                v_ack := mpd_export_json.get_pi_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Source List
            when 'product/fetchsourcelistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SOURCE_LIST_JSON...');
                v_ack := mpd_export_json.get_source_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch SP List
            when 'product/fetchsplistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SP_LIST_JSON...');
                v_ack := mpd_export_json.get_sp_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Substance List
            when 'product/fetchsubstancelistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SUBSTANCE_LIST_JSON...');
                v_ack := mpd_export_json.get_sub_list_json(
                    p_date_from        => v_modified_from_date,
                    p_date_to          => v_modified_to_date,
                    p_resume_halo_code => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- FETCH LIST (Mastered)

         -- Fetch Device List
            when 'product/fetchdevicelistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_DEVICE_LIST_JSON...');
                v_ack := mpd_export_json.get_device_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Licence List
            when 'product/fetchlicenselistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_LICENSE_LIST_JSON...');
                v_ack := mpd_export_json.get_license_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch MP Group List
            when 'product/fetchmpgrouplistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MP_GROUP_LIST_JSON...');
                v_ack := mpd_export_json.get_mp_group_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch MP List
            when 'product/fetchmplistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MP_LIST_JSON...');
                v_ack := mpd_export_json.get_mp_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Sci Ing Group List
            when 'product/fetchsciinggrouplistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SCI_ING_GROUP_LIST_JSON...');
                v_ack := mpd_export_json.get_sci_ing_group_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- Fetch Substance Group List
            when 'product/fetchsubstancegrouplistjson' then
                get_fetch_list_parameters(
                    p_json_msg           => p_json_msg_in,
                    p_modified_from_date => v_modified_from_date,
                    p_modified_to_date   => v_modified_to_date,
                    p_resume_halo_code   => v_resume_halo_code,
                    p_approved_revision  => v_approved_revision
                );

                log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SUB_GROUP_LIST_JSON...');
                v_ack := mpd_export_json.get_sub_grp_list_json(
                    p_date_from         => v_modified_from_date,
                    p_date_to           => v_modified_to_date,
                    p_approved_revision => v_approved_revision,
                    p_resume_halo_code  => v_resume_halo_code
                );

                p_status_code_out := 200;

         -- FETCH BY CODE

         -- Fetch Admin Route
            when 'product/fetchadminroutejson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_ADMIN_ROUTE_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_admin_route_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "ADM101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch ATC
            when 'product/fetchatcjson' then
                v_predicate := get_atc_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_ATC_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_atc_json(p_atc_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects an ATC_CODE parameter, containing valid HALO_CODEs.  Please provide a valid ATC_CODE parameter (For example: {"ATC_CODE": "A01AA"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Device
            when 'product/fetchdevicejson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_DEVICE_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_device_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "DEV101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Licence
            when 'product/fetchlicensejson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_LICENSE_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_license_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "LIC101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch MFL
            when 'product/fetchmfljson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MFL_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_mfl_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "MFL101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch MP Group
            when 'product/fetchmpgroupjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MP_GROUP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_mp_group_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PGR101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch MP
            when 'product/fetchmpjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_mp_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PRD101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Pharm Form
            when 'product/fetchpharmformjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PHARM_FORM_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_pharm_form_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PHF101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch PI
            when 'product/fetchpijson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PI_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_pi_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PIX101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Sci Ing Group
            when 'product/fetchsciinggroupjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SCI_ING_GROUP_JSON for v_predicate=' || v_predicate
                    );
                    v_ack := mpd_export_json.get_sci_ing_group_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SIG101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Source
            when 'product/fetchsourcejson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SOURCE_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_source_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SRC101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch SP
            when 'product/fetchspjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_sp_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SCP101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Substance Group
            when 'product/fetchsubstancegroupjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SUB_GROUP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_sub_group_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SGR101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Substance
            when 'product/fetchsubstancejson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SUBSTANCE_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_substance_json(p_halo_code_list => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SGR101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- FETCH BY X CODE

         -- Fetch SP for PI
            when 'product/fetchspforpijson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SP_FOR_PI_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_sp_for_pi_json(p_halo_code => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PIX101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch PI for SP
            when 'product/fetchpiforspjson' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PI_FOR_SP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_pi_for_sp_json(p_halo_code => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "SCP101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch PI for MP
            when 'product/fetchpiformp' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PI_FOR_MP_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_pi_for_mp_json(p_halo_code => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PRD101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch MP for PI
            when 'product/fetchmpforpi' then
                v_predicate := get_halo_code_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_MP_FOR_PI_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_mp_for_pi_json(p_halo_code => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'HALO_CODE parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE parameter, containing valid HALO_CODEs.  Please provide a valid HALO_CODE parameter (For example: {"HALO_CODE": "PIX101"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- FETCH BY NAME

         -- Fetch PI by Name
            when 'product/fetchpibyname' then
                v_predicate := get_product_name_variation_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_PI_BY_NAME_JSON for v_predicate=' || v_predicate);
                    v_ack := mpd_export_json.get_pi_by_name_json(p_product_name_variation => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'PRODUCT_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a PRODUCT_NAME_VARIATION parameter, containing valid PRODUCT_NAME_VARIATION.  Please provide a valid PRODUCT_NAME_VARIATION parameter (For example: {"PRODUCT_NAME_VARIATION": "Ibuprofeno"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Fetch Substance by Name
            when 'product/fetchsubstancebyname' then
                v_predicate := get_substance_name_variation_list(p_json_msg_in);
                if v_predicate is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.GET_SUBSTANCE_BY_NAME_JSON for v_predicate=' || v_predicate
                    );
                    v_ack := mpd_export_json.get_substance_by_name_json(p_substance_name_variation => v_predicate);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a SUBSTANCE_NAME_VARIATION parameter, containing a valid SUBSTANCE_NAME_VARIATION.  Please provide a valid SUBSTANCE_NAME_VARIATION parameter (For example: {"SUBSTANCE_NAME_VARIATION": "IBUPROFEN"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- LOOKUP BY SOURCE + SLC

         -- Lookup Admin Route list by Source + SLC
            when 'product/lookupadminroute' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_ADMIN_ROUTE_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_admin_route_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup Device list by Source + SLC
            when 'product/lookupdevice' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_DEVICE_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_device_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup License list by Source + SLC
            when 'product/lookuplicense' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_LICENSE_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_license_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup MFL list by Source + SLC
            when 'product/lookupmfl' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_MFL_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_mfl_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup MP list by Source + SLC
            when 'product/lookupmp' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_MP_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_mp_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup MP Group list by Source + SLC
            when 'product/lookupmpgroup' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_MP_GROUP_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_mp_group_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup Pharm Form list by Source + SLC
            when 'product/lookuppharmform' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_PHARM_FORM_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_pharm_form_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup Sci. Ing. Group list by Source + SLC
            when 'product/lookupsciinggrp' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_SCI_ING_GRP_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_sci_ing_grp_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup Source list by Source + SLC
            when 'product/lookupsource' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if v_sender_local_code is not null then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_SOURCE_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_source_list_json(p_sender_local_code => v_sender_local_code);
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

         -- Lookup Substance list by Source + SLC
            when 'product/lookupsubstance' then
                get_lookup_src_slc_parameters(
                    p_json_msg          => p_json_msg_in,
                    p_source_halo_code  => v_source_halo_code,
                    p_sender_local_code => v_sender_local_code
                );
                if ( v_source_halo_code is not null )
                or ( v_sender_local_code is not null ) then
                    log_debug('API_PROCESS_REQUEST', 'Calling MPD_EXPORT_JSON.LOOKUP_SUBSTANCE_LIST_JSON...');
                    v_ack := mpd_export_json.lookup_substance_list_json(
                        p_halo_code_source  => v_source_halo_code,
                        p_sender_local_code => v_sender_local_code
                    );
                    p_status_code_out := 200;
                else
                    log_debug('API_PROCESS_REQUEST', 'SUBSTANCE_NAME_VARIATION parameter missing from request.');
                    v_ack := halo_messaging.get_template_ack(
                        p_status  => 'ERROR',
                        p_code    => v_sqlcode,
                        p_message => 'The API method invoked expects a HALO_CODE_SOURCE and/or a SENDER_LOCAL_CODE parameter.  Please provide parameters (For example: {"SENDER_LOCAL_CODE": "1234"}).'
                    );

                    p_status_code_out := 400;
                end if;

            else
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => 'The API method invoked ('
                                 || p_method_in
                                 || ') is not recognized by MPD_EXPORT_JSON.  Cannot process the request.  Please report this to support@insife.com with details of your message.  We are sorry for any inconvenience caused.'
                );

                p_status_code_out := 400;
        end case;

      -- Request OK, Processed OK, but No Ack response was generated
        if
            ( p_status_code_out = 200 )
            and ( v_ack is null )
        then
            log_warn('API_PROCESS_REQUEST', 'Acknowledgement response was not produced!');
            p_status_code_out := 500;
            v_ack := halo_messaging.get_template_ack(
                p_status  => 'ERROR',
                p_code    => to_char(p_status_code_out),
                p_message => mpd_export_json.k_friendly_error_message
            );

        end if;

      -- Return result
        p_ack_out := v_ack;
        log_debug('API_PROCESS_REQUEST',
                  'END.  Returned Ack of length=' || length(v_ack));
    exception
        when others then
         -- Unhandled, unexpected exception!
            v_sqlcode := sqlcode;
            p_status_code_out := 500;
            log_error('API_PROCESS_REQUEST',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            if mpd_export_json.k_debug_return_real_errors then
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => 'Unhandled error: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace()
                );
            else
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => mpd_export_json.k_friendly_error_message
                );
            end if;

            p_ack_out := v_ack;
    end api_process_request;

end mpd_export_json;
/

