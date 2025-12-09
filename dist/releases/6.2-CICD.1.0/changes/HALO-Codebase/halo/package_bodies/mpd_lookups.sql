-- liquibase formatted sql
-- changeset HALO:1764246326065 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mpd_lookups.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mpd_lookups.sql:null:b4f6f58dfed237ae771bf4374bc775bab8fdbcb5:create

create or replace package body halo.mpd_lookups as
/******************************************************************************
   NAME:       MPD_LOOKUPS
   PURPOSE:    Lookup conversions between public Code and internal ID
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.5        2025/07/07  lomaxd     24. Added function GET_PHARM_FORM_PARENT_ID + GET_SOURCE_HALO_CODE_BY_SLC.
   3.41       2024/11/06  lomaxd     23. Bugfix: Use the correct procedure MASTER.CREATE_INITIAL_REVISION_SUB_GRP.
   3.4        2024/02/02  lomaxd     22. Added overloads for GET_PHARM_FORM_BY_NAME_ID for deduplication check by Name + Source.
   3.3        2023/12/01  lomaxd     34. Swallow NO_DATA_FOUND exceptions and return NULL throughout.  (Only raise for other exceptions).
   3.2        2023/11/14  lomaxd     33. Synchronized updated constants with new MPD_PI_SP.  (v5+)
   3.12       2023/09/20  lomaxd     32. Added fallback to other fields for GET_NAME_VARIATION_TYPE_ID.
   3.11       2023/09/19  lomaxd     31. Added more substitutions in GET_CONCENTRATION_UNIT_ID.
   3.1        2023/09/14  lomaxd     30. Added GET_UNSPECIFIC_TERM function.
   3.04       2023/09/08  lomaxd     29. Config bugfix to treat NVTs for Sentinel as equivalent to standard Halo (NPCG + PBG vs. Sci Ing. Group + MP Group).
   3.03       2023/08/18  lomaxd     28. Modified GET_BOOLEAN_CODE which takes NUMBER not to default result to FALSE, but NULL to be consistent.
   3.02       2023/08/18  lomaxd     27. Added GET_BOOLEAN_CODE taking BOOLEAN value as input parameter.
   3.01       2023/08/11  lomaxd     26. HLP-6060: Added function GET_UNSPECIFIC_TERM.
   3.0        2023/07/19  lomaxd     25. Added functions to expose constants as deterministic functions for use in SQL.
   2.7        2023/06/16  lomaxd     24. Added 4 functions for getting MP/PHP/MPID/PHPID
   2.61       2023/05/05  lomaxd     23. Added GET_SOURCE_ID_BY_SLC function.
   2.6        2023/05/03  lomaxd     22. Added GET_SUBID_FROM_MPD_SUBSTANCE_ID to fetch local code for Substance ID (DKMA).
   2.5        2023/03/22  lomaxd     21. Added function GET_MP_NAME + overload
   2.4        2023/03/19  lomaxd     20. Added function GET_PHF_NAME_BY_CODE.
   2.31       2023/02/13  lomaxd     19. Added version to validate MedDRA function.
   2.3        2023/02/08  lomaxd     18. HLP-2099: Added missing Substance Group lookups.
   2.2        2023/02/07  lomaxd     17. Bugfix: Fixed case sensitivity of lookups by SENDER_LOCAL_CODE
   2.1        2023/01/30  lomaxd     16. HLP-3190: Eliminated GROUP_NAME from tables MPD_MP_GROUP + MPD_SCI_ING_GRP.
   2.0        2023/01/09  lomaxd     15. Added referential lookups by HALO_CODE_SOURCE + SENDER_LOCAL_CODE.
   1.8        2022/10/27  lomaxd     14. Added missing GET_SUBSTANCE_GROUP_ID by Master + Revision function
   1.7		  2022/10/03  lomaxd     13. Added VALIDATE_MASTER_TYPE_ID
  	1.6		  2022/08/09  lomaxd     12. Praveen added GET_ORG_MASTERID_FROM_SOURCEID.  Cleaned header.
   1.5        2022/07/29  lomaxd     11. HLP-1864: Added lookup functions for Master_ID and Revision to ID
   1.41       2022/07/16  lomaxd     10. Added Substance Group back reference as source ref in GPM.
   1.4        2022/07/13  Jaina      9. Added lookup function for MPD_SCI_ING_GRP_ID,MPD_SUBSTANCE_GROUP_ID and MPD_MP_GROUP_ID	
   1.32       2022/07/11  lomaxd     8. Fixed bug with Get Org ID.  Filter not needed.
   1.31       2022/05/27  lomaxd     7. Fixed Boolean conversion to return NULL if input not like Yes/True/No/False
   1.3        2022/05/27  lomaxd     6. Added Device Reg. Status + Risk Classification lookups
   1.2        2022/05/27  lomaxd     5. Moved remaining Device + License lookup functions from PRODUCT_MANAGEMENT [helpers] into here
   1.1        2022/05/26  lomaxd     4. Added Device lookup functions
   1.02       2022/05/17  lomaxd     3. Bugfix:  Substance Group HALO_CODE is now a VC, and should not be set.
   1.01       2022/05/16  lomaxd     2. Added tweaks to GET_AUTH_TYPE_CODE + GET_TERM_TYPE_CODE.
   1.0        2021/10/13  lomaxd     1. Created this package
******************************************************************************/

   -- *************************************************** Expose Constants as functions for SQL Queries ***************************************************

   -- Product/Substance Authorisation Types
   -- VW_LK_MPD_TERM_TYPE
    function f_k_at_unknown_id return number
        deterministic
    is
    begin
        return k_at_unknown_id;
    end;

    function f_k_at_investigational_id return number
        deterministic
    is
    begin
        return k_at_investigational_id;
    end;

    function f_k_at_proposed_id return number
        deterministic
    is
    begin
        return k_at_proposed_id;
    end;

    function f_k_at_authorised_id return number
        deterministic
    is
    begin
        return k_at_authorised_id;
    end;

    function f_k_at_user_id return number
        deterministic
    is
    begin
        return k_at_user_id;
    end;

    function f_k_at_global_id return number
        deterministic
    is
    begin
        return k_at_global_id;
    end;

   -- Term Types (shared with Authorisation Types)
    function f_k_tt_unknown_id return number
        deterministic
    is
    begin
        return k_tt_unknown_id;
    end;

    function f_k_tt_development_id return number
        deterministic
    is
    begin
        return k_tt_development_id;
    end;

    function f_k_tt_proposed_id return number
        deterministic
    is
    begin
        return k_tt_proposed_id;
    end;

    function f_k_tt_standard_id return number
        deterministic
    is
    begin
        return k_tt_standard_id;
    end;

    function f_k_tt_user_id return number
        deterministic
    is
    begin
        return k_tt_user_id;
    end;

    function f_k_tt_global_id return number
        deterministic
    is
    begin
        return k_tt_global_id;
    end;

   -- Product Types
   -- VW_LK_MPD_PRODUCT_TYPE
    function f_k_product_type_unknown_id return number
        deterministic
    is
    begin
        return k_product_type_unknown_id;
    end;

    function f_k_product_type_medicine_id return number
        deterministic
    is
    begin
        return k_product_type_medicine_id;
    end;

    function f_k_product_type_herbal_id return number
        deterministic
    is
    begin
        return k_product_type_herbal_id;
    end;

    function f_k_product_type_vaccine_id return number
        deterministic
    is
    begin
        return k_product_type_vaccine_id;
    end;

    function f_k_product_type_homeopathic_id return number
        deterministic
    is
    begin
        return k_product_type_homeopathic_id;
    end;

    function f_k_product_type_dietary_supp_id return number
        deterministic
    is
    begin
        return k_product_type_dietary_supp_id;
    end;

    function f_k_product_type_radio_id return number
        deterministic
    is
    begin
        return k_product_type_radio_id;
    end;

    function f_k_product_type_blood_prd_id return number
        deterministic
    is
    begin
        return k_product_type_blood_prd_id;
    end;

    function f_k_product_type_diag_agent_id return number
        deterministic
    is
    begin
        return k_product_type_diag_agent_id;
    end;

    function f_k_product_type_trad_med_id return number
        deterministic
    is
    begin
        return k_product_type_trad_med_id;
    end;

    function f_k_product_type_med_with_herbal_id return number
        deterministic
    is
    begin
        return k_product_type_med_with_herbal_id;
    end;

    function f_k_product_type_device_id return number
        deterministic
    is
    begin
        return k_product_type_device_id;
    end;

    function f_k_product_type_med_with_device_id return number
        deterministic
    is
    begin
        return k_product_type_med_with_device_id;
    end;

    function f_k_product_type_counterfeit_id return number
        deterministic
    is
    begin
        return k_product_type_counterfeit_id;
    end;

    function f_k_product_type_efag_id return number
        deterministic
    is
    begin
        return k_product_type_efag_id;
    end;

    function f_k_product_type_cosmetic_id return number
        deterministic
    is
    begin
        return k_product_type_cosmetic_id;
    end;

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

   -- *************************************************** HELPER FUNCTIONS: CODE TO ID ***************************************************

    function get_substance_group_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUBSTANCE_GROUP_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_substance_group_id
        into v_result
        from
                 mpd_substance_group sg
            join gom_process_master gpm on ( ( sg.master_id = gpm.master_id )
                                             and ( sg.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
            sg.halo_code = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_GROUP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_group_id;

    function get_substance_group_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SUBSTANCE_GROUP_ID', 'p_HALO_Code_Source='
                                           || p_halo_code_source
                                           || ', p_Sender_Local_Code='
                                           || p_sender_local_code);
        select
            mpd_substance_group_id
        into v_result
        from
                 mpd_substance_group sg
            join gom_process_master gpm on ( ( sg.master_id = gpm.master_id )
                                             and ( sg.revision = gpm.revision ) )
            left join mpd_st_source      s on sg.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(sg.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x');

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_GROUP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_group_id;

    function get_substance_group_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SUBSTANCE_GROUP_ID_CNN', 'p_HALO_Code_Source='
                                               || p_halo_code_source
                                               || ', p_Sender_Local_Code='
                                               || p_sender_local_code);
        select
            mpd_substance_group_id
        into v_result
        from
                 mpd_substance_group sg
            join gom_process_master gpm on ( ( sg.master_id = gpm.master_id )
                                             and ( sg.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            left join mpd_st_source      s on sg.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(sg.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x');

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_GROUP_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_group_id_cnn;

    function get_substance_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_pk number;
    begin
        log_debug('GET_SUBSTANCE_GROUP_ID', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision);

      -- Get the GET_SUBSTANCE_GROUP_ID for this Master + Revision (even if nullified)
        select
            g.mpd_substance_group_id
        into v_pk
        from
            mpd_substance_group g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

        return v_pk;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_GROUP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_pk;
    end get_substance_group_id;

    function get_substance_group_id (
        p_master_id in number
    ) return number is
        v_pk number;
    begin
        log_debug('GET_SUBSTANCE_GROUP_ID', 'BEGIN p_Master_ID=' || p_master_id);

      -- Get the GET_SUBSTANCE_GROUP_ID for this Master + Revision (even if nullified)
        select
            g.mpd_substance_group_id
        into v_pk
        from
                 mpd_substance_group g
            join gom_process_master gpm on g.master_id = gpm.master_id
                                           and g.revision = gpm.revision
                                           and gpm.current_revision = 1
        where
            g.master_id = p_master_id;

        return v_pk;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_GROUP_ID',
                      'Unhandled exception (trying to fetch PK for p_Master_ID='
                      || to_char(p_master_id)
                      || ': '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_pk;
    end get_substance_group_id;

    procedure add_sub_group_member (
        p_sub_grp_id in number,
        p_sub_id     in number
    ) is
    begin
      -- Make the Substance a member of the Substance Group (version specific)
        merge into mpd_substance_group_substance tgt
        using (
            select
                p_sub_grp_id mpd_substance_group_id,  -- Our FK
                p_sub_id     mpd_substance_id         -- Our FK
            from
                dual
        ) src on ( ( src.mpd_substance_group_id = tgt.mpd_substance_group_id )
                   and ( src.mpd_substance_id = tgt.mpd_substance_id ) )
        when not matched then
        insert (
            tgt.mpd_substance_group_substance_id,
            tgt.mpd_substance_group_id,
            tgt.mpd_substance_id )
        values
            ( seq_mpd_substance_group_substance_pk.nextval,
              src.mpd_substance_group_id,
              src.mpd_substance_id );

    end add_sub_group_member;

    procedure remove_sub_group_member (
        p_sub_grp_id in number,
        p_sub_id     in number
    ) is
    begin
      -- Make the Substance a member of the Substance Group (version specific)
        delete from mpd_substance_group_substance tgt
        where
                tgt.mpd_substance_group_id = p_sub_grp_id
            and tgt.mpd_substance_id = p_sub_id;

    end remove_sub_group_member;

    function create_sub_group_for_sub (
        p_base_sub_id in number
    ) return number is

        v_sub_grp_id    number;
        v_halo_code_sub varchar2(60 char);
        v_halo_code_sbg varchar2(60 char);
        v_type_id       number := k_sgt_auto_from_variant_id;
        v_sub_name      varchar2(2000 char);
        v_master_id     number;
        v_revision      number;
    begin
        log_debug('CREATE_SUB_GROUP_FOR_SUB', 'BEGIN');
   
      -- Get the Halo Code of the Substance
        v_halo_code_sub := get_sub_code(p_base_sub_id);
        log_debug('CREATE_SUB_GROUP_FOR_SUB', 'BEGIN Create Substance Group for p_Base_Sub_ID='
                                              || p_base_sub_id
                                              || ', having HALO_CODE='
                                              || v_halo_code_sub
                                              || '...');

      -- Try to find a Substance Group with this Substance Code as its Base Substance Halo Code
        begin
            log_debug('CREATE_SUB_GROUP_FOR_SUB',
                      'Trying to find existing Substance Group for BASE_SUBSTANCE_HALO_CODE='
                      || v_halo_code_sub
                      || ' and SUBSTANCE_GROUP_TYPE_ID='
                      || to_char(v_type_id)
                      || '...');

            select
                mpd_substance_group_id
            into v_sub_grp_id
            from
                     mpd_substance_group sg
                join gom_process_master gpm on ( ( sg.master_id = gpm.master_id )
                                                 and ( sg.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            where
                    sg.base_substance_halo_code = upper(trim(v_halo_code_sub))
                and sg.substance_group_type_id = v_type_id;

            log_debug('CREATE_SUB_GROUP_FOR_SUB',
                      'Found existing Group, having ID=' || to_char(v_sub_grp_id));
        exception
            when no_data_found then
            -- Allocate new Substance Group
                v_sub_grp_id := seq_mpd_substance_group_pk.nextval;
         
            -- Get Substance Name of Base Substance; this will become the Substance Group name
                v_sub_name := get_sub_name_by_id(p_base_sub_id);

            -- Create a dang master
                log_info('CREATE_SUB_GROUP_FOR_SUB',
                         'Create new Master for Susbtance Group, having ID='
                         || to_char(v_sub_grp_id)
                         || ', HALO_CODE='
                         || v_halo_code_sbg
                         || ', for base Substance having name='
                         || v_sub_name
                         || '...');

                v_master_id := master.create_initial_revision_sub_grp(
                    p_title       => v_sub_name,
                    p_description => 'Auto created Substance Group for: ' || v_sub_name,
                    p_source_key  => p_base_sub_id
                );

                v_revision := 1;
                v_halo_code_sbg := 'SBG' || trim(to_char(v_master_id));

            -- Insert new Substance Group
                log_info('CREATE_SUB_GROUP_FOR_SUB',
                         'Inserting new Susbtance Group, having ID='
                         || to_char(v_sub_grp_id)
                         || ', Master='
                         || v_master_id
                         || ', Revision='
                         || to_char(v_revision)
                         || 'for base Substance having HALO_CODE='
                         || v_halo_code_sub
                         || '...');

                insert into mpd_substance_group tgt (
                    mpd_substance_group_id,
                    master_id,
                    revision,
                    substance_group_type_id,
                    base_substance_halo_code,
                    mpd_st_source_id,
                    sender_local_code
                ) values ( v_sub_grp_id,
                           v_master_id,
                           v_revision,
                           v_type_id,
                           v_halo_code_sub,
                           null,
                           v_halo_code_sub );

            -- Make the Substance a member of this new Substance Group
                log_info('CREATE_SUB_GROUP_FOR_SUB',
                         'Adding Substance to Group, Group_ID='
                         || to_char(v_sub_grp_id)
                         || ', Substance_ID='
                         || to_char(p_base_sub_id)
                         || '...;');

                add_sub_group_member(
                    p_sub_grp_id => v_sub_grp_id,
                    p_sub_id     => p_base_sub_id
                );
            when others then
                raise;
        end;

        return v_sub_grp_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_SUB_GROUP_FOR_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_sub_grp_id;
    end create_sub_group_for_sub;
   
   -- New Sub group procs:

--   FUNCTION GET_SUBSTANCE_GROUP_ID (p_HALO_Code IN VARCHAR2) RETURN NUMBER IS
--
--      v_PK   NUMBER;
--
--   BEGIN
--      SELECT MPD_SUBSTANCE_GROUP_ID
--      INTO   v_PK
--      FROM
--      (
--         SELECT MPD_SUBSTANCE_GROUP_ID,
--                ROW_NUMBER() OVER (ORDER BY G.REVISION DESC) RN
--         FROM   MPD_SUBSTANCE_GROUP G
--         WHERE  G.HALO_CODE = UPPER(p_HALO_Code)
--      )
--      WHERE RN = 1;
--
--      RETURN v_PK;
--   END GET_SUBSTANCE_GROUP_ID;

--   FUNCTION GET_SUBSTANCE_GROUP_ID (p_Master_ID IN NUMBER, p_Revision IN NUMBER) RETURN NUMBER IS
--
--      v_PK   NUMBER;
--
--   BEGIN
--      SELECT MPD_SUBSTANCE_GROUP_ID
--      INTO   v_PK
--      FROM   MPD_SUBSTANCE_GROUP G
--      WHERE  G.MASTER_ID = p_Master_ID
--      AND    G.REVISION = p_Revision;
--
--      RETURN v_PK;
--   END GET_SUBSTANCE_GROUP_ID;

    function get_sub_grp_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID', 'v_Halo_Code=' || v_halo_code);
        select
            g.master_id
        into v_result
        from
            mpd_substance_group g
        where
                upper(g.halo_code) = v_halo_code
            and g.master_id is not null
            and rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id;

    function get_sub_grp_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID', 'v_halo_code_source='
                                          || v_halo_code_source
                                          || ', v_sender_local_code='
                                          || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_substance_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision ) )
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id;

    function get_sub_grp_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID_CNN', 'v_Halo_Code=' || v_halo_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_substance_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                where
                        g.halo_code = v_halo_code
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id_cnn;

    function get_sub_grp_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID_CNN', 'v_halo_code_source='
                                              || v_halo_code_source
                                              || ', v_sender_local_code='
                                              || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_substance_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id_cnn;

    function get_sub_grp_master_id_by_name (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID_BY_NAME', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 gom_process_master gpm
            join mpd_substance_group g on gpm.master_id = g.master_id
                                          and gpm.revision = g.revision
        where
                upper(gpm.master_title) = v_name
            and g.master_id is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id_by_name;

    function get_sub_grp_master_id_by_name_cnn (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_SUB_GRP_MASTER_ID_BY_NAME_CNN', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 mpd_substance_group g
            join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                             and ( g.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
                upper(gpm.master_title) = v_name
            and g.master_id is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_MASTER_ID_BY_NAME_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_master_id_by_name_cnn;

    function get_source_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SOURCE_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_st_source_id
        into v_result
        from
            mpd_st_source lk
        where
                lk.halo_code = v_halo_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_source_id;

    function get_source_id_by_slc (
        p_sender_local_code in varchar2
    ) return number is
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SOURCE_ID_BY_SLC', 'v_Sender_Local_Code=' || v_sender_local_code);
        select distinct
            mpd_st_source_id
        into v_result
        from
            mpd_st_source lk
        where
                upper(lk.sender_local_code) = v_sender_local_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when no_data_found then
         -- Will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SOURCE_ID_BY_SLC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_source_id_by_slc;

    function get_source_halo_code_by_slc (
        p_sender_local_code in varchar2
    ) return varchar2 is

        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            varchar2(60 char);
    begin
        log_info('GET_SOURCE_HALO_CODE_BY_SLC', 'v_Sender_Local_Code=' || v_sender_local_code);
        select distinct
            lk.halo_code
        into v_result
        from
            mpd_st_source lk
        where
                upper(lk.sender_local_code) = v_sender_local_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_HALO_CODE_BY_SLC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_source_halo_code_by_slc;

    function get_source_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SOURCE_ID', 'v_HALO_Code_Source='
                                  || v_halo_code_source
                                  || ', v_Sender_Local_Code='
                                  || v_sender_local_code);
        select /*+ ORDERED */
            s.mpd_st_source_id
        into v_result
        from
            mpd_st_source s
            left join mpd_st_source s2 on s.mpd_st_source_id = s2.mpd_st_source_id
        where
                upper(s.sender_local_code) = v_sender_local_code
            and nvl(s2.halo_code, 'x') = nvl(v_halo_code_source, 'x')
            and s.replaced_date is null
            and s.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_source_id;

    function get_source_by_name_id (
        p_term in varchar2
    ) return number is
        v_term   varchar2(200 char) := upper(trim(p_term));
        v_result number;
    begin
        log_info('GET_SOURCE_BY_NAME_ID', 'v_term=' || v_term);
        select
            mpd_st_source_id
        into v_result
        from
            mpd_st_source lk
        where
                upper(lk.source_name) = v_term
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SOURCE_BY_NAME_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_source_by_name_id;

    function get_atc_id (
        p_atc_code in varchar2
    ) return number is
        v_atc_code varchar2(60 char) := upper(trim(p_atc_code));
        v_result   number;
    begin
        log_info('GET_ATC_ID', 'v_ATC_Code=' || v_atc_code);
        select
            mpd_st_atc_id
        into v_result
        from
            (
                select
                    mpd_st_atc_id,
                    row_number()
                    over(partition by atc_code
                         order by
                             term_type_id desc
                    ) rn
                from
                    mpd_st_atc lk
                where
                        lk.atc_code = v_atc_code
                    and lk.replaced_date is null
                    and lk.nullified_date is null
            )
        where
            rn = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ATC_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_atc_id;

    function get_atc_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_ATC_ID', 'v_Halo_Code_Source='
                               || v_halo_code_source
                               || ', v_Sender_Local_Code='
                               || v_sender_local_code);
        select
            mpd_st_atc_id
        into v_result
        from
            (
                select
                    mpd_st_atc_id,
                    row_number()
                    over(partition by atc_code
                         order by
                             term_type_id desc
                    ) rn
                from
                    mpd_st_atc    a
                    left join mpd_st_source s on a.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(a.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and s.halo_code = p_halo_code_source
                    and a.replaced_date is null
                    and a.nullified_date is null
            )
        where
            rn = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ATC_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_atc_id;

    function get_mfl_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MFL_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_st_mfl_id
        into v_result
        from
            mpd_st_mfl lk
        where
                lk.halo_code = v_halo_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFL_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mfl_id;

    function get_mfl_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_MFL_ID', 'v_HALO_Code_Source='
                               || v_halo_code_source
                               || ', v_Sender_Local_Code='
                               || v_sender_local_code);
        select
            mpd_st_mfl_id
        into v_result
        from
            mpd_st_mfl    m
            left join mpd_st_source s on m.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(m.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
            and m.replaced_date is null
            and m.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFL_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mfl_id;

    function get_mp_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MP_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mp.mpd_mp_id
        into v_result
        from
                 mpd_mp mp
            join gom_process_master gpm on ( ( mp.master_id = gpm.master_id )
                                             and ( mp.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
            mp.halo_code = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_id;

    function get_mp_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_mp_id number;
    begin
        log_debug('GET_MP_ID', 'BEGIN p_Master_ID='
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

        return v_mp_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_id;

    function get_mp_id_from_php_halo_code (
        p_halo_code_php in varchar2
    ) return number is
        v_mp_id number;
    begin
        log_debug('GET_MP_ID_FROM_PHP_HALO_CODE', 'BEGIN p_HALO_CODE_PHP=' || p_halo_code_php);

      -- Get the MP ID for the PP specified by HALO_CODE
        select /*+ IDX_MPD_MP_PP_HALO_CODE*/
            mp.mpd_mp_id
        into v_mp_id
        from
            mpd_mp mp
        where
            exists (
                select
                    1
                from
                    mpd_mp_pp pp
                where
                        pp.mpd_mp_id = mp.mpd_mp_id
                    and pp.halo_code = upper(trim(p_halo_code_php))
            );

        return v_mp_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_ID_FROM_PHP_HALO_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_id_from_php_halo_code;

    function get_mpid_from_mpd_mp_id (
        p_mpd_mp_id        in number,
        p_source_halo_code in varchar2
    ) return number is
        v_mp_id number;
    begin
        log_debug('GET_MPID_FROM_MPD_MP_ID', 'BEGIN p_MPD_MP_ID=' || p_mpd_mp_id);

      -- Get the MPID for the MP specified by p_MPD_MP_ID + p_Source_HALO_CODE
        select
            src.public_mpid
        into v_mp_id
        from
            (
                select
                    mpid.public_mpid,
                    s.halo_code,
                    rank()
                    over(partition by mpid.public_mpid
                         order by
                             nvl2(s.halo_code, 1, 0) desc
                    ) rn   -- Prefer the record with the source
                from
                         mpd_mp mp
                    join mpd_mp_mpid   mpid on mp.mpd_mp_id = mpid.mpd_mp_id
                    left join mpd_st_source s on mpid.mpd_st_source_id = s.mpd_st_source_id
                where
                        mp.mpd_mp_id = p_mpd_mp_id
                    and ( ( s.halo_code = p_source_halo_code )
                          or ( mpid.mpd_st_source_id is null ) )   -- Match requested source as well as no source
                group by
                    mpid.public_mpid,
                    s.halo_code
            ) src
        where
            rn = 1;

        return v_mp_id;
    exception
        when no_data_found then
            log_debug('GET_MPID_FROM_MPD_MP_ID', 'No PUBLIC_MPID for p_MPD_MP_ID=' || p_mpd_mp_id);
            return null;
        when too_many_rows then
            log_debug('GET_MPID_FROM_MPD_MP_ID', 'More than one unique PUBLIC_MPID for p_MPD_MP_ID='
                                                 || p_mpd_mp_id
                                                 || ' (nothing returned for safety)');
            return null;
        when others then
         -- Log Error
            log_error('GET_MPID_FROM_MPD_MP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mpid_from_mpd_mp_id;

    function get_pp_id_from_php_halo_code (
        p_halo_code_php in varchar2
    ) return number is
        v_mp_pp_id number;
    begin
        log_debug('GET_PP_ID_FROM_PHP_HALO_CODE', 'BEGIN p_HALO_CODE_PHP=' || p_halo_code_php);

      -- Get the MP ID for the PP specified by HALO_CODE
        select /*+ IDX_MPD_MP_PP_HALO_CODE*/
            pp.mpd_mp_pp_id
        into v_mp_pp_id
        from
            mpd_mp_pp pp
        where
            pp.halo_code = upper(trim(p_halo_code_php));

        return v_mp_pp_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_PP_ID_FROM_PHP_HALO_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_pp_id_from_php_halo_code;

    function get_phpid_from_mpd_pp_id (
        p_mpd_mp_pp_id     in number,
        p_source_halo_code in varchar2
    ) return number is
        v_mp_id number;
    begin
        log_debug('GET_PHPID_FROM_MPD_PP_ID', 'BEGIN p_MPD_MP_PP_ID=' || p_mpd_mp_pp_id);

      -- Get the PHPID for the PP specified by p_MPD_MP_PP_ID + p_Source_HALO_CODE
        select
            src.public_phpid
        into v_mp_id
        from
            (
                select
                    phpid.public_phpid,
                    s.halo_code,
                    rank()
                    over(partition by phpid.public_phpid
                         order by
                             nvl2(s.halo_code, 1, 0) desc
                    ) rn   -- Prefer the record with the source
                from
                         mpd_mp_pp pp
                    join mpd_mp_pp_phpid phpid on pp.mpd_mp_pp_id = phpid.mpd_mp_pp_id
                    left join mpd_st_source   s on phpid.mpd_st_source_id = s.mpd_st_source_id
                where
                        pp.mpd_mp_pp_id = p_mpd_mp_pp_id
                    and ( ( s.halo_code = p_source_halo_code )
                          or ( phpid.mpd_st_source_id is null ) )   -- Match requested source as well as no source
                group by
                    phpid.public_phpid,
                    s.halo_code
            ) src
        where
            rn = 1;

        return v_mp_id;
    exception
        when no_data_found then
            log_debug('GET_PHPID_FROM_MPD_PP_ID', 'No PUBLIC_PHPID for p_MPD_MP_PP_ID=' || p_mpd_mp_pp_id);
            return null;
        when too_many_rows then
            log_debug('GET_PHPID_FROM_MPD_PP_ID', 'More than one unique PUBLIC_PHPID for p_MPD_MP_PP_ID='
                                                  || p_mpd_mp_pp_id
                                                  || ' (nothing returned for safety)');
            return null;
        when others then
         -- Log Error
            log_error('GET_PHPID_FROM_MPD_PP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_phpid_from_mpd_pp_id;

    function get_mp_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MP_MASTER_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mp.master_id
        into v_result
        from
            mpd_mp mp
        where
                mp.halo_code = v_halo_code
            and mp.master_id is not null
            and rownum = 1;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_master_id;

    function get_mp_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_MP_MASTER_ID', 'v_HALO_Code_Source='
                                     || v_halo_code_source
                                     || ', v_Sender_Local_Code='
                                     || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    mp.master_id
                from
                         mpd_mp mp
                    join gom_process_master gpm on ( ( mp.master_id = gpm.master_id )
                                                     and ( mp.revision = gpm.revision ) )
                    left join mpd_st_source      s on mp.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(mp.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and mp.master_id is not null
                order by
                    mp.master_id   -- Deterministic 
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_master_id;

    function get_mp_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MP_MASTER_ID_CNN', 'v_Halo_Code=' || v_halo_code);
        select
            master_id
        into v_result
        from
            (
                select
                    mp.master_id
                from
                         mpd_mp mp
                    join gom_process_master gpm on ( ( mp.master_id = gpm.master_id )
                                                     and ( mp.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                where
                        mp.halo_code = v_halo_code
                    and mp.master_id is not null
                order by
                    mp.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_master_id_cnn;

    function get_mp_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_MP_MASTER_ID_CNN', 'v_HALO_Code_Source='
                                         || v_halo_code_source
                                         || ', v_Sender_Local_Code='
                                         || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    mp.master_id
                from
                         mpd_mp mp
                    join gom_process_master gpm on ( ( mp.master_id = gpm.master_id )
                                                     and ( mp.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on mp.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(mp.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and mp.master_id is not null
                order by
                    mp.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_master_id_cnn;

    function get_mp_group_id (
        p_halo_code in varchar2
    ) return number is
        v_pk number;
    begin
        select
            mpd_mp_group_id
        into v_pk
        from
            (
                select
                    mpd_mp_group_id,
                    row_number()
                    over(
                        order by
                            g.revision desc
                    ) rn
                from
                    mpd_mp_group g
                where
                    g.halo_code = upper(p_halo_code)
            )
        where
            rn = 1;

        return v_pk;
    end get_mp_group_id;

    function get_mp_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_pk number;
    begin
        select
            mpd_mp_group_id
        into v_pk
        from
            mpd_mp_group g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

        return v_pk;
    end get_mp_group_id;

    function get_mp_group_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID', 'v_Halo_Code=' || v_halo_code);
        select
            g.master_id
        into v_result
        from
            mpd_mp_group g
        where
                g.halo_code = v_halo_code
            and g.master_id is not null
            and rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id;

    function get_mp_group_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID', 'v_halo_code_source='
                                           || v_halo_code_source
                                           || ', v_sender_local_code='
                                           || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_mp_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision ) )
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id;

    function get_mp_group_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID_CNN', 'v_Halo_Code=' || v_halo_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_mp_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                where
                        g.halo_code = v_halo_code
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id_cnn;

    function get_mp_group_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID_CNN', 'v_halo_code_source='
                                               || v_halo_code_source
                                               || ', v_sender_local_code='
                                               || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_mp_group g
                    join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                                     and ( g.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id_cnn;

    function get_mp_group_master_id_by_name (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID_BY_NAME', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 gom_process_master gpm
            join mpd_mp_group g on gpm.master_id = g.master_id
                                   and gpm.revision = g.revision
        where
                upper(gpm.master_title) = v_name
      --AND    NVL(GPM.MASTER_DEACTIVATED, 0) = 0   -- See Current Not-Null (CNN) version!
            and g.master_id is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id_by_name;

    function get_mp_group_master_id_by_name_cnn (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_MP_GROUP_MASTER_ID_BY_NAME_CNN', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 mpd_mp_group g
            join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                             and ( g.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
                upper(gpm.master_title) = v_name
            and g.master_id is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_MASTER_ID_BY_NAME_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_mp_group_master_id_by_name_cnn;

    function get_sci_ing_group_code (
        p_master_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_SCI_ING_GROUP_CODE', 'BEGIN p_Master_ID=' || p_master_id);
        select
            g.halo_code
        into v_halo_code
        from
            mpd_sci_ing_grp g
        where
                g.master_id = p_master_id
            and g.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sci_ing_group_code;

    function get_sci_ing_group_code (
        p_sci_ing_grp_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_SCI_ING_GROUP_CODE', 'BEGIN p_SCI_ING_GRP_ID=' || p_sci_ing_grp_id);
        select
            g.halo_code
        into v_halo_code
        from
            mpd_sci_ing_grp g
        where
                g.mpd_sci_ing_grp_id = p_sci_ing_grp_id
            and g.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sci_ing_group_code;

    function get_sci_ing_grp_id (
        p_halo_code in varchar2
    ) return number is
        v_pk number;
    begin
        select
            mpd_sci_ing_grp_id
        into v_pk
        from
            (
                select
                    mpd_sci_ing_grp_id,
                    row_number()
                    over(
                        order by
                            g.revision desc
                    ) rn
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = upper(p_halo_code)
            )
        where
            rn = 1;

        return v_pk;
    end get_sci_ing_grp_id;

    function get_sci_ing_grp_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_pk number;
    begin
        log_debug('GET_SCI_ING_GRP_ID', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);

      -- Get the MPD_SCI_ING_GRP_ID for this Master + Revision (even if nullified)
        select
            g.mpd_sci_ing_grp_id
        into v_pk
        from
            mpd_sci_ing_grp g
        where
                g.master_id = p_master_id
            and g.revision = p_revision;

        return v_pk;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GRP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sci_ing_grp_id;

    function get_sci_ing_group_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID', 'v_Halo_Code=' || v_halo_code);
        select
            g.master_id
        into v_result
        from
            mpd_sci_ing_grp g
        where
                g.halo_code = v_halo_code
            and g.master_id is not null
            and rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id;

    function get_sci_ing_group_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID_CNN', 'v_Halo_Code=' || v_halo_code);
        select
            g.master_id
        into v_result
        from
                 mpd_sci_ing_grp g
            join gom_process_master gpm on g.master_id = gpm.master_id
                                           and g.revision = gpm.revision
                                           and gpm.current_revision = 1
                                           and nvl(gpm.master_deactivated, 0) = 0
        where
                g.halo_code = v_halo_code
            and g.master_id is not null
            and rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id_cnn;

    function get_sci_ing_group_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID', 'v_HALO_Code_Source='
                                                || v_halo_code_source
                                                || ', v_Sender_Local_Code='
                                                || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on ( g.master_id = gpm.master_id )
                                                   and ( g.revision = gpm.revision )
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id;

    function get_sci_ing_group_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID_CNN', 'v_HALO_Code_Source='
                                                    || v_halo_code_source
                                                    || ', v_Sender_Local_Code='
                                                    || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    g.master_id
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                                                   and gpm.current_revision = 1
                                                   and nvl(gpm.master_deactivated, 0) = 0
                    left join mpd_st_source      s on g.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(g.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and g.master_id is not null
                order by
                    g.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id_cnn;

    function get_sci_ing_group_master_id_by_name (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID_BY_NAME', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 gom_process_master gpm
            join mpd_sci_ing_grp g on gpm.master_id = g.master_id
                                      and gpm.revision = g.revision
        where
                upper(gpm.master_title) = v_name
            and g.master_id is not null;
      --AND    NVL(GPM.MASTER_DEACTIVATED, 0) = 0;   -- See Current Not-Null (CNN) version!
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id_by_name;

    function get_sci_ing_group_master_id_by_name_cnn (
        p_name in varchar2
    ) return number is
        v_name   varchar2(2000 char) := upper(trim(p_name));
        v_result number;
    begin
        log_info('GET_SCI_ING_GROUP_MASTER_ID_BY_NAME_CNN', 'v_name=' || v_name);
        select
            g.master_id
        into v_result
        from
                 mpd_sci_ing_grp g
            join gom_process_master gpm on ( ( g.master_id = gpm.master_id )
                                             and ( g.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
                upper(gpm.master_title) = v_name
            and g.master_id is not null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_ING_GROUP_MASTER_ID_BY_NAME_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sci_ing_group_master_id_by_name_cnn;

    function get_license_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_LICENSE_ID', 'v_Halo_Code=' || v_halo_code);
        select
            l.mpd_mp_license_id
        into v_result
        from
                 mpd_mp_license l
            join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                             and ( l.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
            l.halo_code = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LICENSE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_license_id;

    function get_license_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_license_id number;
    begin
        log_debug('GET_LICENSE_ID', 'BEGIN p_Master_ID='
                                    || p_master_id
                                    || ', p_Revision='
                                    || p_revision);

      -- Get the License ID for this Master + Revision (even if nullified)
        select
            d.mpd_mp_license_id
        into v_license_id
        from
            mpd_mp_license d
        where
                d.master_id = p_master_id
            and d.revision = p_revision;

        return v_license_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_id;

   -- Get the HALO_CODE for a License from its Master ID
    function get_license_code_from_master_id (
        p_master_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_LICENSE_CODE_FROM_MASTER_ID', 'BEGIN p_Master_ID=' || p_master_id);
        select
            l.halo_code
        into v_halo_code
        from
            mpd_mp_license l
        where
                l.master_id = p_master_id
            and l.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_CODE_FROM_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_code_from_master_id;

   -- Get the Master ID for a License by HALO_CODE
    function get_license_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_debug('GET_LICENSE_MASTER_ID', 'BEGIN');
        if p_halo_code is not null then
            select
                l.master_id
            into v_result
            from
                mpd_mp_license l
            where
                    l.halo_code = v_halo_code
                and l.master_id is not null
                and rownum = 1;

        end if;

        return v_result;
        log_debug('GET_LICENSE_MASTER_ID', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_master_id;

   -- Get the Master ID for a License by HALO_CODE
    function get_license_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_debug('GET_LICENSE_MASTER_ID_CNN', 'BEGIN');
        select
            l.master_id
        into v_result
        from
                 mpd_mp_license l
            join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                             and ( l.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
                l.halo_code = v_halo_code
            and l.master_id is not null
            and rownum = 1;

        return v_result;
        log_debug('GET_LICENSE_MASTER_ID_CNN', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_master_id_cnn;

   -- Get the Master ID for a License by HALO_CODE
    function get_license_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_debug('GET_LICENSE_MASTER_ID', 'BEGIN');
        select
            master_id
        into v_result
        from
            (
                select
                    l.master_id
                from
                         mpd_mp_license l
                    join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                                     and ( l.revision = gpm.revision ) )
                    left join mpd_st_source      s on l.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(l.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and l.master_id is not null
                order by
                    l.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
        log_debug('GET_LICENSE_MASTER_ID', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_master_id;

   -- Get the Master ID for a License by HALO_CODE
    function get_license_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_debug('GET_LICENSE_MASTER_ID_CNN', 'BEGIN');
        select
            master_id
        into v_result
        from
            (
                select
                    l.master_id
                from
                         mpd_mp_license l
                    join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                                     and ( l.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on l.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(l.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and l.master_id is not null
                order by
                    l.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
        log_debug('GET_LICENSE_MASTER_ID_CNN', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_LICENSE_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_license_master_id_cnn;

    function get_device_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_device_id number;
    begin
        log_info('GET_DEVICE_ID', 'v_Halo_Code=' || v_halo_code);
        select
            l.mpd_device_id
        into v_device_id
        from
                 mpd_device l
            join gom_process_master gpm on ( ( l.master_id = gpm.master_id )
                                             and ( l.revision = gpm.revision ) )
        where
            l.halo_code = v_halo_code;

        log_debug('GET_DEVICE_ID', 'END v_Device_ID=' || v_device_id);
        return v_device_id;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_device_id;
    end get_device_id;

    function get_device_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_device_id number;
    begin
        log_debug('GET_DEVICE_ID', 'BEGIN p_Master_ID='
                                   || p_master_id
                                   || ', p_Revision='
                                   || p_revision);

      -- Get the DEVICE ID for this Master + Revision (even if nullified)
        select
            d.mpd_device_id
        into v_device_id
        from
            mpd_device d
        where
                d.master_id = p_master_id
            and d.revision = p_revision;

        log_debug('GET_DEVICE_ID', 'END v_Device_ID=' || v_device_id);
        return v_device_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_DEVICE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_device_id;

    function get_device_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_device_id         number;
    begin
        log_debug('GET_DEVICE_ID_CNN', 'BEGIN p_Halo_Code_Source='
                                       || p_halo_code_source
                                       || ', p_Sender_Local_Code='
                                       || p_sender_local_code);

      -- Get the DEVICE ID for this Master + Revision (even if nullified)
        select
            mpd_device_id
        into v_device_id
        from
            (
                select
                    d.mpd_device_id
                from
                         mpd_device d
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on d.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(d.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and d.master_id is not null
                order by
                    d.master_id   -- Deterministic
            )
        where
            rownum = 1;

        log_debug('GET_DEVICE_ID_CNN', 'END v_Device_ID=' || v_device_id);
        return v_device_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_DEVICE_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_device_id_cnn;

    function get_device_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_DEVICE_MASTER_ID', 'v_HALO_Code_Source='
                                         || v_halo_code_source
                                         || ', v_Sender_Local_Code='
                                         || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    d.master_id
                from
                    mpd_device    d
                    left join mpd_st_source s on d.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(d.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and d.master_id is not null
                order by
                    d.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_device_master_id;

    function get_device_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_DEVICE_MASTER_ID_CNN', 'v_HALO_Code_Source='
                                             || v_halo_code_source
                                             || ', v_Sender_Local_Code='
                                             || v_sender_local_code);
        select
            master_id
        into v_result
        from
            (
                select
                    d.master_id
                from
                         mpd_device d
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on d.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(d.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and d.master_id is not null
                order by
                    d.master_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_device_master_id_cnn;

    function get_mpd_mp_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_mpd_mp_group_id number;
    begin
        log_debug('GET_MPD_MP_GROUP_ID', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Revision='
                                         || p_revision);

      -- Get the MPD_MP_GROUP_ID for this Master + Revision (even if nullified)
        select
            mp.mpd_mp_group_id
        into v_mpd_mp_group_id
        from
            mpd_mp_group mp
        where
                mp.master_id = p_master_id
            and mp.revision = p_revision;

        return v_mpd_mp_group_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MPD_MP_GROUP_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mpd_mp_group_id;

    function get_device_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_master_id number;
    begin
        log_info('GET_DEVICE_MASTER_ID', 'v_Halo_Code=' || v_halo_code);
        select
            d.master_id
        into v_master_id
        from
            mpd_device d
        where
                d.halo_code = v_halo_code
            and d.master_id is not null
            and rownum = 1;

        log_debug('GET_DEVICE_MASTER_ID', 'END v_Master_ID=' || v_master_id);
        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_master_id;
    end get_device_master_id;

    function get_device_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_master_id number;
    begin
        log_info('GET_DEVICE_MASTER_ID_CNN', 'v_Halo_Code=' || v_halo_code);
        select
            d.master_id
        into v_master_id
        from
                 mpd_device d
            join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                             and ( d.revision = gpm.revision )
                                             and ( gpm.current_revision = 1 )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
        where
                d.halo_code = v_halo_code
            and d.master_id is not null
            and rownum = 1;

        log_debug('GET_DEVICE_MASTER_ID_CNN', 'END v_Master_ID=' || v_master_id);
        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_master_id;
    end get_device_master_id_cnn;

    function get_admin_route_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_ADMIN_ROUTE_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_st_admin_route_id
        into v_result
        from
            mpd_st_admin_route lk
        where
                lk.halo_code = v_halo_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_admin_route_id;

    function get_admin_route_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_ADMIN_ROUTE_ID', 'v_HALO_Code_Source='
                                       || v_halo_code_source
                                       || ', v_Sender_Local_Code='
                                       || v_sender_local_code);
        select /*+ ORDERED */
            mpd_st_admin_route_id
        into v_result
        from
            mpd_st_admin_route a
            left join mpd_st_source      s on a.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(a.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
            and a.replaced_date is null
            and a.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_admin_route_id;

    function get_admin_route_by_name_id (
        p_term in varchar2
    ) return number is
        v_term   varchar2(200 char) := upper(trim(p_term));
        v_result number;
    begin
        log_info('GET_ADMIN_ROUTE_BY_NAME_ID', 'v_term=' || v_term);
        select
            mpd_st_admin_route_id
        into v_result
        from
            mpd_st_admin_route lk
        where
                upper(lk.admin_route_name) = v_term
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_BY_NAME_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_admin_route_by_name_id;

    function get_admin_route_by_name_id (
        p_term             in varchar2,
        p_halo_code_source in varchar2
    ) return number is

        v_term          varchar2(2000 char) := upper(trim(p_term));
        v_halo_code_src varchar2(60 char) := upper(trim(p_halo_code_source));
        v_result        number;
    begin
        log_info('GET_ADMIN_ROUTE_BY_NAME_ID', 'v_term='
                                               || v_term
                                               || ', v_halo_code_src='
                                               || v_halo_code_src);
        select
            mpd_st_admin_route_id
        into v_result
        from
            mpd_st_admin_route lk
            left join mpd_st_source      s on lk.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(lk.admin_route_name) = v_term
            and coalesce(s.halo_code, v_halo_code_src, '-1') = coalesce(v_halo_code_src, s.halo_code, '-1')
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_BY_NAME_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_admin_route_by_name_id;

    function get_pharm_form_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_PHARM_FORM_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_st_pharm_form_id
        into v_result
        from
            mpd_st_pharm_form lk
        where
                lk.halo_code = v_halo_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_pharm_form_id;

    function get_pharm_form_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_PHARM_FORM_ID', 'v_HALO_Code_Source='
                                      || v_halo_code_source
                                      || ', v_Sender_Local_Code='
                                      || v_sender_local_code);
        select
            mpd_st_pharm_form_id
        into v_result
        from
            mpd_st_pharm_form f
            left join mpd_st_source     s on f.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(f.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
            and f.replaced_date is null
            and f.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_pharm_form_id;

    function get_pharm_form_parent_id (
        p_halo_code        in varchar2,
        p_halo_code_source in varchar2
    ) return number is
        v_halo_code_source varchar2(60 char) := upper(trim(p_halo_code_source));
        v_result           number;
    begin
        log_info('GET_PHARM_FORM_PARENT_ID', 'p_HALO_Code='
                                             || p_halo_code
                                             || ', p_Halo_Code_Source='
                                             || p_halo_code_source);
        select
            src.mpd_st_pharm_form_id
        into v_result
        from
            (
                select
                    f.mpd_st_pharm_form_id,
                    f.mpd_st_source_id
                from
                    mpd_st_pharm_form f
                where
                    f.replaced_date is null
                    and f.nullified_date is null
                connect by
                    prior f.parent_st_pharm_form_id = f.mpd_st_pharm_form_id
                start with f.halo_code = p_halo_code
            )             src
            left join mpd_st_source s on src.mpd_st_source_id = s.mpd_st_source_id
        where
            nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x');

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_PARENT_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_pharm_form_parent_id;

    function get_pharm_form_by_name_id (
        p_term             in varchar2,
        p_halo_code_source in varchar2
    ) return number is

        v_term          varchar2(2000 char) := upper(trim(p_term));
        v_halo_code_src varchar2(60 char) := upper(trim(p_halo_code_source));
        v_result        number;
    begin
        log_info('GET_PHARM_FORM_BY_NAME_ID', 'v_term='
                                              || v_term
                                              || ', v_halo_code_src='
                                              || v_halo_code_src);
        select
            mpd_st_pharm_form_id
        into v_result
        from
            mpd_st_pharm_form lk
            left join mpd_st_source     s on lk.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(lk.pharm_form_name) = v_term
            and coalesce(s.halo_code, v_halo_code_src, '-1') = coalesce(v_halo_code_src, s.halo_code, '-1')
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_BY_NAME_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_pharm_form_by_name_id;

    function get_pharm_form_by_name_id (
        p_term in varchar2
    ) return number is
        v_term   varchar2(200 char) := upper(trim(p_term));
        v_result number;
    begin
        log_info('GET_PHARM_FORM_BY_NAME_ID', 'v_term=' || v_term);
        select
            mpd_st_pharm_form_id
        into v_result
        from
            mpd_st_pharm_form lk
        where
                upper(lk.pharm_form_name) = v_term
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_BY_NAME_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_pharm_form_by_name_id;

    function get_substance_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUBSTANCE_ID', 'v_Halo_Code=' || v_halo_code);
        select
            mpd_substance_id
        into v_result
        from
            mpd_substance lk
        where
                lk.halo_code = v_halo_code
            and lk.replaced_date is null
            and lk.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_id;

    function get_substance_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin
        log_info('GET_SUBSTANCE_ID', 'v_HALO_Code_Source='
                                     || v_halo_code_source
                                     || ', v_Sender_Local_Code='
                                     || v_sender_local_code);
        select /*+ ORDERED */
            mpd_substance_id
        into v_result
        from
            mpd_substance sb
            left join mpd_st_source s on sb.mpd_st_source_id = s.mpd_st_source_id
        where
                upper(sb.sender_local_code) = v_sender_local_code
            and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
            and sb.replaced_date is null
            and sb.nullified_date is null;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_substance_id;

   -- Translate MPD_SUBSTANCE_ID to a local code
    function get_subid_from_mpd_substance_id (
        p_mpd_substance_id        in number,
        p_mpd_st_source_halo_code in varchar2
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_SUBID_FROM_MPD_SUBSTANCE_ID', 'BEGIN p_MPD_SUBSTANCE_ID='
                                                     || p_mpd_substance_id
                                                     || ', p_MPD_ST_SOURCE_HALO_CODE='
                                                     || p_mpd_st_source_halo_code);
        begin
            select
                coalesce(sid.public_subid, s.sender_local_code, s.halo_code)
            into v_result
            from
                mpd_substance       s
                left join mpd_substance_subid sid on s.mpd_substance_id = sid.mpd_substance_id
                left join mpd_st_source       src on sid.mpd_st_source_id = src.mpd_st_source_id
            where
                    sid.mpd_substance_id = p_mpd_substance_id
                and coalesce(src.halo_code, p_mpd_st_source_halo_code, 'X') = coalesce(p_mpd_st_source_halo_code, src.halo_code, 'X')
                ;

        exception
            when others then
            -- Too many or none
                null;
        end;

        return v_result;
        log_debug('GET_SUBID_FROM_MPD_SUBSTANCE_ID', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUBID_FROM_MPD_SUBSTANCE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_subid_from_mpd_substance_id;

   -- Overloaded
    function get_subid_from_mpd_substance_id (
        p_mpd_substance_id in number
    ) return varchar2 is
    begin
        return get_subid_from_mpd_substance_id(
            p_mpd_substance_id        => p_mpd_substance_id,
            p_mpd_st_source_halo_code => null
        );
    end get_subid_from_mpd_substance_id;

    function get_sub_name_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUB_NAME_TYPE_ID', 'v_Halo_Code=' || v_halo_code);

      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_sub_snt
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_NAME_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_name_type_id;

    function get_term_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_TERM_TYPE_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Fix for AUTH* --> STD
        if v_halo_code like 'AUTH%' then
            v_halo_code := k_tt_standard_code;
        end if;
        
      -- Fix for ST* --> STD
        if v_halo_code like 'ST%' then
            v_halo_code := k_tt_standard_code;
        end if;
    
      -- Fix for INV* --> DEV
        if v_halo_code like 'INV%' then
            v_halo_code := k_tt_development_code;
        end if;
    
      -- Fix for DEV* --> DEV
        if v_halo_code like 'DEV%' then
            v_halo_code := k_tt_development_code;
        end if;

      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_term_type
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_TERM_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_term_type_id;

    function get_auth_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_AUTH_TYPE_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Fix for AUTH* --> STD
        if v_halo_code like 'AUTH%' then
            v_halo_code := k_tt_standard_code;
        end if;
        
      -- Fix for ST* --> STD
        if v_halo_code like 'ST%' then
            v_halo_code := k_tt_standard_code;
        end if;
    
      -- Fix for INV* --> DEV
        if v_halo_code like 'INV%' then
            v_halo_code := k_tt_development_code;
        end if;
    
      -- Fix for DEV* --> DEV
        if v_halo_code like 'DEV%' then
            v_halo_code := k_tt_development_code;
        end if;
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_auth_type
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_AUTH_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_auth_type_id;

    function get_name_variation_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(500 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_NAME_VARIATION_TYPE_ID', 'v_Halo_Code=' || v_halo_code);

      --   -- NAME VARIATION TYPES - N.B. it is important to put these in order of specificity, as some queries ORDER BY this
      --
      --   -- ^^^^^ LEAST SPECIFIC ^^^^^
      --
      --   k_PI_NVT_UNKNOWN_ID                 CONSTANT NUMBER := 0;      k_PI_NVT_UNKNOWN_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'UNKNOWN';           -- Uncoded
      --
      --   -- Other Name Variation Types
      --   k_PI_NVT_INSPECIFIC_TERM_ID         CONSTANT NUMBER := 2;      k_PI_NVT_INSPECIFIC_TERM_CODE         CONSTANT VARCHAR2(50 CHAR) := 'INSPECIFIC';        -- Inspecific term / Quality issue = practically useless
      --   
      --   -- Scientific Product Name Variation Types
      --   k_PI_NVT_SP_SUBSTANCE_ID            CONSTANT NUMBER := 6;      k_PI_NVT_SP_SUBSTANCE_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB';           -- Substance sits at the generic end of the spectrum, because there is no Brand, Strength or Pharm form information
      --   k_PI_NVT_SP_SUBSTANCE_VARIANT_ID    CONSTANT NUMBER := 7;      k_PI_NVT_SP_SUBSTANCE_VARIANT_CODE    CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB_VAR';       -- Substance sits at the generic end of the spectrum, because there is no Brand, Strength or Pharm form information.  Variant is slightly more info (salt).
      --   k_PI_NVT_SP_NAME_NPCG_ID            CONSTANT NUMBER := 9;      k_PI_NVT_SP_NAME_NPCG_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_NPCG';          -- for MHRA.  A User assigned name for a set of Ingredients only
      --   k_PI_NVT_SP_NAME_ID                 CONSTANT NUMBER := 10;     k_PI_NVT_SP_NAME_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING';           -- Ingredients
      --   k_PI_NVT_SP_NAME_STR_ID             CONSTANT NUMBER := 30;     k_PI_NVT_SP_NAME_STR_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR';       -- Ingredients + Strength
      --   k_PI_NVT_SP_NAME_PHF_ID             CONSTANT NUMBER := 50;     k_PI_NVT_SP_NAME_PHF_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_PHF';       -- Ingredients + Pharm Form
      --   k_PI_NVT_SP_NAME_STR_PHF_ID         CONSTANT NUMBER := 70;     k_PI_NVT_SP_NAME_STR_PHF_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR_PHF';   -- Ingredients + Strength + Pharm Form
      --   k_PI_NVT_SP_USER_DEFINED_ID         CONSTANT NUMBER := 90;     k_PI_NVT_SP_USER_DEFINED_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_USR';
      --   
      --   -- PI Product Name Variation Types - types after this point also carry brand information
      --   k_PI_NVT_PR_GP_PBG_ID               CONSTANT NUMBER := 100;    k_PI_NVT_PR_GRP_PBG_CODE              CONSTANT VARCHAR2(50 CHAR) := 'GRP_PBG';           -- for MHRA
      --   k_PI_NVT_PR_NAME_ID                 CONSTANT NUMBER := 110;    k_PI_NVT_PR_NAME_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM';           -- Brand Name
      --   k_PI_NVT_PR_NAME_STR_ID             CONSTANT NUMBER := 130;    k_PI_NVT_PR_NAME_STR_CODE             CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_STR';       -- Brand Name + Strength
      --   k_PI_NVT_PR_NAME_PHF_ID             CONSTANT NUMBER := 150;    k_PI_NVT_PR_NAME_PHF_CODE             CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_PHF';       -- Brand Name + Pharm Form
      --   k_PI_NVT_PR_NAME_STR_PHF_ID         CONSTANT NUMBER := 170;    k_PI_NVT_PR_NAME_STR_PHF_CODE         CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_STR_PHF';   -- Brand Name + Strength + Pharm Form
      --   k_PI_NVT_AUTH_NUMS_ID               CONSTANT NUMBER := 175;    k_PI_NVT_AUTH_NUMS_CODE               CONSTANT VARCHAR2(50 CHAR) := 'AUTH_NUM';          -- Authorisation Number should be specific.  But in the UK this is synonymous with SP and does not really carry Brand information, because the Formulation is authorised by MHRA.
      --   k_PI_NVT_PR_NAME_MP_MPIDS_ID        CONSTANT NUMBER := 180;    k_PI_NVT_PR_NAME_MP_MPIDS_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_MPID';          -- Specific Medicinal Product
      --   k_PI_NVT_PR_NAME_MP_PP_PHPIDS_ID    CONSTANT NUMBER := 190;    k_PI_NVT_PR_NAME_MP_PP_PHPIDS_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_PHPID';         -- Specific Medicinal Pharmaceutical Product
      --   k_PI_NVT_PR_USER_DEFINED_ID         CONSTANT NUMBER := 195;    k_PI_NVT_PR_USER_DEFINED_CODE         CONSTANT VARCHAR2(50 CHAR) := 'PRN_USR';
      --
      --   -- Devices
      --   k_PI_NVT_PR_DEV_GENERIC_NAME_ID     CONSTANT NUMBER := 200;    k_PI_NVT_PR_DEV_GENERIC_NAME_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_GN';
      --   k_PI_NVT_PR_DEV_FULL_NAME_ID        CONSTANT NUMBER := 210;    k_PI_NVT_PR_DEV_FULL_NAME_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_NAM';
      --   k_PI_NVT_PR_DEV_TRADE_NAME_ID       CONSTANT NUMBER := 220;    k_PI_NVT_PR_DEV_TRADE_NAME_CODE       CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADENAME';
      --   k_PI_NVT_PR_DEV_MODEL_ID            CONSTANT NUMBER := 230;    k_PI_NVT_PR_DEV_MODEL_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MODEL';
      --   k_PI_NVT_PR_DEV_BRAND_MODEL_ID      CONSTANT NUMBER := 240;    k_PI_NVT_PR_DEV_BRAND_MODEL_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_BRAND_MODEL';
      --   k_PI_NVT_PR_DEV_IDENTIFIER_ID       CONSTANT NUMBER := 250;    k_PI_NVT_PR_DEV_IDENTIFIER_CODE       CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_IDENT';
      --   k_PI_NVT_PR_DEV_DEVIDS_ID           CONSTANT NUMBER := 280;    k_PI_NVT_PR_DEV_DEVID_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEVID';
      --   k_PI_NVT_PR_DEV_USER_DEFINED_ID     CONSTANT NUMBER := 290;    k_PI_NVT_PR_DEV_USER_DEFINED_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_USR';
      --
      --   -- vvvvv MOST SPECIFIC vvvvv
  
      -- Get ID from Code
        begin
            select
                lv_numval1
            into v_result
            from
                gom_lv
            where
                    lv_refid = k_gom_lv_ref_id_pi_nvt
         -- Treat Sentinel / MHRA terminology as equivalent
         -- Mappings go here, but the NPCG/PBG ones were replaced by a single code, so this is not needed anymore
                and case upper(trim(lv_charval2))
                   --WHEN MPD_PI_SP.k_PI_NVT_SP_NAME_NPCG_CODE THEN MPD_PI_SP.k_PI_NVT_SP_NAME_SCI_ING_GRP_CODE  -- k_PI_NVT_SPN_SIG_CODE
                   --WHEN MPD_PI_SP.k_PI_NVT_PR_GRP_PBG_CODE THEN MPD_PI_SP.k_PI_NVT_PR_GRP_BRAND_FAMILY_CODE  -- k_PI_NVT_GRP_PGR_CODE
                    when 'ZZ' then
                        'ZZ'
                    else
                        upper(trim(lv_charval2))
                    end = case v_halo_code
                   --WHEN MPD_PI_SP.k_PI_NVT_SP_NAME_NPCG_CODE THEN MPD_PI_SP.k_PI_NVT_SP_NAME_SCI_ING_GRP_CODE  -- k_PI_NVT_SPN_SIG_CODE
                   --WHEN MPD_PI_SP.k_PI_NVT_PR_GRP_PBG_CODE THEN MPD_PI_SP.k_PI_NVT_PR_GRP_BRAND_FAMILY_CODE  -- k_PI_NVT_GRP_PGR_CODE
                    when 'ZZ' then
                        'ZZ'
                    else
                        v_halo_code
                          end
                and rownum = 1;

        exception
            when no_data_found then
                null;
        end;

      -- If not found, try Name
        if v_result is null then
            begin
                select
                    lv_numval1
                into v_result
                from
                    gom_lv
                where
                        lv_refid = k_gom_lv_ref_id_pi_nvt
            -- Treat Sentinel / MHRA terminology as equivalent
                    and upper(trim(lv_charval1)) = v_halo_code
                    and rownum = 1;

            exception
                when no_data_found then
                    null;
            end;
        end if;

      -- If still not found, try ID directly (undocumented "feature"!)
        if v_result is null then
            begin
                select
                    lv_numval1
                into v_result
                from
                    gom_lv
                where
                        lv_refid = k_gom_lv_ref_id_pi_nvt
            -- Treat Sentinel / MHRA terminology as equivalent
                    and upper(trim(to_char(lv_numval1))) = v_halo_code
                    and rownum = 1;

            exception
                when no_data_found then
                    null;
            end;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_NAME_VARIATION_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_name_variation_type_id;

    function get_auth_proc_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_AUTH_PROC_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_auth_proc
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_AUTH_PROC_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_auth_proc_id;

    function get_auth_status_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_AUTH_STATUS_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_auth_status
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_AUTH_STATUS_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_auth_status_id;

    function get_device_reg_status_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(100 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_DEVICE_REG_STATUS_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_device_reg_status
            and upper(lv_charval2) = upper(trim(v_halo_code));

        log_info('GET_DEVICE_REG_STATUS_ID',
                 'v_Halo_Code='
                 || v_halo_code
                 || ', v_result='
                 || to_char(v_result));

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_REG_STATUS_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_device_reg_status_id;

    function get_device_risk_class_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(100 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_DEVICE_RISK_CLASS_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_device_risk_class
            and upper(lv_charval2) = upper(trim(v_halo_code));

        log_info('GET_DEVICE_RISK_CLASS_ID',
                 'v_Halo_Code='
                 || v_halo_code
                 || ', v_result='
                 || to_char(v_result));

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_RISK_CLASS_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_device_risk_class_id;

    function get_boolean_id (
        p_text in varchar2
    ) return number is

        v_text   varchar2(60 char) := upper(trim(p_text));
        v_result number := null;
    begin
        log_info('GET_FLAG_ID', 'v_text=' || v_text);
        if ( v_text like 'Y%' )
        or ( v_text like 'T%' ) then
            v_result := 1;
        end if;

        if ( v_text like 'N%' )
        or ( v_text like 'F%' ) then
            v_result := 0;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_BOOLEAN_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_boolean_id;

    function get_product_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_HALO_CODE_FOR_PRODUCT_TYPE',
                 'p_HALO_Code=' || to_char(p_halo_code));
      
      -- Conversions
        case v_halo_code
            when 'MP' then
                v_halo_code := 'MEDICINE';
            else
                null;
        end case;

      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_product_type
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PRODUCT_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_product_type_id;

    function get_ing_role_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_ING_ROLE_ID', 'v_Halo_Code=' || v_halo_code);

      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_ing_role
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ING_ROLE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_ing_role_id;

    function get_legal_basis_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_LEGAL_BASIS_ID', 'v_Halo_Code=' || v_halo_code);

      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_legal_basis
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LEGAL_BASIS_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_legal_basis_id;

    function get_concentration_type_id (
        p_symbol in varchar2
    ) return number is
        v_symbol varchar2(60 char) := upper(trim(p_symbol));
        v_result number;
    begin
        log_info('GET_CONCENTRATION_TYPE_ID', 'v_symbol=' || v_symbol);
        begin
            select
                lk.lv_id  --LK.LV_NUMVAL1   -- TODO
            into v_result
            from
                halo.gom_lv lk
            where
                    lk.lv_refid = k_gom_lv_ref_id_con_type
                and upper(lk.lv_charval2) = v_symbol;   -- Primary Symbol column
        exception
            when others then
                null;
        end;

        if v_result is null then
            begin
                select
                    lk.lv_id  --LK.LV_NUMVAL1   -- TODO
                into v_result
                from
                    halo.gom_lv lk
                where
                        lk.lv_refid = k_gom_lv_ref_id_con_type
                    and upper(lk.lv_charval1) = v_symbol;   -- Secondary Symbol column
            exception
                when others then
                    null;
            end;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_type_id;

    function get_concentration_prefix_id (
        p_symbol in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := trim(p_symbol);   -- Dont upper!
        v_result    number;
    begin
        log_info('GET_CONCENTRATION_PREFIX_ID', 'v_Halo_Code=' || v_halo_code);
        select
            lk.lv_numval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_con_prefix
            and lk.lv_charval1 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_PREFIX_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_prefix_id;

    function get_concentration_unit_id_3try (
        p_symbol in varchar2
    ) return number is
        v_symbol varchar2(60 char) := trim(p_symbol);   -- Dont upper!
        v_result number;
    begin
        log_info('GET_CONCENTRATION_UNIT_ID_3TRY', 'v_symbol=' || v_symbol);

      -- Try against Primary Symbol column LV_CHARVAL1
        begin
            select
                lk.lv_numval1
            into v_result
            from
                halo.gom_lv lk
            where
                    lk.lv_refid = k_gom_lv_ref_id_uom
                and lk.lv_charval1 = v_symbol;

        exception
            when others then
                null;
        end;

      -- Try against Secondary Symbol column LV_CHARVAL2
        if v_result is null then
            begin
                select
                    lk.lv_numval1
                into v_result
                from
                    halo.gom_lv lk
                where
                        lk.lv_refid = k_gom_lv_ref_id_uom
                    and lk.lv_charval2 = v_symbol;

            exception
                when others then
                    null;
            end;
        end if;

      -- Try against Description column LV_CHARVAL3
        if v_result is null then
            begin
                select
                    lk.lv_numval1
                into v_result
                from
                    halo.gom_lv lk
                where
                        lk.lv_refid = k_gom_lv_ref_id_uom
                    and lk.lv_charval3 = v_symbol;

            exception
                when others then
                    null;
            end;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_UNIT_ID_3TRY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_unit_id_3try;

    function get_concentration_unit_id (
        p_symbol in varchar2
    ) return number is
        v_symbol varchar2(60 char) := trim(p_symbol);   -- Dont upper!
        v_result number;
   
   -- CHR(49845) = Greek Mu ?
    begin
        log_info('GET_CONCENTRATION_UNIT_ID', 'v_symbol=' || v_symbol);

      -- Try original
        v_result := get_concentration_unit_id_3try(v_symbol);

      -- If not found...
        if v_result is null then

         -- Manual mappings (case-sensitive)
            v_symbol :=
                case v_symbol
                    when 'anti-XA IU' then
                        '[anti''Xa''U]'
                    when 'DAgU'       then
                        '[D''ag''U]'
                    when 'IU/g'       then
                        '[iU]/g'
                    when 'IU/ml'      then
                        '[iU]/mL'
                    when 'kIU'        then
                        'k[iU]'
                    when 'l'          then
                        'L'
                    when 'MU/ml'      then
                        'mU/mL'
                    when chr(49845)
                         || 'g'       then
                        'ug'
                    when chr(49845)
                         || 'g/g'     then
                        'ug/g'
                    when chr(49845)
                         || 'g/h'     then
                        'ug/h'
                    when chr(49845)
                         || 'g/ml'    then
                        'ug/mL'
                    when chr(49845)
                         || 'l'       then
                        'uL'
                    when chr(49845)
                         || 'm'       then
                        'um'
                    when chr(49845)
                         || 'mol'     then
                        'umol'
                    when chr(49845)
                         || 'mol/ml'  then
                        'umol/mL'
                    when 'MCI'        then
                        'mCi'
                    when 'mEq'        then
                        'meq'
                    when 'mEq/l'      then
                        'meq/L'
                    when 'mg/l'       then
                        'mg/L'
                    when 'mg/ml'      then
                        'mg/mL'
                    when 'ml'         then
                        'mL'
                    when 'mmol/l'     then
                        'mmol/L'
                    when 'mmol/ml'    then
                        'mmol/mL'
                    when 'mol/l'      then
                        'mol/L'
                    when 'nmol/ml'    then
                        'nmol/mL'
                    when 'OZ'         then
                        '[oz_av]'
                    when 'ppm'        then
                        '[ppm]'
                    when 'PCENT'      then
                        '%'
                    when 'pH'         then
                        '[pH]'
                    when 'PFU'        then
                        '[PFU]'
--                        WHEN '' THEN ''
                end;

         -- Retry
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...
        if v_result is null then

         -- Manual mappings (case-insensitive)
            v_symbol :=
                case upper(v_symbol)
                    when 'CELLS'    then
                        '{cells}'
                    when 'CELLS/ML' then
                        '{cells}/mL'
                    when 'DILUTION' then
                        '{dilution}'
                    when 'IU'       then
                        '[iU]'
                    when 'UG'       then
                        'ug'
                    when 'UL'       then
                        'uL'
                    when 'UM'       then
                        'um'
                    when 'LB'       then
                        '[lb_av]'
--                        WHEN '' THEN ''
                end;
                     
         -- Retry
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...   Remove brackets [ ]   E.g. [pH] --> pH in Halo
        if v_result is null then
            v_symbol := replace(v_symbol, '[', '');
            v_symbol := replace(v_symbol, ']', '');
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...   Remove braces { }   E.g. {UNIT} --> UNIT
        if v_result is null then
            v_symbol := replace(v_symbol, '{', '');
            v_symbol := replace(v_symbol, '}', '');
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...   Remove parentheses   E.g. {UNIT} --> UNIT
        if v_result is null then
            v_symbol := replace(v_symbol, '(', '');
            v_symbol := replace(v_symbol, ')', '');
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...   Remove (s)   E.g. millicurie(s) --> millicurie
        if v_result is null then
            v_symbol := replace(v_symbol, '(s)', '');
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

      -- If not found...   Remove parentheses   E.g. (wibble) --> wibble
        if v_result is null then
            v_symbol := replace(v_symbol, '(', '');
            v_symbol := replace(v_symbol, ')', '');
            v_result := get_concentration_unit_id_3try(v_symbol);
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_UNIT_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_unit_id;

    function get_org_master_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin

      -- Find the existing Organisation
        select
            o.orgentities_id master_id
        into v_result
        from
            gom_orgentities o
        where
                o.halo_code = v_halo_code
            and o.orgentities_id is not null
            and rownum = 1;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id;

    function get_org_masterid_from_sourceid (
        p_sender_local_code in varchar2
    ) return number is
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin

      -- Find the existing Organisation
        select
            o.orgentities_id master_id
        into v_result
        from
            gom_orgentities o
        where
                upper(o.sender_local_code) = v_sender_local_code
            and o.orgentities_id is not null
            and rownum = 1;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTERID_FROM_SOURCEID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_masterid_from_sourceid;

    function get_org_master_id_cnn (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin

      -- Find the existing Organisation by HALO_CODE
        begin
            select
                o.orgentities_id master_id
            into v_result
            from
                     gom_orgentities o
                join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                                 and ( o.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            where
                    o.halo_code = v_halo_code
                and o.orgentities_id is not null
                and rownum = 1;

        exception
            when no_data_found then
                null;
            when others then
                raise;
        end;

      -- Find the existing Organisation by E2B_IDENTIFIER
        if v_result is null then
            select
                o.orgentities_id master_id
            into v_result
            from
                     gom_orgentities o
                join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                                 and ( o.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            where
                    upper(o.e2b_identifier) = v_halo_code
                and o.orgentities_id is not null
                and rownum = 1;

        end if;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id_cnn;

    function get_org_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin

      -- Find the existing Organisation
        select
            orgentities_id master_id
        into v_result
        from
            (
                select
                    o.orgentities_id
                from
                         gom_orgentities o
                    join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                                     and ( o.revision = gpm.revision ) )
                    left join mpd_st_source      s on o.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(o.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and o.orgentities_id is not null
                order by
                    o.orgentities_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id;

    function get_org_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number is

        v_halo_code_source  varchar2(60 char) := upper(trim(p_halo_code_source));
        v_sender_local_code varchar2(60 char) := upper(trim(p_sender_local_code));
        v_result            number;
    begin

      -- Find the existing Organisation
        select
            orgentities_id master_id
        into v_result
        from
            (
                select
                    o.orgentities_id
                from
                         gom_orgentities o
                    join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                                     and ( o.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    left join mpd_st_source      s on o.mpd_st_source_id = s.mpd_st_source_id
                where
                        upper(o.sender_local_code) = v_sender_local_code
                    and nvl(s.halo_code, 'x') = nvl(v_halo_code_source, 'x')
                    and o.orgentities_id is not null
                order by
                    o.orgentities_id   -- Deterministic
            )
        where
            rownum = 1;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id_cnn;

    function get_org_type_id (
        p_org_type_name in varchar2,
        p_wf_id         in number
    ) return number is

        v_org_type_name varchar2(2000 char) := upper(trim(p_org_type_name));
        v_wf_id         number := nvl(p_wf_id, master.k_wf_organisation_id);
        v_result        number;
    begin

      --CREATE OR REPLACE VIEW HALO.VW_ORG_TYPE_INT AS
      --SELECT LV_ID PK, LV_NUMVAL1 ORG_TYPE_ID, LV_CHARVAL1 ORG_TYPE_NAME, LV_IS_FACTORY FACTORY_FLAG
      --FROM   HALO.GOM_LV
      --WHERE  LV_REFID = 10
      --AND    LV_NUMVAL2 = 83;
      --
      --CREATE OR REPLACE VIEW HALO.VW_ORG_TYPE_EXT AS
      --SELECT LV_ID PK, LV_NUMVAL1 ORG_TYPE_ID, LV_CHARVAL1 ORG_TYPE_NAME, LV_IS_FACTORY FACTORY_FLAG
      --FROM   HALO.GOM_LV
      --WHERE  LV_REFID = 10
      --AND    LV_NUMVAL2 = 1282

      -- Find the Org Type
        select
            lv_numval1 org_type_id
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_master_type
            and lv_numval2 = v_wf_id
            and upper(trim(lv_charval1)) = v_org_type_name;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_type_id;

    function get_org_type_name (
        p_org_type_id in number,
        p_wf_id       in number
    ) return varchar2 is
        v_wf_id  number := nvl(p_wf_id, master.k_wf_organisation_id);
        v_result varchar2(2000 char);
    begin

      -- Find the Org Type
        select
            trim(lv_charval1) org_type_name
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_master_type
            and lv_numval2 = v_wf_id
            and lv_numval1 = p_org_type_id;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_TYPE_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_type_name;

    function get_sub_grp_type_id (
        p_halo_code in varchar2
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_info('GET_SUB_GRP_TYPE_ID', 'v_Halo_Code=' || v_halo_code);
      
      -- Get ID from Code
        select
            lv_numval1
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_sub_grp_type
            and lv_charval2 = v_halo_code;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_sub_grp_type_id;

    function get_org_master_id_by_e2bid_code (
        p_orgid in varchar2
    ) return number is
        v_master_id number;
    begin

      -- Find the existing Organisation
        select
            o.orgentities_id master_id
        into v_master_id
        from
                 gom_orgentities o
            join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                             and ( o.revision = gpm.revision ) )
        where
                o.e2b_identifier = upper(trim(p_orgid))
            and o.orgentities_id is not null
            and rownum = 1;

        return v_master_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID_BY_E2BID_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id_by_e2bid_code;

    function get_org_master_id_by_e2bid_code_cnn (
        p_orgid in varchar2
    ) return number is
        v_master_id number;
    begin

      -- Find the existing Organisation
        select
            o.orgentities_id master_id
        into v_master_id
        from
                 gom_orgentities o
            join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                             and ( o.revision = gpm.revision )
                                             and ( nvl(gpm.master_deactivated, 0) = 0 )
                                             and ( gpm.current_revision = 1 ) )
        where
                o.e2b_identifier = upper(trim(p_orgid))
            and o.orgentities_id is not null
            and rownum = 1;

        return v_master_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_ORG_MASTER_ID_BY_E2BID_CODE_CNN',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_org_master_id_by_e2bid_code_cnn;

-- *************************************************** HELPER FUNCTIONS: ID TO CODE ***************************************************

    function get_concentration_type_code (
        p_concentration_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_info('GET_CONCENTRATION_TYPE_CODE', 'p_Concentration_Type_ID=' || p_concentration_type_id);
        select
            lk.lv_charval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_con_type
            and lk.lv_numval1 = p_concentration_type_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_type_code;

    function get_concentration_prefix_code (
        p_concentration_prefix_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_info('GET_CONCENTRATION_PREFIX_CODE', 'p_Concentration_Prefix_ID=' || p_concentration_prefix_id);
        select
            lk.lv_charval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_con_prefix
            and lk.lv_numval1 = p_concentration_prefix_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_PREFIX_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_prefix_code;

    function get_concentration_unit_code (
        p_concentration_unit_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_info('GET_CONCENTRATION_UNIT_CODE', 'p_Concentration_Unit_ID=' || p_concentration_unit_id);
        select
            lk.lv_charval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_uom
            and lv_numval1 = p_concentration_unit_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CONCENTRATION_UNIT_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_concentration_unit_code;

    function get_org_code (
        p_org_id in number
    ) return varchar2 is
        v_halo_code varchar2(60 char);
    begin
        log_info('GET_ORG_CODE', 'p_Org_ID=' || p_org_id);
        select
            o.halo_code
        into v_halo_code
        from
                 gom_orgentities o
            join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                             and ( o.revision = gpm.revision ) )
        where
                o.orgentities_id = p_org_id
            and o.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when others then
         -- Log Error
            log_error('GET_ORG_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_halo_code;
    end get_org_code;

    function get_auth_proc_code (
        p_auth_proc_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_info('GET_AUTH_PROC_CODE', 'p_Auth_Proc_ID=' || p_auth_proc_id);
        select
            lk.lv_charval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_auth_proc
            and lv_numval1 = p_auth_proc_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_AUTH_PROC_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_auth_proc_code;

    function get_auth_status_code (
        p_auth_status_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_info('GET_AUTH_STATUS_CODE', 'p_Auth_Status_ID=' || p_auth_status_id);
        select
            lk.lv_charval1
        into v_result
        from
            halo.gom_lv lk
        where
                lv_refid = k_gom_lv_ref_id_auth_status
            and lv_numval1 = p_auth_status_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_AUTH_STATUS_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_auth_status_code;

    function get_pp_code (
        p_pp_id in number
    ) return varchar2 is
        v_halo_code mpd_mp_pp.halo_code%type;
    begin
        log_debug('GET_PP_CODE', 'BEGIN p_PP_ID=' || p_pp_id);
        select
            pp.halo_code
        into v_halo_code
        from
            mpd_mp_pp pp
        where
            pp.mpd_mp_pp_id = p_pp_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_PP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_pp_code;

    function get_mfl_code (
        p_mfl_id in number
    ) return varchar2 is
        v_halo_code mpd_st_mfl.halo_code%type;
    begin
        log_debug('GET_MFL_CODE', 'BEGIN p_MFL_ID=' || p_mfl_id);
        select
            e.halo_code
        into v_halo_code
        from
            mpd_st_mfl e
        where
            e.mpd_st_mfl_id = p_mfl_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_MFL_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mfl_code;

    function get_mp_code (
        p_mp_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_MP_CODE', 'BEGIN p_MP_ID=' || p_mp_id);
        select
            mp.halo_code
        into v_halo_code
        from
            mpd_mp mp
        where
            mp.mpd_mp_id = p_mp_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_code;

    function get_mp_code_from_master_id (
        p_master_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_MP_CODE_FROM_MASTER_ID', 'BEGIN p_Master_ID=' || p_master_id);
        select
            mp.halo_code
        into v_halo_code
        from
            mpd_mp mp
        where
                mp.master_id = p_master_id
            and mp.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_CODE_FROM_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_code_from_master_id;

    function get_mp_group_code (
        p_mp_group_master_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_MP_GROUP_CODE', 'BEGIN p_MP_Group_Master_ID=' || p_mp_group_master_id);
        select
            g.halo_code
        into v_halo_code
        from
            mpd_mp_group g
        where
                g.master_id = p_mp_group_master_id
            and g.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_group_code;

    function get_mp_group_halo_code (
        p_mp_group_id in number
    ) return varchar2 is
        v_halo_code mpd_mp.halo_code%type;
    begin
        log_debug('GET_MP_GROUP_HALO_CODE', 'BEGIN p_MP_Group_ID=' || p_mp_group_id);
        select
            g.halo_code
        into v_halo_code
        from
            mpd_mp_group g
        where
                g.mpd_mp_group_id = p_mp_group_id
            and g.halo_code is not null
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_GROUP_HALO_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_group_halo_code;

    function get_source_code (
        p_source_id in number
    ) return varchar2 is
        v_halo_code mpd_st_source.halo_code%type;
    begin
        log_debug('GET_SOURCE_CODE', 'BEGIN p_SOURCE_ID=' || p_source_id);
        select
            s.halo_code
        into v_halo_code
        from
            mpd_st_source s
        where
            s.mpd_st_source_id = p_source_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SOURCE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_source_code;

    function get_admin_route_code (
        p_admin_route_id in number
    ) return varchar2 is
        v_halo_code mpd_st_admin_route.halo_code%type;
    begin
        log_debug('GET_ADMIN_ROUTE_CODE', 'BEGIN p_Admin_Route_ID=' || p_admin_route_id);
        select
            e.halo_code
        into v_halo_code
        from
            mpd_st_admin_route e
        where
            e.mpd_st_admin_route_id = p_admin_route_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ADMIN_ROUTE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_admin_route_code;

    function get_atc_code (
        p_atc_id in number
    ) return varchar2 is
        v_atc_code mpd_st_atc.atc_code%type;
    begin
        log_debug('GET_ATC_CODE', 'BEGIN p_ATC_ID=' || p_atc_id);
        select
            e.atc_code
        into v_atc_code
        from
            mpd_st_atc e
        where
            e.mpd_st_atc_id = p_atc_id;

        return v_atc_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ATC_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_atc_code;

    function get_pharm_form_code (
        p_pharm_form_id in number
    ) return varchar2 is
        v_halo_code mpd_st_pharm_form.halo_code%type;
    begin
        log_debug('GET_PHARM_FORM_CODE', 'BEGIN p_PHARM_FORM_ID=' || p_pharm_form_id);
        select
            e.halo_code
        into v_halo_code
        from
            mpd_st_pharm_form e
        where
            e.mpd_st_pharm_form_id = p_pharm_form_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_PHARM_FORM_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_pharm_form_code;

   -- GET_TERM_TYPE_CODE Map/Encode
    function get_term_type_code (
        p_term_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_TERM_TYPE_CODE', 'BEGIN p_Term_Type_ID=' || p_term_type_id);

      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_term_type
            and lv_numval1 = p_term_type_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_TERM_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_term_type_code;

   -- GET_AUTH_TYPE_CODE Map/Encode
    function get_auth_type_code (
        p_term_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_AUTH_TYPE_CODE', 'BEGIN p_Term_Type_ID=' || p_term_type_id);

      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_auth_type
            and lv_numval1 = p_term_type_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_AUTH_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_auth_type_code;

   -- GET_SUB_GRP_CODE
    function get_sub_grp_code (
        p_sub_grp_id in number
    ) return varchar2 is
        v_halo_code mpd_substance_group.halo_code%type;
    begin
        log_debug('GET_SUB_GRP_CODE', 'BEGIN p_SUB_GRP_ID=' || p_sub_grp_id);
        select
            s.halo_code
        into v_halo_code
        from
            mpd_substance_group s
        where
            s.mpd_substance_group_id = p_sub_grp_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sub_grp_code;

   -- GET_SUB_GRP_TYPE_CODE Map/Encode
    function get_sub_grp_type_code (
        p_sub_grp_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_SUB_GRP_TYPE_CODE', 'BEGIN p_SUB_GRP_TYPE_ID=' || p_sub_grp_type_id);
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_sub_grp_type
            and lv_numval1 = p_sub_grp_type_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_GRP_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sub_grp_type_code;

   -- GET_SUB_NAME_TYPE_CODE Map/Encode
    function get_sub_name_type_code (
        p_sub_name_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_SUB_NAME_TYPE_CODE', 'BEGIN p_Sub_Name_Type_ID=' || p_sub_name_type_id);
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_sub_snt
            and lv_numval1 = p_sub_name_type_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_NAME_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sub_name_type_code;

   -- GET_ING_ROLE_CODE Map/Encode
    function get_ing_role_code (
        p_ing_role_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_ING_ROLE_CODE', 'BEGIN p_Ing_Role_ID=' || p_ing_role_id);
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_ing_role
            and lv_numval1 = p_ing_role_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ING_ROLE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_ing_role_code;

   -- GET_LEGAL_BASIS_CODE Map/Encode
    function get_legal_basis_code (
        p_legal_basis_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_LEGAL_BASIS_CODE', 'BEGIN p_Legal_Basis_ID=' || p_legal_basis_id);
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_legal_basis
            and lv_numval1 = p_legal_basis_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_LEGAL_BASIS_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_legal_basis_code;

   -- GET_SUB_CODE
    function get_sub_code (
        p_sub_id in number
    ) return varchar2 is
        v_halo_code mpd_substance.halo_code%type;
    begin
        log_debug('GET_SUB_CODE', 'BEGIN p_SUB_ID=' || p_sub_id);
        select
            s.halo_code
        into v_halo_code
        from
            mpd_substance s
        where
            s.mpd_substance_id = p_sub_id;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_sub_code;

    function get_boolean_code (
        p_flag in boolean
    ) return varchar2 is
        v_result varchar2(60 char) := 'FALSE';
    begin
        log_debug('GET_BOOLEAN_CODE', 'BEGIN');
        if p_flag then
            v_result := 'TRUE';
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_BOOLEAN_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_boolean_code;

    function get_boolean_code (
        p_flag_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_BOOLEAN_CODE',
                  'p_Flag_ID=' || to_char(p_flag_id));
        case p_flag_id
            when 0 then
                v_result := 'FALSE';
            when 1 then
                v_result := 'TRUE';
        end case;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_BOOLEAN_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_boolean_code;

    function get_product_type_code (
        p_product_type_id in number
    ) return varchar2 is
        v_result varchar2(60 char) := 'FALSE';
    begin
        log_debug('GET_PRODUCT_TYPE_CODE',
                  'p_Product_Type_ID=' || to_char(p_product_type_id));
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_product_type
            and lv_numval1 = p_product_type_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PRODUCT_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_product_type_code;

    function get_name_variation_type_code (
        p_nvt_id in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_NAME_VARIATION_TYPE_CODE',
                  'p_NVT_ID=' || to_char(p_nvt_id));

      --   -- NAME VARIATION TYPES - N.B. it is important to put these in order of specificity, as some queries ORDER BY this
      --
      --   -- ^^^^^ LEAST SPECIFIC ^^^^^
      --
      --   k_PI_NVT_UNKNOWN_ID                 CONSTANT NUMBER := 0;      k_PI_NVT_UNKNOWN_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'UNKNOWN';           -- Uncoded
      --
      --   -- Other Name Variation Types
      --   k_PI_NVT_INSPECIFIC_TERM_ID         CONSTANT NUMBER := 2;      k_PI_NVT_INSPECIFIC_TERM_CODE         CONSTANT VARCHAR2(50 CHAR) := 'INSPECIFIC';        -- Inspecific term / Quality issue = practically useless
      --   
      --   -- Scientific Product Name Variation Types
      --   k_PI_NVT_SP_SUBSTANCE_ID            CONSTANT NUMBER := 6;      k_PI_NVT_SP_SUBSTANCE_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB';           -- Substance sits at the generic end of the spectrum, because there is no Brand, Strength or Pharm form information
      --   k_PI_NVT_SP_SUBSTANCE_VARIANT_ID    CONSTANT NUMBER := 7;      k_PI_NVT_SP_SUBSTANCE_VARIANT_CODE    CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB_VAR';       -- Substance sits at the generic end of the spectrum, because there is no Brand, Strength or Pharm form information.  Variant is slightly more info (salt).
      --   k_PI_NVT_SP_NAME_NPCG_ID            CONSTANT NUMBER := 9;      k_PI_NVT_SP_NAME_NPCG_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_NPCG';          -- for MHRA.  A User assigned name for a set of Ingredients only
      --   k_PI_NVT_SP_NAME_ID                 CONSTANT NUMBER := 10;     k_PI_NVT_SP_NAME_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING';           -- Ingredients
      --   k_PI_NVT_SP_NAME_STR_ID             CONSTANT NUMBER := 30;     k_PI_NVT_SP_NAME_STR_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR';       -- Ingredients + Strength
      --   k_PI_NVT_SP_NAME_PHF_ID             CONSTANT NUMBER := 50;     k_PI_NVT_SP_NAME_PHF_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_PHF';       -- Ingredients + Pharm Form
      --   k_PI_NVT_SP_NAME_STR_PHF_ID         CONSTANT NUMBER := 70;     k_PI_NVT_SP_NAME_STR_PHF_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR_PHF';   -- Ingredients + Strength + Pharm Form
      --   k_PI_NVT_SP_USER_DEFINED_ID         CONSTANT NUMBER := 90;     k_PI_NVT_SP_USER_DEFINED_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_USR';
      --   
      --   -- PI Product Name Variation Types - types after this point also carry brand information
      --   k_PI_NVT_PR_GP_PBG_ID               CONSTANT NUMBER := 100;    k_PI_NVT_PR_GRP_PBG_CODE              CONSTANT VARCHAR2(50 CHAR) := 'GRP_PBG';           -- for MHRA
      --   k_PI_NVT_PR_NAME_ID                 CONSTANT NUMBER := 110;    k_PI_NVT_PR_NAME_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM';           -- Brand Name
      --   k_PI_NVT_PR_NAME_STR_ID             CONSTANT NUMBER := 130;    k_PI_NVT_PR_NAME_STR_CODE             CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_STR';       -- Brand Name + Strength
      --   k_PI_NVT_PR_NAME_PHF_ID             CONSTANT NUMBER := 150;    k_PI_NVT_PR_NAME_PHF_CODE             CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_PHF';       -- Brand Name + Pharm Form
      --   k_PI_NVT_PR_NAME_STR_PHF_ID         CONSTANT NUMBER := 170;    k_PI_NVT_PR_NAME_STR_PHF_CODE         CONSTANT VARCHAR2(50 CHAR) := 'PRN_NAM_STR_PHF';   -- Brand Name + Strength + Pharm Form
      --   k_PI_NVT_AUTH_NUMS_ID               CONSTANT NUMBER := 175;    k_PI_NVT_AUTH_NUMS_CODE               CONSTANT VARCHAR2(50 CHAR) := 'AUTH_NUM';          -- Authorisation Number should be specific.  But in the UK this is synonymous with SP and does not really carry Brand information, because the Formulation is authorised by MHRA.
      --   k_PI_NVT_PR_NAME_MP_MPIDS_ID        CONSTANT NUMBER := 180;    k_PI_NVT_PR_NAME_MP_MPIDS_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_MPID';          -- Specific Medicinal Product
      --   k_PI_NVT_PR_NAME_MP_PP_PHPIDS_ID    CONSTANT NUMBER := 190;    k_PI_NVT_PR_NAME_MP_PP_PHPIDS_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_PHPID';         -- Specific Medicinal Pharmaceutical Product
      --   k_PI_NVT_PR_USER_DEFINED_ID         CONSTANT NUMBER := 195;    k_PI_NVT_PR_USER_DEFINED_CODE         CONSTANT VARCHAR2(50 CHAR) := 'PRN_USR';
      --
      --   -- Devices
      --   k_PI_NVT_PR_DEV_GENERIC_NAME_ID     CONSTANT NUMBER := 200;    k_PI_NVT_PR_DEV_GENERIC_NAME_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_GN';
      --   k_PI_NVT_PR_DEV_FULL_NAME_ID        CONSTANT NUMBER := 210;    k_PI_NVT_PR_DEV_FULL_NAME_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_NAM';
      --   k_PI_NVT_PR_DEV_TRADE_NAME_ID       CONSTANT NUMBER := 220;    k_PI_NVT_PR_DEV_TRADE_NAME_CODE       CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADENAME';
      --   k_PI_NVT_PR_DEV_MODEL_ID            CONSTANT NUMBER := 230;    k_PI_NVT_PR_DEV_MODEL_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MODEL';
      --   k_PI_NVT_PR_DEV_BRAND_MODEL_ID      CONSTANT NUMBER := 240;    k_PI_NVT_PR_DEV_BRAND_MODEL_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_BRAND_MODEL';
      --   k_PI_NVT_PR_DEV_IDENTIFIER_ID       CONSTANT NUMBER := 250;    k_PI_NVT_PR_DEV_IDENTIFIER_CODE       CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_IDENT';
      --   k_PI_NVT_PR_DEV_DEVIDS_ID           CONSTANT NUMBER := 280;    k_PI_NVT_PR_DEV_DEVID_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEVID';
      --   k_PI_NVT_PR_DEV_USER_DEFINED_ID     CONSTANT NUMBER := 290;    k_PI_NVT_PR_DEV_USER_DEFINED_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_USR';
      --
      --   -- vvvvv MOST SPECIFIC vvvvv
      
      -- Get Code from ID
        select
            lv_charval2
        into v_result
        from
            halo.gom_lv
        where
                lv_refid = k_gom_lv_ref_id_pi_nvt
            and lv_numval1 = p_nvt_id
            and rownum = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_NAME_VARIATION_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_name_variation_type_code;

    function get_pi_name (
        p_mpd_pi_id in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_PI_NAME', 'BEGIN p_MPD_PI_ID=' || p_mpd_pi_id);
        select
            pi.product_name_variation
        into v_result
        from
            mpd_pi pi
        where
            pi.mpd_pi_id = p_mpd_pi_id;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_PI_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_pi_name;

    function get_mp_name (
        p_mpd_mp_id in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_MP_NAME',
                  'BEGIN p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        select
            gpm.master_title
        into v_result
        from
                 mpd_mp mp
            join gom_process_master gpm on mp.master_id = gpm.master_id
                                           and mp.revision = gpm.revision
        where
            mp.mpd_mp_id = p_mpd_mp_id;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_mp_name;

    function get_mp_name (
        p_halo_code_mp in varchar2
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_MP_NAME', 'BEGIN p_HALO_Code_MP=' || p_halo_code_mp);
        select
            gpm.master_title
        into v_result
        from
                 mpd_mp mp
            join gom_process_master gpm on mp.master_id = gpm.master_id
                                           and mp.revision = gpm.revision
                                           and gpm.current_revision = 1
        where
            mp.halo_code = upper(p_halo_code_mp);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_mp_name;

    function get_sub_name_by_id (
        p_mpd_substance_id in number
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_SUB_NAME_BY_ID', 'BEGIN p_MPD_Substance_ID=' || p_mpd_substance_id);

      -- Get Preferred name for the Substance
        select
            s.substance_preferred_name
        into v_result
        from
            halo.mpd_substance s
        where
            s.mpd_substance_id = p_mpd_substance_id;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_NAME_BY_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_sub_name_by_id;

    function get_sub_name_by_code (
        p_mpd_halo_code_sub in varchar2
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
        log_debug('GET_SUB_NAME_BY_CODE', 'BEGIN p_MPD_Halo_Code_Sub=' || p_mpd_halo_code_sub);
        select
            s.substance_preferred_name
        into v_result
        from
            mpd_substance s
        where
                s.halo_code = upper(trim(p_mpd_halo_code_sub))
            and s.replaced_date is null
            and s.substance_preferred_name is not null;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUB_NAME_BY_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_sub_name_by_code;

    function get_phf_name_by_code (
        p_mpd_halo_code_phf in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_PHF_NAME_BY_CODE', 'BEGIN p_MPD_Halo_Code_PhF=' || p_mpd_halo_code_phf);
        select
            upper(trim(pf.pharm_form_name))
        into v_result
        from
            mpd_st_pharm_form pf
        where
                pf.halo_code = upper(trim(p_mpd_halo_code_phf))
            and pf.replaced_date is null;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_PHF_NAME_BY_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_phf_name_by_code;

   -- HLP-6060: Added function GET_UNSPECIFIC_TERM.
    function get_unspecific_term (
        p_unspecific_term_id in number
    ) return varchar2 is
        v_term varchar2(4000 char);
    begin
      -- Get PI ID of Unspecified Term
        select
            u.inspecific_term
        into v_term
        from
            mpd_pi_inspecific_term u
        where
            u.mpd_pi_inspecific_term_id = p_unspecific_term_id;

        return v_term;
    end get_unspecific_term;

    function get_unspecific_term_id (
        p_unspecific_term in varchar2
    ) return varchar2 is
        v_pk number;
    begin
      -- Get PI ID of Unspecified Term
        select
            u.mpd_pi_inspecific_term_id
        into v_pk
        from
            mpd_pi_inspecific_term u
        where
            u.inspecific_term = p_unspecific_term
        order by
            nullified_date nulls first,
            mpd_pi_inspecific_term_id
        fetch first 1 row only;

        return v_pk;
    end get_unspecific_term_id;

    function get_unspecific_term_code (
        p_unspecific_term_id in number
    ) return varchar2 is
        v_halo_code mpd_st_source.halo_code%type;
    begin
        log_debug('GET_UNSPECIFIC_TERM_CODE', 'BEGIN p_Unspecific_Term_ID=' || p_unspecific_term_id);
        select
            s.halo_code
        into v_halo_code
        from
            mpd_pi_inspecific_term s
        where
                s.mpd_pi_inspecific_term_id = p_unspecific_term_id
            and rownum = 1;

        return v_halo_code;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_UNSPECIFIC_TERM_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_unspecific_term_code;

    function validate_meddra (
        p_meddra_version in number,
        p_meddra_level   in number,
        p_meddra_code    in number
    ) return number is
        v_result number := 0;
    begin
        log_debug('VALIDATE_MEDDRA',
                  'BEGIN p_MedDRA_Version='
                  || to_char(p_meddra_version)
                  || ', p_MedDRA_Level='
                  || to_char(p_meddra_level)
                  || ', p_MedDRA_Code='
                  || to_char(p_meddra_code));

        case p_meddra_level
            when 1 then
                select
                    case
                        when count(1) > 0 then
                            1
                        else
                            0
                    end
                into v_result
                from
                    meddra_soc_term m
                where
                        m.soc_code = p_meddra_code
                    and m.meddra_version = nvl(p_meddra_version, m.meddra_version);

            when 2 then
                select
                    case
                        when count(1) > 0 then
                            1
                        else
                            0
                    end
                into v_result
                from
                    meddra_hlgt_pref_term m
                where
                        m.hlgt_code = p_meddra_code
                    and m.meddra_version = nvl(p_meddra_version, m.meddra_version);

            when 3 then
                select
                    case
                        when count(1) > 0 then
                            1
                        else
                            0
                    end
                into v_result
                from
                    meddra_hlt_pref_term m
                where
                        m.hlt_code = p_meddra_code
                    and m.meddra_version = nvl(p_meddra_version, m.meddra_version);

            when 4 then
                select
                    case
                        when count(1) > 0 then
                            1
                        else
                            0
                    end
                into v_result
                from
                    meddra_pref_term m
                where
                        m.pt_code = p_meddra_code
                    and m.meddra_version = nvl(p_meddra_version, m.meddra_version);

            when 5 then
                select
                    case
                        when count(1) > 0 then
                            1
                        else
                            0
                    end
                into v_result
                from
                    meddra_low_level_term m
                where
                        m.llt_code = p_meddra_code
                    and m.meddra_version = nvl(p_meddra_version, m.meddra_version);

        end case;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('VALIDATE_MEDDRA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end validate_meddra;

    function validate_master_type_id (
        p_master_type_id in number
    ) return number is
        v_result number := 0;
    begin
        select
            count(1)
        into v_result
        from
            view_master_types
        where
            type_id = p_master_type_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('VALIDATE_MASTER_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end validate_master_type_id;

end mpd_lookups;
/

