-- liquibase formatted sql
-- changeset HALODB:1764246683059 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\mir_coding_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/mir_coding_bulk.sql:null:1533144b8bf1851e5fc3898d6a76d9a716a5a481:create

create or replace package body halodb.mir_coding_bulk is
/******************************************************************************
   NAME:       MIR_CODING_BULK
   PURPOSE:    Code incoming MIR Devices
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.8        2024/07/22  lomaxd     30. Added REMOVE_DERIVED_OR_CODES_FROM_MIRS.
   3.7        2024/04/12  lomaxd     29. Eliminated INPUT_KEY.
   3.6        2023/12/21  lomaxd     28. HLP-7540: Use HALO_MAIL in HALODB schema.
   3.5        2023/11/10  lomaxd     27. Moved SET_DEFAULTS config delegation to single version (HALO.MIR_CODING PKG).
   3.4        2023/09/26  lomaxd     26. ProHalo version - refactored.
   3.3        2023/08/13  lomaxd     25. Added missing REMOVE_INVALID_OR_CODES_FROM_MIRS to clean invalid coding after PI rebuild.
   3.2        2023/08/09  lomaxd     24. Moved SET_DEFAULT_CONFIG, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                         and all Config switch constants from MIR_CODING, to here, where they are managed centrally.
   3.1        2023/07/19  lomaxd     23. Fixed issue with constants in queries.  Fixed Product Type decode / GROUP BY errors.
   3.0        2023/07/17  lomaxd     22. Overhaul Top Suggestion, use of All Terms, Input Key and Misspelling coding.
   2.9        2023/06/01  lomaxd     21. Added missing NULLIFIED_DATE clauses in coding.
   2.81       2023/05/31  lomaxd     20. Tidied fields.
   2.8        2023/04/20  lomaxd     19. Changed Top Suggestions from SIMHASH to Oracle fuzzy match.
   2.7        2023/04/18  lomaxd     18. Fixed performance issue with copy-to-case, and only send debug in Summary emails if failed.
   2.6        2023/04/17  lomaxd     17. Added Top Suggestions.
   2.5        2023/04/17  lomaxd     16. Added DO_IDX*, DO_NOIDX* and DO_ALL_INDEXES for MAP_* Tables.
   2.41       2023/04/10  lomaxd     15. Fixed bug with missing DEVID field in APPLY_DEV_MAP.
   2.4        2023/04/04  lomaxd     14. Added DO_SUMMARY_EMAIL report.
   2.31       2023/03/29  lomaxd     13. Added UNCODE_DEVICES procedure
   2.3        2023/02/22  lomaxd     12. HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
   2.2        2023/02/22  lomaxd     11. HLP-3272: Added copying coded device Manufacturer details back to case.
   2.1        2023/02/16  lomaxd     10. Exclude Devices flagged as Suppress Coding during the 'lower coding' step.
   2.0        2022/12/21  lomaxd     9. HLP-3231: Fixed specific Device lookup in GPM - was not looking for CURRENT_REVISION=1.
   1.91       2022/12/04  lomaxd     8. Fixed char to number conversion error on GMDN Codes
   1.9        2022/10/06  lomaxd     7. Rewritten according to new requirements from MHRA, incorporating Manufacturer.
   1.8        2022/08/25  lomaxd     6. Fixed coding levels, CODE_MIR vs. CODE_MIR_DEVICE_INFO.  Master_ID + Revision are secondary.  Split out GMDN CT Coding.
   1.7        2022/08/16  lomaxd     5. Fixed bug with missing REPORTED_DEVID, PRODUCT_NAME fields in map generation 
   1.6        2022/08/11  lomaxd     4. Removed MASTER_ID + REVISION from MIR_DEVICE_INFO_GMDN_CTS
   1.5        2022/07/28  lomaxd     3. Moved MIGRATE_BHSE to MIR_MIGRATION package.
   1.4        2022/07/04  lomaxd     5. Added MIGRATE_BHSE for MHRA.
   1.3        2022/06/09  lomaxd     4. Trim NOMENCLATURE_SYSTEM + NOMENCLATURE_SYSTEM_OTHER to 60 CHARs to avoid exception
   1.2        2022/05/13  lomaxd     3. Added GMDN_CT derivation from GMDN code in MIR_DEVICE_INFO.NOMENCLATURE_CODE
   1.1        2022/02/29  lomaxd     2. Added coding of Devices via PI misspellings
   1.0        2022/01/21  lomaxd     1. Created this package
******************************************************************************/

    v_start_ts timestamp := current_timestamp;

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

   -- *************************************************** HELPER CODE ***************************************************

    procedure add_tag (
        p_master_id in number,
        p_tag_name  in varchar2
    ) is
    begin
        halo.gom_add_keywords(
            p_master_id => p_master_id,
            p_keyword   => p_tag_name,
            p_context   => 'TAG',
            p_update    => 1
        );
    end add_tag;

    procedure remove_tag (
        p_master_id in number,
        p_tag_name  in varchar2
    ) is
    begin
        halo.gom_remove_keywords(
            p_master_id => p_master_id,
            p_keyword   => p_tag_name,
            p_context   => 'TAG'
        );
    end remove_tag;

   -- Copy from MIR_CODING - TEMPORARY TO BE REMOVED - BECAUSE ASSUMES CONFIG FROM ROOT ONLY
    function get_coding_preference (
        p_key in varchar2
    ) return boolean is
        v_value  varchar2(2000 char);
        v_result boolean := true;
    begin
      -- Get Config parameter
        v_value := upper(trim(global_root_config.get_value(
            p_parameter => 'Coding',
            p_key       => p_key,
            p_entity_id => 1
        )));

      -- String --> Boolean
      -- (defaulting to TRUE)
        if v_value = 'FALSE' then
            v_result := false;
        end if;
        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference;

    procedure clean_reported_orgs is
        v_regexp_search varchar2(2000 char);
    begin
        log_debug('CLEAN_REPORTED_ORGS', 'BEGIN');

      -- Set MFR_ORG_NAME_CLEANED initial (remove duplicate whitespace and trim)
        update map_reported_device tgt
        set
            tgt.mfr_org_name_cleaned = upper(trim(regexp_replace(tgt.mfr_org_name, '\s+', ' ')))
        where
            tgt.mfr_org_name is not null;

        commit;

      -- Remove . 
        update map_reported_device tgt
        set
            tgt.mfr_org_name_cleaned = replace(tgt.mfr_org_name_cleaned, '.', '')
        where
            tgt.mfr_org_name_cleaned is not null;

        commit;

      -- Remove ,
        update map_reported_device tgt
        set
            tgt.mfr_org_name_cleaned = replace(tgt.mfr_org_name_cleaned, ',', '')
        where
            tgt.mfr_org_name_cleaned is not null;

        commit;

      -- Remove suffixes in MFR_ORG_NAME_CLEANED
        for c_tokens in (
            select
                lk_org_name_suffix_token
            from
                vw_lk_org_name_suffix
            order by
                length(lk_org_name_suffix_token) desc
        ) loop
            v_regexp_search := trim(c_tokens.lk_org_name_suffix_token);
            v_regexp_search := halo_db_util.escape_regex_chars(p_expression => v_regexp_search);
            v_regexp_search := '(\W|^)('
                               || v_regexp_search
                               || ')(\W|$)';
            halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'CLEAN_REPORTED_ORGS', 'UPDATE MAP_REPORTED_DEVICE TGT SET TGT.MFR_ORG_NAME_CLEANED = TRIM(REGEXP_REPLACE(TGT.MFR_ORG_NAME_CLEANED, '''
                                                                                                  || v_regexp_search
                                                                                                  || ''', ''''))');

        end loop;

        log_debug('CLEAN_REPORTED_ORGS', 'END');
    end clean_reported_orgs;

    procedure clean_target_orgs is
    begin
        mpd_pi_sp_bulk.clean_orgs;
    end clean_target_orgs;

    procedure clean_invalid_overrides is
        v_count number;
    begin
        log_debug('CLEAN_INVALID_OVERRIDES', 'Clearing DevID Target Overrides which point to invalid PRD* HALO_CODE...');
        update mir_device_info tgt
        set
            tgt.devid_target_override = null
        where
            regexp_like ( tgt.devid_target_override,
                          'PRD\d+' )
            and not exists (
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.devid_target_override
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_INVALID_OVERRIDES',
                 'Clearing DevID Target Overrides which point to invalid PRD* HALO_CODE...  updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
        log_debug('CLEAN_INVALID_OVERRIDES', 'Clearing DevID Target Overrides which point to invalid DEV* HALO_CODE...');
        update mir_device_info tgt
        set
            tgt.devid_target_override = null
        where
            regexp_like ( tgt.devid_target_override,
                          'DEV\d+' )
            and not exists (
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.devid_target_override
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_INVALID_OVERRIDES',
                 'Clearing DevID Target Overrides which point to invalid DEV* HALO_CODE...  updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    exception
        when others then
         -- Log Error
            log_error('CLEAN_INVALID_OVERRIDES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clean_invalid_overrides;

    procedure fix_product_type is
        v_count number;
    begin

      -- Clean Products:  Missing Product Type ID
        log_debug('FIX_PRODUCT_TYPE', 'Cleaning Devices: missing Product Type ID...');
        update mpd_device tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_device_id
        where
            nvl(tgt.product_type_id, 0) = 0;

        v_count := sql%rowcount;
        commit;
        log_info('FIX_PRODUCT_TYPE',
                 'Cleaning Devices: missing Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('FIX_PRODUCT_TYPE', 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...'
        );
        update mpd_device tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_med_with_device_id
        where
                nvl(tgt.product_type_id, mpd_pi_sp_bulk.k_product_type_unknown_id) <> mpd_pi_sp_bulk.k_product_type_med_with_device_id
            and exists (
                select
                    1
                from
                    mpd_mp mp
                where
                        mp.master_id = tgt.master_id
                    and mp.revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('FIX_PRODUCT_TYPE',
                 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
    exception
        when others then
         -- Log Error
            log_error('FIX_PRODUCT_TYPE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end fix_product_type;

    procedure uncode_devices is
        v_count number;
    begin
      -- Uncode Devices
        log_info('UNCODE_DEVICES', 'Uncoding reported Devices...');
        update map_reported_device
        set
            mpd_pi_id = null
        where
            mpd_pi_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('UNCODE_DEVICES',
                 'Uncoding reported Devices...  updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_DEVICES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end uncode_devices;

   -- *************************************************** GMDN ***************************************************

   -- Get GMDN Code from coded Product
    procedure get_dev_prd_gmdn is
        v_count number;
    begin
        log_debug('GET_DEV_PRD_GMDN', 'Deriving GMDN Code for single coded Device Product...   ');

      -- Get GMDN Code from Coded Product
        merge into mir_device_info tgt
        using (
         -- Select 1 GMDN Code where 1 Map = 1 Device = 1 distinct GMDN Code
            select
                di.mir_device_info_id,
                min(did.device_nomenclature_value) gmdn_code
            from
                     mir_device_info di
                join map_reported_device m on di.map_reported_device_id = m.map_reported_device_id
                join mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id
                join mpd_pi_link_device  l on pi.mpd_pi_id = l.mpd_pi_id
                join mpd_device          d on l.mpd_device_id = d.mpd_device_id
                join mpd_device_devid    did on d.mpd_device_id = did.mpd_device_id
            where
                    did.device_nomenclature_code_system = 'GMDN'
                and did.device_nomenclature_value is not null
            group by
                di.mir_device_info_id
            having
                count(distinct did.device_nomenclature_value) = 1
        ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
        when matched then update
        set tgt.nomenclature_system = 'GMDN',
            tgt.nomenclature_code = src.gmdn_code
        where
            tgt.nomenclature_code is null;

        v_count := sql%rowcount;
        log_info('GET_DEV_PRD_GMDN',
                 'Deriving GMDN Code for single coded Device Product...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_PRD_GMDN',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_dev_prd_gmdn;

   -- TODO: Move to GMDN Coding package?
   -- Called by CODE_MIR
    procedure gmdn_to_gmdn_ct_std is
        v_count number;
    begin
        log_debug('GMDN_TO_GMDN_CT_STD', 'Deriving GMDN CT Codes from the reported GMDN Code (using GMDN standard CTs)...   ');

      -- Look up reported GMDN codes, fetch the CTs and add them to MIR_DEVICE_INFO_GMDN_CTS for the case
        merge into mir_device_info_gmdn_cts tgt
        using (
            select
                di.mir_device_info_id       mir_device_info_id,
                null                        gmdn_ct_id,   -- Only in GMDN_CT_HIERARCHY (probably a PK only; not needed here, consider removing col.)
                upper(trim(x.gmdn_ct_code)) gmdn_ct_code
            from
                     mir_device_info di
         -- N.B. This uses the official link from GMDN to GMDN CT, not the customer Collection (GMDN_X_COLLECTION)
                join gmdn_ct_x_term x on upper(di.nomenclature_code) = to_char(x.gmdn_code)
            where
                ( upper(di.nomenclature_system) = 'GMDN'
                  or upper(di.nomenclature_system_other) = 'GMDN' )
                and x.gmdn_ct_code is not null
                and x.nullified_date is null
            group by
                di.mir_device_info_id,
                upper(trim(x.gmdn_ct_code))
        ) src on ( ( src.mir_device_info_id = tgt.mir_device_info_id )
                   and ( src.gmdn_ct_code = tgt.gmdn_ct_code ) )
        when not matched then
        insert (
            tgt.mir_device_info_gmdn_cts_id,
            tgt.mir_device_info_id,
            tgt.gmdn_ct_id,
            tgt.gmdn_ct_code )
        values
            ( halo.seq_mir_device_info_gmdn_cts_pk.nextval,
              src.mir_device_info_id,
              src.gmdn_ct_id,
              src.gmdn_ct_code );
      -- If exists, no need to update.  We dont have a new value for GMDN_CT_ID
        v_count := sql%rowcount;
        log_info('GMDN_TO_GMDN_CT_STD',
                 'Deriving GMDN CT Codes from the reported GMDN Code (using GMDN standard CTs)...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    end gmdn_to_gmdn_ct_std;

    procedure gmdn_to_gmdn_ct_lbl_mod is
        v_count number;
    begin
        log_debug('GMDN_TO_GMDN_CT_LBL_MOD', 'Deriving GMDN CT Codes from the reported GMDN Code (using Labelling Module CTs)...   ')
        ;
        merge into mir_device_info_gmdn_cts tgt
        using (
            select
                di.mir_device_info_id           mir_device_info_id,
                null                            gmdn_ct_id,   -- Only in GMDN_CT_HIERARCHY (probably a PK only; not needed here, consider removing col.)
                upper(trim(gmdn_ct.master_url)) gmdn_ct_code
            from
                     mir_device_info di
         -- N.B. We have no way to identify the customer preferred Collection of CTs.
                join gmdn_x_collection  x on di.nomenclature_code = to_char(x.gmdn_code)
                join gom_process_master gmdn_ct on ( ( x.collection_id = gmdn_ct.master_id )
                                                     and ( x.collection_revision = gmdn_ct.revision )
                                                     and ( gmdn_ct.current_revision = 1 ) )
            where
                    nvl(di.nomenclature_system, di.nomenclature_system_other) = 'GMDN'
                and di.nomenclature_code is not null
                and nvl(gmdn_ct.master_deactivated, 0) = 0
            group by
                di.mir_device_info_id,
                upper(trim(gmdn_ct.master_url))
        ) src on ( ( src.mir_device_info_id = tgt.mir_device_info_id )
                   and ( src.gmdn_ct_code = tgt.gmdn_ct_code ) )
        when not matched then
        insert (
            tgt.mir_device_info_gmdn_cts_id,
            tgt.mir_device_info_id,
            tgt.gmdn_ct_id,
            tgt.gmdn_ct_code )
        values
            ( halo.seq_mir_device_info_gmdn_cts_pk.nextval,
              src.mir_device_info_id,
              src.gmdn_ct_id,
              src.gmdn_ct_code );
      -- If exists, no need to update.  We dont have a new value for GMDN_CT_ID
        v_count := sql%rowcount;
        log_info('GMDN_TO_GMDN_CT_LBL_MOD',
                 'Deriving GMDN CT Codes for reported GMDN Code (using Labelling Module CTs)...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GMDN_TO_GMDN_CT_LBL_MOD',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end gmdn_to_gmdn_ct_lbl_mod;

   -- HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
    procedure sort_gmdn_cts is
        v_count number;
    begin
        log_debug('SORT_GMDN_CTS', 'Deriving GMDN CT Codes from the reported GMDN Code (using Labelling Module CTs)...   ');
        merge into mir_device_info_gmdn_cts tgt
        using (
            select
                src2.mir_device_info_gmdn_cts_id,
                row_number()
                over(partition by src2.mir_device_info_id
                     order by
                         is_preferred desc, src2.seq_significance asc, src2.gmdn_ct_code asc
                ) as new_seq_significance
            from
                (
                    select
                        cts.mir_device_info_gmdn_cts_id,
                        cts.mir_device_info_id,
                        cts.gmdn_ct_code,
                        cts.seq_significance,
                        case
                            when (
                  -- N.B. There is no Master Collection of CTs.  Only CTs as Master records.  How do we find them?
                                select
                                    count(1)
                                from
                                    gom_process_master gpm
                                where
                                        gpm.master_wf_id = 2568
                                    and gpm.current_revision = 1
                                    and nvl(gpm.master_deactivated, 0) = 0
                                    and nvl(
                                        upper(gpm.master_title),
                                        upper(gpm.master_url)
                                    ) = upper(cts.gmdn_ct_code)
                  --AND    REGEXP_LIKE (NVL(MASTER_TITLE, MASTER_URL), '^CT\d+$')
                            ) > 0 then
                                1
                            else
                                0
                        end is_preferred
                    from
                        mir_device_info_gmdn_cts cts
                ) src2
        ) src on ( src.mir_device_info_gmdn_cts_id = tgt.mir_device_info_gmdn_cts_id )
        when matched then update
        set tgt.seq_significance = src.new_seq_significance,
            tgt.last_modified_date = v_start_ts;

        v_count := sql%rowcount;
        log_info('SORT_GMDN_CTS',
                 'Deriving GMDN CT Codes for reported GMDN Code (using Labelling Module CTs)...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('SORT_GMDN_CTS',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end sort_gmdn_cts;

   -- Should only be done if the PI is wiped out (afterwards)
    procedure remove_invalid_or_codes_from_mirs is
        v_rows_affected number;
    begin
        log_debug('REMOVE_INVALID_OR_CODES_FROM_MIRS', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('MIR_DEVICE_INFO');

      -- Clean GOM_E2BR3_G_K.DEVID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_MIRS', 'Nullifying invalid DEVID_TARGET_OVERRIDE HALO_CODEs in MIR_DEVICE_INFO...');
        update mir_device_info tgt
        set
            tgt.devid_target_override = null
        where
            regexp_like ( tgt.devid_target_override,
                          k_regex_halo_code )
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_device m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_device_id = tgt.map_reported_device_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.devid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_MIRS',
                 'Nullifying invalid DEVID_TARGET_OVERRIDE HALO_CODEs in MIR_DEVICE_INFO...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows');
        log_debug('REMOVE_INVALID_OR_CODES_FROM_MIRS', 'END');
    end remove_invalid_or_codes_from_mirs;

   -- Should only be done if the PI is wiped out (before)
    procedure remove_derived_or_codes_from_mirs is
        v_rows_affected number;
    begin
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_MIRS', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('MIR_DEVICE_INFO');

      -- Clean GOM_E2BR3_G_K.DEVID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_MIRS', 'Nullifying invalid DEVID_TARGET_OVERRIDE HALO_CODEs in MIR_DEVICE_INFO...');
        update mir_device_info tgt
        set
            tgt.devid_target_override = null
        where
            regexp_like ( tgt.devid_target_override,
                          k_regex_derived_halo_code );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_MIRS',
                 'Nullifying invalid DEVID_TARGET_OVERRIDE HALO_CODEs in MIR_DEVICE_INFO...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows');
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_MIRS', 'END');
    end remove_derived_or_codes_from_mirs;

   -- *************************************************** MAIN CODE ***************************************************

    procedure do_noidx_reported_device is
    begin

      -- Disable all Triggers
        halo_db_util.disable_tbl_triggers('MAP_REPORTED_DEVICE');

      -- Drop all Indexes, Constraints
        halo_db_util.drop_tbl_constraints('MAP_REPORTED_DEVICE');
        halo_db_util.drop_tbl_indexes('MAP_REPORTED_DEVICE', true);
    end do_noidx_reported_device;

    procedure do_idx_reported_device is
    begin

      -- Recreate Indexes
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'CREATE UNIQUE INDEX IDX_MAP_REPORTED_DEVICE_PK ON MAP_REPORTED_DEVICE (MAP_REPORTED_DEVICE_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'CREATE INDEX IDX_MAP_REPORTED_DEVICE_ORIGIN ON MAP_REPORTED_DEVICE (ORIGIN);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'CREATE INDEX IDX_MAP_REPORTED_DEVICE_MPD_PI_ID ON MAP_REPORTED_DEVICE (MPD_PI_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'CREATE INDEX IDX_MAP_REPORTED_DEVICE_STAGE_CODED ON MAP_REPORTED_DEVICE (STAGE_CODED);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'CREATE INDEX IDX_MAP_REPORTED_DEVICE_MODIFIED_DATE ON MAP_REPORTED_DEVICE (MODIFIED_DATE);'
        );

      -- Recreate PK Constraint using index
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_REPORTED_DEVICE', 'ALTER TABLE MAP_REPORTED_DEVICE ADD CONSTRAINT MAP_REPORTED_DEVICE_PK PRIMARY KEY (MAP_REPORTED_DEVICE_ID) USING INDEX IDX_MAP_REPORTED_DEVICE_PK;'
        );

      -- Analuze table
        halo_db_util.analyze_table('MAP_REPORTED_DEVICE');

      -- Reenable Triggers
        halo_db_util.enable_tbl_triggers('MAP_REPORTED_DEVICE');
    end do_idx_reported_device;

    procedure do_all_indexes is
    begin
        do_idx_reported_device;
    end do_all_indexes;

   -- Depends only on MIR data being present
    procedure generate_dev_map is
        v_count number;
    begin
        log_debug('GENERATE_DEV_MAP', 'BEGIN');

      -- Analyze source table first
        halo_db_util.analyze_table('MIR_DEVICE_INFO');
        log_info('GENERATE_DEV_MAP', 'Generating MIR Device Info Coding Maps...');
        merge into map_reported_device tgt
        using (
            select
                devid,  -- Manual Coding selected code
                udi_di,
                udi_pi,
                udi_di_basic,
                udi_di_unit_use,
                nomenclature_system,
                nomenclature_system_other,
                nomenclature_code,
                trademark_name,  -- Manual Coding selected name
                product_name,
                description,
                model_num,
                catalog_ref_num,
                dev_class,
                mfr_org_name,
                count_incidents,
                count_instances,
                k_origin_device_info as origin,
                v_start_ts           as modified_date
            from
                (
                    select
                        upper(coalesce(
                            trim(rd1.org_name),
                            trim(rd2.org_name),
                            trim(rd3.org_name)
                        ))                                   mfr_org_name,
                        upper(nvl(
                            trim(d.trademark_name_override),
                            trim(trademark_name)
                        ))                                   trademark_name,  -- Manual Coding selected name
                        upper(nvl(
                            trim(d.product_name_override),
                            trim(d.product_name)
                        ))                                   product_name,
                        upper(nvl(
                            trim(d.model_num_override),
                            trim(model_num)
                        ))                                   model_num,
                        upper(nvl(
                            trim(d.dev_description_override),
                            trim(dev_description)
                        ))                                   description,
                        upper(trim(d.catalog_ref_num))       catalog_ref_num,
                        upper(trim(d.devid_target_override)) devid,  -- Manual Coding selected code
                        upper(nvl(
                            trim(d.udi_override),
                            trim(d.udi_di)
                        ))                                   udi_di,
                        upper(trim(d.udi_pi))                udi_pi,
                        upper(trim(d.udi_di_basic))          udi_di_basic,
                        upper(trim(d.udi_di_unit_use))       udi_di_unit_use,
                        upper(substr(
                            trim(d.nomenclature_system),
                            1,
                            60
                        ))                                   nomenclature_system,
                        upper(substr(
                            trim(d.nomenclature_system_other),
                            1,
                            60
                        ))                                   nomenclature_system_other,
                        upper(trim(d.nomenclature_code))     nomenclature_code,
                        upper(trim(d.dev_class))             dev_class,
                        count(distinct d.master_id)          count_incidents,
                        count(1)                             count_instances
                    from
                        mir_device_info           d
                        left join mir_incident              i on d.mir_device_info_id = i.mir_device_info_id
                        left join mir_admin_info            ai on i.mir_admin_info_id = ai.mir_admin_info_id
                        left join mir_contact_info_reporter cir1 on ai.mir_contact_info_rep_ar_id = cir1.mir_contact_info_reporter_id
                        left join mir_contact_info_reporter cir2 on ai.mir_contact_info_rep_mfr_id = cir2.mir_contact_info_reporter_id
                        left join mir_contact_info_reporter cir3 on ai.mir_contact_info_rep_other_id = cir3.mir_contact_info_reporter_id
                        left join mir_reporter_details      rd1 on cir1.mir_contact_info_mfr_rep_details_id = rd1.mir_reporter_details_id
                        left join mir_reporter_details      rd2 on cir2.mir_contact_info_mfr_rep_details_id = rd2.mir_reporter_details_id
                        left join mir_reporter_details      rd3 on cir3.mir_contact_info_mfr_rep_details_id = rd3.mir_reporter_details_id
                    group by
                        upper(coalesce(
                            trim(rd1.org_name),
                            trim(rd2.org_name),
                            trim(rd3.org_name)
                        )),   -- MFR_ORG_NAME
                        upper(nvl(
                            trim(d.trademark_name_override),
                            trim(trademark_name)
                        )),             -- TRADEMARK_NAME
                        upper(nvl(
                            trim(d.product_name_override),
                            trim(d.product_name)
                        )),               -- PRODUCT_NAME
                        upper(nvl(
                            trim(d.model_num_override),
                            trim(model_num)
                        )),                       -- MODEL_NUM
                        upper(nvl(
                            trim(d.dev_description_override),
                            trim(dev_description)
                        )),           -- DEV_DESCRIPTION
                        upper(trim(d.catalog_ref_num)),                                                -- CATALOG_REF_NUM                                  
                        upper(trim(d.devid_target_override)),                                          -- DEVID_TARGET_OVERRIDE                            
                        upper(nvl(
                            trim(d.udi_override),
                            trim(d.udi_di)
                        )),                              -- UDI_DI                
                        upper(trim(d.udi_pi)),                                                         -- UDI_PI
                        upper(trim(d.udi_di_basic)),                                                   -- UDI_DI_BASIC                                    
                        upper(trim(d.udi_di_unit_use)),                                                -- UDI_DI_UNIT_USE                                     
                        upper(substr(
                            trim(d.nomenclature_system),
                            1,
                            60
                        )),                             -- NOMENCLATURE_SYSTEM              
                        upper(substr(
                            trim(d.nomenclature_system_other),
                            1,
                            60
                        )),                       -- NOMENCLATURE_SYSTEM_OTHER  
                        upper(trim(d.nomenclature_code)),                                              -- NOMENCLATURE_CODE
                        upper(trim(d.dev_class))                                                       -- DEV_CLASS  
                ) src2
        ) src on ( ( nvl(src.mfr_org_name, '<NULL>') = nvl(tgt.mfr_org_name, '<NULL>') )
                   and ( nvl(src.trademark_name, '<NULL>') = nvl(tgt.trademark_name, '<NULL>') )
                   and ( nvl(src.product_name, '<NULL>') = nvl(tgt.product_name, '<NULL>') )
                   and ( nvl(src.model_num, '<NULL>') = nvl(tgt.model_num, '<NULL>') )
                   and ( nvl(src.description, '<NULL>') = nvl(tgt.description, '<NULL>') )
                   and ( nvl(src.catalog_ref_num, '<NULL>') = nvl(tgt.catalog_ref_num, '<NULL>') )
                   and ( nvl(src.devid, '<NULL>') = nvl(tgt.devid, '<NULL>') )
                   and ( nvl(src.udi_di, '<NULL>') = nvl(tgt.udi_di, '<NULL>') )
                   and ( nvl(src.udi_pi, '<NULL>') = nvl(tgt.udi_pi, '<NULL>') )
                   and ( nvl(src.udi_di_basic, '<NULL>') = nvl(tgt.udi_di_basic, '<NULL>') )
                   and ( nvl(src.udi_di_unit_use, '<NULL>') = nvl(tgt.udi_di_unit_use, '<NULL>') )
                   and ( nvl(src.nomenclature_system, '<NULL>') = nvl(tgt.nomenclature_system, '<NULL>') )
                   and ( nvl(src.nomenclature_system_other, '<NULL>') = nvl(tgt.nomenclature_system_other, '<NULL>') )
                   and ( nvl(src.nomenclature_code, '<NULL>') = nvl(tgt.nomenclature_code, '<NULL>') )
                   and ( nvl(src.dev_class, '<NULL>') = nvl(tgt.dev_class, '<NULL>') )
                   and ( nvl(src.origin, '<NULL>') = nvl(tgt.origin, '<NULL>') ) )
        when not matched then
        insert (
            tgt.map_reported_device_id,
            tgt.mfr_org_name,
            tgt.trademark_name,
            tgt.product_name,
            tgt.model_num,
            tgt.description,
            tgt.catalog_ref_num,
            tgt.devid,
            tgt.udi_di,
            tgt.udi_pi,
            tgt.udi_di_basic,
            tgt.udi_di_unit_use,
            tgt.nomenclature_system,
            tgt.nomenclature_system_other,
            tgt.nomenclature_code,
            tgt.dev_class,
            tgt.origin,
            tgt.count_instances,
            tgt.created_date,
            tgt.modified_date )
        values
            ( halo.seq_map_reported_device_pk.nextval,
              src.mfr_org_name,
              src.trademark_name,
              src.product_name,
              src.model_num,
              src.description,
              src.catalog_ref_num,
              src.devid,
              src.udi_di,
              src.udi_pi,
              src.udi_di_basic,
              src.udi_di_unit_use,
              src.nomenclature_system,
              src.nomenclature_system_other,
              src.nomenclature_code,
              src.dev_class,
              src.origin,
              src.count_instances,
              src.modified_date,
              src.modified_date )
        when matched then update
        set tgt.count_incidents = src.count_incidents,
            tgt.count_instances = src.count_instances,
            tgt.modified_date = src.modified_date;

        v_count := sql%rowcount;
        log_info('GENERATE_DEV_MAP',
                 'Generating MIR Device Info Coding Maps..   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;      

      -- Clean the reported Organisations in the Map table
        clean_reported_orgs;

      -- Generate the Input Key and All Terms fields.
        update map_reported_device tgt
        set
            tgt.all_terms = halo.mir_coding.generate_all_terms(
                p_mfr_org_name_cleaned      => mfr_org_name_cleaned,
                p_trademark_name            => trademark_name,
                p_product_name              => product_name,
                p_model_num                 => model_num,
                p_description               => description,
                p_catalog_ref_num           => catalog_ref_num,
                p_devid                     => devid,
                p_udi_di                    => udi_di,
                p_udi_pi                    => udi_pi,
                p_udi_di_basic              => udi_di_basic,
                p_udi_di_unit_use           => udi_di_unit_use,
                p_nomenclature_system       => nomenclature_system,
                p_nomenclature_system_other => nomenclature_system_other,
                p_nomenclature_code         => nomenclature_code,
                p_dev_class                 => dev_class
            );

        v_count := sql%rowcount;
        log_info('GENERATE_DEV_MAP',
                 'Generating MIR Device Info Coding Maps, generating ALL_TERMS fields...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;      

      -- Analyze the table
        halo_db_util.analyze_table('MAP_REPORTED_DEVICE');
        log_debug('GENERATE_DEV_MAP', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DEV_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_dev_map;

   -- Apply the generated maps to the MIRs
   -- Depends on the Maps having been generated
    procedure apply_dev_map is
        v_count number;
    begin
        log_debug('APPLY_DEV_MAP', 'BEGIN');
        log_info('APPLY_DEV_MAP', 'Clearing Reported Device Maps from MIR_DEVICE_INFO...');
        update mir_device_info tgt
        set
            tgt.map_reported_device_id = null;

        v_count := sql%rowcount;
        log_info('APPLY_DEV_MAP',
                 'Clearing Reported Device Maps from MIR_DEVICE_INFO...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Devices updated!');
        commit;
        log_info('APPLY_DEV_MAP', 'Applying MIR Reported Device Maps...');
        merge into mir_device_info tgt
        using (
            select
                m.map_reported_device_id    map_reported_device_id,
                d.mir_device_info_id        mir_device_info_id,
                null                        reported_devid,  -- Future use
                m.udi_di                    udi_di,
                m.udi_pi                    udi_pi,
                m.udi_di_basic              udi_di_basic,
                m.udi_di_unit_use           udi_di_unit_use,
                m.nomenclature_system       nomenclature_system,
                m.nomenclature_system_other nomenclature_system_other,
                m.nomenclature_code         nomenclature_code,
                m.devid                     devid,
                m.trademark_name            trademark_name,
                m.product_name              product_name,
                m.description               description,
                m.model_num                 model_num,
                m.catalog_ref_num           catalog_ref_num,
                m.dev_class                 dev_class,
                m.mfr_org_name              mfr_org_name
            --M.MFR_ORG_NAME_CLEANED        MFR_ORG_NAME_CLEANED   -- TODO:  Add Mfr.?
            from
                mir_device_info           d
                left join mir_incident              i on d.mir_device_info_id = i.mir_device_info_id
                left join mir_admin_info            ai on i.mir_admin_info_id = ai.mir_admin_info_id
                left join mir_contact_info_reporter cir1 on ai.mir_contact_info_rep_ar_id = cir1.mir_contact_info_reporter_id
                left join mir_contact_info_reporter cir2 on ai.mir_contact_info_rep_mfr_id = cir2.mir_contact_info_reporter_id
                left join mir_contact_info_reporter cir3 on ai.mir_contact_info_rep_other_id = cir3.mir_contact_info_reporter_id
                left join mir_reporter_details      rd1 on cir1.mir_contact_info_mfr_rep_details_id = rd1.mir_reporter_details_id
                left join mir_reporter_details      rd2 on cir2.mir_contact_info_mfr_rep_details_id = rd2.mir_reporter_details_id
                left join mir_reporter_details      rd3 on cir3.mir_contact_info_mfr_rep_details_id = rd3.mir_reporter_details_id
                join map_reported_device       m on (
                --(NVL(D.REPORTED_DEVID, '<NULL>') = NVL(UPPER(M.REPORTED_DEVID), '<NULL>'))  -- Future use
                 ( nvl(d.udi_di, '<NULL>') = nvl(
                    upper(m.udi_di),
                    '<NULL>'
                ) )
                                                and ( nvl(d.udi_pi, '<NULL>') = nvl(
                    upper(m.udi_pi),
                    '<NULL>'
                ) )
                                                and ( nvl(d.udi_di_basic, '<NULL>') = nvl(
                    upper(m.udi_di_basic),
                    '<NULL>'
                ) )
                                                and ( nvl(d.udi_di_unit_use, '<NULL>') = nvl(
                    upper(m.udi_di_unit_use),
                    '<NULL>'
                ) )
                                                and ( nvl(d.nomenclature_system, '<NULL>') = nvl(
                    upper(m.nomenclature_system),
                    '<NULL>'
                ) )
                                                and ( nvl(d.nomenclature_system_other, '<NULL>') = nvl(
                    upper(m.nomenclature_system_other),
                    '<NULL>'
                ) )
                                                and ( nvl(d.nomenclature_code, '<NULL>') = nvl(
                    upper(m.nomenclature_code),
                    '<NULL>'
                ) )
                                                and ( nvl(d.devid_target_override, '<NULL>') = nvl(
                    upper(m.devid),
                    '<NULL>'
                ) )
                                                and ( nvl(d.trademark_name, '<NULL>') = nvl(
                    upper(m.trademark_name),
                    '<NULL>'
                ) )
                                                and ( nvl(d.product_name, '<NULL>') = nvl(
                    upper(m.product_name),
                    '<NULL>'
                ) )
                                                and ( nvl(d.dev_description, '<NULL>') = nvl(
                    upper(m.description),
                    '<NULL>'
                ) )
                                                and ( nvl(d.model_num, '<NULL>') = nvl(
                    upper(m.model_num),
                    '<NULL>'
                ) )
                                                and ( nvl(d.catalog_ref_num, '<NULL>') = nvl(
                    upper(m.catalog_ref_num),
                    '<NULL>'
                ) )
                                                and ( nvl(d.dev_class, '<NULL>') = nvl(
                    upper(m.dev_class),
                    '<NULL>'
                ) )
                                                and ( nvl(
                    coalesce(rd1.org_name, rd2.org_name, rd3.org_name),
                    '<NULL>'
                ) = nvl(
                    upper(m.mfr_org_name),
                    '<NULL>'
                ) )   -- TODO:  Add Mfr.?
                 )
            where
                m.origin = k_origin_device_info
        ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
        when matched then update
        set tgt.map_reported_device_id = src.map_reported_device_id;

        v_count := sql%rowcount;
        log_info('APPLY_DEV_MAP',
                 'Applying MIR Reported Device Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Devices updated!');
        commit;
        log_debug('APPLY_DEV_MAP', 'END');
    exception
        when others then
         -- Log Error
            log_error('APPLY_DEV_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_dev_map;

    procedure code_map_reported_device is

        k_config_coding_mir_udi_di_to_udi                                 boolean;
        k_config_coding_mir_udi_di_basic_to_udi                           boolean;
        k_config_coding_mir_udi_pi_to_udi                                 boolean;
        k_config_coding_mir_udi_di_unit_use_to_udi                        boolean;
        k_config_coding_mir_catalog_ref_num_to_listing_num                boolean;
        k_config_coding_mir_mfr_trade_model_gmdn_to_devid                 boolean;
        k_config_coding_mir_mfr_trade_model_to_pi                         boolean;
        k_config_coding_mir_mfr_model_gmdn_to_devid                       boolean;
        k_config_coding_mir_trade_model_to_pi                             boolean;
        k_config_coding_mir_mfr_model_to_pi                               boolean;
        k_config_coding_mir_model_to_pi                                   boolean;
        k_config_coding_mir_mfr_trade_gmdn_to_devid                       boolean;
        k_config_coding_mir_mfr_trade_to_pi                               boolean;
        k_config_coding_mir_trade_to_pi                                   boolean;
        k_config_coding_mir_mfr_gmdn_to_devid                             boolean;
        k_config_coding_mir_mfr_pn_to_pi                                  boolean;
        k_config_coding_mir_pn_to_pi                                      boolean;
        k_config_coding_mir_mfr_trade_model_catalog_to_pi                 boolean;
        k_config_coding_mir_trade_model_catalog_to_pi                     boolean;
        k_config_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling boolean;
        k_config_coding_mir_trade_model_catalog_to_pi_via_misspelling     boolean;
        v_count                                                           number;
    begin
        log_debug('CODE_MAP_REPORTED_DEVICE', 'BEGIN');

      -- TODO:  ALL NEED RENUMBERING!

      -- Stage 1.1: Coding by UDI_DI to UDI
      -- Stage 1.2: Coding by UDI_DI_BASIC to UDI
      -- Stage 1.3: Coding by UDI_PI to UDI
      -- Stage 1.4: Coding by UDI_DI_UNIT_USE to UDI
      -- Stage 1.5: Coding by CATALOG_REF_NUM to LISTING_NUM (to specific Device)
      -- Stage 2: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)
      -- Stage 3: Coding by Manufacturer + Trademark Name + Model Number
      -- Stage 4: Coding by Manufacturer + Model Number + GMDN (to specific Device)
      -- Stage 5: Coding by Trademark Name + Model Number
      -- Stage 6: Coding by Manufacturer Name + Model Number
      -- Stage 7: Coding by Model Number
      -- Stage 8: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)
      -- Stage 9: Coding by Manufacturer + Trademark Name
      -- Stage 10: Coding by Trademark Name
      -- Stage 11: Coding by Manufacturer + GMDN (to specific Device)
      -- Stage 12: Coding Manufacturer + Product Name to most specific Product Name Variation
      -- Stage 13: Coding Product Name to most specific Product Name Variation
      -- Stage 14: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
      -- Stage 15: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
      -- Stage 16: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling
      -- Stage 17: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling

      -- -- Devices
      -- k_PI_NVT_PR_DEV_GENERIC_NAME_ID     CONSTANT NUMBER := 200;    k_PI_NVT_PR_DEV_GENERIC_NAME_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_GN';
      -- k_PI_NVT_PR_DEV_FULL_NAME_ID        CONSTANT NUMBER := 210;    k_PI_NVT_PR_DEV_FULL_NAME_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_NAM';
      -- k_PI_NVT_PR_DEV_MFR_FULL_NAME_ID    CONSTANT NUMBER := 215;    k_PI_NVT_PR_DEV_MFR_FULL_NAME_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_NAM';
      -- k_PI_NVT_PR_DEV_TRADE_ID            CONSTANT NUMBER := 220;    k_PI_NVT_PR_DEV_TRADE_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE';
      -- k_PI_NVT_PR_DEV_MFR_TRADE_ID        CONSTANT NUMBER := 225;    k_PI_NVT_PR_DEV_MFR_TRADE_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE';
      -- k_PI_NVT_PR_DEV_MODEL_ID            CONSTANT NUMBER := 230;    k_PI_NVT_PR_DEV_MODEL_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MODEL';
      -- k_PI_NVT_PR_DEV_MFR_MODEL_ID        CONSTANT NUMBER := 235;    k_PI_NVT_PR_DEV_MFR_MODEL_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_MODEL';
      -- k_PI_NVT_PR_DEV_TRADE_MODEL_ID      CONSTANT NUMBER := 240;    k_PI_NVT_PR_DEV_TRADE_MODEL_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE_MODEL';
      -- k_PI_NVT_PR_DEV_MFR_TRADE_MODEL_ID  CONSTANT NUMBER := 245;    k_PI_NVT_PR_DEV_MFR_TRADE_MODEL_CODE  CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE_MODEL';
      -- k_PI_NVT_PR_DEV_LISTING_ID          CONSTANT NUMBER := 250;    k_PI_NVT_PR_DEV_LISTING_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_LISTING';
      -- k_PI_NVT_PR_DEV_MFR_LISTING_ID      CONSTANT NUMBER := 255;    k_PI_NVT_PR_DEV_MFR_LISTING_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_LISTING';
      -- k_PI_NVT_PR_DEV_UDI_ID              CONSTANT NUMBER := 260;    k_PI_NVT_PR_DEV_UDI_CODE              CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_UDI';
      -- k_PI_NVT_PR_DEV_MFR_UDI_ID          CONSTANT NUMBER := 265;    k_PI_NVT_PR_DEV_MFR_UDI_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_UDI';
      -- k_PI_NVT_PR_DEV_TRADE_UDI_ID        CONSTANT NUMBER := 270;    k_PI_NVT_PR_DEV_TRADE_UDI_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE_UDI';
      -- k_PI_NVT_PR_DEV_MFR_TRADE_UDI_ID    CONSTANT NUMBER := 275;    k_PI_NVT_PR_DEV_MFR_TRADE_UDI_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE_UDI';
      -- k_PI_NVT_DEV_DEVID_ID            CONSTANT NUMBER := 280;    k_PI_NVT_PR_DEV_DEVID_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_DEVID';
      -- k_PI_NVT_PR_DEV_USER_DEFINED_ID     CONSTANT NUMBER := 290;    k_PI_NVT_PR_DEV_USER_DEFINED_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_USR';

        k_config_coding_mir_udi_di_to_udi := get_coding_preference(p_key => 'CODING_MIR_UDI_DI_TO_UDI');                                   -- Stage 1.1: Coding by UDI_DI to UDI
        k_config_coding_mir_udi_di_basic_to_udi := get_coding_preference(p_key => 'CODING_MIR_UDI_DI_BASIC_TO_UDI');                             -- Stage 1.2: Coding by UDI_DI_BASIC to UDI
        k_config_coding_mir_udi_pi_to_udi := get_coding_preference(p_key => 'CODING_MIR_UDI_PI_TO_UDI');                                   -- Stage 1.3: Coding by UDI_PI to UDI
        k_config_coding_mir_udi_di_unit_use_to_udi := get_coding_preference(p_key => 'CODING_MIR_UDI_DI_UNIT_USE_TO_UDI');                          -- Stage 1.4: Coding by UDI_DI_UNIT_USE to UDI
        k_config_coding_mir_catalog_ref_num_to_listing_num := get_coding_preference(p_key => 'CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM'
        );                  -- Stage 1.5: Coding by CATALOG_REF_NUM to LISTING_NUM (to specific Device)
        k_config_coding_mir_mfr_trade_model_gmdn_to_devid := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID'
        );                   -- Stage 2: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)
        k_config_coding_mir_mfr_trade_model_to_pi := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_MODEL_TO_PI');                           -- Stage 3: Coding by Manufacturer + Trademark Name + Model Number
        k_config_coding_mir_mfr_model_gmdn_to_devid := get_coding_preference(p_key => 'CODING_MIR_MFR_MODEL_GMDN_TO_DEVID');                         -- Stage 4: Coding by Manufacturer + Model Number + GMDN (to specific Device)
        k_config_coding_mir_trade_model_to_pi := get_coding_preference(p_key => 'CODING_MIR_TRADE_MODEL_TO_PI');                               -- Stage 5: Coding by Trademark Name + Model Number
        k_config_coding_mir_mfr_model_to_pi := get_coding_preference(p_key => 'CODING_MIR_MFR_MODEL_TO_PI');                                 -- Stage 6: Coding by Manufacturer Name + Model Number
        k_config_coding_mir_model_to_pi := get_coding_preference(p_key => 'CODING_MIR_MODEL_TO_PI');                                     -- Stage 7: Coding by Model Number
        k_config_coding_mir_mfr_trade_gmdn_to_devid := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_GMDN_TO_DEVID');                         -- Stage 8: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)
        k_config_coding_mir_mfr_trade_to_pi := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_TO_PI');                                 -- Stage 9: Coding by Manufacturer + Trademark Name
        k_config_coding_mir_trade_to_pi := get_coding_preference(p_key => 'CODING_MIR_TRADE_TO_PI');                                     -- Stage 10: Coding by Trademark Name
        k_config_coding_mir_mfr_gmdn_to_devid := get_coding_preference(p_key => 'CODING_MIR_MFR_GMDN_TO_DEVID');                               -- Stage 11: Coding by Manufacturer + GMDN (to specific Device)
        k_config_coding_mir_mfr_pn_to_pi := get_coding_preference(p_key => 'CODING_MIR_MFR_PN_TO_PI');                                    -- Stage 12: Coding Manufacturer + Product Name to most specific Product Name Variation
        k_config_coding_mir_pn_to_pi := get_coding_preference(p_key => 'CODING_MIR_PN_TO_PI');                                        -- Stage 13: Coding Product Name to most specific Product Name Variation
        k_config_coding_mir_mfr_trade_model_catalog_to_pi := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI'
        );                   -- Stage 14: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
        k_config_coding_mir_trade_model_catalog_to_pi := get_coding_preference(p_key => 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI');                       -- Stage 15: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
        k_config_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling := get_coding_preference(p_key => 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
        );   -- Stage 16: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling
        k_config_coding_mir_trade_model_catalog_to_pi_via_misspelling := get_coding_preference(p_key => 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
        );       -- Stage 17: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling

      -- Uncode the maps first
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Uncoding Maps...');
        update map_reported_device tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Uncoding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps uncoded!');
        commit;

		-- **** DIRECT TO MPD_DEVICE --> MPD_PI ***

      -- Stage 1.1: Coding by UDI_DI to UDI
      -- Stage 1.2: Coding by UDI_DI_BASIC to UDI
      -- Stage 1.3: Coding by UDI_PI to UDI
      -- Stage 1.4: Coding by UDI_DI_UNIT_USE to UDI

      -- Stage 0.1: Coding by DevID[OVERRIDE] directly to specific Device
      -- DL: TODO: CHANGE TO BULK!
      --IF k_config_CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM THEN
        log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #0.1/19: Coding by DEVID (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_device         d on m.devid = d.halo_code
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 ) )
                join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                    and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                    and ( pi.nullified_date is null ) )
            where
                ( 1 = 1 )
                and nvl(pi.product_type_id, 0) in ( 0, halo.mpd_lookups.k_product_type_device_id, halo.mpd_lookups.k_product_type_med_with_device_id
                )
                and nvl(pi.suppress_coding_flag, 0) = 0
                and nvl(gpm.master_deactivated, 0) = 0
                and m.mpd_pi_id is null
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.12,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #1.12: Coding by UDI_DI_BASIC to UDI (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;
      

      -- Stage 1.11: Coding by UDI_DI to UDI direct (to specific Device)
      -- UDI_DI --> Device UDI --> PI
      --IF k_config_CODING_MIR_UDI_DI_TO_UDI THEN
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.11: Coding by UDI_DI to UDI direct (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_device         d on m.udi_di = d.udi
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 ) )
                join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                    and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id ) )
            where
                ( 1 = 1 )
                and m.udi_di is not null
                and pi.nullified_date is null
                and nvl(gpm.master_deactivated, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.11,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #1.11: Coding by UDI_DI to UDI (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- Stage 1.12: Coding by UDI_DI_BASIC to UDI direct (to specific Device)
      -- UDI_DI_BASIC --> Device UDI --> PI
      --IF k_config_CODING_MIR_UDI_DI_BASIC_TO_UDI THEN
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.12: Coding by UDI_DI_BASIC to UDI direct (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_device         d on m.udi_di_basic = d.udi
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 ) )
                join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                    and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id ) )
            where
                ( 1 = 1 )
                and m.udi_di_basic is not null
                and pi.nullified_date is null
                and nvl(gpm.master_deactivated, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.12,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #1.12: Coding by UDI_DI_BASIC to UDI (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- Stage 1.13: Coding by UDI_PI to UDI direct (to specific Device)
      -- UDI_PI --> Device UDI --> PI
      --IF k_config_CODING_MIR_UDI_DI_TO_UDI THEN
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.13: Coding by UDI_PI to UDI direct (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_device         d on m.udi_pi = d.udi
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 ) )
                join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                    and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id ) )
            where
                ( 1 = 1 )
                and m.udi_pi is not null
                and pi.nullified_date is null
                and nvl(gpm.master_deactivated, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.13,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #1.13: Coding by UDI_PI to UDI (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- Stage 1.14: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)
      -- UDI_DI_UNIT_USE --> Device UDI --> PI
      --IF k_config_CODING_MIR_UDI_DI_BASIC_TO_UDI THEN
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.12: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_device         d on m.udi_di_unit_use = d.udi
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 ) )
                join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                    and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id ) )
            where
                ( 1 = 1 )
                and m.udi_di_unit_use is not null
                and pi.nullified_date is null
                and nvl(gpm.master_deactivated, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.14,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #1.14: Coding by UDI_DI_UNIT_USE to UDI (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- Stage 1.2: Coding by CATALOG_REF_NUM to LISTING_NUM direct (to specific Device)
      -- Catalog Ref. Num --> Device --> PI
        if k_config_coding_mir_catalog_ref_num_to_listing_num then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.2/19: Coding by CATALOG_REF_NUM to LISTING_NUM direct (to specific Device)...'
            );
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    min(pi.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_device         d on m.catalog_ref_num = d.listing_num
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and m.catalog_ref_num is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.mpd_pi_id is null
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and min(pi.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 1.2,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1.2: Coding by CATALOG_REF_NUM to LISTING_NUM (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

		-- *** IDENTIFIERS AS PRODUCT NAME VARIATIONS ***

		-- Stage 0.1: Coding by UDI_DI to UDI
		-- Stage 0.2: Coding by UDI_DI_BASIC to UDI
		-- Stage 0.3: Coding by UDI_PI to UDI
		-- Stage 0.4: Coding by UDI_DI_UNIT_USE to UDI
		-- Stage 0.5: Coding by CATALOG_REF_NUM to LISTING_NUM
		
      -- Stage 0.1: Coding by UDI_DI to UDI in the PI
        if k_config_coding_mir_udi_di_to_udi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #0.1: Coding by UDI_DI to UDI in the PI...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    min(pi.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_pn_udi_id
                    and m.udi_di is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and min(pi.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 0.1,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1.3: Coding by UDI_DI to UDI in the PI...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 0.2: Coding by UDI_DI_BASIC to UDI in the PI
        if k_config_coding_mir_udi_di_basic_to_udi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #0.2/19: Coding by UDI_DI_BASIC to UDI in the PI...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di_basic = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_pn_udi_id
                    and m.udi_di_basic is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 0.2,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1.4: Coding by UDI_DI_BASIC to UDI in the PI...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 0.3: Coding by UDI_PI to UDI in the PI
        if k_config_coding_mir_udi_pi_to_udi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #0.3/19: Coding by UDI_PI to UDI in the PI...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_pi = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_pn_udi_id
                    and m.udi_pi is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 0.3,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1.5: Coding by UDI_PI to PI...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 0.4: Coding by UDI_DI_UNIT_USE to UDI in the PI
        if k_config_coding_mir_udi_di_unit_use_to_udi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #0.4/19: Coding by UDI_DI_UNIT_USE to UDI in the PI...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di_unit_use = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_pn_udi_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.udi_di_unit_use is not null
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 0.4,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #0.4: Coding by UDI_DI_UNIT_USE to UDI on the PI...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- ************ With GMDN (to specific Device in PI) ************

      --   01 Manufacturer + Trademark Name + Model Number + GMDN
      --   02 Manufacturer + Model Number + GMDN
      --   03 Manufacturer + Trademark Name + GMDN
      --   04 Manufacturer + GMDN
      --   05 Trademark Name + Model Number + GMDN
      --   06 Model Number + GMDN
      --   07 Trademark Name + GMDN
      --   08 GMDN

      -- Stage 1: Coding by All Terms (inc. Manufacturer) + DevID (to specific Device in PI)
        if k_config_coding_mir_mfr_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1: Coding by All Terms + GMDN (to specific Device)...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.all_terms = pi.product_name_variation_display )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( m.nomenclature_code = did.device_nomenclature_value )
                                                   and ( coalesce(m.nomenclature_system, m.nomenclature_system_other, '-') = nvl(did.device_nomenclature_code_system
                                                   , '-') ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and m.nomenclature_code is not null
                    and did.device_nomenclature_code_system is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 1,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1: Coding by All Terms + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 1: Coding by Manufacturer + Trade + Model + GMDN (to specific Device in PI)
        if k_config_coding_mir_mfr_trade_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1/19: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)...'
            );
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 1,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #1: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 2: Coding by Manufacturer + Model + GMDN (to specific Device)
        if k_config_coding_mir_mfr_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #2/19: Coding by Manufacturer + Model Number + GMDN (to specific Device)...'
            );
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and m.mfr_org_name_cleaned is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 2,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #2: Coding by Manufacturer + Model Number + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 3: Coding by Manufacturer + Trademark + GMDN --> PI
        if k_config_coding_mir_mfr_trade_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #3/19: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)...'
            );
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 3,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #3: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 4: Coding by Manufacturer + GMDN --> PI
        if k_config_coding_mir_mfr_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #4/19: Coding by Manufacturer + GMDN (to specific Device)...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( m.mfr_org_name_cleaned = pi.product_name_variation
                                        and ( pi.nullified_date is null ) )  -- DL: TODO - ELIMINATE!
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    m.mfr_org_name_cleaned is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #4: Coding by Manufacturer + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 5: Coding by Trade + Model + GMDN (to specific Device in PI)
        if k_config_coding_mir_mfr_trade_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #5: Coding by Trademark Name + Model Number + GMDN (to specific Device)...')
            ;
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    m.trademark_name is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #5: Coding by Trademark Name + Model Number + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 6: Coding by Model + GMDN (to specific Device in PI)
        if k_config_coding_mir_mfr_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #6: Coding by Model Number + GMDN (to specific Device)...');
            merge into map_reported_device tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #6: Coding by Trademark Name + Model Number + GMDN (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 7: Coding by Trade + GMDN (to specific Device in PI)
      --IF k_config_CODING_MIR_TRADE_GMDN_TO_DEVID THEN   -- DL: FIX!
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #7/19: Coding by Trademark Name + GMDN (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi2.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_pi             pi on ( ( m.trademark_name = pi.product_name_variation )
                                    and ( pi.nullified_date is null ) )
                join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                               and ( l.nullified_date is null ) )
                join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                               and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                               , 'GMDN') )
                                               and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                     and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                     and ( pi2.nullified_date is null ) )
            where
                m.trademark_name is not null
                and did.device_nomenclature_value is not null
                and nvl(pi.suppress_coding_flag, 0) = 0
                and nvl(d.suppress_coding_flag, 0) = 0
            group by
                m.map_reported_device_id
            having count(1) = 1
                   and max(pi2.mpd_pi_id) is not null
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 7,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #7: Coding by Trademark Name + GMDN (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;   -- DL: FIX!

      -- Stage 8: Coding by GMDN only (to specific Device in PI)
      --IF k_config_CODING_MIR_GMDN_TO_DEVID THEN   -- DL: FIX!
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #8/19: Coding by GMDN only (to specific Device)...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi2.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_pi             pi on ( ( m.trademark_name = pi.product_name_variation )
                                    and ( pi.nullified_date is null ) )  -- DL: FIX - ELIMINATE!
                join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                               and ( l.nullified_date is null ) )
                join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                               and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                               , 'GMDN') )
                                               and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                     and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                     and ( pi2.nullified_date is null ) )
            where
                did.device_nomenclature_value is not null
                and nvl(pi.suppress_coding_flag, 0) = 0
                and nvl(d.suppress_coding_flag, 0) = 0
            group by
                m.map_reported_device_id
            having count(1) = 1
                   and max(pi2.mpd_pi_id) is not null
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 7,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #8: Coding by GMDN only (to specific Device)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;   -- DL: FIX!

      -- ************ No GMDN (to PI) ************

      -- Stage 10: Coding by All Terms (inc. Manufacturer) + DevID (to specific Device in PI)
        if k_config_coding_mir_mfr_model_gmdn_to_devid then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #10: Coding by All Terms (to specific Device)...');
            merge into map_reported_device tgt
            using (
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select /*+ ORDERED */
                    m.map_reported_device_id,
                    max(pi2.mpd_pi_id) mpd_pi_id
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.all_terms = pi.product_name_variation_display )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                    ( 1 = 1 )
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 10,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #10: Coding by All Terms (to specific Device)...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 15: Coding Manufacturer + Product Name to most specific Product Name Variation (Product Name is used by Manual Coding)
      -- Mfr. Org Name Cleaned + Product Name --> PI
        if k_config_coding_mir_mfr_pn_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #15: Coding Manufacturer + Product Name to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(pi.product_type_id, k.k_product_type_med_with_device_id, 1, k.k_product_type_device_id, 2
                                     ,
                                            k.k_product_type_medicine_id, 3, 4),
                                     pi.name_variation_type_id desc
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi pi on trim(m.mfr_org_name_cleaned
                                                   || ' ' || m.product_name) = pi.product_name_variation
                        where
                            pi.nullified_date is null
                            and nvl(pi.product_type_id, 0) in ( 0, k.k_product_type_device_id, k.k_product_type_med_with_device_id )
                            and m.mpd_pi_id is null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 15,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #15: Coding Manufacturer + Product Name to most specific Product Name Variation...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 16: Coding Product Name to most specific Product Name Variation (Product Name is used by Manual Coding)
      -- Product Name --> PI
        if k_config_coding_mir_pn_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #16: Coding Product Name to most specific Product Name Variation...');
            merge into map_reported_device tgt
            using (
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(pi.product_type_id, k.k_product_type_med_with_device_id, 1, k.k_product_type_device_id, 2
                                     ,
                                            k.k_product_type_medicine_id, 3, 4),
                                     pi.name_variation_type_id desc
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi pi on trim(m.product_name) = pi.product_name_variation
                        where
                            pi.nullified_date is null
                            and nvl(pi.product_type_id, 0) in ( 0, k.k_product_type_device_id, k.k_product_type_med_with_device_id )
                            and m.mpd_pi_id is null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 13,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #16: Coding Product Name to most specific Product Name Variation...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 17: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
      -- Mfr Org Cleaned + Trademark + Model + Ref --> PI
        if k_config_coding_mir_mfr_trade_model_catalog_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #17: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(pi.product_type_id, k.k_product_type_med_with_device_id, 1, k.k_product_type_device_id, 2
                                     ,
                                            k.k_product_type_medicine_id, 3, 4),
                                     pi.name_variation_type_id desc
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi pi on ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                      || ' '
                                                                      || m.trademark_name
                                                                      || ' '
                                                                      || m.model_num
                                                                      || ' '
                                                                      || m.catalog_ref_num, '\s+', ' ')) = pi.product_name_variation )
                                                                      )
                        where
                            pi.nullified_date is null
                            and nvl(pi.product_type_id, 0) in ( 0, k.k_product_type_device_id, k.k_product_type_med_with_device_id )
                            and m.mpd_pi_id is null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 17,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #17: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 18: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
      -- Trademark + Model + Ref --> PI
        if k_config_coding_mir_trade_model_catalog_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #15: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(pi.product_type_id, k.k_product_type_med_with_device_id, 1, k.k_product_type_device_id, 2
                                     ,
                                            k.k_product_type_medicine_id, 3, 4),
                                     pi.name_variation_type_id desc
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi pi on ( ( trim(regexp_replace(m.trademark_name
                                                                      || ' '
                                                                      || m.model_num
                                                                      || ' '
                                                                      || m.catalog_ref_num, '\s+', ' ')) = pi.product_name_variation )
                                                                      )
                        where
                            pi.nullified_date is null
                            and nvl(pi.product_type_id, 0) in ( 0, k.k_product_type_device_id, k.k_product_type_med_with_device_id )
                            and m.mpd_pi_id is null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 18,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #18: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

		-- PREV SEQUENCE
		
      -- Stage 9: Coding by Manufacturer + Trade + Model --> PI
        if k_config_coding_mir_mfr_trade_model_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #9/19: Coding by Manufacturer + Trademark Name + Model Number to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 9,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #9: Coding by Manufacturer + Trademark Name + Model...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 10: Coding by Manufacturer + Model --> PI
        if k_config_coding_mir_mfr_trade_model_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #10/19: Coding by Manufacturer + Model Number to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID),
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 10,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #10: Coding by Manufacturer + Model Number...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 11/19: Coding by Manufacturer + Trade --> PI
        if k_config_coding_mir_mfr_trade_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #11/19: Coding by Manufacturer + Trademark Name to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID),
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 11,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #11: Coding by Manufacturer + Trademark Name...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 12: Coding by Trade + Model --> PI
        if k_config_coding_mir_trade_model_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #12/19: Coding by Trademark Name + Model Number to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID),
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 12,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #12: Coding by Trademark Name + Model Number...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 13: Coding by Model --> PI
        if k_config_coding_mir_model_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #13/19: Coding by Model Number to most specific Product Name Variation...');
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID),
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.model_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 13,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #13: Coding by Model Number...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 14: Coding by Trade --> PI
        if k_config_coding_mir_trade_to_pi then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #14/19: Coding by Trademark Name to most specific Product Name Variation...'
            );
            merge into map_reported_device tgt
            using (
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.map_reported_device_id,
                    src2.mpd_pi_id
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID),
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),   -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                            ( 1 = 1 )
                            and trim(regexp_replace(m.trademark_name, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1
            ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 14,
                tgt.modified_date = v_start_ts
            where
                tgt.mpd_pi_id is null;

            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_DEVICE',
                     'Stage #14: Coding by Trademark Name...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- Stage 15/19: Coding Manufacturer only to most specific Product Name Variation
      --IF k_config_CODING_MIR_MFR_TO_PI THEN   -- DL: FIX
        log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #15/19: Coding by Manufacturer only to most specific Product Name Variation...');
        merge into map_reported_device tgt
        using (
            -- NEW PATTERN with user-defined Term Type precedence
            with k as (
                select
                    halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                    halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                    halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                    halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                    halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                    halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                from
                    dual
            )
            select
                src2.map_reported_device_id,
                src2.mpd_pi_id
            from
                (
                    select /*+ ORDERED */
                        m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                        min(pi.mpd_pi_id) mpd_pi_id,
                        count(1)          c,
                        row_number()
                        over(partition by m.map_reported_device_id
                             order by
                                 decode(
                                     nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                     k.k_product_type_device_id,
                                     1,
                                     k.k_product_type_med_with_device_id,
                                     2,
                                     k.k_product_type_medicine_id,
                                     3,
                                     k.k_product_type_unknown_id,
                                     4,
                                     pi.product_type_id
                                 ),   -- PRODUCT_TYPE_ID
                                 nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                 pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                 length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                        )                 rn  -- Handle duplicates
                    from
                             map_reported_device m
                        join k on ( 1 = 1 )
                        join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                        , pi.product_name_variation) )
                                            and ( pi.nullified_date is null ) )
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                        ( 1 = 1 )
                        and trim(regexp_replace(m.mfr_org_name_cleaned, '\s+', ' ')) is not null
                        and m.mpd_pi_id is null
                        and nvl(pi.suppress_coding_flag, 0) = 0
                    group by
                        m.map_reported_device_id,
                        decode(
                            nvl(pi.product_type_id, k.k_product_type_unknown_id),
                            k.k_product_type_device_id,
                            1,
                            k.k_product_type_med_with_device_id,
                            2,
                            k.k_product_type_medicine_id,
                            3,
                            k.k_product_type_unknown_id,
                            4,
                            pi.product_type_id
                        ),
                        pi.name_variation_type_id,
                        nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                    having count(1) = 1
                           and max(pi.mpd_pi_id) is not null
                ) src2
            where
                rn = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 14,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #14: Coding by Trademark Name...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- ************ VIA MISSPELLINGs ************

      -- Stage 21: Coding ALL TERMS --> MISSPELLING --> PI
      -- (ALL_TERMS = Manufacturer + Trademark Name + Model Num + Catalog Ref Num)
      --IF k_config_CODING_MIR_ALL_TERMS_VIA_MISSPELLING THEN
        log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #21/19: Coding All Terms to most specific Product Name Variation via Misspelling...'
        );
        merge into map_reported_device tgt
        using (
            -- NEW PATTERN with user-defined Term Type precedence
            with k as (
                select
                    halo.mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                    halo.mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                    halo.mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                    halo.mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                    halo.mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                    halo.mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                from
                    dual
            )
            select
                src2.map_reported_device_id,
                src2.mpd_pi_id
            from
                (
                    select /*+ ORDERED */
                        m.map_reported_device_id,
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, 0, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                        min(pi.mpd_pi_id) mpd_pi_id,
                        count(1)          c,
                        row_number()
                        over(partition by m.map_reported_device_id
                             order by
                                 decode(
                                     nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                     k.k_product_type_device_id,
                                     1,
                                     k.k_product_type_med_with_device_id,
                                     2,
                                     k.k_product_type_medicine_id,
                                     3,
                                     k.k_product_type_unknown_id,
                                     4,
                                     pi.product_type_id
                                 ),   -- PRODUCT_TYPE_ID
                                 nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                 pi.name_variation_type_id desc,                                             -- NAME_VARIATION_TYPE_ID
                                 length(min(product_name_variation_display)) desc                            -- PRODUCT_NAME_VARIATION_DISPLAY
                        )                 rn  -- Handle duplicates
                    from
                             map_reported_device m
                        join k on ( 1 = 1 )
                        join mpd_pi_misspelling  mis on ( ( ( m.all_terms = mis.misspelling_name ) )
                                                         and ( mis.nullified_date is null ) )
                        join mpd_pi              pi on ( ( mis.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation
                        ) )
                                            and ( pi.nullified_date is null ) )
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                        ( 1 = 1 )
                        and m.all_terms is not null
                        and nvl(pi.suppress_coding_flag, 0) = 0
                        and m.mpd_pi_id is null
                    group by
                        m.map_reported_device_id,
                        decode(
                            nvl(pi.product_type_id, k.k_product_type_unknown_id),
                            k.k_product_type_device_id,
                            1,
                            k.k_product_type_med_with_device_id,
                            2,
                            k.k_product_type_medicine_id,
                            3,
                            k.k_product_type_unknown_id,
                            4,
                            pi.product_type_id
                        ),
                        pi.name_variation_type_id,
                        nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                    having count(1) = 1
                           and max(pi.mpd_pi_id) is not null
                ) src2
            where
                rn = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 21,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Stage #21/19: Coding All Terms to most specific Product Name Variation via Misspelling...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
      --END IF;

      -- Analyze the table
        halo_db_util.analyze_table('MAP_REPORTED_DEVICE');
        log_debug('CODE_MAP_REPORTED_DEVICE', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_REPORTED_DEVICE',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_reported_device;

    procedure lower_coding is
        v_count number;
    begin

      -- Lower the level of coding to a specific Device if there is currently only 1 match
        log_info('LOWER_CODING', 'Stage V: Lower the level of coding to a specific Device if there is currently only 1 match...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id map_reported_device_id,
                max(pi2.mpd_pi_id)       mpd_pi_id
            from
                     map_reported_device m
                join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                join mpd_pi_link_device l on m.mpd_pi_id = l.mpd_pi_id
                join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                     and ( pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_dev_devid_id ) )
            where
                    pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id
                and pi.name_variation_type_id < halo.mpd_pi_sp.k_pi_nvt_dev_devid_id  -- Not already coded to the specific Device level
                and pi.nullified_date is null
                and pi2.nullified_date is null
                and l.nullified_date is null
                and pi.product_type_id in ( halo.mpd_lookups.k_product_type_device_id, halo.mpd_lookups.k_product_type_med_with_device_id
                )
                and nvl(d.suppress_coding_flag, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.modified_date = v_start_ts
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('LOWER_CODING',
                 'Stage V: Lower the level of coding to a specific Device if there is currently only 1 match...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('LOWER_CODING',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end lower_coding;

    procedure copy_to_case_device_info is
        v_count                                         number;
        k_config_coding_mir_copy_device_details_to_case boolean;
        k_config_coding_mir_copy_mfr_details_to_case    boolean;
    begin
        log_debug('COPY_TO_CASE_DEVICE_INFO', 'BEGIN');
        k_config_coding_mir_copy_device_details_to_case := get_coding_preference(p_key => 'CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE');   -- Should we copy the coded Device info Trademark/Name etc. details back to the case Device Info?
        k_config_coding_mir_copy_mfr_details_to_case := get_coding_preference(p_key => 'CODING_MIR_COPY_MFR_DETAILS_TO_CASE');      -- Should we copy the coded Device Manufacturer details back to the case Reporter Details?

        if k_config_coding_mir_copy_device_details_to_case then
            log_debug('COPY_TO_CASE_DEVICE_INFO', 'Copying coded Device Product fields to MIR_DEVICE_INFO...');
            merge into mir_device_info tgt
            using (
            -- Get MIR_DEVICE_INFO to be updated
            -- and all of the new values from the Device Product
                select
                    di.mir_device_info_id,
                    src2.product_name,
                    src2.trademark_name,
                    src2.model_num,
                    src2.listing_num,
                    src2.udi
                from
                         (
               -- Get maps whose PI corresponds to just 1 specific Device Product
               -- Look up the Device Product fields
                        select /*+ LEADING(M) ORDERED */
                            m.map_reported_device_id,
                            min(gpm.master_title) product_name,
                            min(d.trademark_name) trademark_name,
                            min(d.model_num)      model_num,
                            min(d.listing_num)    listing_num,
                            min(d.udi)            udi
                        from
                                 map_reported_device m
                            join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                            join mpd_pi_link_device l on pi.mpd_pi_id = l.mpd_pi_id
                            join mpd_device         d on l.mpd_device_id = d.mpd_device_id
                            join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                             and ( d.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                        where
                            pi.nullified_date is null
                            and l.nullified_date is null
                            and pi.product_type_id in ( halo.mpd_lookups.k_product_type_device_id, halo.mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(d.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            pi.mpd_pi_id
                        having
                            count(1) = 1   -- Only 1 Device Product
                    ) src2
                    join mir_device_info di on src2.map_reported_device_id = di.map_reported_device_id
            ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
            when matched then update
            set tgt.product_name_override = src.product_name,
                tgt.trademark_name_override = src.trademark_name,
                tgt.model_num_override = src.model_num,
                tgt.catalog_ref_num_override = src.listing_num,
                tgt.udi_override = src.udi;

            v_count := sql%rowcount;
            log_info('COPY_TO_CASE_DEVICE_INFO',
                     'Copying coded Device Product fields to MIR_DEVICE_INFO...   '
                     || halo_db_util.format_number(v_count)
                     || ' reported Devices updated!');
            commit;
        end if;

        if k_config_coding_mir_copy_mfr_details_to_case then
            log_debug('COPY_TO_CASE_DEVICE_INFO', 'Copying coded Device Manufacturer ID to MIR_REPORTER_DETAILS...');
            merge into mir_reporter_details tgt
            using (
            -- Get MIR_REPORTER_DETAILS to be updated
            -- and all of the new values from GOM_ORGENTITIES
                select
                    src2.mir_reporter_details_id,
                    src2.mah_org_id,
                    src2.org_name,
                    src2.parent_org_name,
                    src2.contact_first_name,
                    src2.contact_last_name,
                    src2.email_address,
                    src2.street,
                    src2.city,
                    src2.postcode,
                    src2.country,
                    src2.address,
                    src2.phone,
                    src2.phone_extension
                from
                    (
               -- Get distinct Manufacturer details for the coded Device, and copy them against the case under the Mfr. Details.
               -- Only if Device Info --> PI --> PI_LINK_DEVICE --> DEVICE --> GOM_ORGENTITIES leads to 1 distinct Organisation.
                        select /*+ ORDERED */
                            rd.mir_reporter_details_id mir_reporter_details_id,
                            max(d.mah_org_id)          mah_org_id,
                            max(o.orgentities_name)    org_name,
                            max(o.parent_id)           parent_org_name,
                            max(o.e2b_givenname)       contact_first_name,
                            max(o.e2b_familyname)      contact_last_name,
                            max(o.e2b_emailaddress)    email_address,
                            max(o.e2b_streetaddress)   street,
                            max(o.e2b_city)            city,
                            max(o.e2b_postcode)        postcode,
                            max(o.e2b_countrycode)     country,
                            max(o.orgentities_address) address,
                            max(o.e2b_tel)             phone,
                            max(o.e2b_telextension)    phone_extension
                        from
                                 mir_device_info di
                            join map_reported_device       m on di.map_reported_device_id = m.map_reported_device_id
                            join mpd_pi                    pi on m.mpd_pi_id = pi.mpd_pi_id
                            join mpd_pi_link_device        l on pi.mpd_pi_id = l.mpd_pi_id
                            join mpd_device                d on l.mpd_device_id = d.mpd_device_id
                            join gom_process_master        gpm on ( ( d.master_id = gpm.master_id )
                                                             and ( d.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join gom_orgentities           o on d.mah_org_id = o.orgentities_id
                                                      and o.current_revision = 1
                            join gom_process_master        gpm_org on ( ( o.orgentities_id = gpm_org.master_id )
                                                                 and ( o.revision = gpm_org.revision )
                                                                 and ( gpm_org.current_revision = 1 )
                                                                 and ( nvl(gpm_org.master_deactivated, 0) = 0 ) )
                            join mir_contact_info_reporter cir on di.master_id = cir.master_id
                                                                  and di.revision = cir.revision
                            join mir_reporter_details      rd on cir.mir_contact_info_mfr_rep_details_id = rd.mir_reporter_details_id
                        where
                            pi.nullified_date is null
                            and l.nullified_date is null
                            and pi.product_type_id in ( halo.mpd_lookups.k_product_type_device_id, halo.mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(d.suppress_coding_flag, 0) = 0
                            and d.mah_org_id is not null
                        group by
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            rd.mir_reporter_details_id
                        having
                            count(distinct d.mah_org_id) = 1
                    ) src2
            ) src on ( src.mir_reporter_details_id = tgt.mir_reporter_details_id )
            when matched then update
            set tgt.map_org_entities_id = src.mah_org_id,
                tgt.org_name = src.org_name,
                tgt.parent_org_name = src.parent_org_name,
                tgt.contact_first_name = src.contact_first_name,
                tgt.contact_last_name = src.contact_last_name,
                tgt.email_address = src.email_address,
                tgt.street = src.street,
                tgt.city = src.city,
                tgt.postcode = src.postcode,
                tgt.country = src.country,
                tgt.address = src.address,
                tgt.phone = src.phone,
                tgt.phone_extension = src.phone_extension;

            v_count := sql%rowcount;
            log_info('COPY_TO_CASE_DEVICE_INFO',
                     'Copying coded Device Manufacturer ID to MIR_REPORTER_DETAILS...   '
                     || halo_db_util.format_number(v_count)
                     || ' reports updated!');
            commit;
        end if;

        log_debug('COPY_TO_CASE_DEVICE_INFO', 'END');
    exception
        when others then
         -- Log Error
            log_error('COPY_TO_CASE_DEVICE_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end copy_to_case_device_info;

   -- *************************************************** INVOKATIONS ***************************************************

    procedure uncode_device_info is
        v_count number;
    begin

      -- Uncode Device Incidents -> Device Infos
        log_info('CODE_MAP_REPORTED_DEVICE', 'Uncoding coded MIR_DEVICE_INFO records...');
        update mir_device_info tgt
        set
            tgt.map_reported_device_id = null
        where
            tgt.map_reported_device_id is not null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Uncoding coded MIR_DEVICE_INFO records...   '
                 || halo_db_util.format_number(v_count)
                 || ' records uncoded!');
        commit;
    end uncode_device_info;

    procedure uncode_reporter_details is
        v_count number;
    begin

      -- Uncode Device Incidents -> Reporter Details
        log_info('CODE_MAP_REPORTED_DEVICE', 'Uncoding coded MIR_REPORTER_DETAILS records...');
        update mir_reporter_details tgt
        set
            tgt.map_org_entities_id = null
        where
            tgt.map_org_entities_id is not null;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Uncoding coded MIR_REPORTER_DETAILS records...   '
                 || halo_db_util.format_number(v_count)
                 || ' records uncoded!');
        commit;
    end uncode_reporter_details;

    procedure uncode_all is
    begin
        uncode_device_info;
      --UNCODE_REPORTER_DETAILS;
    end uncode_all;

    procedure do_top_suggestions_simhash is

        v_tbl_names  halo.typ_tbl_of_string;
        v_suggestion varchar2(2000 char);
        v_count      number;
        v_stop_ts    timestamp := v_start_ts + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );
    begin
        log_debug('DO_TOP_SUGGESTIONS', 'BEGIN');

      -- Try to put MPD_PI in memory
      --HALO_DB_UTIL.MAKE_TBL_INMEMORY ('MPD_PI');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS', 'ALTER TABLE MPD_PI CACHE');

      -- Load Drug names into memory
        log_debug('DO_TOP_SUGGESTIONS', 'Loading list of all Product Name Variations (for Devices) into a memory table...');
        select distinct
            pi.product_name_variation_display target_name
        bulk collect
        into v_tbl_names
        from
            mpd_pi pi
        where
                pi.product_type_id >= 20
            and pi.nullified_date is null
            and pi.product_name_variation_display is not null
            and nvl(pi.suppress_coding_flag, 0) = 0;

        log_info('DO_TOP_SUGGESTIONS', 'Loading list of all Product Name Variations (for Devices) into a memory table...   ...done!')
        ;

      -- Drug Suggestions
        log_info('DO_TOP_SUGGESTIONS', 'Looking for Device suggestions...');
        v_count := 0;
        for c_drg in (
            select
                m.map_reported_device_id,
                nvl(m.product_name, m.trademark_name) device_name
            from
                map_reported_device m
            where
                nvl(m.product_name, m.trademark_name) is not null
                and m.mpd_pi_id is null
                and m.top_suggestion is null
            order by
                decode(m.origin, 'MIR_DEVICE_INFO', 1, 2),
                m.count_instances desc
        ) loop
            v_suggestion := null;
            begin
                select
                    target_name
                into v_suggestion
                from
                    (
               -- Query substance names using in-memory TABLE
                        select
                            column_value                                             target_name,
                            utl_match.edit_distance(c_drg.device_name, column_value) edit_dist
                        from
                            table ( v_tbl_names )
                        where
                            length(column_value) between floor(k_auto_suggestion_threshold * length(c_drg.device_name)) and ceil(length
                            (c_drg.device_name) / k_auto_suggestion_threshold)   -- Reduce set by length
                        order by
                            edit_dist
                    )
                where
                        rownum = 1
                    and edit_dist >= k_auto_suggestion_threshold;

                update map_reported_device tgt
                set
                    tgt.top_suggestion = nvl(v_suggestion, '-')
                where
                    tgt.map_reported_device_id = c_drg.map_reported_device_id;

                commit;
                v_count := v_count + 1;

            -- Check for timeout
                if current_timestamp >= v_stop_ts then
                    log_info('DO_TOP_SUGGESTIONS', 'Looking for Device suggestions...   ...stopping due to timeout!');
                    exit;
                end if;
            exception
                when no_data_found then
                    update map_reported_device tgt
                    set
                        tgt.top_suggestion = nvl(v_suggestion, '-')
                    where
                        tgt.map_reported_device_id = c_drg.map_reported_device_id;

                    commit;
                when others then
                    log_warn('DO_TOP_SUGGESTIONS',
                             'Unhandled exception whilst trying to find suggestions for uncoded Device "'
                             || c_drg.device_name
                             || '": '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace());
            end;

        end loop;

        log_info('DO_TOP_SUGGESTIONS',
                 'Looking for Device suggestions...   Found '
                 || halo_db_util.format_number(v_count)
                 || ' suggestions.');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS', 'ALTER TABLE MPD_PI NOCACHE');
      --HALO_DB_UTIL.MAKE_TBL_NOTINMEMORY ('MPD_PI');
    end do_top_suggestions_simhash;

    procedure do_top_suggestions is

        v_top_suggestion varchar2(2000 char);
        v_count          number;
        v_stop_ts        timestamp := v_start_ts + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );
    begin

      -- Try to put MPD_PI in memory
        halo_db_util.make_tbl_inmemory('MPD_PI');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS', 'ALTER TABLE MPD_PI CACHE');

      -- Device Suggestions
        log_info('DO_TOP_SUGGESTIONS', 'Looking for Device suggestions...');
        v_count := 0;
        for c_dev in (
            select
                m.map_reported_device_id,
                nvl(m.mfr_org_name_cleaned, mfr_org_name)                              mfr_org_name_comb,
                coalesce(m.product_name, m.trademark_name, m.model_num, m.description) device_name_comb,
                m.mfr_org_name,
                m.trademark_name,
                m.product_name,
                m.model_num,
                m.description,
                m.catalog_ref_num,
                m.devid,
                m.udi_di,
                m.udi_pi,
                m.udi_di_basic,
                m.udi_di_unit_use,
                -- Overflow
                --MFR_ORG_NAME || '|' || TRADEMARK_NAME || '|' || PRODUCT_NAME || '|' || MODEL_NUM || '|' || DESCRIPTION || '|' ||
                --CATALOG_REF_NUM || '|' || DEVID || '|' || UDI_DI || '|' || UDI_PI || '|' || UDI_DI_BASIC || '|' || UDI_DI_UNIT_USE AS SEARCH_TERMS,
                m.all_terms
            from
                map_reported_device m
            where
                m.all_terms is not null
                and m.mpd_pi_id is null
                and m.top_suggestion is null
            order by
                decode(m.origin, 'MIR_DEVICE_INFO', 1, 2),
                m.count_instances desc,
                m.count_incidents desc
        ) loop
         -- Term may throw an error if it contains special characters
            begin

            -- Reuse GET_TOP_SUGGESTION
                v_top_suggestion := halo.mir_coding.get_top_suggestion_device(
                    p_term      => c_dev.mfr_org_name
                              || '|'
                              || c_dev.trademark_name
                              || '|'
                              || c_dev.product_name
                              || '|'
                              || c_dev.model_num
                              || '|'
                              || c_dev.description
                              || '|'
                              || c_dev.catalog_ref_num
                              || '|'
                              || c_dev.devid
                              || '|'
                              || c_dev.udi_di
                              || '|'
                              || c_dev.udi_pi
                              || '|'
                              || c_dev.udi_di_basic
                              || '|'
                              || c_dev.udi_di_unit_use,
                    p_delimiter => '|'
                );   -- Keep subfields as consecutive words.  Combining of subfields delegated.
                if v_top_suggestion is not null then
                    log_info('GENERATE_DEV_MAP', 'Top Suggestion found: ' || v_top_suggestion);
                else
                    log_debug('GENERATE_DEV_MAP',
                              'Top Suggestion not found for combination: '
                              || substr(c_dev.all_terms, 1, 4000 - 42));
                end if;

            -- Save the top suggestion!
                update map_reported_device tgt
                set
                    tgt.top_suggestion = nvl(v_top_suggestion, '-'),
                    tgt.modified_date = v_start_ts
                where
                    tgt.map_reported_device_id = c_dev.map_reported_device_id;

                commit;
                v_count := v_count + 1;

            -- Check for timeout
                if current_timestamp >= v_stop_ts then
                    log_info('DO_TOP_SUGGESTIONS', 'Looking for Device suggestions...   ...stopping due to timeout!');
                    exit;
                end if;
            exception
                when no_data_found then
                    update map_reported_device tgt
                    set
                        tgt.top_suggestion = nvl(v_top_suggestion, '-'),
                        tgt.modified_date = v_start_ts
                    where
                        tgt.map_reported_device_id = c_dev.map_reported_device_id;

                    commit;
                when others then
                    log_warn('DO_TOP_SUGGESTIONS',
                             'Unhandled exception whilst trying to find suggestions for MAP_REPORTED_DEVICE='
                             || to_char(c_dev.map_reported_device_id)
                             || ' having ALL_TERMS="'
                             || c_dev.all_terms
                             || '": '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('DO_TOP_SUGGESTIONS',
                 'Looking for Device suggestions...   Found '
                 || halo_db_util.format_number(v_count)
                 || ' suggestions.');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS', 'ALTER TABLE MPD_PI NOCACHE');
        halo_db_util.make_tbl_notinmemory('MPD_PI');
        log_debug('DO_TOP_SUGGESTIONS', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_TOP_SUGGESTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_top_suggestions;

   -- Batch
    procedure do_summary_mail (
        p_start_date in timestamp,
        p_end_date   in timestamp,
        p_succeeded  in boolean,
        p_run_type   in varchar2
    ) is
        v_bgcolor   varchar2(50 char);
        v_email_log clob;
        v_succeeded number := 0;
    begin
      -- Initialize
        log_debug('DO_SUMMARY_MAIL', 'BEGIN p_start_date='
                                     || p_start_date
                                     || ', p_end_date='
                                     || p_end_date);
        if p_succeeded then
            v_succeeded := 1;
        end if;

      -- Append the environment info, so we know which environment is sending the email
        v_email_log := '<p>'
                       || chr(13)
                       || chr(10);
        v_email_log := v_email_log
                       || '<pre>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Halo environment descriptor: '
                       || global_root_config.get_environment_name
                       || ' ['
                       || global_root_config.get_environment_tier
                       || ']'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || halo_db_util.get_db_info
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '</pre>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '</p>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '<h2>'
                       || p_run_type
                       || '</h2>'
                       || chr(13)
                       || chr(10);

      -- Append the log text as a HTML table
        v_email_log := v_email_log
                       || '<p>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '<table>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '<tr><td><b>Date/Time</b></td><td><b>Procedure</b></td><td><b>Text</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                log_timestamp,
                procedure_name,
                log_level,
                log_text
            from
                halo_db_log_syn
            where
                log_timestamp between p_start_date and p_end_date
                and user_name = k_user_name
                and module_name = k_module_name
                and package_name = k_package_name
                and log_level >= case v_succeeded
                    when 1 then
                        halo_db_logger.k_ll_info
                    else
                        halo_db_logger.k_ll_debug
                                 end
                and log_text not like '%DR$%'
            order by
                pk desc
        ) loop
            case c_log.log_level
                when halo_db_logger.k_ll_debug then
                    v_bgcolor := '#EEEEEE';
                when halo_db_logger.k_ll_info then
                    v_bgcolor := '#FFFFFF';
                when halo_db_logger.k_ll_warn then
                    v_bgcolor := '#FFFFCC';
                when halo_db_logger.k_ll_error then
                    v_bgcolor := '#FFB7B7';
                else
                    v_bgcolor := '#FFFFFF';
            end case;

            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || to_char(c_log.log_timestamp, 'rrrr/mm/dd hh24:mi:ss')
                           || '</td>'
                           || '<td>'
                           || c_log.procedure_name
                           || '</td>'
                           || '<td>'
                           || c_log.log_text
                           || '</td>'
                           || '</tr>'
                           || chr(10)
                           || chr(13);

        end loop;

        v_email_log := v_email_log
                       || '</table>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log || '<p>';
        if p_succeeded then
         --ALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'MIR Coding succeeded', v_email_log, NULL, NULL, NULL, k_SMTP_SERVER, k_SMTP_PORT);
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'MIR Bulk Coding succeeded',
                p_text_msg => v_email_log
            );
        else
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'MIR Coding FAILED', v_email_log, NULL, NULL, NULL, k_SMTP_SERVER, k_SMTP_PORT);
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'MIR Bulk Coding FAILED',
                p_text_msg => v_email_log
            );
        end if;

        log_debug('DO_SUMMARY_MAIL', 'END');
    exception
        when others then
            log_error('DO_SUMMARY_MAIL',
                      'Error sending email: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_summary_mail;

    procedure do_all is
        v_end_ts timestamp;
    begin
      -- Initialise
        log_debug('DO_ALL', 'BEGIN');
        v_start_ts := current_timestamp;
        halo_db_util.set_lock_timeout(600);

      -- Uncode, clear refs, clear invalid refs, data cleaning
        uncode_all;
        clean_invalid_overrides;
        fix_product_type;

      -- Truncate maps
        halo_db_util.truncate_and_analyze('MAP_REPORTED_DEVICE');

      -- Bulk code Devices
        do_noidx_reported_device;
        generate_dev_map;
        do_idx_reported_device;
        apply_dev_map;
        code_map_reported_device;
        lower_coding;
        copy_to_case_device_info;
        get_dev_prd_gmdn;
        gmdn_to_gmdn_ct_std;
        gmdn_to_gmdn_ct_lbl_mod;
        sort_gmdn_cts;
        do_top_suggestions;

      -- TODO:  Add Incident-specific actions procedure

      -- Finish
        log_info('DO_ALL', 'MIR Coding completed successfully...');

      -- Send summary email
        v_end_ts := current_timestamp;
        do_summary_mail(
            p_start_date => v_start_ts,
            p_end_date   => v_end_ts,
            p_succeeded  => true,
            p_run_type   => 'Full MIR coding run'
        );

        log_debug('DO_ALL', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- FINISH, disable parallel, Send summary email
            commit;
            v_end_ts := current_timestamp;
            do_summary_mail(
                p_start_date => v_start_ts,
                p_end_date   => v_end_ts,
                p_succeeded  => false,
                p_run_type   => 'Full MIR coding run'
            );

         -- Make the caller aware
            raise;
    end do_all;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        job_schedule;
        start_scheduled_job;
    end do_all_background;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

end mir_coding_bulk;
/

