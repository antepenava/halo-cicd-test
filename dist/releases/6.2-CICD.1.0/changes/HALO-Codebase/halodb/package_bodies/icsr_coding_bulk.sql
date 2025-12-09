-- liquibase formatted sql
-- changeset HALODB:1764246644975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\icsr_coding_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/icsr_coding_bulk.sql:null:7e66abfbaca090c8356dbb59f17896b56589f81f:create

create or replace package body halodb.icsr_coding_bulk is
/******************************************************************************
   NAME:       ICSR_CODING_BULK
   PURPOSE:    Code incoming ICSRs Drugs, Drug Dosages and Substances
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  -----------------------------------
   5.11       2024/10/04  lomaxd     23. HLP-10582: Always UPPER(TRIM(MASTER_TITLE)) + UPPER(TRIM(MASTER_DESCRIPTION)), unless using index, then dont trim, but do UPPER.
   5.1        2024/07/22  lomaxd     22. Added REMOVE_DERIVED_OR_CODES_FROM_ICSRS
   5.0        2024/06/10  lomaxd     21. HLP-9395: Added missing ENTITY_ID.  Added PTPD/PRPD Drug Substance coding.
   4.6        2024/04/09  lomaxd     20. Eliminated INPUT_KEY.  HLP-8669: Rework long string indexes to use SUBSTR to avoid Key too long error.
   4.5        2024/02/05  lomaxd     19. Added CALCULATE_METRICS.  Added SET_CODING_PREFERENCE overload with p_Entity_Specific parameter.
   4.42       2023/12/21  lomaxd     65. HLP-7540: Use HALO_MAIL in HALODB schema.
   4.41       2023/11/15  lomaxd     64. Fixed constants to align with new MPD_PI_SP.  Added missing ICSR Substance KR Link: CODE_ICSR_KR_DRUG_SUB.
   4.4        2023/11/10  lomaxd     63. Moved SET_DEFAULTS config delegation to single version (HALO.ICSR_CODING PKG).
   4.3        2023/09/26  lomaxd     64. ProHalo version - refactored.
   4.2        2023/09/06  jk         63. HLP-6225: Uppercase the PI side of matching for REPORTED_DRUG_NAME and REPORTED_DRUG_NAME_CN only since they can contain strength and are in uppercase in mapping table and are not in uppercase in PI table.
   4.1        2023/08/22  jk         62. HLP-6185: The substance deletion logic was not correct so got updated to delete any substances not associated with the coded product
   4.0        2023/08/22  lomaxd     61. HLP-6185: In Substance Augmentation for DKMA, first delete reported, uncoded Substances.
   4.0        2023/08/22  lomaxd     60. HLP-6176: In Substance Augmentation for DKMA, treat unknown Ingredient Role as Active.
   4.0        2023/08/22  lomaxd     59. HLP-6175: Ignore Strength case for now (DKMA bad data).  Strength + Scientific Code (contains Strength) are case-sensitive in maps, and PI, but not coding lookups.
   4.0        2023/08/22  lomaxd     58. Added missing Augmentation of Substances from Drugs, as per ICSR Single Drug coding.
   3.71       2023/08/22  lomaxd     57. Added SET_DEFAULTS_DKMA for delegation of DKMA-specific coding; centralising the preferences here.
   3.70       2023/08/09  lomaxd     56. Moved SET_DEFAULTS, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                         and all Config switch constants from MIR_CODING, to here, where they are managed centrally.
   3.67       2023/07/10  lomaxd     55. HLP-5665: Always augment Drug with Substances from coded Drug (for DKMA).
   3.66       2023/07/05  lomaxd     54. Added some missing enabling/disabling of Constraints, Indexes and Triggers.  Improved logging around the Dosage Uncoding.
   3.65       2023/07/05  lomaxd     53. Fixed performance of WHODD Coding, copy MPID to case.
   3.64       2023/06/29  lomaxd     52. HLP-7109: Replaced AUTH_TYPE/TERM_TYPE with Coding Scope throughout.
   3.63       2023/06/22  lomaxd     51. Applied Term Type fix, to narrow the types to just Auth, then Inv.
   3.62       2023/06/21  lomaxd     50. Minor tweaks.  Reset TOP_SUGGESTION for coded terms.  Added missing REPORTED_PRD_TYPE_ID (Medicine) to go with TERM_TYPE_ID (Dev/Auth).  Added missing trigger reenable for GOM_E2BR3_G_K_4_R.
   3.61       2023/06/02  lomaxd     49. Replaced SCORE(1) with UTL_MATCH.EDIT_DISTANCE, and fixed sorting.  Use GET_TOP_SUGGESTION_* from HALO.ICSR_CODING single, rather copied logic.
   3.6        2023/06/01  lomaxd     48. Added missing NULLIFIED_DATE IS NULL clauses throughout the Coding procedures.  Replaced OWNER_ORG_ID Nvl from 1 to HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID.
   3.5        2023/05/18  lomaxd     47. HLP-4942: Disabled visibility rules around Term Type, which were excluding Term Type 4s.  (Pending requirements).
   3.4        2023/05/18  lomaxd     46. HLP-4942: Removed wrong filter by PI NVT Specific MP/PP for all stages except direct to MP (Stage 4).  Added provision for Auto Misspellings.  Uncode in blocks if locked.
   3.3        2023/04/25  lomaxd     45. Added and moved switches for EU Extension fields (DKMA) so that applicable PI PNV lookups are not skipped. 
   3.21       2023/04/25  lomaxd     44. Changed DO_SUMMARY_MAIL to use alarms address for failures. 
   3.2        2023/04/20  lomaxd     43. Changed Top Suggestions from SIMHASH to Oracle fuzzy match.
   3.1        2023/04/19  lomaxd     42. Fixed missing REPORTED_PRD_TYPE_ID in map key.  Added SIMHASH in Top Suggestions.  Changed DO_TOP_SUGGESTIONS to separate DRUG/SUBSTANCE procs.
   3.01       2023/04/18  lomaxd     41. Added switch CODING_ICSR_DRUG_DIRECT_USING_EU_NAME_PART_FIELDS around DKMA / EU Drug Name Part field extensions / Coding via Name parts.  (3537 LOC!)
   3.0        2023/04/18  lomaxd     40. Fixed performance issue with MPID lock-in, and only send debug in Summary emails if failed.
   2.9        2023/04/17  lomaxd     39. Added DO_IDX*, DO_NOIDX* and DO_ALL_INDEXES for MAP_* Tables.
   2.8        2023/04/05  lomaxd     38. Updated Migration Coding with Regular Expression for SENDER_LOCAL_CODE:VERSION format.  Aligned Migration Coding stages with Single.
   2.7        2023/04/04  lomaxd     37. Added DO_SUMMARY_EMAIL report.
   2.6        2023/03/29  lomaxd     36. Added UNCODE_SUBSTANCES + UNCODE_DRUGS procedures.
   2.5        2023/03/22  lomaxd     35. Alignment with HALO.ICSR_CODING (single)
   2.4        2023/03/21  lomaxd     34. Add coding config switches for DKMA.
   2.31       2023/03/13  lomaxd     33. Renamed Inspecific to Unspecific.
   2.3        2023/02/22  lomaxd     32. HLP-3677: Add coding of Admin Routes and Pharm Forms (CODE_ICSR_DRUG_DOSAGE_BULK)
   2.2        2023/02/20  lomaxd     31. Update GIT.
   2.1        2023/02/14  lomaxd     30. HLP-3609: Populate missing Primary Reporter Country from Events if possible.
   2.0        2022/10/17  lomaxd     29. Created this package.  Split ICSR Coding single vs. bulk.
   1.4        2022/07/18  lomaxd     28. Fixed performance issue with Bulk Coding of Substances.  Applied ORDERED hint.  Split stages 2-3.  Fixed PARTITION BY / RN unstable rows bug.  Fixed bug where later stages overwrite earlier ones.
   1.3        2022/07/18  lomaxd     27. Improved PhPID/MPID steps with direct PI link + DISTINCT
   1.23       2022/07/05  lomaxd     26. HLP-1678: Fixed bug with passing long Drug Name as Halo Code for reported code PRD* / PIX*. 
   1.22       2022/07/01  lomaxd     25. HLP-1661: Made CODE_ICSR_DRUG + CODE_ICSR_PARENT_DRUG + CODE_ICSR_PATIENT_DRUG public.  Split CODE_ICSR_WHODD, CODE_ICSR_KR, CODE_ICSR_ZH into 3 Drugs.  Call from Drug level.
   1.21       2022/07/01  lomaxd     24. HLP-1659 + HLP-1660: Removed Tag creation (goes to Automator function).
   1.20       2022/06/27  lomaxd     23. Finish 19: Bulkified tag creation; removed logic from CODE_PER_ICSR_COMMON.
   1.19       2022/06/24  psp        22. HLP-1523: Updated to pick first WHODRUG entry for Korea if multiple are available, Updated logic that sets the whodrug version to make sure all products are updated if a whodrug code is added
   1.18       2022/06/16  psp        21. HLP-1283: Logic update: Changed the whoDrug "hardcoding" of suspect products to use first external dict. match from map, if no internal product match is found. Removed requirement to have Concs. MPID override populated. 
   1.17       2022/06/14  lomaxd     20. Bugfix: Only do Scientific (Stage 7) coding if the Drug level (G.k.) was not coded.  Also, always recode the map in Single ICSR coding.
   1.16       2022/06/14  lomaxd     19. Bulkified tag creation.
   1.15       2022/06/08  lomaxd     18. Merged with psp update, restored bulk WhoDD MPID, KR and ZH coding, but disabled it.  May be needed for 1st/post-migration runs.
   1.15       2022/06/08  lomaxd     18. Fixed GIT corruption.
   1.14       2022/06/07  psp        17. Removed requirement that MPID overwrite must be populated for WhoDrug coding of Suspects. Updated "Other" product type to follow Conmed logic.
   1.13       2022/05/30  psp        16. HLP-1283: Fixed bug in join looking up WhoDrug ID. Added dense rank statement to the suspect product selection, to ensure that records with matching event country are prioritized.
   1.12       2022/06/06  psp        15. HLP-1283: Added coding of Substances against WhoDrug and Korea link - utilizing direct and simple lookup in WHODrug source tables. 
   1.11       2022/05/30  psp        14. HLP-1283: Updated to limit WhoDrug and Korea WhoDrug auto-coding to WhoDrug MPIDs which are present in a company product license record (MPD_LICENSE.WHODRUG_MPID).  Removed batch persisting of WhoDrug IDs.   
   1.10       2022/05/29  psp        13. HLP-1281: Fixed bug in Single ICSR Korean Coding fields incl. Past drug history (gom_e2br3_g_k.id not included in where clauses causing product overwrite)
   1.9        2022/05/23  lomaxd     12. Fixed bug with G.k.2.5 (Blinded?) field causing coding to crash (string to number conversion error).
   1.8        2022/05/23  lomaxd     11. Split Chinese Translation lookup from WhoDD lookup.  Now WhoDD is common for all.  Added bulk versions.
   1.7        2022/05/18  lomaxd     10. Added Chinese Translation lookup + Korean link MPID lookup + WhoDD lookup.
   1.6        2022/05/02  lomaxd     9. Fixed bug in GET_SPECIFIC_MP_HALO_CODE_FROM_PI - was supposed to return MP HALO_CODE, not PI HALO_CODE.
   1.6        2022/05/02  lomaxd     8. Major fixes.  Added missing stages to bulk coding:  Lock-in of specific PhPID and MPID; copy-back to ICSR.  Blinded flag, Additional Monitoring flag.
   1.6        2022/05/02  lomaxd     7. Swapped priority of Migration coding to allow it to be overridden in future.
   1.5        2022/05/01  lomaxd     6. Minor fixes for Leo.  Added outer join to ICSR C record (bad data).
   1.4        2022/04/26  lomaxd     5. Fixed Batch coding bug at PhPID + MPID level - partition by these instead of Drug Name!
   1.3        2021/12/16  lomaxd     4. New Add/Remove tag procedures, and omitted the creation of tags for Intensive Monitoring
   1.2        2021/10/19  lomaxd     3. Added Blinded detection
   1.1        2021/10/12  lomaxd     2. Added exception handler and logging
   1.0        2021/08/12  lomaxd     1. Created this package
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

   -- *************************************************** HELPER CODE ***************************************************

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- Temporary - this needs to go.  Should be replaced by lookup on GOM_LV for the Tenant owning the data.
    function get_coding_preference_bool (
        p_key in varchar2
    ) return boolean is
        v_result boolean := true;
    begin
      -- Get Config parameter
        v_result := global_root_config.get_value_boolean(
            p_parameter => 'Coding',
            p_key       => p_key,
            p_entity_id => global_root_config.k_root_entity_id
        );

        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference_bool;

   -- Temporary - this needs to go.  Should be replaced by lookup on GOM_LV for the Tenant owning the data.
    function get_coding_preference (
        p_key in varchar2
    ) return varchar2 is
        v_result varchar2(2000 char);
    begin
      -- Get Config parameter
        v_result := global_root_config.get_value(
            p_parameter => 'Coding',
            p_key       => p_key,
            p_entity_id => global_root_config.k_root_entity_id
        );

        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference;

   -- Used below to initialize default settings with Description etc.
    procedure set_coding_preference (
        p_key             in varchar2,
        p_value           in varchar2,
        p_description     in varchar2,
        p_visible         in number,
        p_entity_specific in number,
        p_entity_id       in number
    ) is
    begin
        global_root_config.set_value(
            p_parameter       => 'Coding',
            p_key             => p_key,
            p_value           => p_value,
            p_description     => p_description,
            p_visible         => nvl(p_visible, 1),
            p_entity_specific => p_entity_specific,
            p_entity_id       => p_entity_id
        );
    end set_coding_preference;

   -- Used below to initialize default settings with Description etc.
    procedure set_coding_preference (
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number,
        p_entity_id   in number
    ) is
    begin
        set_coding_preference(
            p_key             => p_key,
            p_value           => p_value,
            p_description     => p_description,
            p_visible         => p_visible,
            p_entity_specific => null,
            p_entity_id       => p_entity_id
        );
    end set_coding_preference;

   -- Used to get a more reable format for the strength given a Scientific Code
    function get_sci_code_str_readable (
        p_sci_code in varchar2
    ) return varchar2 is
        v_sci_code_str_readable varchar2(2000 char);
    begin
        v_sci_code_str_readable := rtrim(regexp_replace(
            regexp_replace(
                regexp_substr(p_sci_code,
                              halo.icsr_coding.k_re_sci_code_str),
                '[STR=\(\)]',
                null
            ),
            '[\|;]',
            ' '
        ));

        return v_sci_code_str_readable;
    end get_sci_code_str_readable;

   -- *************************************************** MAIN CODE ***************************************************

    procedure uncode_map_substance is
        v_count number;
    begin
      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');

      -- Uncode ICSR Drug Substances
        log_debug('UNCODE_MAP_SUBSTANCE', 'Uncoding reported Drug Substances...');
        update map_icsr_substance_term tgt
        set
            tgt.mpd_substance_id = null,
            tgt.stage_coded = null
        where
            mpd_substance_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('UNCODE_MAP_SUBSTANCE',
                 'Uncoding reported Drug Substances...  updated '
                 || to_char(v_count)
                 || ' records!');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_MAP_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end uncode_map_substance;

    procedure uncode_icsr_substance is
        k_blocksize     constant number := 100000;
        v_rows_affected number := 0;
    begin
        log_debug('UNCODE_ICSR_SUBSTANCE', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K_2_3_R');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R_SUBSTANCE');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R_SUBSTANCE');

      -- Disable constraints for speed
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_G_K_2_3_R',
            p_cascade => false
        );
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_D_8_R_SUBSTANCE',
            p_cascade => false
        );
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_D_10_8_R_SUBSTANCE',
            p_cascade => false
        );

      -- GOM_E2BR3_G_K_2_3_R
        if halo_db_util.get_lock_count('GOM_E2BR3_G_K_2_3_R') = 0 then
         -- Uncode Substances
            update gom_e2br3_g_k_2_3_r tgt
            set
                tgt.map_icsr_substance_term_id = null
            where
                tgt.map_icsr_substance_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_G_K_2_3_R TGT SET TGT.MAP_ICSR_SUBSTANCE_TERM_ID=NULL WHERE TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_G_K_2_3_R',
                p_pk_column    => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                p_where_clause => 'TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

      -- GOM_E2BR3_D_8_R
        if halo_db_util.get_lock_count('GOM_E2BR3_D_8_R') = 0 then
         -- Uncode Substances
            update gom_e2br3_d_8_r_substance tgt
            set
                tgt.map_icsr_substance_term_id = null
            where
                tgt.map_icsr_substance_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_D_8_R TGT SET TGT.MAP_ICSR_SUBSTANCE_TERM_ID=NULL WHERE TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_D_8_R',
                p_pk_column    => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                p_where_clause => 'TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

      -- GOM_E2BR3_D_10_8_R
        if halo_db_util.get_lock_count('GOM_E2BR3_D_10_8_R') = 0 then
         -- Uncode Substances
            update gom_e2br3_d_10_8_r_substance tgt
            set
                tgt.map_icsr_substance_term_id = null
            where
                tgt.map_icsr_substance_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_D_10_8_R TGT SET TGT.MAP_ICSR_SUBSTANCE_TERM_ID=NULL WHERE TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_D_10_8_R',
                p_pk_column    => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                p_where_clause => 'TGT.MAP_ICSR_SUBSTANCE_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

        log_debug('UNCODE_ICSR_SUBSTANCE', 'END');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_ICSR_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end uncode_icsr_substance;

    procedure uncode_map_drug is
        v_count number;
    begin
      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('MAP_REPORTED_TERM');

      -- Uncode ICSR Drugs
        log_info('UNCODE_MAP_DRUG', 'Uncoding reported Drugs...');
        update map_reported_term tgt
        set
            tgt.mpd_pi_id = null,
            tgt.stage_coded = null
        where
            mpd_pi_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('UNCODE_MAP_DRUG',
                 'Uncoding reported Drugs...  updated '
                 || to_char(v_count)
                 || ' records!');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_MAP_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end uncode_map_drug;

    procedure do_noidx_icsr_drug_dosage is
    begin
      -- Disable Triggers, Constraints and Indexes
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_E2BR3_G_K_4_R');
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_G_K_4_R',
            p_cascade => false
        );
        halo_db_util.mark_tbl_indexes_unusable(p_tablename => 'GOM_E2BR3_G_K_4_R');
    end do_noidx_icsr_drug_dosage;

    procedure do_idx_icsr_drug_dosage is
    begin
      -- Reenable Triggers, Constraints and Indexes in reverse order
        halo_db_util.rebuild_unusable_tbl_indexes(p_tablename => 'GOM_E2BR3_G_K_4_R');
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_E2BR3_G_K_4_R',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_E2BR3_G_K_4_R');
    end do_idx_icsr_drug_dosage;
   
   -- Preserve coding done to PIX* and SCP* terms by keeping the target Product Name Variation as the DRUG_NAME_OVERRIDE in each Drug record
   -- (it might not yield the same level when recoded after PI build, but it's better than nothing!)
    procedure preserve_icsr_drug_coding is
        v_rows_affected number;
    begin
      -- *** ICSR DRUG: GOM_E2BR3_G_K ---

        halo_db_util.disable_tbl_triggers(p_table => 'GOM_E2BR3_G_K');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_G_K, before they become invalid...'
        );
        update gom_e2br3_g_k tgt
        set
            tgt.mpid_target_override = null
        where
            tgt.mpid_target_override like 'PIX%'
            or tgt.mpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_G_K, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_G_K, before they become invalid...'
        );
        update gom_e2br3_g_k tgt
        set
            tgt.phpid_target_override = null
        where
            tgt.phpid_target_override like 'PIX%'
            or tgt.phpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_G_K, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* coding target PRODUCT_NAME_VARIATION names preserved in DRUG_NAME_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_G_K for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...'
        );
        merge into gom_e2br3_g_k tgt
        using (
            select
                d.id,
                pi.halo_code,
                pi.product_name_variation_display
            from
                     gom_e2br3_g_k d
                join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
            where
                ( ( pi.halo_code like 'PIX%' )
                  or ( pi.halo_code like 'SCP%' ) )
                and pi.nullified_date is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.drug_name_override = src.product_name_variation_display;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_G_K for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- *** ICSR DRUG: GOM_E2BR3_D_8_R ---
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_E2BR3_D_8_R');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_8_R, before they become invalid...'
        );
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            tgt.mpid_target_override like 'PIX%'
            or tgt.mpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_8_R, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_8_R, before they become invalid...'
        );
        update gom_e2br3_d_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            tgt.phpid_target_override like 'PIX%'
            or tgt.phpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_8_R, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* coding target PRODUCT_NAME_VARIATION names preserved in DRUG_NAME_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_D_8_R for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...'
        );
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                d.id,
                pi.halo_code,
                pi.product_name_variation_display
            from
                     gom_e2br3_d_8_r d
                join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
            where
                ( ( pi.halo_code like 'PIX%' )
                  or ( pi.halo_code like 'SCP%' ) )
                and pi.nullified_date is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.drug_name_override = src.product_name_variation_display;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_D_8_R for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- *** ICSR DRUG: GOM_E2BR3_D_10_8_R ---
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_E2BR3_D_10_8_R');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_10_8_R, before they become invalid...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            tgt.mpid_target_override like 'PIX%'
            or tgt.mpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_10_8_R, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* codes will become invalidated, so don't store these in MPID_TARGET_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_10_8_R, before they become invalid...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            tgt.phpid_target_override like 'PIX%'
            or tgt.phpid_target_override like 'SCP%';

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Removing PIX* and SCP* MPID_TARGET_OVERRIDE values from GOM_E2BR3_D_10_8_R, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');

      -- PIX* and SCP* coding target PRODUCT_NAME_VARIATION names preserved in DRUG_NAME_OVERRIDE
        log_debug('PRESERVE_ICSR_DRUG_CODING', 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_D_10_8_R for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...'
        );
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                d.id,
                pi.halo_code,
                pi.product_name_variation_display
            from
                     gom_e2br3_d_10_8_r d
                join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
            where
                ( ( pi.halo_code like 'PIX%' )
                  or ( pi.halo_code like 'SCP%' ) )
                and pi.nullified_date is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.drug_name_override = src.product_name_variation_display;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('PRESERVE_ICSR_DRUG_CODING',
                 'Copying coding target PRODUCT_NAME_VARIATION names from GOM_E2BR3_D_10_8_R for terms for PIX* and SCP* targets, to DRUG_NAME_OVERRIDE, before they become invalid...  updated '
                 || to_char(v_rows_affected)
                 || ' records!');
    end preserve_icsr_drug_coding;

   -- CAUTION:  Running this assumes that no information is held solely in GOM_E2BR3_G_K_4_R.G_K_4_R_x_1_CODELIST, and that this field represents coding output only which can be discarded
    procedure uncode_icsr_drug_dosage is
        k_blocksize     constant number := 100000;
        v_rows_affected number := 0;
    begin
        log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'BEGIN');

      -- GOM_E2BR3_G_K_4_R.G_K_4_R_9_1_CODELIST = Pharm Form coded code (Halo FK)
      -- GOM_E2BR3_G_K_4_R.G_K_4_R_10_1_CODELIST = Admin Route coded code (Halo FK)
      -- GOM_E2BR3_G_K_4_R.G_K_4_R_11_1_CODELIST = Parent Admin Route coded code (Halo FK)

      -- Wait up to 30s for an update - large table often locked
        halo_db_util.set_lock_timeout(30);

      -- Make sure Triggers and Constraints are disabled for speed!
        do_noidx_icsr_drug_dosage;

      -- Pharm Form (GOM_E2BR3_G_K_4_R.G_K_4_R_9_1_CODELIST)
        if halo_db_util.get_lock_count('GOM_E2BR3_G_K_4_R') = 0 then
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Pharm Forms...');
            update gom_e2br3_g_k_4_r tgt
            set
                tgt.g_k_4_r_9_1_codelist = null
            where
                tgt.g_k_4_r_9_1_codelist is not null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Pharm Forms...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        else
         -- Update in blocks!
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Pharm Forms (in blocks, because large table is locked!)...');
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_G_K_4_R TGT SET TGT.G_K_4_R_9_1_CODELIST=NULL WHERE TGT.G_K_4_R_9_1_CODELIST IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_G_K_4_R',
                p_pk_column    => 'G_K_4_R_9_1_CODELIST',
                p_where_clause => 'TGT.G_K_4_R_9_1_CODELIST IS NOT NULL',
                p_blocksize    => k_blocksize
            );

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Pharm Forms (in blocks, because large table is locked!)...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        end if;

      -- Admin Route (GOM_E2BR3_G_K_4_R.G_K_4_R_10_1_CODELIST)
        if halo_db_util.get_lock_count('GOM_E2BR3_G_K_4_R') = 0 then
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Admin Routes...');
            update gom_e2br3_g_k_4_r tgt
            set
                tgt.g_k_4_r_10_1_codelist = null
            where
                tgt.g_k_4_r_10_1_codelist is not null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Admin Routes...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        else
         -- Update in blocks!
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Admin Routes (in blocks, because large table is locked!)...');
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_G_K_4_R TGT SET TGT.G_K_4_R_10_1_CODELIST=NULL WHERE TGT.G_K_4_R_10_1_CODELIST IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_G_K_4_R',
                p_pk_column    => 'G_K_4_R_10_1_CODELIST',
                p_where_clause => 'TGT.G_K_4_R_10_1_CODELIST IS NOT NULL',
                p_blocksize    => k_blocksize
            );

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Admin Routes (in blocks, because large table is locked!)...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        end if;

      -- Parent Admin Route (GOM_E2BR3_G_K_4_R.G_K_4_R_11_1_CODELIST)
        if halo_db_util.get_lock_count('GOM_E2BR3_G_K_4_R') = 0 then
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Parent Admin Routes...');
            update gom_e2br3_g_k_4_r tgt
            set
                tgt.g_k_4_r_11_1_codelist = null
            where
                tgt.g_k_4_r_11_1_codelist is not null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Parent Admin Routes...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        else
         -- Update in blocks!
            log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'Uncoding Parent Admin Routes (in blocks, because large table is locked!)...');
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_G_K_4_R TGT SET TGT.G_K_4_R_11_1_CODELIST=NULL WHERE TGT.G_K_4_R_11_1_CODELIST IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_G_K_4_R',
                p_pk_column    => 'G_K_4_R_11_1_CODELIST',
                p_where_clause => 'TGT.G_K_4_R_11_1_CODELIST IS NOT NULL',
                p_blocksize    => k_blocksize
            );

            v_rows_affected := sql%rowcount;
            commit;
            log_info('UNCODE_ICSR_DRUG_DOSAGE',
                     'Uncoding Parent Admin Routes (in blocks, because large table is locked!)...  updated '
                     || to_char(v_rows_affected)
                     || ' records!');
        end if;

      --DO_IDX_ICSR_DRUG_DOSAGE;

        log_debug('UNCODE_ICSR_DRUG_DOSAGE', 'END');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_ICSR_DRUG_DOSAGE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end uncode_icsr_drug_dosage;

    procedure uncode_icsr_drug is
        k_blocksize     constant number := 100000;
        v_rows_affected number := 0;
    begin
        log_debug('UNCODE_ICSR_DRUG', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_G_K',
            p_cascade => false
        );
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_D_8_R',
            p_cascade => false
        );
        halo_db_util.disable_tbl_constraints(
            p_table   => 'GOM_E2BR3_D_10_8_R',
            p_cascade => false
        );
        if halo_db_util.get_lock_count('GOM_E2BR3_G_K') = 0 then
         -- Uncode Drugs
            update gom_e2br3_g_k tgt
            set
                tgt.map_reported_term_id = null
            where
                tgt.map_reported_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_G_K TGT SET TGT.MAP_REPORTED_TERM_ID=NULL WHERE TGT.MAP_REPORTED_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_G_K',
                p_pk_column    => 'MAP_REPORTED_TERM_ID',
                p_where_clause => 'TGT.MAP_REPORTED_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

        if halo_db_util.get_lock_count('GOM_E2BR3_D_8_R') = 0 then
         -- Uncode PTPD
            update gom_e2br3_d_8_r tgt
            set
                tgt.map_reported_term_id = null
            where
                tgt.map_reported_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_D_8_R TGT SET TGT.MAP_REPORTED_TERM_ID=NULL WHERE TGT.MAP_REPORTED_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_D_8_R',
                p_pk_column    => 'MAP_REPORTED_TERM_ID',
                p_where_clause => 'TGT.MAP_REPORTED_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

        if halo_db_util.get_lock_count('GOM_E2BR3_D_10_8_R') = 0 then
         -- Uncode PRPD
            update gom_e2br3_d_10_8_r tgt
            set
                tgt.map_reported_term_id = null
            where
                tgt.map_reported_term_id is not null;

            commit;
        else
         -- Update in blocks!
            v_rows_affected := halo_db_util.exec_in_blocks_f(
                p_sql          => 'UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ GOM_E2BR3_D_10_8_R TGT SET TGT.MAP_REPORTED_TERM_ID=NULL WHERE TGT.MAP_REPORTED_TERM_ID IS NOT NULL'
                ,
                p_tablename    => 'GOM_E2BR3_D_10_8_R',
                p_pk_column    => 'MAP_REPORTED_TERM_ID',
                p_where_clause => 'TGT.MAP_REPORTED_TERM_ID IS NOT NULL',
                p_blocksize    => k_blocksize
            );
        end if;

        log_debug('UNCODE_ICSR_DRUG', 'END');
    exception
        when others then
         -- Log Error
            log_error('UNCODE_ICSR_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end uncode_icsr_drug;

   -- Should only be done if the PI is wiped out (afterwards)
    procedure remove_invalid_or_codes_from_icsrs is
        v_rows_affected number;
    begin
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');

      -- *** DRUG MPID ***

      -- Clean GOM_E2BR3_G_K.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...');
        update gom_e2br3_g_k tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.mpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** DRUG PhP ***

      -- Clean GOM_E2BR3_G_K.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...');
        update gom_e2br3_g_k tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.phpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.phpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PTPD MPID ***

      -- Clean GOM_E2BR3_D_8_R.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.mpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PTPD PhPID ***

      -- Clean GOM_E2BR3_D_8_R.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.phpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.phpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PRPD MPID ***

      -- Clean GOM_E2BR3_D_10_8_R.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.mpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.mpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PTPD PhPID ***

      -- Clean GOM_E2BR3_D_10_8_R.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.phpid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_reported_term m
                    join mpd_pi pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            )
            and not exists (
         -- No PI with this HALO_CODE
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No PP with this HALO_CODE
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP with this HALO_CODE
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No MP Group with this HALO_CODE
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Sci. Ing. Group with this HALO_CODE
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance Group with this HALO_CODE
                select
                    1
                from
                    mpd_substance_group g
                where
                    g.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Substance with this HALO_CODE
                select
                    1
                from
                    mpd_substance s
                where
                    s.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No License with this HALO_CODE
                select
                    1
                from
                    mpd_mp_license l
                where
                    l.halo_code = tgt.phpid_target_override
            )
            and not exists (
         -- No Device with this HALO_CODE
                select
                    1
                from
                    mpd_device d
                where
                    d.halo_code = tgt.phpid_target_override
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** Drug Substance SubID ***

      -- Clean GOM_E2BR3_G_K_2_3_R.SUBID_TARGET_OVERRIDE
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'Nullifying invalid SUBID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K_2_3_R...'
        );
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.subid_target_override = null
        where
            regexp_like ( tgt.subid_target_override,
                          k_regex_halo_code )   -- HLP-7108
            and not exists (
         -- Not coded
                select
                    1
                from
                         map_icsr_substance_term m
                    join mpd_substance s on m.mpd_substance_id = s.mpd_substance_id
                where
                    m.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_INVALID_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid SUBID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K_2_3_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows');
        log_debug('REMOVE_INVALID_OR_CODES_FROM_ICSRS', 'END');
    end remove_invalid_or_codes_from_icsrs;

   -- Should only be done if the PI is wiped out (before)
    procedure remove_derived_or_codes_from_icsrs is
        v_rows_affected number;
    begin
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'BEGIN');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');

      -- *** Drug MPID ***

      -- Clean GOM_E2BR3_G_K.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...');
        update gom_e2br3_g_k tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** Drug PhPID ***

      -- Clean GOM_E2BR3_G_K.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...');
        update gom_e2br3_g_k tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_G_K...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PTPD MPID ***

      -- Clean GOM_E2BR3_D_8_R.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PTPD PhPID ***

      -- Clean GOM_E2BR3_D_8_R.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PRPD MPID ***

      -- Clean GOM_E2BR3_D_10_8_R.MPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid MPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- *** PRPD PhPID ***

      -- Clean GOM_E2BR3_D_10_8_R.PHPID_TARGET_OVERRIDE
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.phpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          k_regex_derived_halo_code );   -- Only derived codes
        v_rows_affected := sql%rowcount;
        commit;
        log_info('REMOVE_DERIVED_OR_CODES_FROM_ICSRS',
                 'Nullifying invalid PHPID_TARGET_OVERRIDE HALO_CODEs in GOM_E2BR3_D_10_8_R...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');
        log_debug('REMOVE_DERIVED_OR_CODES_FROM_ICSRS', 'END');
    end remove_derived_or_codes_from_icsrs;

    procedure fix_refs is
        v_rows_affected number;
    begin
        log_debug('FIX_REFS', 'END');

      -- ********* DRUGS to MAP_REPORTED_TERM *********

      -- Fix invalid references to maps in GOM_E2BR3_G_K
        log_debug('FIX_REFS', 'Updating GOM_E2BR3_G_K to remove invalid references to MAP_REPORTED_TERM...');
        update gom_e2br3_g_k d
        set
            d.map_reported_term_id = null
        where
            d.map_reported_term_id is not null
            and not exists (
                select
                    1
                from
                    halo.map_reported_term t
                where
                    t.map_reported_term_id = d.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating GOM_E2BR3_G_K to remove invalid references to MAP_REPORTED_TERM...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');

      -- Fix invalid references to maps in GOM_E2BR3_D_8_R
        log_debug('FIX_REFS', 'Updating GOM_E2BR3_D_8_R to remove invalid references to MAP_REPORTED_TERM...');
        update gom_e2br3_d_8_r d
        set
            d.map_reported_term_id = null
        where
            d.map_reported_term_id is not null
            and not exists (
                select
                    1
                from
                    halo.map_reported_term t
                where
                    t.map_reported_term_id = d.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating GOM_E2BR3_D_8_R to remove invalid references to MAP_REPORTED_TERM...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');

      -- Fix invalid references to maps in GOM_E2BR3_D_10_8_R
        log_debug('FIX_REFS', 'Updating GOM_E2BR3_D_10_8_R to remove invalid references to MAP_REPORTED_TERM...');
        update gom_e2br3_d_10_8_r d
        set
            d.map_reported_term_id = null
        where
            d.map_reported_term_id is not null
            and not exists (
                select
                    1
                from
                    halo.map_reported_term t
                where
                    t.map_reported_term_id = d.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating GOM_E2BR3_D_10_8_R to remove invalid references to MAP_REPORTED_TERM...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');

      -- ********* SUBSTANCES to MAP_ICSR_SUBSTANCE_TERM *********

      -- Fix invalid references to maps in GOM_E2BR3_G_K_2_3_R
        log_debug('FIX_REFS', 'Updating GOM_E2BR3_G_K_2_3_R to remove invalid references to MAP_ICSR_SUBSTANCE_TERM...');
        update gom_e2br3_g_k_2_3_r d
        set
            d.map_icsr_substance_term_id = null
        where
            d.map_icsr_substance_term_id is not null
            and not exists (
                select
                    1
                from
                    halo.map_icsr_substance_term t
                where
                    t.map_icsr_substance_term_id = d.map_icsr_substance_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating GOM_E2BR3_G_K_2_3_R to remove invalid references to MAP_ICSR_SUBSTANCE_TERM...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');

      -- ********* MAP_REPORTED_TERM to MPD_PI *********

      -- Fix invalid references to PI in MAP_REPORTED_TERM
        log_debug('FIX_REFS', 'Updating MAP_REPORTED_TERM to remove invalid references to MPD_PI...');
        update map_reported_term tgt
        set
            tgt.mpd_pi_id = null,
            tgt.stage_coded = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    halo.mpd_pi t
                where
                    t.mpd_pi_id = tgt.mpd_pi_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating MAP_REPORTED_TERM to remove invalid references to MPD_PI...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');

      -- ********* MAP_ICSR_SUBSTANCE_TERM to MPD_SUBSTANCE *********

      -- Fix invalid references to PI in MAP_ICSR_SUBSTANCE_TERM
        log_debug('FIX_REFS', 'Updating MAP_ICSR_SUBSTANCE_TERM to remove invalid references to MPD_SUBSTANCE...');
        update map_icsr_substance_term tgt
        set
            tgt.mpd_substance_id = null,
            tgt.stage_coded = null
        where
            tgt.mpd_substance_id is not null
            and not exists (
                select
                    1
                from
                    halo.mpd_substance t
                where
                    t.mpd_substance_id = tgt.mpd_substance_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('FIX_REFS',
                 'Updating MAP_ICSR_SUBSTANCE_TERM to remove invalid references to MPD_SUBSTANCE...   ...done! '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' invalid references removed!');
        log_debug('FIX_REFS', 'END');
    exception
        when others then
         -- Log Error
            log_error('FIX_REFS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end fix_refs;

    procedure build_report_visibility_type_bulk is
        v_count number;
    begin
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_C');

      -- Clear existing REPORT_VISIBILITY_TYPE
      -- Necessary in case any reports were edited
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK', 'Resetting GOM_E2BR3_C.REPORT_VISIBILITY_TYPE to Development...');
        update gom_e2br3_c tgt
        set
            tgt.report_visibility_type = halo.mpd_lookups.k_at_investigational_id
        where
            tgt.report_visibility_type is not null;

        v_count := sql%rowcount;
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK',
                  'Resetting GOM_E2BR3_C.REPORT_VISIBILITY_TYPE to Development...   '
                  || halo_db_util.format_number(v_count)
                  || ' records updated!');
        commit;

      -- Aggregate the HALO_CODEs of the Substances coded, to the Drug
      -- N.B. This ignores uncoded Substances
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK', 'Setting GOM_E2BR3_C.REPORT_VISIBILITY_TYPE for Authorised reports...');
        merge into gom_e2br3_c tgt
        using (
         -- If a record is returned all conditions are met for it to be Authorised (Count=1)
         -- If no record is returned, it must be Development
            select
                sr2.id,
                nvl(lk.lv_numval2,
                    halo.mpd_lookups.k_at_authorised_id) report_visibility_type
            from
                gom_e2br3_c sr2
                left join gom_lv      lk on sr2.c_1_3 = lk.lv_numval1
                                       and lk.lv_refid = 500
            where
                sr2.c_5_2 is null
                and sr2.c_5_3 is null
                and sr2.c_5_4 is null
                and nvl(sr2.c_1_3, 0) not in ( 2, 5, 6, 10 )
                and not regexp_like ( upper(nvl(lk.lv_charval1, sr2.c_1_3)),
                                      'STUDY|CLINICAL|TRIAL|INVEST|DEVEL' )
                and not exists (
                    select
                        1
                    from
                        gom_e2br3_c_5_1_r study
                    where
                            study.master_id = sr2.master_id
                        and study.revision = sr2.revision
                )
         --GROUP BY SR2.ID
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.report_visibility_type = src.report_visibility_type;

        v_count := sql%rowcount;
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK',
                  'Setting GOM_E2BR3_C.REPORT_VISIBILITY_TYPE for Authorised reports...   '
                  || halo_db_util.format_number(v_count)
                  || ' records updated!');
        commit;
        log_debug('BUILD_REPORT_VISIBILITY_TYPE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('BUILD_REPORT_VISIBILITY_TYPE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end build_report_visibility_type_bulk;
   
   -- Depends on Substance coding having been done
    procedure build_drug_sci_code_bulk is
        v_count                number;
        v_pf_coding_source_slc varchar2(4000 char);     -- HLP-7683
    begin
        log_debug('BUILD_DRUG_SCI_CODE_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');

      -- ICSR Drug
        log_debug('BUILD_DRUG_SCI_CODE_BULK', 'Building Scientific Codes for ICSR Drugs...');

      -- Clear existing Scientific codes
      -- Necessary in case any child Substances are no longer coded
        update gom_e2br3_g_k tgt
        set
            tgt.scientific_code = null
        where
            tgt.scientific_code is not null;

        v_count := sql%rowcount;
        log_debug('BUILD_DRUG_SCI_CODE_BULK',
                  'Cleared '
                  || halo_db_util.format_number(v_count)
                  || ' GOM_E2BR3_G_K.SCIENTIFIC_CODE values!');
        commit;

      -- Aggregate the HALO_CODEs of the Substances to the Drug
        merge into gom_e2br3_g_k tgt
        using (
            select /*+ ORDERED FULL(D) FULL(S) FULL(MS) */
                d.id,
                d.master_id,
                d.revision,
                listagg(distinct 'AI=' || sub.halo_code, ';') within group(
                order by
                    sub.halo_code
                ) scientific_code -- HLP-7682 - align scientific code to match SP layout.
            from
                     gom_e2br3_g_k d
                join gom_e2br3_g_k_2_3_r     s on ( ( s.master_id = d.master_id )
                                                and ( s.revision = d.revision )
                                                and ( s.product_id = d.id ) )
                join map_icsr_substance_term ms on s.map_icsr_substance_term_id = ms.map_icsr_substance_term_id
                left join mpd_substance           sub on ms.mpd_substance_id = sub.mpd_substance_id   -- HLP-7682 - Want to bring back uncoded terms to ensure all substances for product are coded.
            group by
                d.id,
                d.master_id,
                d.revision
            having
                sum(nvl2(ms.mpd_substance_id, 1, 0)) = count(1)   -- HLP-7682 - want to ensure all substances are coded for drug before alllowing
        ) src on ( ( src.id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = rtrim(src.scientific_code, ';');   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_DRUG_SCI_CODE_BULK',
                  'Building Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps generated!');
      
      -- HLP-7682 - Add strength part to scientific code where known
      -- Get Sci Code with reported Substance strengths for >=1 reported Substance. Cant use Dosage text.
        merge into gom_e2br3_g_k tgt
        using (
            select
                rs.product_id,
                rs.master_id,
                rs.revision,
                rtrim(
                    listagg(distinct 'ST=('
                                     || halo_db_util.format_number(rs.g_k_2_3_r_3a)
                                     || '|'
                                     || rs.g_k_2_3_r_3b
                                     || ')',
                                     ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_str   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
            from
                     gom_e2br3_g_k_2_3_r rs
                join gom_e2br3_g_k           d on rs.product_id = d.id
                                        and d.scientific_code is not null
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            group by
                rs.product_id,
                rs.master_id,
                rs.revision
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.g_k_2_3_r_3a, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.g_k_2_3_r_3b, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1)  -- All Substance records are coded
        ) src on ( ( src.product_id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = tgt.scientific_code
                                  || ';'
                                  || src.sci_code_str;   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_DRUG_SCI_CODE_BULK',
                  'Adding strength for >= 1 reported substance to Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps updated!');

      -- HLP-7682 - Add strength part to scientific code where known
      -- Get Sci Code with reported Substance strengths for =1 reported Substance.  Can use Dosage text.
        merge into gom_e2br3_g_k tgt
        using (
            select
                rs.product_id,
                rs.master_id,
                rs.revision,
                rtrim(
                    listagg(distinct 'ST=('
                                     || dose.sci_code_str
                                     || ')', ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_str
            from
                     gom_e2br3_g_k_2_3_r rs
                join gom_e2br3_g_k           d on rs.product_id = d.id
                                        and d.scientific_code is not null
                                        and d.scientific_code not like '%ST=%'
                join (
                    select distinct
                        dd1.product_id,
                        trim(replace(
                            decode(to_char(dd1.g_k_4_r_1a)
                                   || '|'
                                   || trim(dd1.g_k_4_r_1b),
                                   '|',
                                   dd1.g_k_4_r_8,
                                   to_char(dd1.g_k_4_r_1a)
                                   || '|'
                                   || trim(dd1.g_k_4_r_1b)),
                            ' ',
                            '|'
                        )) as sci_code_str
                    from
                        gom_e2br3_g_k_4_r dd1
                    where
                        dd1.product_id in (
                            select
                                product_id
                            from
                                (
                                    select distinct
                                        dd.product_id, trim(replace(
                                            decode(to_char(dd.g_k_4_r_1a)
                                                   || '|'
                                                   || trim(dd.g_k_4_r_1b),
                                                   '|',
                                                   dd.g_k_4_r_8,
                                                   to_char(dd.g_k_4_r_1a)
                                                   || '|'
                                                   || trim(dd.g_k_4_r_1b)),
                                            ' ',
                                            '|'
                                        ))
                                    from
                                        gom_e2br3_g_k_4_r dd
                                )
                            group by
                                product_id
                            having
                                count(*) = 1
                        )
                )                       dose on rs.product_id = dose.product_id
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            group by
                rs.product_id,
                rs.master_id,
                rs.revision
            having count(1) = 1   -- Drug has only ONE child Substance
                   and sum(
                case
                    when dose.sci_code_str is not null then
                        1
                    else
                        0
                end
            ) = count(1)  -- All (1) Substance records have a Strength value + UoM, or a Dosage Text   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1)  -- All Substance records are coded      
        ) src on ( ( src.product_id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = tgt.scientific_code
                                  || ';'
                                  || src.sci_code_str;   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_DRUG_SCI_CODE_BULK',
                  'Adding strength for 1 reported substance to Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps updated!');

      -- HLP-7683 - Get coding preference of coding source to use for pharm form
        v_pf_coding_source_slc := nvl(
            upper(trim(get_coding_preference(p_key => halo.icsr_coding.k_coding_icsr_drug_phf_by_source_slc))),
            halo.icsr_coding.k_coding_icsr_drug_phf_source_slc_default
        );

        if v_pf_coding_source_slc = halo.icsr_coding.k_coding_icsr_drug_phf_source_slc_default then

        -- HLP-7682 - Add Pharm Form part to scientific code where known.
            merge into gom_e2br3_g_k tgt
            using (
                select distinct
                    master_id,
                    revision,
                    product_id,
                    'PF=' || upper(trim(halo_code)) as sci_code_pf
                from
                         gom_e2br3_g_k_4_r dd1
                    join mpd_st_pharm_form lk1 on dd1.g_k_4_r_9_1_codelist = lk1.mpd_st_pharm_form_id
                                                  and lk1.replaced_date is null
                where
                    dd1.product_id in (
                        select
                            product_id
                        from
                            (
                                select distinct
                                    dd.product_id, lk.halo_code
                                from
                                         gom_e2br3_g_k_4_r dd
                                    join mpd_st_pharm_form lk on dd.g_k_4_r_9_1_codelist = lk.mpd_st_pharm_form_id
                                                                 and lk.replaced_date is null
                            )
                        group by
                            product_id
                        having
                            count(1) = 1
                    )
            ) src on ( ( src.product_id = tgt.id )
                       and ( src.master_id = tgt.master_id )
                       and ( src.revision = tgt.revision ) )
            when matched then update
            set tgt.scientific_code = tgt.scientific_code
                                      || ';'
                                      || src.sci_code_pf;   -- HLP-7682 - Don't want the ; at end.
            v_count := sql%rowcount;
            log_debug('BUILD_DRUG_SCI_CODE_BULK',
                      'Adding Pharm Form to Scientific Codes for ICSR Drugs...   '
                      || halo_db_util.format_number(v_count)
                      || ' maps updated!');
        else -- HLP-7683 - code to configured pharm form source.

        --  Based on G_K_4_R_9_1_CODELIST
            merge into gom_e2br3_g_k tgt
            using (
                select distinct
                    master_id,
                    revision,
                    product_id,
                    'PF='
                    || upper(trim(lkp1.halo_code)) as sci_code_pf
                from
                         gom_e2br3_g_k_4_r dd1
                    join mpd_st_pharm_form lkp1 on dd1.g_k_4_r_9_1_codelist = lkp1.parent_st_pharm_form_id     -----HLP-7683 - to look up Pharm form code in source of products since ICSR is coded against EDQM need to look at parent for the EDQM code instead to get the source one.
                    join mpd_st_source     src_lkp1 on lkp1.mpd_st_source_id = src_lkp1.mpd_st_source_id
                                                   and upper(src_lkp1.sender_local_code) = v_pf_coding_source_slc
                where
                    dd1.product_id in (
                        select
                            product_id
                        from
                            (
                                select distinct
                                    dd.product_id, lkp.halo_code
                                from
                                         gom_e2br3_g_k_4_r dd
                                    join mpd_st_pharm_form lkp on dd.g_k_4_r_9_1_codelist = lkp.parent_st_pharm_form_id     -----HLP-7683 - to look up Pharm form code in source of products since ICSR is coded against EDQM need to look at parent for the EDQM code instead to get the source one.
                                    join mpd_st_source     src_lkp on lkp.mpd_st_source_id = src_lkp.mpd_st_source_id
                                                                  and upper(src_lkp.sender_local_code) = v_pf_coding_source_slc
                            )
                        group by
                            product_id
                        having
                            count(1) = 1
                    )
            ) src on ( ( src.product_id = tgt.id )
                       and ( src.master_id = tgt.master_id )
                       and ( src.revision = tgt.revision ) )
            when matched then update
            set tgt.scientific_code = tgt.scientific_code
                                      || ';'
                                      || src.sci_code_pf;   -- HLP-7682 - Don't want the ; at end.
            v_count := sql%rowcount;
            log_debug('BUILD_DRUG_SCI_CODE_BULK',
                      'Adding Pharm Form by G_K_4_R_9_1_CODELIST to Scientific Codes for ICSR Drugs...   '
                      || halo_db_util.format_number(v_count)
                      || ' maps updated!');
        
        --  Based on G_K_4_R_9_1
            merge into gom_e2br3_g_k tgt
            using (
                select distinct
                    dd1.master_id,
                    dd1.revision,
                    dd1.product_id,
                    'PF='
                    || upper(trim(lkp1.halo_code)) as sci_code_pf
                from
                         gom_e2br3_g_k_4_r dd1
                    join gom_e2br3_g_k     src_d on dd1.product_id = src_d.id
                    join mpd_st_pharm_form lkp1 on upper(dd1.g_k_4_r_9_1) = upper(lkp1.pharm_form_name)
                                                   and lkp1.nullified_date is null
                                                   and lkp1.replaced_date is null
                    join mpd_st_source     src_lkp1 on lkp1.mpd_st_source_id = src_lkp1.mpd_st_source_id
                                                   and upper(src_lkp1.sender_local_code) = v_pf_coding_source_slc
                where
                    dd1.product_id in (
                        select
                            product_id
                        from
                            (
                                select distinct
                                    dd.product_id, lkp.halo_code
                                from
                                         gom_e2br3_g_k_4_r dd
                                    join mpd_st_pharm_form lkp on upper(dd.g_k_4_r_9_1) = upper(lkp.pharm_form_name)
                                                                  and lkp.nullified_date is null
                                                                  and lkp.replaced_date is null
                                    join mpd_st_source     src_lkp on lkp.mpd_st_source_id = src_lkp.mpd_st_source_id
                                                                  and upper(src_lkp.sender_local_code) = v_pf_coding_source_slc
                            )
                        group by
                            product_id
                        having
                            count(1) = 1
                    )
                    and src_d.scientific_code not like '%PF=%'   -- Ensure that pharm form wasn't already added to the scientific_code  
            ) src on ( ( src.product_id = tgt.id )
                       and ( src.master_id = tgt.master_id )
                       and ( src.revision = tgt.revision ) )
            when matched then update
            set tgt.scientific_code = tgt.scientific_code
                                      || ';'
                                      || src.sci_code_pf;   -- HLP-7682 - Don't want the ; at end.
            v_count := sql%rowcount;
            log_debug('BUILD_DRUG_SCI_CODE_BULK',
                      'Adding Pharm Form by G_K_4_R_9_1 to Scientific Codes for ICSR Drugs...   '
                      || halo_db_util.format_number(v_count)
                      || ' maps updated!');

        --  Based on G_K_2_2_EU_5_FORM_NAME
            merge into gom_e2br3_g_k tgt
            using (
                select distinct
                    src_d.master_id,
                    src_d.revision,
                    src_d.id                       as product_id,
                    'PF='
                    || upper(trim(lkp1.halo_code)) as sci_code_pf
                from
                         gom_e2br3_g_k src_d
                    join mpd_st_pharm_form lkp1 on upper(src_d.g_k_2_2_eu_5_form_name) = upper(lkp1.pharm_form_name)
                                                   and lkp1.nullified_date is null
                                                   and lkp1.replaced_date is null
                    join mpd_st_source     src_lkp1 on lkp1.mpd_st_source_id = src_lkp1.mpd_st_source_id
                                                   and upper(src_lkp1.sender_local_code) = v_pf_coding_source_slc
                where
                    src_d.id in (
                        select
                            product_id
                        from
                            (
                                select distinct
                                    dd.id as product_id, lkp.halo_code
                                from
                                         gom_e2br3_g_k dd
                                    join mpd_st_pharm_form lkp on upper(dd.g_k_2_2_eu_5_form_name) = upper(lkp.pharm_form_name)
                                                                  and lkp.nullified_date is null
                                                                  and lkp.replaced_date is null
                                    join mpd_st_source     src_lkp on lkp.mpd_st_source_id = src_lkp.mpd_st_source_id
                                                                  and upper(src_lkp.sender_local_code) = v_pf_coding_source_slc
                                where
                                    src_d.scientific_code not like '%PF=%'   -- Ensure that pharm form wasn't already added to the scientific_code  
                            )
                        group by
                            product_id
                        having
                            count(1) = 1
                    )
                    and src_d.scientific_code not like '%PF=%'   -- Ensure that pharm form wasn't already added to the scientific_code  
            ) src on ( ( src.product_id = tgt.id )
                       and ( src.master_id = tgt.master_id )
                       and ( src.revision = tgt.revision ) )
            when matched then update
            set tgt.scientific_code = tgt.scientific_code
                                      || ';'
                                      || src.sci_code_pf;   -- HLP-7682 - Don't want the ; at end.
            v_count := sql%rowcount;
            log_debug('BUILD_DRUG_SCI_CODE_BULK',
                      'Adding Pharm Form by G_K_4_R_9_1 to Scientific Codes for ICSR Drugs...   '
                      || halo_db_util.format_number(v_count)
                      || ' maps updated!');
        end if;

        commit;
        log_debug('BUILD_DRUG_SCI_CODE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('BUILD_DRUG_SCI_CODE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end build_drug_sci_code_bulk;

   -- Depends on Substance coding having been done
    procedure build_ptpd_sci_code_bulk is
        v_count number;
    begin
        log_debug('BUILD_PTPD_SCI_CODE_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');

      -- ICSR Drug
        log_debug('BUILD_PTPD_SCI_CODE_BULK', 'Building Scientific Codes for ICSR Drugs...');

      -- Clear existing Scientific codes
      -- Necessary in case any child Substances are no longer coded
        update gom_e2br3_d_8_r tgt
        set
            tgt.scientific_code = null
        where
            tgt.scientific_code is not null;

        v_count := sql%rowcount;
        log_debug('BUILD_PTPD_SCI_CODE_BULK',
                  'Cleared '
                  || halo_db_util.format_number(v_count)
                  || ' GOM_E2BR3_D_8_R.SCIENTIFIC_CODE values!');
        commit;

      -- Aggregate the HALO_CODEs of the Substances to the Drug
        merge into gom_e2br3_d_8_r tgt
        using (
            select /*+ ORDERED FULL(D) FULL(S) FULL(MS) */
                d.id,
                d.master_id,
                d.revision,
                listagg(distinct 'AI=' || sub.halo_code, ';') within group(
                order by
                    sub.halo_code
                ) scientific_code -- HLP-7682 - align scientific code to match SP layout.
            from
                     gom_e2br3_d_8_r d
                join gom_e2br3_d_8_r_substance s on ( ( s.master_id = d.master_id )
                                                      and ( s.revision = d.revision )
                                                      and ( s.gom_e2br3_d_8_r_id = d.id ) )
                join map_icsr_substance_term   ms on s.map_icsr_substance_term_id = ms.map_icsr_substance_term_id
                left join mpd_substance             sub on ms.mpd_substance_id = sub.mpd_substance_id   -- HLP-7682 - Want to bring back uncoded terms to ensure all substances for product are coded.
            group by
                d.id,
                d.master_id,
                d.revision
            having
                sum(nvl2(ms.mpd_substance_id, 1, 0)) = count(1)   -- HLP-7682 - want to ensure all substances are coded for drug before alllowing
        ) src on ( ( src.id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = rtrim(src.scientific_code, ';');   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_PTPD_SCI_CODE_BULK',
                  'Building Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps generated!');
      
      -- HLP-7682 - Add strength part to scientific code where known
      -- Get Sci Code with reported Substance strengths for >=1 reported Substance. Cant use Dosage text.
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                rs.gom_e2br3_d_8_r_id as drug_id,
                rs.master_id,
                rs.revision,
                rtrim(
                    listagg(distinct 'ST=('
                                     || halo_db_util.format_number(rs.substance_strength_value)
                                     || '|'
                                     || rs.substance_strength_unit
                                     || ')',
                                     ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';')            as sci_code_str   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
            from
                     gom_e2br3_d_8_r_substance rs
                join gom_e2br3_d_8_r         d on rs.gom_e2br3_d_8_r_id = d.id
                                          and d.scientific_code is not null
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            group by
                rs.gom_e2br3_d_8_r_id,
                rs.master_id,
                rs.revision
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.substance_strength_value, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.substance_strength_unit, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1)  -- All Substance records are coded
        ) src on ( ( src.drug_id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = tgt.scientific_code
                                  || ';'
                                  || src.sci_code_str;   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_PTPD_SCI_CODE_BULK',
                  'Adding strength for >= 1 reported substance to Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps updated!');

      -- No Dosage for PTPD Substance
        commit;
        log_debug('BUILD_PTPD_SCI_CODE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('BUILD_PTPD_SCI_CODE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end build_ptpd_sci_code_bulk;

   -- Depends on Substance coding having been done
    procedure build_prpd_sci_code_bulk is
        v_count number;
    begin
        log_debug('BUILD_PRPD_SCI_CODE_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');

      -- ICSR Drug
        log_debug('BUILD_PRPD_SCI_CODE_BULK', 'Building Scientific Codes for ICSR Drugs...');

      -- Clear existing Scientific codes
      -- Necessary in case any child Substances are no longer coded
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.scientific_code = null
        where
            tgt.scientific_code is not null;

        v_count := sql%rowcount;
        log_debug('BUILD_PRPD_SCI_CODE_BULK',
                  'Cleared '
                  || halo_db_util.format_number(v_count)
                  || ' GOM_E2BR3_D_10_8_R.SCIENTIFIC_CODE values!');
        commit;

      -- Aggregate the HALO_CODEs of the Substances to the Drug
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select /*+ ORDERED FULL(D) FULL(S) FULL(MS) */
                d.id,
                d.master_id,
                d.revision,
                listagg(distinct 'AI=' || sub.halo_code, ';') within group(
                order by
                    sub.halo_code
                ) scientific_code -- HLP-7682 - align scientific code to match SP layout.
            from
                     gom_e2br3_d_10_8_r d
                join gom_e2br3_d_10_8_r_substance s on ( ( s.master_id = d.master_id )
                                                         and ( s.revision = d.revision )
                                                         and ( s.gom_e2br3_d_10_8_r_id = d.id ) )
                join map_icsr_substance_term      ms on s.map_icsr_substance_term_id = ms.map_icsr_substance_term_id
                left join mpd_substance                sub on ms.mpd_substance_id = sub.mpd_substance_id   -- HLP-7682 - Want to bring back uncoded terms to ensure all substances for product are coded.
            group by
                d.id,
                d.master_id,
                d.revision
            having
                sum(nvl2(ms.mpd_substance_id, 1, 0)) = count(1)   -- HLP-7682 - want to ensure all substances are coded for drug before alllowing
        ) src on ( ( src.id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = rtrim(src.scientific_code, ';');   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_PRPD_SCI_CODE_BULK',
                  'Building Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps generated!');
      
      -- HLP-7682 - Add strength part to scientific code where known
      -- Get Sci Code with reported Substance strengths for >=1 reported Substance. Cant use Dosage text.
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                rs.gom_e2br3_d_10_8_r_id as drug_id,
                rs.master_id,
                rs.revision,
                rtrim(
                    listagg(distinct 'ST=('
                                     || halo_db_util.format_number(rs.substance_strength_value)
                                     || '|'
                                     || rs.substance_strength_unit
                                     || ')',
                                     ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';')               as sci_code_str   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
            from
                     gom_e2br3_d_10_8_r_substance rs
                join gom_e2br3_d_10_8_r      d on rs.gom_e2br3_d_10_8_r_id = d.id
                                             and d.scientific_code is not null
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            group by
                rs.gom_e2br3_d_10_8_r_id,
                rs.master_id,
                rs.revision
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.substance_strength_value, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.substance_strength_unit, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1)  -- All Substance records are coded
        ) src on ( ( src.drug_id = tgt.id )
                   and ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.scientific_code = tgt.scientific_code
                                  || ';'
                                  || src.sci_code_str;   -- HLP-7682 - Don't want the ; at end.
        v_count := sql%rowcount;
        log_debug('BUILD_PRPD_SCI_CODE_BULK',
                  'Adding strength for >= 1 reported substance to Scientific Codes for ICSR Drugs...   '
                  || halo_db_util.format_number(v_count)
                  || ' maps updated!');

      -- No Dosage for PRPD Substance
        commit;
        log_debug('BUILD_PRPD_SCI_CODE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('BUILD_PRPD_SCI_CODE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end build_prpd_sci_code_bulk;

    procedure do_noidx_reported_term is
    begin

      -- Disable all Triggers
        halo_db_util.disable_tbl_triggers('MAP_REPORTED_TERM');

      -- Drop all Indexes, Constraints
        halo_db_util.drop_tbl_constraints('MAP_REPORTED_TERM');
        halo_db_util.drop_tbl_indexes('MAP_REPORTED_TERM', true);
    end do_noidx_reported_term;

    procedure do_idx_map_reported_term is
    begin

      -- Recreate Indexes
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE UNIQUE INDEX IDX_MAP_REPORTED_TERM_PK ON MAP_REPORTED_TERM (MAP_REPORTED_TERM_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_ORIGIN ON MAP_REPORTED_TERM (ORIGIN);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_REPORTED_PRD_TYPE_ID ON MAP_REPORTED_TERM (REPORTED_PRD_TYPE_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_TERM_TYPE_ID ON MAP_REPORTED_TERM (TERM_TYPE_ID);'
        );
        if k_use_substr_indexes then
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME ON MAP_REPORTED_TERM (SUBSTR(REPORTED_DRUG_NAME, 1, 1500));'
            );
        else
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME ON MAP_REPORTED_TERM (REPORTED_DRUG_NAME);'
            );
        end if;

        if k_use_substr_indexes then
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME_CN ON MAP_REPORTED_TERM (SUBSTR(REPORTED_DRUG_NAME_CN, 1, 1500));'
            );
        else
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME_CN ON MAP_REPORTED_TERM (REPORTED_DRUG_NAME_CN);'
            );
        end if;

        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_STRENGTH_NAME ON MAP_REPORTED_TERM (STRENGTH_NAME);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_STRENGTH_NAME_U ON MAP_REPORTED_TERM (UPPER(STRENGTH_NAME));'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE ON MAP_REPORTED_TERM (SCIENTIFIC_CODE);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE_U ON MAP_REPORTED_TERM (UPPER(SCIENTIFIC_CODE));'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_MPD_PI_ID ON MAP_REPORTED_TERM (MPD_PI_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_STAGE_CODED ON MAP_REPORTED_TERM (STAGE_CODED);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'CREATE INDEX IDX_MAP_REPORTED_TERM_MODIFIED_DATE ON MAP_REPORTED_TERM (MODIFIED_DATE);'
        );

      --CREATE UNIQUE INDEX HALO.MAP_REPORTED_TERM_UNQ ON HALO.MAP_REPORTED_TERM
      --(
      --   REPORTED_DRUG_NAME, 
      --   REPORTED_DRUG_NAME_CN,
      --   REPORTED_MPID,
      --   REPORTED_PHPID,
      --   INVENTED_NAME,
      --   SCIENTIFIC_NAME,
      --   TRADEMARK_NAME,
      --   STRENGTH_NAME,
      --   PHARM_FORM_NAME,
      --   REPORTED_AUTH_NUM,
      --   REPORTED_AUTH_COUNTRY,
      --   REPORTED_COMPANY,
      --   SCIENTIFIC_CODE,
      --   MIG_CODED_LEVEL,
      --   MIG_CODED_CODE,
      --   REPORTED_PRD_TYPE_ID,
      --   TERM_TYPE_ID,
      --   ORIGIN
      --)
      --LOGGING
      --TABLESPACE TS_HALO_MPD;

      -- Recreate PK Constraint using index
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_REPORTED_TERM', 'ALTER TABLE MAP_REPORTED_TERM ADD CONSTRAINT MAP_REPORTED_TERM_PK PRIMARY KEY (MAP_REPORTED_TERM_ID) USING INDEX IDX_MAP_REPORTED_TERM_PK;'
        );

      --ALTER TABLE HALO.MAP_REPORTED_TERM ADD CONSTRAINT MAP_REPORTED_TERM_UNQ UNIQUE
      --(
      --   REPORTED_DRUG_NAME, 
      --   REPORTED_DRUG_NAME_CN,
      --   REPORTED_MPID,
      --   REPORTED_PHPID,
      --   INVENTED_NAME,
      --   SCIENTIFIC_NAME,
      --   TRADEMARK_NAME,
      --   STRENGTH_NAME,
      --   PHARM_FORM_NAME,
      --   REPORTED_AUTH_NUM,
      --   REPORTED_AUTH_COUNTRY,
      --   REPORTED_COMPANY,
      --   SCIENTIFIC_CODE,
      --   MIG_CODED_LEVEL,
      --   MIG_CODED_CODE,
      --   REPORTED_PRD_TYPE_ID,
      --   TERM_TYPE_ID,
      --   ORIGIN
      --);

      -- Analyze table
        halo_db_util.analyze_table('MAP_REPORTED_TERM');

      -- Reenable Triggers
        halo_db_util.enable_tbl_triggers('MAP_REPORTED_TERM');
    end do_idx_map_reported_term;

    procedure do_noidx_map_icsr_substance_term is
    begin

      -- Disable all Triggers
        halo_db_util.disable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');

      -- Drop all Indexes, Constraints
        halo_db_util.drop_tbl_constraints('MAP_ICSR_SUBSTANCE_TERM');
        halo_db_util.drop_tbl_indexes('MAP_ICSR_SUBSTANCE_TERM', true);
    end do_noidx_map_icsr_substance_term;

    procedure do_idx_map_icsr_substance_term is
    begin

      -- Recreate Indexes
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE UNIQUE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_PK ON MAP_ICSR_SUBSTANCE_TERM (MAP_ICSR_SUBSTANCE_TERM_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_ORIGIN ON MAP_ICSR_SUBSTANCE_TERM (ORIGIN);'
        );
        if k_use_substr_indexes then
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_SUBSTANCE_NAME ON MAP_ICSR_SUBSTANCE_TERM (SUBSTR(REPORTED_SUBSTANCE_NAME, 1, 1500));'
            );
        else
            halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_SUBSTANCE_NAME ON MAP_ICSR_SUBSTANCE_TERM (REPORTED_SUBSTANCE_NAME);'
            );
        end if;

        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_SUBID ON MAP_ICSR_SUBSTANCE_TERM (REPORTED_SUBID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_MPD_PI_ID ON MAP_ICSR_SUBSTANCE_TERM (MPD_SUBSTANCE_ID);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_STAGE_CODED ON MAP_ICSR_SUBSTANCE_TERM (STAGE_CODED);'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_MODIFIED_DATE ON MAP_ICSR_SUBSTANCE_TERM (MODIFIED_DATE);'
        );

      -- Recreate PK Constraint using index
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_MAP_ICSR_SUBSTANCE_TERM', 'ALTER TABLE MAP_ICSR_SUBSTANCE_TERM ADD CONSTRAINT MAP_ICSR_SUBSTANCE_TERM_PK PRIMARY KEY (MAP_ICSR_SUBSTANCE_TERM_ID) USING INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_PK;'
        );

      -- Analuze table
        halo_db_util.analyze_table('MAP_ICSR_SUBSTANCE_TERM');

      -- Reenable Triggers
        halo_db_util.enable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');
    end do_idx_map_icsr_substance_term;

    procedure do_all_indexes is
    begin
        do_idx_icsr_drug_dosage;
        do_idx_map_reported_term;
        do_idx_map_icsr_substance_term;
    end do_all_indexes;

    procedure generate_drug_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_DRUG_MAP_BULK', 'BEGIN');
      
      -- First build the Scientific codes
        build_drug_sci_code_bulk;

      -- ICSR Drug
        log_debug('GENERATE_DRUG_MAP_BULK', 'Generating ICSR Drug (G.k.) Coding Maps...');
        merge into map_reported_term tgt
        using (
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.g_k_2_2))) reported_drug_name,
                upper(trim(d.g_k_2_2_cn))                                                     reported_drug_name_cn,   -- HLP-4383: New DKMA extensions
                upper(trim(coalesce(d.mpid_target_override, d.g_k_2_1_1b)))                   reported_mpid,
                upper(trim(coalesce(d.phpid_target_override, d.g_k_2_1_2b)))                  reported_phpid,
                upper(trim(d.g_k_2_2_eu_1_invented_name))                                     invented_name,           -- HLP-4383: New DKMA extensions
                trim(d.g_k_2_2_eu_2_scientific_name)                                          scientific_name,         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                upper(trim(d.g_k_2_2_eu_3_trademark_name))                                    trademark_name,          -- HLP-4383: New DKMA extensions
                trim(d.g_k_2_2_eu_4_strength_name)                                            strength_name,           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                upper(trim(d.g_k_2_2_eu_5_form_name))                                         pharm_form_name,         -- HLP-4383: New DKMA extensions
                upper(trim(d.g_k_3_1))                                                        reported_auth_num,
                upper(trim(d.g_k_3_2))                                                        reported_auth_country,
                upper(trim(d.g_k_3_3))                                                        reported_company,
                d.scientific_code                                                             scientific_code,
                upper(trim(d.migration_drug_type))                                            mig_coded_level,
                upper(trim(d.migration_drug_code))                                            mig_coded_code,
                count(distinct d.master_id)                                                   count_icsrs,
                count(1)                                                                      count_instances,
                min(sr.c_1_2)                                                                 first_reported,
                'DRUG'                                                                        origin,  -- Oracle bug does not allow use of constant:  k_ORIGIN_DRUG
                1                                                                             reported_prd_type_id,  -- Oracle bug does not allow use of constant:  MPD_LOOKUPS.k_PRODUCT_TYPE_MEDICINE_ID
                nvl(sr.report_visibility_type,
                    halo.mpd_lookups.k_tt_standard_id)                                        term_type_id,   -- Development/Authorised; Oracle bug does not allow use of constant:  MPD_LOOKUPS.k_TT_DEVELOPMENT_ID  HLP-7682 - align with single k_TT_STANDARD_ID
                d.entity_id                                                                   entity_id
            from
                gom_e2br3_g_k d
                left join gom_e2br3_c   sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )   -- Needed for First Reported Date
            group by
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.g_k_2_2))),
                upper(trim(d.g_k_2_2_cn)),                     -- HLP-4383: New DKMA extensions 
                upper(trim(coalesce(d.mpid_target_override, d.g_k_2_1_1b))),
                upper(trim(coalesce(d.phpid_target_override, d.g_k_2_1_2b))),
                upper(trim(d.g_k_2_2_eu_1_invented_name)),     -- HLP-4383: New DKMA extensions
                trim(d.g_k_2_2_eu_2_scientific_name),          -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                upper(trim(d.g_k_2_2_eu_3_trademark_name)),    -- HLP-4383: New DKMA extensions
                trim(d.g_k_2_2_eu_4_strength_name),            -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                upper(trim(d.g_k_2_2_eu_5_form_name)),         -- HLP-4383: New DKMA extensions
                upper(trim(d.g_k_3_1)),
                upper(trim(d.g_k_3_2)),
                upper(trim(d.g_k_3_3)),
                d.scientific_code,
                upper(trim(d.migration_drug_type)),
                upper(trim(d.migration_drug_code)),
                nvl(sr.report_visibility_type,
                    halo.mpd_lookups.k_tt_standard_id),     -- HLP-7682 - align with single k_TT_STANDARD_ID
                d.entity_id
        ) src on ( ( nvl(src.reported_drug_name, '<NULL>') = nvl(tgt.reported_drug_name, '<NULL>') )
                   and ( nvl(src.reported_drug_name_cn, '<NULL>') = nvl(tgt.reported_drug_name_cn, '<NULL>') )   -- G_K_2_2_CN ?
                   and ( nvl(src.reported_mpid, '<NULL>') = nvl(tgt.reported_mpid, '<NULL>') )
                   and ( nvl(src.reported_phpid, '<NULL>') = nvl(tgt.reported_phpid, '<NULL>') )
                   and ( nvl(src.invented_name, '<NULL>') = nvl(tgt.invented_name, '<NULL>') )           -- HLP-4383: New DKMA extensions
                   and ( nvl(src.scientific_name, '<NULL>') = nvl(tgt.scientific_name, '<NULL>') )         -- HLP-4383: New DKMA extensions
                   and ( nvl(src.trademark_name, '<NULL>') = nvl(tgt.trademark_name, '<NULL>') )          -- HLP-4383: New DKMA extensions
                   and ( nvl(src.strength_name, '<NULL>') = nvl(tgt.strength_name, '<NULL>') )           -- HLP-4383: New DKMA extensions
                   and ( nvl(src.pharm_form_name, '<NULL>') = nvl(tgt.pharm_form_name, '<NULL>') )         -- HLP-4383: New DKMA extensions
                   and ( nvl(src.reported_auth_num, '<NULL>') = nvl(tgt.reported_auth_num, '<NULL>') )
                   and ( nvl(src.reported_auth_country, '<NULL>') = nvl(tgt.reported_auth_country, '<NULL>') )
                   and ( nvl(src.reported_company, '<NULL>') = nvl(tgt.reported_company, '<NULL>') )
                   and ( nvl(src.scientific_code, '<NULL>') = nvl(tgt.scientific_code, '<NULL>') )
                   and ( nvl(src.mig_coded_level, '<NULL>') = nvl(tgt.mig_coded_level, '<NULL>') )
                   and ( nvl(src.mig_coded_code, '<NULL>') = nvl(tgt.mig_coded_code, '<NULL>') )
                   and ( nvl(src.reported_prd_type_id,
                             halo.mpd_lookups.k_product_type_medicine_id) = nvl(tgt.reported_prd_type_id,
                                                                                halo.mpd_lookups.k_product_type_medicine_id) )
                   and ( nvl(src.term_type_id,
                             halo.mpd_lookups.k_at_authorised_id) = nvl(tgt.term_type_id,
                                                                        halo.mpd_lookups.k_at_authorised_id) )
                   and ( src.origin = tgt.origin )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_reported_term_id,
            tgt.reported_drug_name,
            tgt.reported_drug_name_cn,
            tgt.reported_mpid,
            tgt.reported_phpid,
            tgt.invented_name,
            tgt.scientific_name,
            tgt.trademark_name,
            tgt.strength_name,
            tgt.pharm_form_name,
            tgt.reported_auth_num,
            tgt.reported_auth_country,
            tgt.reported_company,
            tgt.scientific_code,
            tgt.mig_coded_level,
            tgt.mig_coded_code,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.first_reported,
            tgt.origin,
            tgt.reported_prd_type_id,
            tgt.term_type_id,
            tgt.created_date,
            tgt.entity_id )
        values
            ( halo.seq_map_reported_term_pk.nextval,
              src.reported_drug_name,
              src.reported_drug_name_cn,
              src.reported_mpid,
              src.reported_phpid,
              src.invented_name,
              src.scientific_name,
              src.trademark_name,
              src.strength_name,
              src.pharm_form_name,
              src.reported_auth_num,
              src.reported_auth_country,
              src.reported_company,
              src.scientific_code,
              src.mig_coded_level,
              src.mig_coded_code,
              src.count_icsrs,
              src.count_instances,
              src.first_reported,
              src.origin,
              src.reported_prd_type_id,
              src.term_type_id,
              current_timestamp,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('GENERATE_DRUG_MAP_BULK',
                 'Generating ICSR Drug (G.k.) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_drug_map_bulk;

    procedure generate_patient_drug_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_PATIENT_DRUG_MAP_BULK', 'BEGIN');

      -- First build the Scientific codes
        build_ptpd_sci_code_bulk;

      -- ICSR Patient Past Drug
        log_debug('GENERATE_PATIENT_DRUG_MAP_BULK', 'Generating Patient Past Drug (D.8) Coding Maps...');
        merge into map_reported_term tgt
        using (
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_8_r_1))) reported_drug_name,
            -- D_8_R_1_CN
                upper(trim(coalesce(d.mpid_target_override, d.d_8_r_2b)))                     reported_mpid,
                upper(trim(coalesce(d.phpid_target_override, d.d_8_r_3b)))                    reported_phpid,
                upper(trim(d.migration_drug_code))                                            mig_coded_code,
                upper(trim(d.migration_drug_type))                                            mig_coded_level,
            -- Auth Country
            -- Auth Num
            -- MAH
                upper(trim(d.d_8_r_1_eu_1_invented_name))                                     invented_name,
                trim(d.d_8_r_1_eu_2_scientific_name)                                          scientific_name,   -- HLP-6175: Strength is case sensitive 
                upper(trim(d.d_8_r_1_eu_3_trademark_name))                                    trademark_name,
                trim(d.d_8_r_1_eu_4_strength_name)                                            strength_name,   -- HLP-6175: Strength is case sensitive
                upper(trim(d.d_8_r_1_eu_5_form_name))                                         pharm_form_name,
                count(distinct d.master_id)                                                   count_icsrs,
                count(1)                                                                      count_instances,
                min(sr.c_1_2)                                                                 first_reported,
                'PTPD'                                                                        origin,  -- Oracle bug does not allow use of constant:  k_ORIGIN_PATIENT_PAST_DRUG
                1                                                                             reported_prd_type_id,  -- Oracle bug does not allow use of constant:  HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_MEDICINE_ID
                nvl(sr.report_visibility_type,
                    halo.mpd_lookups.k_tt_standard_id)                                        term_type_id,   -- Development/Authorised; Oracle bug does not allow use of constant:  HALO.MPD_LOOKUPS.k_TT_DEVELOPMENT_ID  -- HLP-7682: Align with single k_TT_STANDARD_ID
                d.entity_id                                                                   entity_id
            from
                gom_e2br3_d_8_r d
                left join gom_e2br3_c     sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )
            group by
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_8_r_1))),      
            -- D_8_R_1_CN
                upper(trim(coalesce(d.mpid_target_override, d.d_8_r_2b))),
                upper(trim(coalesce(d.phpid_target_override, d.d_8_r_3b))),
                upper(trim(d.migration_drug_code)),
                upper(trim(d.migration_drug_type)),
            -- Auth Country
            -- Auth Num
            -- MAH
                upper(trim(d.d_8_r_1_eu_1_invented_name)),
                trim(d.d_8_r_1_eu_2_scientific_name),
                upper(trim(d.d_8_r_1_eu_3_trademark_name)),
                trim(d.d_8_r_1_eu_4_strength_name),   -- HLP-6175: Strength is case sensitive    
                upper(trim(d.d_8_r_1_eu_5_form_name)),
                nvl(sr.report_visibility_type, 3),   -- Development/Authorised; Oracle bug does not allow use of constant:  HALO.MPD_LOOKUPS.k_TT_STANDARD_ID  -- HLP-7682: Align with single k_TT_STANDARD_ID
                d.entity_id
        ) src on ( ( nvl(src.reported_drug_name, '<NULL>') = nvl(tgt.reported_drug_name, '<NULL>') )
                   and ( nvl(src.reported_mpid, '<NULL>') = nvl(tgt.reported_mpid, '<NULL>') )
                   and ( nvl(src.reported_phpid, '<NULL>') = nvl(tgt.reported_phpid, '<NULL>') )
                   and ( nvl(src.mig_coded_code, '<NULL>') = nvl(tgt.mig_coded_code, '<NULL>') )
                   and ( nvl(src.mig_coded_level, '<NULL>') = nvl(tgt.mig_coded_level, '<NULL>') )
                   and ( nvl(src.invented_name, '<NULL>') = nvl(tgt.invented_name, '<NULL>') )
                   and ( nvl(src.scientific_name, '<NULL>') = nvl(tgt.scientific_name, '<NULL>') )
                   and ( nvl(src.trademark_name, '<NULL>') = nvl(tgt.trademark_name, '<NULL>') )
                   and ( nvl(src.strength_name, '<NULL>') = nvl(tgt.strength_name, '<NULL>') )
                   and ( nvl(src.pharm_form_name, '<NULL>') = nvl(tgt.pharm_form_name, '<NULL>') )
                   and ( nvl(src.reported_prd_type_id,
                             halo.mpd_lookups.k_product_type_medicine_id) = nvl(tgt.reported_prd_type_id,
                                                                                halo.mpd_lookups.k_product_type_medicine_id) )
                   and ( nvl(src.term_type_id,
                             halo.mpd_lookups.k_at_authorised_id) = nvl(tgt.term_type_id,
                                                                        halo.mpd_lookups.k_at_authorised_id) )
                   and ( src.origin = tgt.origin )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_reported_term_id,
            tgt.reported_drug_name,
            tgt.reported_mpid,
            tgt.reported_phpid,
            tgt.mig_coded_code,
            tgt.mig_coded_level,
            tgt.invented_name,
            tgt.scientific_name,
            tgt.trademark_name,
            tgt.strength_name,
            tgt.pharm_form_name,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.first_reported,
            tgt.origin,
            tgt.reported_prd_type_id,
            tgt.term_type_id,
            tgt.created_date,
            tgt.entity_id )
        values
            ( halo.seq_map_reported_term_pk.nextval,
              src.reported_drug_name,
              src.reported_mpid,
              src.reported_phpid,
              src.mig_coded_code,
              src.mig_coded_level,
              src.invented_name,
              src.scientific_name,
              src.trademark_name,
              src.strength_name,
              src.pharm_form_name,
              src.count_icsrs,
              src.count_instances,
              src.first_reported,
              src.origin,
              src.reported_prd_type_id,
              src.term_type_id,
              current_timestamp,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('GENERATE_PATIENT_DRUG_MAP_BULK',
                 'Generating Patient Past Drug (D.8) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_PATIENT_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_patient_drug_map_bulk;

    procedure generate_parent_drug_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_PARENT_DRUG_MAP_BULK', 'BEGIN');

      -- First build the Scientific codes
        build_prpd_sci_code_bulk;

      -- ICSR Patient Past Drug
        log_debug('GENERATE_PARENT_DRUG_MAP_BULK', 'Generating Parent Past Drug (D.10.8) Coding Maps...');
        merge into map_reported_term tgt
        using (
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_10_8_r_1))) reported_drug_name,
            -- D_10_8_R_1_CN
                upper(trim(coalesce(d.mpid_target_override, d.d_10_8_r_2b)))                     reported_mpid,
                upper(trim(coalesce(d.phpid_target_override, d.d_10_8_r_3b)))                    reported_phpid,
                upper(trim(d.migration_drug_code))                                               mig_coded_code,
                upper(trim(d.migration_drug_type))                                               mig_coded_level,
            -- Auth Country
            -- Auth Num
            -- MAH
                upper(trim(d.d_10_8_r_1_eu_1_invented_name))                                     invented_name,
                trim(d.d_10_8_r_1_eu_2_scientific_name)                                          scientific_name,   -- HLP-6175: Strength is case sensitive 
                upper(trim(d.d_10_8_r_1_eu_3_trademark_name))                                    trademark_name,
                trim(d.d_10_8_r_1_eu_4_strength_name)                                            strength_name,   -- HLP-6175: Strength is case sensitive
                upper(trim(d.d_10_8_r_1_eu_5_form_name))                                         pharm_form_name,
                count(distinct d.master_id)                                                      count_icsrs,
                count(1)                                                                         count_instances,
                min(sr.c_1_2)                                                                    first_reported,
                'PRPD'                                                                           origin,                 -- Oracle bug does not allow use of constant:  k_ORIGIN_PARENT_PAST_DRUG
                1                                                                                reported_prd_type_id,  -- Oracle bug does not allow use of constant:  HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_MEDICINE_ID
                nvl(sr.report_visibility_type, 3)                                                term_type_id,    -- Development/Authorised; Oracle bug does not allow use of constant:  HALO.MPD_LOOKUPS.k_TT_DEVELOPMENT_ID  -- HLP-7682: Align with single k_TT_STANDARD_ID
                d.entity_id                                                                      entity_id
            from
                gom_e2br3_d_10_8_r d
                left join gom_e2br3_c        sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )
         -- TODO: Add coding visibility lookup here
            group by
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_10_8_r_1))),      
            -- D_10_8_R_1_CN
                upper(trim(coalesce(d.mpid_target_override, d.d_10_8_r_2b))),
                upper(trim(coalesce(d.phpid_target_override, d.d_10_8_r_3b))),
                upper(trim(d.migration_drug_code)),
                upper(trim(d.migration_drug_type)),
            -- Auth Country
            -- Auth Num
            -- MAH
                upper(trim(d.d_10_8_r_1_eu_1_invented_name)),
                trim(d.d_10_8_r_1_eu_2_scientific_name),   -- HLP-6175: Strength is case sensitive
                upper(trim(d.d_10_8_r_1_eu_3_trademark_name)),
                trim(d.d_10_8_r_1_eu_4_strength_name),   -- HLP-6175: Strength is case sensitive    
                upper(trim(d.d_10_8_r_1_eu_5_form_name)),
                nvl(sr.report_visibility_type, 3),   -- Oracle bug does not allow use of constant: HALO.MPD_LOOKUPS.k_TT_DEVELOPMENT_ID  -- HLP-7682: Align with single k_TT_STANDARD_ID
                d.entity_id
        ) src on ( ( nvl(src.reported_drug_name, '<NULL>') = nvl(tgt.reported_drug_name, '<NULL>') )
                   and ( nvl(src.reported_mpid, '<NULL>') = nvl(tgt.reported_mpid, '<NULL>') )
                   and ( nvl(src.reported_phpid, '<NULL>') = nvl(tgt.reported_phpid, '<NULL>') )
                   and ( nvl(src.mig_coded_code, '<NULL>') = nvl(tgt.mig_coded_code, '<NULL>') )
                   and ( nvl(src.mig_coded_level, '<NULL>') = nvl(tgt.mig_coded_level, '<NULL>') )
                   and ( nvl(src.invented_name, '<NULL>') = nvl(tgt.invented_name, '<NULL>') )
                   and ( nvl(src.scientific_name, '<NULL>') = nvl(tgt.scientific_name, '<NULL>') )
                   and ( nvl(src.trademark_name, '<NULL>') = nvl(tgt.trademark_name, '<NULL>') )
                   and ( nvl(src.strength_name, '<NULL>') = nvl(tgt.strength_name, '<NULL>') )
                   and ( nvl(src.pharm_form_name, '<NULL>') = nvl(tgt.pharm_form_name, '<NULL>') )
                   and ( nvl(src.reported_prd_type_id,
                             halo.mpd_lookups.k_product_type_medicine_id) = nvl(tgt.reported_prd_type_id,
                                                                                halo.mpd_lookups.k_product_type_medicine_id) )
                   and ( nvl(src.term_type_id,
                             halo.mpd_lookups.k_at_authorised_id) = nvl(tgt.term_type_id,
                                                                        halo.mpd_lookups.k_at_authorised_id) )
                   and ( src.origin = tgt.origin )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_reported_term_id,
            tgt.reported_drug_name,
            tgt.reported_mpid,
            tgt.reported_phpid,
            tgt.mig_coded_code,
            tgt.mig_coded_level,
            tgt.invented_name,
            tgt.scientific_name,
            tgt.trademark_name,
            tgt.strength_name,
            tgt.pharm_form_name,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.first_reported,
            tgt.origin,
            tgt.reported_prd_type_id,
            tgt.term_type_id,
            tgt.created_date,
            tgt.entity_id )
        values
            ( halo.seq_map_reported_term_pk.nextval,
              src.reported_drug_name,
              src.reported_mpid,
              src.reported_phpid,
              src.mig_coded_code,
              src.mig_coded_level,
              src.invented_name,
              src.scientific_name,
              src.trademark_name,
              src.strength_name,
              src.pharm_form_name,
              src.count_icsrs,
              src.count_instances,
              src.first_reported,
              src.origin,
              src.reported_prd_type_id,
              src.term_type_id,
              current_timestamp,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('GENERATE_PARENT_DRUG_MAP_BULK',
                 'Generating Parent Past Drug (D.10.8) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_PARENT_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_parent_drug_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_drug_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_DRUG_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');

      -- Apply maps to ICSR Drug
      -- IMPORTANT:  MAKE SURE THE JOIN CRITERIA HERE ARE CONSISTENT WITH THOSE IN GENERATE_DRUG_MAP + GENERATE_DRUG_MAP_BULK
        log_info('APPLY_DRUG_MAP_BULK', 'Applying ICSR Drug (G.k.2) Coding Maps...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                d.id,
                m.map_reported_term_id,
                d.entity_id
            from
                gom_e2br3_g_k     d
                left join gom_e2br3_c       sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )                  -- Needed for First Reported Date
                join map_reported_term m on ( ( nvl(m.reported_drug_name, '<NULL>') = nvl(
                    upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.g_k_2_2))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_drug_name_cn, '<NULL>') = nvl(
                    upper(trim(d.g_k_2_2_cn)),
                    '<NULL>'
                ) )   -- G_K_2_2_CN ?
                                              and ( nvl(m.reported_mpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.mpid_target_override, d.g_k_2_1_1b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_phpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.phpid_target_override, d.g_k_2_1_2b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.invented_name, '<NULL>') = nvl(
                    upper(trim(d.g_k_2_2_eu_1_invented_name)),
                    '<NULL>'
                ) )    -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.scientific_name, '<NULL>') = nvl(
                    trim(d.g_k_2_2_eu_2_scientific_name),
                    '<NULL>'
                ) )         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.trademark_name, '<NULL>') = nvl(
                    upper(trim(d.g_k_2_2_eu_3_trademark_name)),
                    '<NULL>'
                ) )   -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.strength_name, '<NULL>') = nvl(
                    trim(d.g_k_2_2_eu_4_strength_name),
                    '<NULL>'
                ) )           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.pharm_form_name, '<NULL>') = nvl(
                    upper(trim(d.g_k_2_2_eu_5_form_name)),
                    '<NULL>'
                ) )        -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.reported_auth_num, '<NULL>') = nvl(
                    upper(trim(d.g_k_3_1)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_auth_country, '<NULL>') = nvl(
                    upper(trim(d.g_k_3_2)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_company, '<NULL>') = nvl(
                    upper(trim(d.g_k_3_3)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.scientific_code, '<NULL>') = nvl(d.scientific_code, '<NULL>') )
                                              and ( nvl(m.mig_coded_level, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_type)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.mig_coded_code, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_code)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_prd_type_id,
                                                        halo.mpd_lookups.k_product_type_medicine_id) = halo.mpd_lookups.k_product_type_medicine_id
                                                        )
                                              and ( nvl(m.term_type_id,
                                                        halo.mpd_lookups.k_at_authorised_id) = nvl(sr.report_visibility_type,
                                                                                                   halo.mpd_lookups.k_at_authorised_id
                                                                                                   ) )
                                              and ( m.origin = k_origin_drug )
                                              and ( d.entity_id = m.entity_id ) )
        ) src on ( ( src.id = tgt.id )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.map_reported_term_id = src.map_reported_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_DRUG_MAP_BULK',
                 'Applying ICSR Drug (G.k.2) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Drugs updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_drug_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_patient_drug_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_PATIENT_DRUG_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');

      -- Apply maps to ICSR Patient Past Drug
      -- IMPORTANT:  MAKE SURE THE JOIN CRITERIA HERE ARE CONSISTENT WITH THOSE IN GENERATE_DRUG_MAP + GENERATE_DRUG_MAP_BULK
        log_info('APPLY_PATIENT_DRUG_MAP_BULK', 'Applying ICSR Patient Past Drug (D.8.r) Coding Maps...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                d.id,
                m.map_reported_term_id,
                d.entity_id
            from
                gom_e2br3_d_8_r   d
                left join gom_e2br3_c       sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )                  -- Needed for First Reported Date
                join map_reported_term m on ( ( nvl(m.reported_drug_name, '<NULL>') = nvl(
                    upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_8_r_1))),
                    '<NULL>'
                ) ) 
           --AND (NVL(M.REPORTED_DRUG_NAME_CN, '<NULL>') = NVL(UPPER(TRIM(D.G_K_2_2_CN)), '<NULL>'))   -- G_K_2_2_CN ?  (Not in PTPD)
                                              and ( nvl(m.reported_mpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.mpid_target_override, d.d_8_r_2b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_phpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.phpid_target_override, d.d_8_r_3b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.invented_name, '<NULL>') = nvl(
                    upper(trim(d.d_8_r_1_eu_1_invented_name)),
                    '<NULL>'
                ) )    -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.scientific_name, '<NULL>') = nvl(
                    trim(d.d_8_r_1_eu_2_scientific_name),
                    '<NULL>'
                ) )         -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.trademark_name, '<NULL>') = nvl(
                    upper(trim(d.d_8_r_1_eu_3_trademark_name)),
                    '<NULL>'
                ) )   -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.strength_name, '<NULL>') = nvl(
                    trim(d.d_8_r_1_eu_4_strength_name),
                    '<NULL>'
                ) )           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.pharm_form_name, '<NULL>') = nvl(
                    upper(trim(d.d_8_r_1_eu_5_form_name)),
                    '<NULL>'
                ) )        -- HLP-4383: New DKMA extensions
           --AND (NVL(M.REPORTED_AUTH_NUM, '<NULL>')     = NVL(UPPER(TRIM(D.G_K_3_1)), '<NULL>'))                     -- Auth Num  (Not in PTPD)
           ---AND (NVL(M.REPORTED_AUTH_COUNTRY, '<NULL>') = NVL(UPPER(TRIM(D.G_K_3_2)), '<NULL>'))                    -- Auth Country  (Not in PTPD)
           --AND (NVL(M.REPORTED_COMPANY, '<NULL>')      = NVL(UPPER(TRIM(D.G_K_3_3)), '<NULL>'))                     -- MAH  (Not in PTPD)
           --AND (NVL(M.SCIENTIFIC_CODE, '<NULL>')       = NVL(D.SCIENTIFIC_CODE, '<NULL>'))                          -- Sci. Code  (Not in PTPD)
                                              and ( nvl(m.mig_coded_level, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_type)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.mig_coded_code, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_code)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_prd_type_id,
                                                        halo.mpd_lookups.k_product_type_medicine_id) = halo.mpd_lookups.k_product_type_medicine_id
                                                        )
                                              and ( nvl(m.term_type_id,
                                                        halo.mpd_lookups.k_at_authorised_id) = nvl(sr.report_visibility_type,
                                                                                                   halo.mpd_lookups.k_at_authorised_id
                                                                                                   ) )
                                              and ( m.origin = k_origin_patient_past_drug )
                                              and ( d.entity_id = m.entity_id ) )
        ) src on ( ( src.id = tgt.id )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.map_reported_term_id = src.map_reported_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_PATIENT_DRUG_MAP_BULK',
                 'Applying ICSR Patient Past Drug (D.8.r) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Drugs updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_PATIENT_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_patient_drug_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_parent_drug_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_PARENT_DRUG_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');

      -- Apply maps to ICSR Parent Past Drug
      -- IMPORTANT:  MAKE SURE THE JOIN CRITERIA HERE ARE CONSISTENT WITH THOSE IN GENERATE_DRUG_MAP + GENERATE_DRUG_MAP_BULK
        log_info('APPLY_PARENT_DRUG_MAP_BULK', 'Applying ICSR Parent Past Drug (D.10.8.r) Coding Maps...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                d.id,
                m.map_reported_term_id,
                d.entity_id
            from
                gom_e2br3_d_10_8_r d
                left join gom_e2br3_c        sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )                  -- Needed for First Reported Date
                join map_reported_term  m on ( ( nvl(m.reported_drug_name, '<NULL>') = nvl(
                    upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_10_8_r_1))),
                    '<NULL>'
                ) ) 
           --AND (NVL(M.REPORTED_DRUG_NAME_CN, '<NULL>') = NVL(UPPER(TRIM(D.G_K_2_2_CN)), '<NULL>'))   -- G_K_2_2_CN ?  (Not in PRPD)
                                              and ( nvl(m.reported_mpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.mpid_target_override, d.d_10_8_r_2b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_phpid, '<NULL>') = nvl(
                    upper(trim(coalesce(d.phpid_target_override, d.d_10_8_r_3b))),
                    '<NULL>'
                ) )
                                              and ( nvl(m.invented_name, '<NULL>') = nvl(
                    upper(trim(d.d_10_8_r_1_eu_1_invented_name)),
                    '<NULL>'
                ) )    -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.scientific_name, '<NULL>') = nvl(
                    trim(d.d_10_8_r_1_eu_2_scientific_name),
                    '<NULL>'
                ) )         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.trademark_name, '<NULL>') = nvl(
                    upper(trim(d.d_10_8_r_1_eu_3_trademark_name)),
                    '<NULL>'
                ) )   -- HLP-4383: New DKMA extensions
                                              and ( nvl(m.strength_name, '<NULL>') = nvl(
                    trim(d.d_10_8_r_1_eu_4_strength_name),
                    '<NULL>'
                ) )           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
                                              and ( nvl(m.pharm_form_name, '<NULL>') = nvl(
                    upper(trim(d.d_10_8_r_1_eu_5_form_name)),
                    '<NULL>'
                ) )        -- HLP-4383: New DKMA extensions
           --AND (NVL(M.REPORTED_AUTH_NUM, '<NULL>')     = NVL(UPPER(TRIM(D.G_K_3_1)), '<NULL>'))                        -- Auth Num  (Not in PRPD)
           ---AND (NVL(M.REPORTED_AUTH_COUNTRY, '<NULL>') = NVL(UPPER(TRIM(D.G_K_3_2)), '<NULL>'))                       -- Auth Country  (Not in PRPD)
           --AND (NVL(M.REPORTED_COMPANY, '<NULL>')      = NVL(UPPER(TRIM(D.G_K_3_3)), '<NULL>'))                        -- MAH  (Not in PRPD)
           --AND (NVL(M.SCIENTIFIC_CODE, '<NULL>')       = NVL(D.SCIENTIFIC_CODE, '<NULL>'))                             -- Sci. Code (Not in PRPD)
                                              and ( nvl(m.mig_coded_level, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_type)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.mig_coded_code, '<NULL>') = nvl(
                    upper(trim(d.migration_drug_code)),
                    '<NULL>'
                ) )
                                              and ( nvl(m.reported_prd_type_id,
                                                        halo.mpd_lookups.k_product_type_medicine_id) = halo.mpd_lookups.k_product_type_medicine_id
                                                        )
                                              and ( nvl(m.term_type_id,
                                                        halo.mpd_lookups.k_at_authorised_id) = nvl(sr.report_visibility_type,
                                                                                                   halo.mpd_lookups.k_at_authorised_id
                                                                                                   ) )
                                              and ( m.origin = k_origin_parent_past_drug )
                                              and ( d.entity_id = m.entity_id ) )
        ) src on ( ( src.id = tgt.id )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.map_reported_term_id = src.map_reported_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_PARENT_DRUG_MAP_BULK',
                 'Applying ICSR Parent Past Drug (D.10.8.r) Coding Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Drugs updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_PARENT_DRUG_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_parent_drug_map_bulk;

   -- Depends only on ICSR data being present
    procedure generate_drug_sub_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_DRUG_SUB_MAP_BULK', 'BEGIN');
        log_debug('GENERATE_DRUG_SUB_MAP_BULK', 'Generating ICSR Substance (G.k.2.3.r) Coding Maps...');
        merge into map_icsr_substance_term tgt
        using (
            select
                upper(trim(coalesce(s.subid_target_override, g_k_2_3_r_2b)))                              reported_subid,
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, g_k_2_3_r_1))) reported_substance_name,
                upper(trim(s.migration_substance_type))                                                   mig_coded_level,
                upper(trim(s.migration_substance_code))                                                   mig_coded_code,
                count(distinct s.master_id)                                                               count_icsrs,
                count(1)                                                                                  count_instances,
                min(sr.c_1_2)                                                                             first_reported,
                k_origin_drug_substance                                                                   origin,
                sr.entity_id                                                                              entity_id
            from
                     gom_e2br3_g_k_2_3_r s
                join gom_e2br3_g_k d on ( ( s.master_id = d.master_id )
                                          and ( s.revision = d.revision )
                                          and ( s.product_id = d.id )
                                          and ( s.entity_id = d.entity_id ) )
                left join gom_e2br3_c   sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision )
                                              and ( d.entity_id = sr.entity_id ) )
            group by
                upper(trim(coalesce(s.subid_target_override, g_k_2_3_r_2b))),
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, g_k_2_3_r_1))),
                upper(trim(s.migration_substance_type)),
                upper(trim(s.migration_substance_code)),
                sr.entity_id
        ) src on ( ( nvl(src.reported_subid, '<NULL>') = nvl(tgt.reported_subid, '<NULL>') )
                   and ( nvl(src.reported_substance_name, '<NULL>') = nvl(tgt.reported_substance_name, '<NULL>') )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_icsr_substance_term_id,
            tgt.reported_substance_name,
            tgt.mig_coded_level,
            tgt.mig_coded_code,
            tgt.reported_subid,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.created_date,
            tgt.first_reported,
            tgt.origin,
            tgt.entity_id )
        values
            ( halo.seq_map_icsr_substance_term_pk.nextval,
              src.reported_substance_name,
              src.mig_coded_level,
              src.mig_coded_code,
              src.reported_subid,
              src.count_icsrs,
              src.count_instances,
              current_timestamp,
              src.first_reported,
              src.origin,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported;

        v_count := sql%rowcount;
        log_info('GENERATE_DRUG_SUB_MAP_BULK',
                 'Generating Substance (G.k.2.3.r) Coding Maps..   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DRUG_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_drug_sub_map_bulk;

   -- Depends only on ICSR data being present
    procedure generate_ptpd_sub_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_PTPD_SUB_MAP_BULK', 'BEGIN');
        log_debug('GENERATE_PTPD_SUB_MAP_BULK', 'Generating ICSR Substance (D.8.r.Substance) Coding Maps...');
        merge into map_icsr_substance_term tgt
        using (
            select
                upper(trim(coalesce(s.subid_target_override, subid)))                                        reported_subid,
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, substance_name))) reported_substance_name,
                upper(trim(s.migration_substance_type))                                                      mig_coded_level,
                upper(trim(s.migration_substance_code))                                                      mig_coded_code,
                count(distinct s.master_id)                                                                  count_icsrs,
                count(1)                                                                                     count_instances,
                min(sr.c_1_2)                                                                                first_reported,
                k_origin_ptpd_substance                                                                      origin,
                sr.entity_id                                                                                 entity_id
            from
                     gom_e2br3_d_8_r_substance s
                join gom_e2br3_d_8_r d on ( ( s.master_id = d.master_id )
                                            and ( s.revision = d.revision )
                                            and ( s.gom_e2br3_d_8_r_id = d.id ) )
                left join gom_e2br3_c     sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision ) )
            group by
                upper(trim(coalesce(s.subid_target_override, subid))),
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, substance_name))),
                upper(trim(s.migration_substance_type)),
                upper(trim(s.migration_substance_code)),
                sr.entity_id
        ) src on ( ( nvl(src.reported_subid, '<NULL>') = nvl(tgt.reported_subid, '<NULL>') )
                   and ( nvl(src.reported_substance_name, '<NULL>') = nvl(tgt.reported_substance_name, '<NULL>') )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_icsr_substance_term_id,
            tgt.reported_substance_name,
            tgt.mig_coded_level,
            tgt.mig_coded_code,
            tgt.reported_subid,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.created_date,
            tgt.first_reported,
            tgt.origin,
            tgt.entity_id )
        values
            ( halo.seq_map_icsr_substance_term_pk.nextval,
              src.reported_substance_name,
              src.mig_coded_level,
              src.mig_coded_code,
              src.reported_subid,
              src.count_icsrs,
              src.count_instances,
              current_timestamp,
              src.first_reported,
              src.origin,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported;

        v_count := sql%rowcount;
        log_info('GENERATE_PTPD_SUB_MAP_BULK',
                 'Generating Substance (D.8.r.Substance) Coding Maps..   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_PTPD_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_ptpd_sub_map_bulk;

   -- Depends only on ICSR data being present
    procedure generate_prpd_sub_map_bulk is
        v_count number;
    begin
        log_debug('GENERATE_PRPD_SUB_MAP_BULK', 'BEGIN');
        log_debug('GENERATE_PRPD_SUB_MAP_BULK', 'Generating ICSR Substance (D.10.8.r.Substance) Coding Maps...');
        merge into map_icsr_substance_term tgt
        using (
            select
                upper(trim(coalesce(s.subid_target_override, subid)))                                        reported_subid,
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, substance_name))) reported_substance_name,
                upper(trim(s.migration_substance_type))                                                      mig_coded_level,
                upper(trim(s.migration_substance_code))                                                      mig_coded_code,
                count(distinct s.master_id)                                                                  count_icsrs,
                count(1)                                                                                     count_instances,
                min(sr.c_1_2)                                                                                first_reported,
                k_origin_prpd_substance                                                                      origin,
                sr.entity_id                                                                                 entity_id
            from
                     gom_e2br3_d_10_8_r_substance s
                join gom_e2br3_d_10_8_r d on ( ( s.master_id = d.master_id )
                                               and ( s.revision = d.revision )
                                               and ( s.gom_e2br3_d_10_8_r_id = d.id ) )
                left join gom_e2br3_c        sr on ( ( d.master_id = sr.master_id )
                                              and ( d.revision = sr.revision ) )
            group by
                upper(trim(coalesce(s.subid_target_override, subid))),
                upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, substance_name))),
                upper(trim(s.migration_substance_type)),
                upper(trim(s.migration_substance_code)),
                sr.entity_id
        ) src on ( ( nvl(src.reported_subid, '<NULL>') = nvl(tgt.reported_subid, '<NULL>') )
                   and ( nvl(src.reported_substance_name, '<NULL>') = nvl(tgt.reported_substance_name, '<NULL>') )
                   and ( src.entity_id = tgt.entity_id ) )
        when not matched then
        insert (
            tgt.map_icsr_substance_term_id,
            tgt.reported_substance_name,
            tgt.mig_coded_level,
            tgt.mig_coded_code,
            tgt.reported_subid,
            tgt.count_icsrs,
            tgt.count_instances,
            tgt.created_date,
            tgt.first_reported,
            tgt.origin,
            tgt.entity_id )
        values
            ( halo.seq_map_icsr_substance_term_pk.nextval,
              src.reported_substance_name,
              src.mig_coded_level,
              src.mig_coded_code,
              src.reported_subid,
              src.count_icsrs,
              src.count_instances,
              current_timestamp,
              src.first_reported,
              src.origin,
              src.entity_id )
        when matched then update
        set tgt.count_icsrs = src.count_icsrs,
            tgt.count_instances = src.count_instances,
            tgt.first_reported = src.first_reported;

        v_count := sql%rowcount;
        log_info('GENERATE_PRPD_SUB_MAP_BULK',
                 'Generating Substance (D.10.8.r.Substance) Coding Maps..   '
                 || halo_db_util.format_number(v_count)
                 || ' maps generated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_PRPD_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_prpd_sub_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_drug_sub_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_DRUG_SUB_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K_2_3_R');
        log_debug('APPLY_DRUG_SUB_MAP_BULK', 'Applying ICSR Substance (G.k.2.3.r) Maps...');
        merge into gom_e2br3_g_k_2_3_r tgt
        using (
            select
                s.id,
                m.map_icsr_substance_term_id,
                s.entity_id
            from
                     gom_e2br3_g_k_2_3_r s
                join map_icsr_substance_term m on ( ( nvl(
                    upper(trim(coalesce(s.subid_target_override, g_k_2_3_r_2b))),
                    '<NULL>'
                ) = nvl(m.reported_subid, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, g_k_2_3_r_1))),
                    '<NULL>'
                ) = nvl(m.reported_substance_name, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_type)),
                    '<NULL>'
                ) = nvl(m.mig_coded_level, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_code)),
                    '<NULL>'
                ) = nvl(m.mig_coded_code, '<NULL>') )
                                                    and ( s.entity_id = m.entity_id ) )
        ) src on ( ( src.id = tgt.id )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.map_icsr_substance_term_id = src.map_icsr_substance_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_DRUG_SUB_MAP_BULK',
                 'Applying ICSR Substance (G.k.2.3.r) Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Substances updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_DRUG_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_drug_sub_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_ptpd_sub_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_PTPD_SUB_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R_SUBSTANCE');
        log_debug('APPLY_PTPD_SUB_MAP_BULK', 'Applying ICSR Substance (D.8.r) Maps...');
        merge into gom_e2br3_d_8_r_substance tgt
        using (
            select
                s.id,
                m.map_icsr_substance_term_id
            from
                     gom_e2br3_d_8_r_substance s
                join map_icsr_substance_term m on ( ( nvl(
                    upper(trim(coalesce(s.subid_target_override, s.subid))),
                    '<NULL>'
                ) = nvl(m.reported_subid, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, s.substance_name))),
                    '<NULL>'
                ) = nvl(m.reported_substance_name, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_type)),
                    '<NULL>'
                ) = nvl(m.mig_coded_level, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_code)),
                    '<NULL>'
                ) = nvl(m.mig_coded_code, '<NULL>') )
                                                    and ( s.entity_id = m.entity_id ) )
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.map_icsr_substance_term_id = src.map_icsr_substance_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_PTPD_SUB_MAP_BULK',
                 'Applying ICSR Substance (D.8.r) Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Substances updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_PTPD_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_ptpd_sub_map_bulk;

   -- Apply the generated maps to the ICSRs
   -- Depends on the Maps having been generated
    procedure apply_prpd_sub_map_bulk is
        v_count number;
    begin
        log_debug('APPLY_PRPD_SUB_MAP_BULK', 'BEGIN');
        halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R_SUBSTANCE');
        log_debug('APPLY_PRPD_SUB_MAP_BULK', 'Applying ICSR Substance (D.8.r) Maps...');
        merge into gom_e2br3_d_10_8_r_substance tgt
        using (
            select
                s.id,
                m.map_icsr_substance_term_id
            from
                     gom_e2br3_d_10_8_r_substance s
                join map_icsr_substance_term m on ( ( nvl(
                    upper(trim(coalesce(s.subid_target_override, s.subid))),
                    '<NULL>'
                ) = nvl(m.reported_subid, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(coalesce(s.substance_name_override, s.migration_substance_term, s.substance_name))),
                    '<NULL>'
                ) = nvl(m.reported_substance_name, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_type)),
                    '<NULL>'
                ) = nvl(m.mig_coded_level, '<NULL>') )
                                                    and ( nvl(
                    upper(trim(s.migration_substance_code)),
                    '<NULL>'
                ) = nvl(m.mig_coded_code, '<NULL>') )
                                                    and ( s.entity_id = m.entity_id ) )
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.map_icsr_substance_term_id = src.map_icsr_substance_term_id;

        v_count := sql%rowcount;
        log_info('APPLY_PRPD_SUB_MAP_BULK',
                 'Applying ICSR Substance (D.8.r) Maps...   '
                 || halo_db_util.format_number(v_count)
                 || ' reported Substances updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('APPLY_PRPD_SUB_MAP_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end apply_prpd_sub_map_bulk;

    procedure code_map_icsr_substance_bulk is
        v_count number;
    begin
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'BEGIN');

      -- Uncode all Substance Maps (done at higher level)

      -- ======================================================== MIGRATED CODING ========================================================

      -- Migrated values arrive in the map parametes in the order of precedence:  1. Override  2. Migrated  3. Verbatim.

      -- ======================================================== NORMAL CODING ========================================================

      -- Stage 1.1: If a HALO_CODE is specified (in G.k.2.3.r.2b), link to the specific Substance.  Go to stage 4.
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 1.1: Coding SUBID to HALO_CODE...');
        merge into map_icsr_substance_term tgt
        using (
            select /*+ ORDERED */
                map_icsr_substance_term_id map_icsr_substance_term_id,
                s.mpd_substance_id         mpd_substance_id,
                1.1                        stage_coded,
                row_number()
                over(partition by m.map_icsr_substance_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                         nvl(s.deprecated_flag, 0),
                         s.mpd_substance_id
                )                          rn  -- Handle duplicates
            from
                     map_icsr_substance_term m
                join mpd_substance       s on m.reported_subid = s.halo_code
                left join vw_lk_mpd_term_type lk on nvl(s.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                s.replaced_date is null
                and s.nullified_date is null
                and nvl(s.suppress_coding_flag, 0) = 0
                and m.mpd_substance_id is null
        ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_substance_id = src.mpd_substance_id,
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                 'Substance Stage 1.1: Coding SUBID to HALO_CODE...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 1.2: If a Substance ID is specified (in G.k.2.3.r.2b), link to the specific Substance.  Go to stage 4.
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 1.2: Coding SUBID...');
        merge into map_icsr_substance_term tgt
        using (
            select /*+ ORDERED */
                map_icsr_substance_term_id map_icsr_substance_term_id,
                s.mpd_substance_id         mpd_substance_id,
                1.2                        stage_coded,
                row_number()
                over(partition by m.map_icsr_substance_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                         nvl(s.deprecated_flag, 0),
                         s.mpd_substance_id
                )                          rn  -- Handle duplicates
            from
                     map_icsr_substance_term m
                join mpd_substance_subid subid on m.reported_subid = upper(subid.public_subid)
                join mpd_substance       s on subid.mpd_substance_id = s.mpd_substance_id
                left join vw_lk_mpd_term_type lk on nvl(s.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                s.replaced_date is null
                and s.nullified_date is null
                and nvl(s.suppress_coding_flag, 0) = 0
                and m.mpd_substance_id is null
        ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_substance_id = src.mpd_substance_id,
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                 'Substance Stage 1.2: Coding SUBID...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 2: Match the reported Substance name (G.k.2.3.r.1) to the Substance Preferred Name.  Go to stage 4.
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 2: Coding by Substance Preferred Name...');
        merge into map_icsr_substance_term tgt
        using (
            select /*+ ORDERED */
                m.map_icsr_substance_term_id map_icsr_substance_term_id,
                s.mpd_substance_id           mpd_substance_id,
                2                            stage_coded,
                row_number()
                over(partition by m.map_icsr_substance_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                         nvl(s.deprecated_flag, 0),
                         s.mpd_substance_id
                )                            rn  -- Handle duplicates + Preferred name 1st
            from
                     map_icsr_substance_term m
                join mpd_substance       s on m.reported_substance_name = upper(s.substance_preferred_name)
                left join vw_lk_mpd_term_type lk on nvl(s.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                s.replaced_date is null
                and s.nullified_date is null
                and nvl(s.suppress_coding_flag, 0) = 0
                and m.mpd_substance_id is null
        ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_substance_id = src.mpd_substance_id,
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                 'Substance Stage 2: Coding by Substance Preferred Name...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3: Match the reported Substance name (G.k.2.3.r.1) to one of the official Sub? Names, Aliases or Translations.  Go to stage 4.
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 3: Coding by Substance Name...');
        merge into map_icsr_substance_term tgt
        using (
            select /*+ ORDERED */
                map.map_icsr_substance_term_id map_icsr_substance_term_id,
                s.mpd_substance_id             mpd_substance_id,
                3                              stage_coded,
                row_number()
                over(partition by map.map_icsr_substance_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                         nvl(s.deprecated_flag, 0),
                         sn.substance_name_type_id,
                         nvl(sn.deprecated_flag, 0),
                         s.mpd_substance_id
                )                              rn  -- Handle duplicates + Preferred name 1st
            from
                     map_icsr_substance_term map
                join mpd_substance_name  sn on map.reported_substance_name = upper(sn.substance_name)
                join mpd_substance       s on sn.mpd_substance_id = s.mpd_substance_id
                left join vw_lk_mpd_term_type lk on nvl(s.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                s.replaced_date is null
                and s.nullified_date is null
                and nvl(sn.substance_name_type_id, 0) <> halo.mpd_lookups.k_snt_preferred_id
                and nvl(s.suppress_coding_flag, 0) = 0
                and map.mpd_substance_id is null
        ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_substance_id = src.mpd_substance_id,
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                 'Substance Stage 3: Coding by Substance Name...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 4.1: Match the reported Substance name (G.k.2.3.r.1) to a Substance Misspelling.  Go to stage 5.
        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 4.1: Coding by Substance Name Misspelling...');
        merge into map_icsr_substance_term tgt
        using (
            select /*+ ORDERED */
                map.map_icsr_substance_term_id map_icsr_substance_term_id,
                s.mpd_substance_id             mpd_substance_id,
                4.1                            stage_coded,
                row_number()
                over(partition by map.map_icsr_substance_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                         nvl(s.deprecated_flag, 0),
                         sn.substance_name_type_id,
                         nvl(sn.deprecated_flag, 0),
                         mpd_substance_name_misspelling_id,
                         s.mpd_substance_id
                )                              rn  -- Handle duplicates + Misspelling of Preferred name 1st
            from
                     map_icsr_substance_term map
                join mpd_substance_name_misspelling mis on ( ( map.reported_substance_name = mis.misspelling_name )
                                                             and ( mis.nullified_date is null ) )
                join mpd_substance_name             sn on mis.standard_name = upper(sn.substance_name)
                join mpd_substance                  s on s.mpd_substance_id = sn.mpd_substance_id
                left join vw_lk_mpd_term_type            lk on nvl(s.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                s.replaced_date is null
                and s.nullified_date is null
                and nvl(s.suppress_coding_flag, 0) = 0
                and map.mpd_substance_id is null
        ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_substance_id = src.mpd_substance_id,
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                 'Substance Stage 4.1: Coding by Substance Name Misspelling...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 4.2: Match the reported Substance name (G.k.2.3.r.1) to a Drug Misspelling.  Go to stage 5.
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_sub_via_drug_misspelling) then
            log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'Substance Stage 4.2: Coding by Substance Name Misspelling via Drug Misspelling...'
            );
            merge into map_icsr_substance_term tgt
            using (
                select /*+ ORDERED */
                    map.map_icsr_substance_term_id map_icsr_substance_term_id,
                    s.mpd_substance_id             mpd_substance_id,
                    4.2                            stage_coded,
                    row_number()
                    over(partition by map.map_icsr_substance_term_id
                         order by
                             nvl(lk.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id) desc, --NVL(S.TERM_TYPE_ID, 3) DESC,
                             nvl(s.deprecated_flag, 0),
                             sn.substance_name_type_id,
                             nvl(sn.deprecated_flag, 0),
                             mpd_pi_misspelling_id,
                             s.mpd_substance_id
                    )                              rn  -- Handle duplicates + Misspelling of Preferred name 1st
                from
                         map_icsr_substance_term map
                    join mpd_pi_misspelling  mis on ( ( map.reported_substance_name = mis.misspelling_name )
                                                     and ( mis.nullified_date is null ) )
                    join mpd_substance_name  sn on mis.standard_name = upper(sn.substance_name)
                    join mpd_substance       s on s.mpd_substance_id = sn.mpd_substance_id
                    left join vw_lk_mpd_term_type lk on nvl(s.term_type_id,
                                                            halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                where
                    s.replaced_date is null
                    and s.nullified_date is null
                    and nvl(s.suppress_coding_flag, 0) = 0
                    and map.mpd_substance_id is null
            ) src on ( ( src.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_substance_id = src.mpd_substance_id,
                tgt.stage_coded = src.stage_coded,
                tgt.modified_date = current_timestamp;

            v_count := sql%rowcount;
            log_info('CODE_MAP_ICSR_SUBSTANCE_BULK',
                     'Substance Stage 4.2: Coding by Substance Name Misspelling via Drug Misspelling...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

        log_debug('CODE_MAP_ICSR_SUBSTANCE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_ICSR_SUBSTANCE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_icsr_substance_bulk;

    procedure code_map_reported_term_bulk is
        v_count number;
      --v_WHODD_Version   GOM_E2BR3_G_K.WHODRUG_VERSION%TYPE;
    begin
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'BEGIN');

      -- Uncode all Drug Maps (done at higher level)

      -- ****************************** STAGE 1:  PhPID ******************************

      -- Stage 1.1: If a PHP HALO_CODE is specified in G.k.2.1.2, link to specific PI record by HALO_CODE PHP* directly.  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 1.1: Coding by HALO_CODE as PhPID...');
        merge into map_reported_term tgt
        using (
         -- Check by Halo Code PP directly
         -- Need to join on MP + PI to verify current and not suppressed
            select /*+ ORDERED FULL(M) FULL(PI) */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.hidden_flag, 0)
                ) rn  -- Handle duplicates (should never happen by HALO_CODE)
            from
                     map_reported_term m
                join mpd_pi              pi on ( ( m.reported_phpid = pi.halo_code )
                                    and ( pi.nullified_date is null ) )   -- Special case:  The Pharmaceutical Products exist in the PI with their PHP codes.  Jump straight from PP to PI using direct link.
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                regexp_like ( m.reported_phpid,
                              '([A-Z][A-Z][A-Z])[0-9]+' )   -- Looks like a HALO_CODE
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and nvl(pi.suppress_coding_flag, 0) = 0
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.1,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 1.1: Coding by HALO_CODE as PhPID...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 1.2: If a PhPID is specified in G.k.2.1.2, link to specific PhPID record via HALO_CODE.  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 1.2: Coding by PhPID...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.hidden_flag, 0)
                ) rn  -- Handle duplicates
            from
                     map_reported_term m
                join mpd_mp_pp_phpid     phpid on m.reported_phpid = upper(phpid.public_phpid)  -- Needs VC indexing
                join mpd_mp_pp           pp on phpid.mpd_mp_pp_id = pp.mpd_mp_pp_id
                join mpd_mp              mp on pp.mpd_mp_id = mp.mpd_mp_id
                join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                    and ( mp.revision = gpm_mp.revision )
                                                    and ( gpm_mp.current_revision = 1 )
                                                    and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                join mpd_pi              pi on ( ( pp.halo_code = pi.halo_code )
                                    and ( pi.nullified_date is null ) )   -- Special case:  The Pharmaceutical Products exist in the PI with their PHP codes
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_pp_phpid_id
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and nvl(mp.suppress_coding_flag, 0) = 0
                and nvl(pi.suppress_coding_flag, 0) = 0
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 1.2,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 1.2: Coding by PhPID...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ****************************** STAGE 2:  MPID ******************************

      -- Stage 2.1: If a PRD HALO_CODE is specified in G.k.2.1.1, link to specific PI record by HALO_CODE directly.  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 2.1: Coding by HALO_CODE as MPID...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.hidden_flag, 0)
                ) rn  -- Handle duplicates
            from
                     map_reported_term m
                join mpd_pi              pi on ( ( m.reported_mpid = pi.halo_code )
                                    and ( pi.nullified_date is null ) )   -- Special case:  The Medicinal Products exist in the PI with their PRD codes
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                regexp_like ( m.reported_mpid,
                              '([A-Z][A-Z][A-Z])[0-9]+' )   -- Looks like a HALO_CODE
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and nvl(pi.suppress_coding_flag, 0) = 0
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 2.1,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 2.1: Coding by HALO_CODE as MPID...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 2.2: If a MPID is specified in G.k.2.1.1, link to specific MPID record via HALO_CODE.  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 2.2: Coding by MPID...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.hidden_flag, 0)
                ) rn  -- Handle duplicates
            from
                     map_reported_term m
                join mpd_mp_mpid         mpid on m.reported_mpid = upper(mpid.public_mpid)  -- Needs VC indexing
                join mpd_mp              mp on mpid.mpd_mp_id = mp.mpd_mp_id
                join mpd_pi              pi on ( ( mp.halo_code = pi.halo_code )
                                    and ( pi.nullified_date is null ) )   -- Special case:  The Medicinal Products exist in the PI with their PRD codes
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and nvl(pi.suppress_coding_flag, 0) = 0
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 2.2,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 2.2: Coding by MPID...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ****************************** STAGE 3:  MIGRATED CODING ******************************

      -- Stage 3.11: MIGRATED CODING:   SPECIFIC SUBSTANCE (by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.11: Migrated Coding of Substance Terms to Substance Term, by code to MPD_SUBSTANCE.SENDER_LOCAL_CODE...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(S) FULL(PI) */
                map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         s.nullified_date nulls first,
                         s.replaced_date nulls first,   -- Needed for old migrated terms
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(s.deprecated_flag, 0),
                         pi.name_variation_type_id desc,
                         nvl(s.deprecated_flag, 0),
                         nvl(s.suppress_coding_flag, 0),
                         s.mpd_substance_id desc
                ) rn
            from
                     map_reported_term m
                join mpd_substance       s on m.mig_coded_code = regexp_substr(s.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                         1)   -- Ignore version suffix
                join mpd_pi              pi on s.mpd_pi_id = pi.mpd_pi_id
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'S'
                and s.nullified_date is null
                and s.replaced_date is null
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id in ( halo.mpd_pi_sp.k_pi_nvt_spn_sub_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_syn_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id
                , halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id )
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.11,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.11: Migrated Coding to Substance Terms to Substance Term, by code to MPD_SUBSTANCE.SENDER_LOCAL_CODE...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.12: MIGRATED CODING:   SPECIFIC SUBSTANCE NAME (by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.12: Migrated Coding of Substance Terms to Substance Name, by code to MPD_SUBSTANCE_NAME.SENDER_LOCAL_CODE...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(SN) FULL(S) FULL(PI) */
                map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         s.nullified_date nulls first,
                         s.replaced_date nulls first,   -- Needed for old migrated terms
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(s.deprecated_flag, 0),
                         pi.name_variation_type_id desc,
                         nvl(s.deprecated_flag, 0),
                         nvl(s.suppress_coding_flag, 0),
                         s.mpd_substance_id desc
                ) rn
            from
                     map_reported_term m
                join mpd_substance_name  sn on m.mig_coded_code = regexp_substr(sn.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                               1)   -- Ignore version suffix
                join mpd_substance       s on sn.mpd_substance_id = s.mpd_substance_id
                join mpd_pi              pi on s.mpd_pi_id = pi.mpd_pi_id
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'S'
                and s.nullified_date is null
                and s.replaced_date is null
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id in ( halo.mpd_pi_sp.k_pi_nvt_spn_sub_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_syn_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id
                , halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id )
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.12,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.12: Migrated Coding to Substance Terms to Substance Name, by code to MPD_SUBSTANCE_NAME.SENDER_LOCAL_CODE...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.21: MIGRATED CODING:   SPECIFIC PRODUCT (by code) to MPD_MP.SENDER_LOCAL_CODE
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.21: Migrated Coding of Product Terms to Specific Product, by code to MPD_MP.SENDER_LOCAL_CODE...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(MP) FULL(PI) */
                map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         mp.revision desc,
                         mp.mpd_mp_id desc,   -- Needed for old migrated terms
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn
            from
                     map_reported_term m
                join mpd_mp              mp on m.mig_coded_code = regexp_substr(mp.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                   1)   -- Ignore version suffix
                join mpd_pi              pi on ( ( mp.halo_code = pi.halo_code )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'P'
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.21,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.2: Migrated Coding to Product Terms to Specific Product, by code to MPD_MP.SENDER_LOCAL_CODE...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.22: MIGRATED CODING:   SPECIFIC PRODUCT (by code) to MPD_MP_NAME.SENDER_LOCAL_CODE (for MHRA synonyms by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.22: Migrated Coding of Product Terms to Specific Product, by code to MPD_MP_NAME.SENDER_LOCAL_CODE...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(MP) FULL(PI) */
                map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         mp.revision desc,
                         mp.mpd_mp_id desc,
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn
            from
                     map_reported_term m
                join mpd_mp_name         mpn on m.mig_coded_code = regexp_substr(mpn.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1,
                'i',
                                                                         1)   -- Ignore version suffix
                join mpd_mp              mp on mpn.mpd_mp_id = mp.mpd_mp_id
                join mpd_pi              pi on ( ( mp.halo_code = pi.halo_code )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'P'
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.22,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.22: Migrated Coding to Product Terms to Specific Product, by code to MPD_MP_NAME.SENDER_LOCAL_CODE...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.3: MIGRATED CODING:   MP GROUP / FAMILY / PBGs (by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.3 Migrated Coding of PBGs to Product Groups, by code...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(PI) */
                m.map_reported_term_id,
                m.reported_drug_name,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         pi.nullified_date nulls first,
                         pi.mpd_pi_id desc,
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn
            from
                     map_reported_term m
                join mpd_mp_group        g on m.mig_coded_code = regexp_substr(g.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                        1)   -- Ignore version suffix
                join mpd_pi              pi on ( ( g.halo_code = pi.halo_code )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'B'
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_grp_pgr_id
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.3,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.3: Migrated Coding of PBGs to Product Groups, by code...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.4: MIGRATED CODING:   SCI ING GROUP / NPCGs (by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.4 Migrated Coding of NPCGs to Unspecific Terms, by code...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(PI) */
                m.map_reported_term_id,
                m.reported_drug_name,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         pi.nullified_date nulls first,
                         pi.mpd_pi_id desc,
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn
            from
                     map_reported_term m
                join mpd_sci_ing_grp     g on m.mig_coded_code = regexp_substr(g.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                           1)   -- Ignore version suffix
                join gom_process_master  gpm_g on ( ( g.master_id = gpm_g.master_id )
                                                   and ( g.revision = gpm_g.revision )
                                                   and ( nvl(gpm_g.master_deactivated, 0) = 0 ) )
                join mpd_pi              pi on ( ( g.mpd_pi_id = pi.mpd_pi_id )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'N'
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_spn_sig_id
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.4,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.4: Migrated Coding of NPCGs to Unspecific Terms, by code...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.5: MIGRATED CODING:   UNSPECIFIC TERMS (by code)
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.5: Migrated Coding of Unspecified Terms to Unspecific Term, by code...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(PI) */
                m.map_reported_term_id,
                m.reported_drug_name,
                pi.mpd_pi_id,
                row_number()
                over(partition by map_reported_term_id
                     order by
                         pi.nullified_date nulls first,
                         pi.mpd_pi_id desc,
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn
            from
                     map_reported_term m
                join mpd_pi              pi on m.mig_coded_code = regexp_substr(pi.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i'
                ,
                                                                   1)   -- Ignore version suffix
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    m.mig_coded_level = 'U'
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
                and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_unspecific_id
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.5,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.5: Migrated Coding to Unspecified Terms to Unspecific Term, by code...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 3.6: MIGRATED CODING:   Migrated coding by Name
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 3.6: Migrated coding by Name (migration-coding fallback)...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED FULL(M) FULL(PI) */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         pi.name_variation_type_id desc,
                         nvl(lk.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0),
                         length(product_name_variation_display)
                ) rn  -- Handle duplicates
            from
                     map_reported_term m
                join mpd_pi              pi on ( ( m.reported_drug_name = upper(pi.product_name_variation_display) )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id,
                                                        halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            where
                    decode(pi.name_variation_type_id,   -- TODO: Replace this mapping with a list
                           halo.mpd_pi_sp.k_pi_nvt_unspecific_id,
                           'U',
                           halo.mpd_pi_sp.k_pi_nvt_unknown_id,
                           'U',
                           halo.mpd_pi_sp.k_pi_nvt_spn_sub_id,
                           'S',
                           halo.mpd_pi_sp.k_pi_nvt_spn_sub_syn_id,
                           'S',
                           halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id,
                           'S',
                           halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id,
                           'S',
                           halo.mpd_pi_sp.k_pi_nvt_spn_sig_id,
                           'N',
                           halo.mpd_pi_sp.k_pi_nvt_spn_ing_id,
                           'P',
                           halo.mpd_pi_sp.k_pi_nvt_spn_ing_str_id,
                           'P',
                           halo.mpd_pi_sp.k_pi_nvt_spn_ing_phf_id,
                           'P',
                           halo.mpd_pi_sp.k_pi_nvt_spn_ing_str_phf_id,
                           'P',
                             --HALO.MPD_PI_SP.k_PI_NVT_SP_USER_DEFINED_ID, '*',
                           halo.mpd_pi_sp.k_pi_nvt_grp_pgr_id,
                           'B',
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_ID, 'P',            -- TODO Mapping to new list
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_STR_ID, 'P',        -- TODO Mapping to new list
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_PHF_ID, 'P',        -- TODO Mapping to new list
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_STR_PHF_ID, 'P',    -- TODO Mapping to new list
                             --HALO.MPD_PI_SP.k_PI_NVT_AUTH_NUMS_ID, '*',
                           halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id,
                           'P',
                           halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_pp_phpid_id,
                           'P',
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_DEV_GENERIC_NAME_ID, '*',
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_DEV_FULL_NAME_ID, '*',
                             --HALO.MPD_PI_SP.k_PI_NVT_PR_DEV_DEVID_ID, '*',
                             --HALO.MPD_PI_SP.K_PI_NVT_PR_USER_DEFINED_ID, '*',
                           '*') = nvl(m.mig_coded_level, '*')
                and m.mig_coded_level is not null
                and m.mpd_pi_id is null
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 3.6,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 3.6: Migrated coding by Name (migration-coding fallback)...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ****************************** MAIN CODING PASS 1/4 - DIRECT MP LOOKUP USING DRUG NAME + NEW EU FIELDS - HLP-4458: New EU extension fields ******************************

      -- ****************************** STAGE 4:  DIRECT MEDICINAL PRODUCT LOOKUP ******************************

      -- Direct MP lookup using EU Name Part fields added for DKMA
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_direct_using_eu_name_part_fields) then

         -- ===================== Specific MP via Presentation Name + Strength + Pharm Form =====================

         -- Stage 4.11: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.11: Coding directly to MP by Drug Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )   -- Allow nullified Pharm Form in Sci. Code.
                            join mpd_mp              mp on ( 1 = 1 )
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id, 0) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id, 0) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name_cn, m.reported_drug_name),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(m.strength_name,
                                               get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                     -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.11: Coding directly to MP by Drug Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 4.12: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA secondary).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.12: Coding directly to MP by Drug Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(
                                icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                m.strength_name,
                                mp.strength_part,
                                '-1'
                            ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(
                                upper(lk.pharm_form_name),
                                m.pharm_form_name,
                                upper(mp.pharm_form_part),
                                '-1'
                            ))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                             )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                              -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                 -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                   -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.12: Coding directly to MP by Drug Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name + Strength  =====================

         -- Stage 4.21: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product with Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.21: Coding directly to MP by Drug Name + Strength...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                                 map_reported_term m
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name_cn, m.reported_drug_name),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(m.strength_name,
                                               icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                                                )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                               -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.21: Coding directly to MP by Drug Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 4.22: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name with Strength. - N.B. (new dedicated EU fields for DKMA secondary).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.22: Coding directly to MP by Drug Name + Strength...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                                 map_reported_term m
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(
                                icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                m.strength_name,
                                mp.strength_part,
                                '-1'
                            ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                             )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                              -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                 -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                   -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.22: Coding directly to MP by Drug Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name + Pharm Form =====================

         -- Stage 4.31: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name with Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.31: Coding directly to MP by Drug Name + Pharm Form...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name_cn, m.reported_drug_name),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                        -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                 -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                   -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.31: Coding directly to MP by Drug Name + Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 4.32: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name with Pharm Form. - N.B. (new dedicated EU fields for DKMA secondary).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.32: Coding directly to MP by Drug Name + Pharm Form...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(
                                upper(lk.pharm_form_name),
                                m.pharm_form_name,
                                upper(mp.pharm_form_part),
                                '-1'
                            ))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                             )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.32: Coding directly to MP by Drug Name + Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name  =====================

         -- Stage 4.4: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name only. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 4.41: Coding directly to MP by Drug Name...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                                 map_reported_term m
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(
                                nvl(m.reported_drug_name_cn, m.reported_drug_name),
                                m.trademark_name,
                                m.invented_name
                            )        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(m.trademark_name,
                                                                            nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                            m.invented_name)  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(m.invented_name,
                                                                           nvl(m.reported_drug_name, m.reported_drug_name_cn),
                                                                           m.trademark_name)   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(m.scientific_name)                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 ) )
                            and m.mpd_pi_id is null
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                               -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                              -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                        -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                  -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                    -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 4.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 4.4: Coding directly to MP by Drug Name...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;  -- New EU extension fields

      -- ****************************** MAIN CODING PASS 2/4 - PI LOOKUP (using constructed Product Name Variation) ******************************

      -- ****************************** STAGE 5 x 1:  DRUG NAME TO PRODUCT INDEX NAME VARIATION ******************************

      -- HLP-4458: New EU extension field
      -- Drug Name <--- Main (original) coding
      -- Trademark_Name
      -- Invented Name
      -- Drug Name CN

      -- ===================== Name + Strength + Pharm Form =====================

      -- Stage 5.11: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Drug Name, Strength and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 m.reported_drug_name
                                                                               || ' '
                                                                               || upper(nvl(m.strength_name,
                                                                                            icsr_coding_bulk.get_sci_code_str_readable
                                                                                            (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                               || ' '
                                                                               || nvl(m.pharm_form_name,
                                                                                      upper(lk.pharm_form_name))                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                       )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                             -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.11,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.11: Coding to PI by Drug Name, Strength and Pharm Form...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.12: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Drug Name, Strength and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 m.reported_drug_name
                                                                               || ' '
                                                                               || upper(nvl(
                    icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                    m.strength_name
                ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                               || ' '
                                                                               || nvl(
                    upper(lk.pharm_form_name),
                    m.pharm_form_name
                )                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                             -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.12,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.12: Coding to PI by Drug Name, Strength and Pharm Form...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name + Strength =====================

      -- Stage 5.21: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Drug Name + Strength...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                     map_reported_term m
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 m.reported_drug_name
                                                                               || ' '
                                                                               || upper(nvl(m.strength_name,
                                                                                            icsr_coding_bulk.get_sci_code_str_readable
                                                                                            (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                             )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                             -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope, 3)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.21,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.21: Coding to PI by Drug Name + Strength... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.22: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Drug Name + Strength...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                     map_reported_term m
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 m.reported_drug_name
                                                                               || ' '
                                                                               || upper(nvl(
                    icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                    m.strength_name
                ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                             -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.22,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.22: Coding to PI by Drug Name + Strength...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name + Pharm Form =====================

      -- Stage 5.31: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Drug Name and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                join mpd_pi              pi on ( pi.product_name_variation_display = m.reported_drug_name
                                                                        || ' '
                                                                        || nvl(m.pharm_form_name,
                                                                               upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                       -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                    -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.31,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.31: Coding to PI by Drug Name and Pharm Form... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.32: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Drug Name and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                join mpd_pi              pi on ( pi.product_name_variation_display = m.reported_drug_name
                                                                        || ' '
                                                                        || nvl(
                    upper(lk.pharm_form_name),
                    m.pharm_form_name
                )                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                       -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                    -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.32,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.32: Coding to PI by Drug Name and Pharm Form... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name only =====================

      -- Stage 5.4: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name. Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Drug Name...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                     map_reported_term m
         --JOIN   MPD_PI PI ON (UPPER(PI.PRODUCT_NAME_VARIATION_DISPLAY) = M.REPORTED_DRUG_NAME)  -- HLP-6225 added UPPER as reported drug name may contain a strength
                join mpd_pi              pi on ( pi.product_name_variation_display = m.reported_drug_name )  -- DL: TODO: CHECK WITH ABOVE
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                              -- Exclude Suppressed
                and m.mpd_pi_id is null
                and pi.nullified_date is null
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.4,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.4: Coding to PI by Drug Name... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- End of what would be main coding

      -- ****************************** STAGE 5 x 2:  TRADEMARK NAME TO PRODUCT INDEX NAME VARIATION ******************************
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_direct_using_eu_name_part_fields) then

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name <---
         -- Invented Name
         -- Drug Name CN

         -- ===================== Trademark Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Trademark Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.trademark_name
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Trademark Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Trademark Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.trademark_name
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Trademark Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name + Strength =====================

         -- Stage 5.21: If a Trademark name is given in G.k.2.2, link it to the PI record via a with Trademark Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Trademark Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.trademark_name
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Trademark Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Trademark Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.trademark_name
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise EU field Strength part if provided SECOND
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Trademark Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name + Pharm Form =====================

         -- Stage 5.31: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Trademark Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )    -- Allow nullified Pharm Form in Sci. Code.
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.trademark_name
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Trademark Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Trademark Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.trademark_name
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match Pharm Form from Dosage first, otherwise use new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Trademark Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name only =====================

         -- Stage 5.4: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Trademark Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.trademark_name )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(pi.term_type_id,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(m.term_type_id,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Trademark Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ****************************** STAGE 5 x 3:  INVENTED NAME TO PRODUCT INDEX NAME VARIATION ******************************

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name
         -- Invented Name <---
         -- Drug Name CN

         -- ===================== Invented Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Invented Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.invented_name
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Invented Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Invented Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.invented_name
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                            -- Match Pharm Form from Dosage first, otherwise new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Invented Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name + Strength =====================

         -- Stage 5.21: If a Invented name is given in G.k.2.2, link it to the PI record via a with Invented Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Invented Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.invented_name
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Invented Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Invented Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.invented_name
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Invented Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name + Pharm Form =====================

         -- Stage 5.31: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Invented Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.invented_name
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Invented Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Invented Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.invented_name
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )   -- Match Pharm Form from Dosage first, otherwsie new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Invented Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name only =====================

         -- Stage 5.4: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Invented Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.invented_name )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Invented Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- ****************************** STAGE 5 x 4:  DRUG NAME (CN) TO PRODUCT INDEX NAME VARIATION ******************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_use_reported_name_cn) then

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name
         -- Invented Name
         -- Drug Name CN <---

         -- ===================== Drug Name (CN) Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.reported_drug_name_cn
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                           -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    m.reported_drug_name_cn is not null
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.reported_drug_name_cn
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name + Strength =====================

         -- Stage 5.21: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via a with Drug Name (CN) Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Drug Name (CN) Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.reported_drug_name_cn
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Drug Name (CN) Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Drug Name (CN)  name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Drug Name (CN) Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     m.reported_drug_name_cn
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Drug Name (CN) Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name + Pharm Form =====================

         -- Stage 5.31: If a Drug Name (CN)  name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Drug Name (CN) Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.reported_drug_name_cn
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Drug Name (CN) Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Drug Name (CN)  name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Drug Name (CN) Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = m.reported_drug_name_cn
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Drug Name (CN) Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name only =====================

         -- Stage 5.4: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Drug Name (CN) Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                         map_reported_term m
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) = m.reported_drug_name_cn )   -- HLP-6225 added UPPER as reported drug name cn may contain a strength
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Drug Name (CN) Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;   -- Use G.k.2.2 Reported Name Chinese?

      -- ========================================== AGAIN WITH MISSPELLINGS (HLP-4222: Hybrid Misspellings for DKMA desperation) ==========================================

      -- ****************************** STAGE 6:  DIRECT MEDICINAL PRODUCT LOOKUP VIA MISSPELLING ******************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_direct_using_eu_name_part_fields) then

         -- ****************************** MAIN CODING PASS 3/4 - DIRECT MP LOOKUP USING NEW EU FIELDS via Misspelling ******************************

         -- ===================== Specific MP via Presentation Name + Strength + Pharm Form =====================

         -- Stage 6.11: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.11: Coding directly to MP by Drug Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  -- SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_str on ( ( upper(m.strength_name) = mis_str.misspelling_name )
                                                                      and ( mis_str.nullified_date is null ) )   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                            left join mpd_pi_misspelling  mis_pfp on ( ( m.pharm_form_name = mis_pfp.misspelling_name )
                                                                      and ( mis_pfp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn_cn.standard_name, m.reported_drug_name_cn, mis_drn.standard_name
                            , m.reported_drug_name, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(mis_str.standard_name,
                                               m.strength_name,
                                               icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(mis_pfp.standard_name,
                                               m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.11: Coding directly to MP by Drug Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 6.12: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Drug Name with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.12: Coding directly to MP by Drug Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                  --MP.AUTH_TYPE_ID                 AS AUTH_TYPE_ID,
                  --NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, HALO.MPD_LOOKUPS.k_TT_STANDARD_ID) AS CODING_SCOPE,                      
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,      
                  --NVL(MP.PRODUCT_TYPE_ID, HALO.MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID)      AS PRODUCT_TYPE_ID,     
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_str on ( ( upper(m.strength_name) = mis_str.misspelling_name )
                                                                      and ( mis_str.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive
                            left join mpd_pi_misspelling  mis_pfp on ( ( m.pharm_form_name = mis_pfp.misspelling_name )
                                                                      and ( mis_pfp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn.standard_name, m.reported_drug_name, mis_drn_cn.standard_name
                            , m.reported_drug_name_cn, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(mis_str.standard_name,
                                               m.strength_name,
                                               icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(mis_pfp.standard_name,
                                               m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.12: Coding directly to MP by Drug Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name + Strength =====================

         -- Stage 6.21: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product  Name with Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.21: Coding directly to MP by Drug Name and Strength...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_str on ( ( upper(m.strength_name) = mis_str.misspelling_name )
                                                                      and ( mis_str.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive  
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive 
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1
                                                                   and nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn_cn.standard_name, m.reported_drug_name_cn, mis_drn.standard_name
                            , m.reported_drug_name, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(mis_str.standard_name,
                                               m.strength_name,
                                               icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.21: Coding directly to MP by Drug Name and Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 6.22: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name and Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.22: Coding directly to MP by Drug Name and Strength...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_str on ( ( upper(m.strength_name) = mis_str.misspelling_name )
                                                                      and ( mis_str.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive 
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive 
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1
                                                                   and nvl(gpm.master_deactivated, 0) = 0 )
                                                             and ( upper(trim(gpm.master_title)) = nvl(
                                upper(nvl(m.reported_drug_name, m.reported_drug_name_cn)),
                                upper(trim(gpm.master_title))
                            ) ) )   -- Match Product Name (G.k.2.2[.CN] if provided)
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn.standard_name, m.reported_drug_name, mis_drn_cn.standard_name
                            , m.reported_drug_name_cn, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.strength_part),
                                '-1'
                            ) = upper(coalesce(mis_str.standard_name,
                                               m.strength_name,
                                               icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                                               mp.strength_part,
                                               '-1'))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Strength is case sensitive
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                              -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                       -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                 -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                   -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.22: Coding directly to MP by Drug Name and Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name + Pharm Form =====================

         -- Stage 6.31: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.31: Coding directly to MP by Drug Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc,  --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_pfp on ( ( m.pharm_form_name = mis_pfp.misspelling_name )
                                                                      and ( mis_pfp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1
                                                                   and nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn_cn.standard_name, m.reported_drug_name_cn, mis_drn.standard_name
                            , m.reported_drug_name, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(mis_pfp.standard_name,
                                               m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),  -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.31: Coding directly to MP by Drug Name and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 6.32: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.32: Coding directly to MP by Drug Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_pfp on ( ( m.pharm_form_name = mis_pfp.misspelling_name )
                                                                      and ( mis_pfp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Strength is case sensitive
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1
                                                                   and nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn.standard_name, m.reported_drug_name, mis_drn_cn.standard_name
                            , m.reported_drug_name_cn, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 )
                              and coalesce(
                                upper(mp.pharm_form_part),
                                '-1'
                            ) = upper(coalesce(mis_pfp.standard_name,
                                               m.pharm_form_name,
                                               upper(lk.pharm_form_name),
                                               upper(mp.pharm_form_part),
                                               '-1'))                 -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.32: Coding directly to MP by Drug Name and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Specific MP via Presentation Name  =====================

         -- Stage 6.4: If a Drug name is given in G.k.2.2, link it to the PI record via a Specific Medicinal/Pharma Product Name only.  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.4: Coding directly to MP by Drug Name only...');
            merge into map_reported_term tgt
            using (
                select
               -- Get the MPD_PI_ID from the preferred group
                    src2.map_reported_term_id,
                    min(src2.mpd_pi_id) keep(dense_rank first order by src2.coding_scope desc, --SRC2.AUTH_TYPE_ID DESC,
                        src2.name_variation_type_id desc,
                        nvl(src2.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(src2.suppress_coding_flag, 0),
                        nvl(src2.hidden_flag, 0)) as mpd_pi_id
                from
                    (
               -- Find groups in order of preference, each of which have just one unique target MP
               -- We always code to the PI, so we need the PI code for the unique MP/PP
                        select /*+ ORDERED LEADING(M) */
                            m.map_reported_term_id                         as map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3) as coding_scope,
                            pi.name_variation_type_id                      as name_variation_type_id,
                            nvl(mp.product_type_id, 1)                     as product_type_id,
                            nvl(mp.suppress_coding_flag, 0)                as suppress_coding_flag,
                            nvl(pi.hidden_flag, 0)                         as hidden_flag,
                            max(mp.mpd_pi_id)                              as mpd_pi_id   -- Get the PI ID for this Group - But only where there's ONE
                        from
                            map_reported_term   m
                            left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                                halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code
                                                                                )
                                                                and ( lk.replaced_date is null ) )
                            left join mpd_pi_misspelling  mis_drn on ( ( m.reported_drug_name = mis_drn.misspelling_name )
                                                                      and ( mis_drn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_drn_cn on ( ( m.reported_drug_name_cn = mis_drn_cn.misspelling_name )
                                                                         and ( mis_drn_cn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_tn on ( ( m.trademark_name = mis_tn.misspelling_name )
                                                                     and ( mis_tn.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_inp on ( ( m.invented_name = mis_inp.misspelling_name )
                                                                      and ( mis_inp.nullified_date is null ) )
                            left join mpd_pi_misspelling  mis_snp on ( ( upper(m.scientific_code) = mis_snp.misspelling_name )
                                                                      and ( mis_snp.nullified_date is null ) )   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                            join mpd_mp              mp on 1 = 1
                            join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                             and ( mp.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1
                                                                   and nvl(gpm.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on mp.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                          halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                            left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                         halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                        where
                            ( ( upper(trim(gpm.master_title)) = coalesce(mis_drn_cn.standard_name, m.reported_drug_name_cn, mis_drn.standard_name
                            , m.reported_drug_name, mis_tn.standard_name,
                                                                         m.trademark_name, mis_inp.standard_name, m.invented_name)        -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                                or upper(mp.trademark_name_part) = coalesce(mis_tn.standard_name, m.trademark_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                            m.reported_drug_name_cn, mis_inp.standard_name, m.invented_name
                                                                            )  -- Match new EU field Trademark Name if provided
                                or upper(mp.invented_name_part) = coalesce(mis_inp.standard_name, m.invented_name, mis_drn.standard_name
                                , m.reported_drug_name, mis_drn_cn.standard_name,
                                                                           m.reported_drug_name_cn, mis_tn.standard_name, m.trademark_name
                                                                           )   -- Match new EU field Invented Name if provided
                                or upper(mp.scientific_name_part) = upper(coalesce(mis_snp.standard_name, m.scientific_name))                           -- Match new EU field Scientific Name if provided   -- HLP-6175: Strength is case sensitive
                                 ) )
                            and nvl(pi.product_type_id, 1) <> 20                                 -- Cant be a Device
                            and pi.name_variation_type_id in ( 180, 190 )
                            and nvl(mp.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                    halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                              halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
               -- No visibility rules yet
               --AND    (
               --          -- Basic visibility
               --          CASE WHEN (MP.AUTH_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
               --               WHEN (NVL(MP.AUTH_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
               --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
               --          END = 1
               --       )
                            and m.mpd_pi_id is null
                            and pi.nullified_date is null
                        group by
                            m.map_reported_term_id,
                            nvl(lk_tt_pi.lk_mpd_term_type_coding_scope, 3),                             -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            pi.name_variation_type_id,                                            -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.product_type_id, 1),                                           -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(mp.suppress_coding_flag, 0),                                      -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                            nvl(pi.hidden_flag, 0)                                                -- Look for a single MP in this set.  Must Group-By to Order-By, for preference rather than filter
                        having
                            count(distinct mp.mpd_pi_id) = 1                                  -- Only consider groups with a unique target PI match
                    ) src2
                group by
                    src2.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.4: Coding directly to MP by Drug Name only...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;  -- EU Extension fields

      -- ****************************** MAIN CODING PASS 4/4 - PI LOOKUP (using constructed Product Name Variation via Misspelling) ******************************

      -- ****************************** STAGE 7 x 1:  DRUG NAME TO PRODUCT INDEX NAME VARIATION ******************************

      -- HLP-4458: New EU extension field
      -- Drug Name <---
      -- Trademark_Name
      -- Invented Name
      -- Drug Name CN

      -- ===================== Name + Strength + Pharm Form =====================

      -- Stage 5.11: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Drug Name, Strength and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 nvl(mis.standard_name, m.reported_drug_name)
                                                                               || ' '
                                                                               || upper(nvl(m.strength_name,
                                                                                            icsr_coding_bulk.get_sci_code_str_readable
                                                                                            (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                               || ' '
                                                                               || nvl(m.pharm_form_name,
                                                                                      upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                       )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.11,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.11: Coding to PI by Drug Name, Strength and Pharm Form...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.12: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Drug Name, Strength and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 nvl(mis.standard_name, m.reported_drug_name)
                                                                               || ' '
                                                                               || upper(nvl(
                    icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                    m.strength_name
                ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                               || ' '
                                                                               || nvl(
                    upper(lk.pharm_form_name),
                    m.pharm_form_name
                )                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.12,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.12: Coding to PI by Drug Name, Strength and Pharm Form...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name + Strength =====================

      -- Stage 5.21: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Drug Name + Strength...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 nvl(mis.standard_name, m.reported_drug_name)
                                                                               || ' '
                                                                               || upper(nvl(m.strength_name,
                                                                                            icsr_coding_bulk.get_sci_code_str_readable
                                                                                            (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                             )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.21,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.21: Coding to PI by Drug Name + Strength... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.22: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Drug Name + Strength...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                 nvl(mis.standard_name, m.reported_drug_name)
                                                                               || ' '
                                                                               || upper(nvl(
                    icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                    m.strength_name
                ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.22,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.22: Coding to PI by Drug Name + Strength...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name + Pharm Form =====================

      -- Stage 5.31: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Drug Name and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )
                join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name)
                                                                        || ' '
                                                                        || nvl(m.pharm_form_name,
                                                                               upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.31,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.31: Coding to PI by Drug Name and Pharm Form... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- Stage 5.32: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Drug Name and Pharm Form...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                    halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                    and ( lk.replaced_date is null ) )
                join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name)
                                                                        || ' '
                                                                        || nvl(
                    upper(lk.pharm_form_name),
                    m.pharm_form_name
                )                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                 )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.32,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.32: Coding to PI by Drug Name and Pharm Form... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;

      -- ===================== Name only =====================

      -- Stage 5.4: If a Drug name is given in G.k.2.2, link it to the PI record via Drug Name. Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Drug Name...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED LEADING(M) */
                m.map_reported_term_id      as map_reported_term_id,
                min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                     halo.mpd_lookups.k_tt_standard_id) desc,
                    pi.name_variation_type_id desc,
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id),
                    nvl(pi.suppress_coding_flag, 0),
                    nvl(pi.hidden_flag, 0)) as mpd_pi_id
            from
                map_reported_term   m
                left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                      and ( mis.nullified_date is null ) )
                join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name) )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet
         --AND    (
         --          -- Basic visibility
         --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
         --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
         --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
         --          END = 1
         --       )
                and m.mpd_pi_id is null
                and pi.nullified_date is null
            group by
                m.map_reported_term_id
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 5.4,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 5.4: Coding to PI by Drug Name... '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_direct_using_eu_name_part_fields) then

         -- ****************************** STAGE 5 x 2:  TRADEMARK NAME TO PRODUCT INDEX NAME VARIATION ******************************

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name <---
         -- Invented Name
         -- Drug Name CN

         -- ===================== Trademark Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Trademark Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.misspelling_name, m.trademark_name)
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Trademark Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Trademark Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.misspelling_name, m.trademark_name)
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Trademark Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name + Strength =====================

         -- Stage 5.21: If a Trademark name is given in G.k.2.2, link it to the PI record via a with Trademark Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Trademark Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.misspelling_name, m.trademark_name)
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Trademark Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Trademark Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.misspelling_name, m.trademark_name)
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise EU field Strength part if provided SECOND
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Trademark Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name + Pharm Form =====================

         -- Stage 5.31: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Trademark Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.misspelling_name, m.trademark_name)
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Trademark Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Trademark  name is given in G.k.2.2, link it to the PI record via Trademark Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Trademark Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.misspelling_name, m.trademark_name)
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match Pharm Form from Dosage first, otherwise use new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Trademark Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Trademark Name only =====================

         -- Stage 5.4: If a Trademark name is given in G.k.2.2, link it to the PI record via Trademark Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Trademark Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.trademark_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.misspelling_name, m.trademark_name) )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Trademark Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ****************************** STAGE 5 x 3:  INVENTED NAME TO PRODUCT INDEX NAME VARIATION ******************************

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name
         -- Invented Name <---
         -- Drug Name CN

         -- ===================== Invented Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Invented Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) = nvl(mis.standard_name, m.invented_name
                    )
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                            -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Invented Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Invented Name, Strength and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) = nvl(mis.standard_name, m.invented_name
                    )
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                            -- Match Pharm Form from Dosage first, otherwise new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Invented Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name + Strength =====================

         -- Stage 5.21: If a Invented name is given in G.k.2.2, link it to the PI record via a with Invented Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Invented Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.invented_name)
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Invented Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Invented Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.invented_name)
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Invented Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name + Pharm Form =====================

         -- Stage 5.31: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Invented Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.invented_name)
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Invented Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Invented  name is given in G.k.2.2, link it to the PI record via Invented Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Invented Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.invented_name)
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match Pharm Form from Dosage first, otherwsie new EU field Pharm Form part if provided SECOND 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Invented Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Invented Name only =====================

         -- Stage 5.4: If a Invented name is given in G.k.2.2, link it to the PI record via Invented Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Invented Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.invented_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.invented_name) )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Invented Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;  -- EU Extension fields

      -- ****************************** STAGE 5 x 4:  DRUG NAME (CN) TO PRODUCT INDEX NAME VARIATION ******************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_use_reported_name_cn) then

         -- HLP-4458: New EU extension field
         -- Drug Name
         -- Trademark_Name
         -- Invented Name
         -- Drug Name CN <---

         -- ===================== Drug Name (CN) Name + Strength + Pharm Form =====================

         -- Stage 5.11: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.11: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name_cn = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.reported_drug_name_cn)
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(m.pharm_form_name,
                                                                                          upper(lk.pharm_form_name))                           -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                           )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.11,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.11: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.12: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name, Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.12: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...'
            );
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name_cn = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.reported_drug_name_cn)
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match new EU field Strength part if provided FIRST, otherwise Strength from Substances   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                                                                                   || ' '
                                                                                   || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.12,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.12: Coding to PI by Drug Name (CN) Name, Strength and Pharm Form...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name + Strength =====================

         -- Stage 5.21: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via a with Drug Name (CN) Name + Strength. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.21: Coding to PI by Drug Name (CN) Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.reported_drug_name_cn)
                                                                                   || ' '
                                                                                   || upper(nvl(m.strength_name,
                                                                                                icsr_coding_bulk.get_sci_code_str_readable
                                                                                                (m.scientific_code)))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                                                                                                 )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.21,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.21: Coding to PI by Drug Name (CN) Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.22: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name with Strength. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.22: Coding to PI by Drug Name (CN) Name + Strength...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( upper(pi.product_name_variation_display) =   -- HLP-6175: Ignore Strength case for now (DKMA bad data)
                     nvl(mis.standard_name, m.reported_drug_name_cn)
                                                                                   || ' '
                                                                                   || upper(nvl(
                        icsr_coding_bulk.get_sci_code_str_readable(m.scientific_code),
                        m.strength_name
                    ))   -- Match Strength from Substances first, otherwise new EU field Strength part if provided SECOND   -- HLP-6175: Ignore Strength case for now (DKMA bad data) 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.22,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.22: Coding to PI by Drug Name (CN) Name + Strength...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name + Pharm Form =====================

         -- Stage 5.31: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.31: Coding to PI by Drug Name (CN) Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name_cn
                    )
                                                                            || ' '
                                                                            || nvl(m.pharm_form_name,
                                                                                   upper(lk.pharm_form_name))                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                                                                                    )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.31,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.31: Coding to PI by Drug Name (CN) Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 5.32: If a Drug Name (CN)  name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name and Pharm Form. - N.B. (new dedicated EU fields for DKMA second).  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.32: Coding to PI by Drug Name (CN) Name and Pharm Form...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    left join mpd_st_pharm_form   lk on ( ( regexp_substr(m.scientific_code,
                                                                        halo.icsr_coding.k_re_sci_code_phf_code_only) = lk.halo_code )
                                                        and ( lk.replaced_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name_cn
                    )
                                                                            || ' '
                                                                            || nvl(
                        upper(lk.pharm_form_name),
                        m.pharm_form_name
                    )                             -- Match new EU field Pharm Form part if provided FIRST, otherwise Pharm Form from Dosage 
                     )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.32,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.32: Coding to PI by Drug Name (CN) Name and Pharm Form... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- ===================== Drug Name (CN) Name only =====================

         -- Stage 5.4: If a Drug Name (CN) name is given in G.k.2.2, link it to the PI record via Drug Name (CN) Name. Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 5.4: Coding to PI by Drug Name (CN) Name...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED LEADING(M) */
                    m.map_reported_term_id      as map_reported_term_id,
                    min(pi.mpd_pi_id) keep(dense_rank first order by nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                                                         halo.mpd_lookups.k_tt_standard_id) desc,
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id),
                        nvl(pi.suppress_coding_flag, 0),
                        nvl(pi.hidden_flag, 0)) as mpd_pi_id
                from
                    map_reported_term   m
                    left join mpd_pi_misspelling  mis on ( ( m.reported_drug_name = mis.misspelling_name )
                                                          and ( mis.nullified_date is null ) )
                    join mpd_pi              pi on ( pi.product_name_variation_display = nvl(mis.standard_name, m.reported_drug_name_cn
                    ) )
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                        nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_device_id                                 -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) = 0                                                                  -- Exclude Suppressed
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
            --AND    (
            --          -- Basic visibility
            --          CASE WHEN (PI.TERM_TYPE_ID = HALO.MPD_LOOKUPS.k_AT_INVESTIGATIONAL_ID) AND (NVL(PI.OWNER_ORG_ID, HALO.MPD_PI_SP.k_DEFAULT_OWNER_ID) = NULL) THEN 1   -- See Development where Owner matches. TODO: Replace NULL with Owner 
            --               WHEN (NVL(PI.TERM_TYPE_ID, HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) = HALO.MPD_LOOKUPS.k_AT_AUTHORISED_ID) THEN 1                  -- Always see Authorised.
            --               ELSE 0                                                                                                               -- Otherwise you saw nothing!
            --          END = 1
            --       )
                    and m.mpd_pi_id is null
                    and pi.nullified_date is null
                group by
                    m.map_reported_term_id
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 5.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 5.4: Coding to PI by Drug Name (CN) Name... '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;  -- CODING_ICSR_DRUG_USE_REPORTED_NAME_CN

      -- ************************************ AUTHORISATION NUMBER ************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_use_auth_num) then

         -- Stage 6.1: Match the reported Auth? Number + Country combination to the Medicinal Product,
         -- Code to the Authorisation / License number record in the PI.  Stop.
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 6.1: Country + Authorization Number...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_term_id,
                    pi.mpd_pi_id,
                    row_number()
                    over(partition by m.map_reported_term_id
                         order by
                             nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id) desc,
                             nvl(pi.product_type_id,
                                 halo.mpd_pi_sp.k_product_type_medicine_id),
                             nvl(pi.suppress_coding_flag, 0)
                    ) rn   -- Handle duplicates, always prefer most-specific Name Variation Type
                from
                         map_reported_term m
                    join mpd_pi              pi on ( 1 = 1 ) -- Use join pattern below
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    pi.product_name_variation like m.reported_auth_country
                                                   || ' '
                                                   || m.reported_auth_num
                                                   || ' %'   -- Check pattern matches PI
                    and pi.nullified_date is null
                    and pi.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_auth_nums_id
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
                    and m.mpd_pi_id is null
            ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 6.1,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 6.1: Country + Authorization Number...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         ---- Stage 6.2: Match the reported Auth? Number + Country combination to the Medicinal Product,
         ---- and to the PI via the most specific Full Presentation Name (MPID record).  Stop.
         --IF (v_AUTH_COUNTRY IS NOT NULL) AND (v_AUTH_NUM IS NOT NULL) AND (v_result_PIX IS NULL) THEN
         --
         --   -- Get PI this refers to
         --   BEGIN
         --      LOG_DEBUG ('CODE_MAP_REPORTED_TERM_BULK', 'Stage #6.2/10:  Trying to code Drug by Authorisation Number v_DRUG_NAME=' || v_DRUG_NAME);
         --      SELECT MP.MPD_MP_ID
         --      INTO   v_MP_ID
         --      FROM   MPD_MP MP
         --      JOIN   GOM_PROCESS_MASTER GPM_MP ON ((MP.MASTER_ID = GPM_MP.MASTER_ID) AND (MP.REVISION = GPM_MP.REVISION))
         --      JOIN   MPD_MP_LICENSE L ON ((MP.MASTER_ID = L.MASTER_ID) AND (MP.REVISION = L.REVISION))
         --      WHERE  UPPER(L.AUTH_COUNTRY_CODE) = v_AUTH_COUNTRY
         --      AND    UPPER(L.AUTH_NUM) = v_AUTH_NUM
         --      AND    GPM_MP.CURRENT_REVISION = 1
         --      AND    NVL(GPM_MP.MASTER_DEACTIVATED, 0) = 0;
         --      
         --      v_result_PIX := GET_SPECIFIC_PI_FROM_MP (v_MP_ID);
         --      
         --      v_coded_stage := 6.2;
         --   EXCEPTION
         --      WHEN OTHERS THEN
         --         NULL;
         --   END;
         --
         --END IF;
        end if;

      -- ************************************ SCIENTIFIC PRODUCT ************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_use_scientific_product) then

         -- Stage 7.1: Match the built Scientific Product to a known Scientific Product.  Find the most-specific corresponding Product Index record
         -- Looks for matches on scientific code for Ingredient + Strength + Pharm Form for full information associated with ICSR
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 7.1:  Coding by Scientific Product (Ing + Str + PhF)...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_term_id,
                    pi.mpd_pi_id,
                    row_number()
                    over(partition by m.map_reported_term_id
                         order by
                             nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id),
                             sp.name_variation_type_id desc,
                             pi.name_variation_type_id desc,
                             nvl(pi.product_type_id,
                                 halo.mpd_pi_sp.k_product_type_medicine_id),
                             nvl(pi.suppress_coding_flag, 0)
                    ) rn   -- Code to the lowest level which matches) RN  -- Handle duplicates, always prefer most-specific Name Variation Type
                from
                         map_reported_term m
                    join mpd_sp              sp on rtrim(m.scientific_code, ';') = sp.scientific_code  -- HLP-7682 remove trailing ;
                    join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                    join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    sp.nullified_date is null
                    and lnk.nullified_date is null
                    and pi.nullified_date is null
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.mpd_pi_id is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
                    and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7682: ensure we are not getting a more specific term than the matching SP is.
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    ) is not null
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_str),
                        ';'
                    ) is not null
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_phf),
                        ';'
                    ) is not null
            ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 7.1,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 7.1: Coding by Scientific Product (Ing + Str + PhF) ......   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 7.2: Match the built Scientific Product to a known Scientific Product.  Find the most-specific corresponding Product Index record
         -- Looks for matches on scientific code for partial info of ingriedent + strength associated with ICSR
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 7.2:  Coding by Scientific Product (Ing + Str)...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_term_id,
                    pi.mpd_pi_id,
                    row_number()
                    over(partition by m.map_reported_term_id
                         order by
                             nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id),
                             sp.name_variation_type_id desc,
                             pi.name_variation_type_id desc,
                             nvl(pi.product_type_id,
                                 halo.mpd_pi_sp.k_product_type_medicine_id),
                             nvl(pi.suppress_coding_flag, 0)
                    ) rn   -- Code to the lowest level which matches) RN  -- Handle duplicates, always prefer most-specific Name Variation Type
                from
                         map_reported_term m
                    join mpd_sp              sp on rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    )
                                      || ';'
                                      || rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_str),
                        ';'
                    ) = sp.scientific_code  -- HLP-7682 remove trailing ;
                    join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                    join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
            --LEFT JOIN VW_LK_MPD_TERM_TYPE LK ON NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_UNKNOWN_ID) = LK.LK_MPD_TERM_TYPE_ID
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    sp.nullified_date is null
                    and lnk.nullified_date is null
                    and pi.nullified_date is null
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.mpd_pi_id is null
            --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= NVL(M.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
                    and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7682: ensure we are not getting a more specific term than the matching SP is.
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    ) is not null
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_str),
                        ';'
                    ) is not null
            ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 7.2,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 7.2: Coding by Scientific Product (Ing + Str) ......   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 7.3: Match the built Scientific Product to a known Scientific Product.  Find the most-specific corresponding Product Index record
         -- Looks for matches on scientific code for partial info of ingriedent + Pharm form associated with ICSR
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 7.3:  Coding by Scientific Product (Ing + PhF)...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_term_id,
                    pi.mpd_pi_id,
                    row_number()
                    over(partition by m.map_reported_term_id
                         order by
                             nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id),
                             sp.name_variation_type_id desc,
                             pi.name_variation_type_id desc,
                             nvl(pi.product_type_id,
                                 halo.mpd_pi_sp.k_product_type_medicine_id),
                             nvl(pi.suppress_coding_flag, 0)
                    ) rn   -- Code to the lowest level which matches) RN  -- Handle duplicates, always prefer most-specific Name Variation Type
                from
                         map_reported_term m
                    join mpd_sp              sp on rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    )
                                      || ';'
                                      || rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_phf),
                        ';'
                    ) = sp.scientific_code  -- HLP-7682 remove trailing ;
                    join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                    join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
            --LEFT JOIN VW_LK_MPD_TERM_TYPE LK ON NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_UNKNOWN_ID) = LK.LK_MPD_TERM_TYPE_ID
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    sp.nullified_date is null
                    and lnk.nullified_date is null
                    and pi.nullified_date is null
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.mpd_pi_id is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
                    and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7682: ensure we are not getting a more specific term than the matching SP is.
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    ) is not null
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_phf),
                        ';'
                    ) is not null
            ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 7.3,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 7.3: Coding by Scientific Product (Ing + PhF) ......   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;

         -- Stage 7.3: Match the built Scientific Product to a known Scientific Product.  Find the most-specific corresponding Product Index record
         -- Looks for matches on scientific code for partial info of ingriedent + Pharm form associated with ICSR
            log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 7.4:  Coding by Scientific Product (Ing Only)...');
            merge into map_reported_term tgt
            using (
                select /*+ ORDERED */
                    m.map_reported_term_id,
                    pi.mpd_pi_id,
                    row_number()
                    over(partition by m.map_reported_term_id
                         order by
                             nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                                 halo.mpd_lookups.k_tt_standard_id),
                             sp.name_variation_type_id desc,
                             pi.name_variation_type_id desc,
                             nvl(pi.product_type_id,
                                 halo.mpd_pi_sp.k_product_type_medicine_id),
                             nvl(pi.suppress_coding_flag, 0)
                    ) rn   -- Code to the lowest level which matches) RN  -- Handle duplicates, always prefer most-specific Name Variation Type
                from
                         map_reported_term m
                    join mpd_sp              sp on rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    ) = sp.scientific_code  -- HLP-7682 remove trailing ;
                    join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                    join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                    left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                                  halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                    left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                                 halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
                where
                    sp.nullified_date is null
                    and lnk.nullified_date is null
                    and pi.nullified_date is null
                    and nvl(pi.product_type_id,
                            halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and m.mpd_pi_id is null
                    and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                            halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                      halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
            -- No visibility rules yet
                    and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7682: ensure we are not getting a more specific term than the matching SP is.
                    and rtrim(
                        regexp_substr(m.scientific_code,
                                      halo.icsr_coding.k_re_sci_code_ing),
                        ';'
                    ) is not null
            ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                       and ( src.rn = 1 ) )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.stage_coded = 7.4,
                tgt.modified_date = current_timestamp;
               --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
            v_count := sql%rowcount;
            log_info('CODE_MAP_REPORTED_TERM_BULK',
                     'Drug Stage 7.4: Coding by Scientific Product (Ing Only) ......   '
                     || halo_db_util.format_number(v_count)
                     || ' maps coded!');
            commit;
        end if;

      -- ************************************ UNSPECIFIC ************************************

      -- Stage 8: If a Drug name is given in G.k.2.2, link it to the PI record (UNSPECIFIC TERMS).  Stop.
        log_debug('CODE_MAP_REPORTED_TERM_BULK', 'Drug Stage 8: Coding to Unspecific Terms...');
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                pi.mpd_pi_id,
                row_number()
                over(partition by m.map_reported_term_id
                     order by
                         nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                             halo.mpd_lookups.k_tt_standard_id) desc,
                         nvl(pi.product_type_id,
                             halo.mpd_pi_sp.k_product_type_medicine_id),
                         nvl(pi.suppress_coding_flag, 0)
                ) rn  -- Handle duplicates, always prefer most-specific Name Variation Type
            from
                     map_reported_term m
                join mpd_pi              pi on ( ( m.reported_drug_name = pi.product_name_variation_display )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk_tt_pi on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_tt_pi.lk_mpd_term_type_id
                left join vw_lk_mpd_term_type lk_tt_m on nvl(m.term_type_id,
                                                             halo.mpd_lookups.k_tt_unknown_id) = lk_tt_m.lk_mpd_term_type_id
            where
                    pi.name_variation_type_id <= halo.mpd_pi_sp.k_pi_nvt_unspecific_id   -- Unspecific terms
                and pi.nullified_date is null
                and nvl(pi.product_type_id,
                        halo.mpd_pi_sp.k_product_type_medicine_id) <> halo.mpd_pi_sp.k_product_type_med_with_device_id
                and nvl(pi.suppress_coding_flag, 0) = 0
                and nvl(lk_tt_pi.lk_mpd_term_type_coding_scope,
                        halo.mpd_lookups.k_tt_standard_id) >= nvl(lk_tt_m.lk_mpd_term_type_coding_scope,
                                                                  halo.mpd_lookups.k_tt_standard_id)   -- Investigational reports can see both Development + Authorised products, but Authorised reports can can only see Authorised products
         -- No visibility rules yet - probably doesnt apply to Unspecific terms
                and m.mpd_pi_id is null
        ) src on ( ( src.map_reported_term_id = tgt.map_reported_term_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.stage_coded = 8,
            tgt.modified_date = current_timestamp;
            --TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP;
        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_TERM_BULK',
                 'Drug Stage 8: Coding to Unspecific Terms...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_REPORTED_TERM_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_reported_term_bulk;

    procedure lower_coding is
        v_count number;
    begin

      -- Lower the level of coding to a specific Medicinal Product if there is currently only 1 match
        log_info('LOWER_CODING', 'Stage V: Lower the level of coding to a specific Medicinal Product if there is currently only 1 match...'
        );
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                max(pi2.mpd_pi_id) mpd_pi_id
            from
                     map_reported_term m
                join mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id
                left join vw_lk_mpd_term_type lk_pi_tt on nvl(pi.term_type_id,
                                                              halo.mpd_lookups.k_tt_unknown_id) = lk_pi_tt.lk_mpd_term_type_id
                join mpd_pi_link_mp      l on m.mpd_pi_id = l.mpd_pi_id
                join mpd_mp              mp on ( l.mpd_mp_id = mp.mpd_mp_id )
                join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                 and ( mp.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi              pi2 on ( ( mp.mpd_pi_id = pi2.mpd_pi_id )
                                     and ( pi2.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk_pi2_tt on nvl(pi2.term_type_id,
                                                                   halo.mpd_lookups.k_tt_unknown_id) = lk_pi2_tt.lk_mpd_term_type_id
                                                           and pi.name_variation_type_id < halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id  -- Not already coded to the specific Product level
                                                           and pi2.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id   -- Jump to Specific MP
                                                           and nvl(pi2.product_type_id,
                                                                   halo.mpd_pi_sp.k_product_type_medicine_id) not in ( halo.mpd_pi_sp.k_product_type_device_id
                                                                   )
                                                           and nvl(pi.product_type_id,
                                                                   halo.mpd_pi_sp.k_product_type_medicine_id) = nvl(pi2.product_type_id
                                                                   ,
                                                                                                                    halo.mpd_pi_sp.k_product_type_medicine_id
                                                                                                                    )   -- Same Product Type
                                                           and nvl(pi.owner_org_id,
                                                                   halo.mpd_pi_sp.k_default_owner_id) = nvl(pi2.owner_org_id,
                                                                                                            halo.mpd_pi_sp.k_default_owner_id
                                                                                                            )   -- Same Owner
                                                           and nvl(lk_pi_tt.lk_mpd_term_type_coding_scope,
                                                                   halo.mpd_lookups.k_tt_standard_id) = nvl(lk_pi2_tt.lk_mpd_term_type_coding_scope
                                                                   ,
                                                                                                            halo.mpd_lookups.k_tt_standard_id
                                                                                                            )   -- Same Coding Scope (Term Type) 
                                                           and nvl(mp.suppress_coding_flag, 0) = 0
                                                           and nvl(pi2.suppress_coding_flag, 0) = 0
                                                           and m.mpd_pi_id is null
            group by
                m.map_reported_term_id
            having
                count(1) = 1
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.modified_date = current_timestamp
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('LOWER_CODING',
                 'Stage V: Lower the level of coding to a specific Medicinal Product if there is currently only 1 match...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps lowered!');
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

   -- Single ICSR Drug Substance KR link
    procedure code_icsr_kr_drug_sub is

        v_whodrug_version number := global_root_config.get_value_number(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA',
            p_entity_id => global_root_config.k_root_entity_id
        );
    begin
        log_debug('CODE_ICSR_KR_DRUG_SUB', 'BEGIN');

      -- Substance coding (based on direct lookup in WhoDrug tables)
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.g_k_2_3_r_1_kr_1a = v_whodrug_version,
            tgt.g_k_2_3_r_1_kr_1b = (
                select
                    cas.kr_substance_code
                from
                         whodd_c_substance sun
                    join whodd_c_link_korea_cas cas on sun.cas_number = cas.cas_num
                where
                    upper(sun.substance_name) = upper(tgt.g_k_2_3_r_1)
            )
        where
            exists (
                select
                    1
                from
                         whodd_c_substance sun
                    join whodd_c_link_korea_cas cas on sun.cas_number = cas.cas_num
                where
                    upper(sun.substance_name) = upper(g_k_2_3_r_1)
            );

        commit;
        log_debug('CODE_ICSR_KR_DRUG_SUB', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_KR_DRUG_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_kr_drug_sub;

    procedure code_icsr_substance_bulk is
        v_count number;
    begin
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'BEGIN');

      -- Bulk code Substances
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Dropping Indexes for Map ICSR Substance...');
        do_noidx_map_icsr_substance_term;
        log_info('CODE_ICSR_SUBSTANCE_BULK', 'Dropping Indexes for Map ICSR Substance...   ...done!');

      -- Generate maps for Substances
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Generating coding Maps for ICSR Substance...');
        generate_drug_sub_map_bulk;
        generate_ptpd_sub_map_bulk;
        generate_prpd_sub_map_bulk;
        log_info('CODE_ICSR_SUBSTANCE_BULK', 'Generating coding Maps for ICSR Substance...   ...done!');

      -- Make sure indexes exist
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Recreating Indexes for Map ICSR Substance...');
        do_idx_map_icsr_substance_term;
        log_info('CODE_ICSR_SUBSTANCE_BULK', 'Recreating Indexes for Map ICSR Substance...   ...done!');

      -- Apply coding maps
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Applying coding Maps for ICSR Substance...');
        apply_drug_sub_map_bulk;
        apply_ptpd_sub_map_bulk;
        apply_prpd_sub_map_bulk;
        log_info('CODE_ICSR_SUBSTANCE_BULK', 'Applying coding Maps for ICSR Substance...   ...done!');

      -- Code the maps!
        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Coding Maps for all ICSR Substances...');
        code_map_icsr_substance_bulk;
        log_info('CODE_ICSR_SUBSTANCE_BULK', 'Coding Maps for all ICSR Substances...   ...done!');

      -- ================ ICSR updates NOT SCALABLE ================

      -- ************************************************ MARTINS SINGLE DRUG NAME OVERRIDE LOCK-IN ************************************************

      -- Lock-in for Martin
      -- Should we do Substance Name Lock-In expected by Martin?   (Purely to show it in the GUI!)
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_sub_set_sub_name_or) then

         -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE, so it can be shown in the GUI
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR Drug Substance with target Substance Name Override...');
            merge into gom_e2br3_g_k_2_3_r tgt
            using (
                select  /*+ LEADING(S) FULL(S) */
                    s.id,
                    sb.substance_preferred_name
                from
                         gom_e2br3_g_k_2_3_r s
                    join map_icsr_substance_term m on s.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    join mpd_substance           sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.substance_name_override is null
                    and m.mpd_substance_id is not null
                    and sb.substance_preferred_name is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.substance_name_override = src.substance_preferred_name;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating ICSR Drug Substance with target Substance Name Override...   '
                     || halo_db_util.format_number(v_count)
                     || ' ICSR Substance records updated!');

         -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE, so it can be shown in the GUI
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR PRPD Substance with target Substance Name Override...');
            merge into gom_e2br3_d_8_r_substance tgt
            using (
                select  /*+ LEADING(S) FULL(S) */
                    s.id,
                    sb.substance_preferred_name
                from
                         gom_e2br3_d_8_r_substance s
                    join map_icsr_substance_term m on s.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    join mpd_substance           sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.substance_name_override is null
                    and m.mpd_substance_id is not null
                    and sb.substance_preferred_name is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.substance_name_override = src.substance_preferred_name;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating PRPD Drug Substance with target Substance Name Override...   '
                     || halo_db_util.format_number(v_count)
                     || ' ICSR Substance records updated!');

         -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE, so it can be shown in the GUI
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR PTPD Substance with target Substance Name Override...');
            merge into gom_e2br3_d_10_8_r_substance tgt
            using (
                select  /*+ LEADING(S) FULL(S) */
                    s.id,
                    sb.substance_preferred_name
                from
                         gom_e2br3_d_10_8_r_substance s
                    join map_icsr_substance_term m on s.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    join mpd_substance           sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.substance_name_override is null
                    and m.mpd_substance_id is not null
                    and sb.substance_preferred_name is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.substance_name_override = src.substance_preferred_name;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating PTPD Drug Substance with target Substance Name Override...   '
                     || halo_db_util.format_number(v_count)
                     || ' ICSR Substance records updated!');
        end if;

      -- ************************************************ MARTINS SINGLE MPID LOCK-IN ************************************************

      -- Lock-in for Martin
      -- Should we do SUBID Lock-In expected by Martin, and needed for DKMA?
      -- It means coding will never dynamically update to track changes in the Product Dictionary
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_sub_set_subid_or) then

         -- Update the ICSR, set the fixed SUBID (but which Source?)
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR Drug Substance with target Substance ID...');
            merge into gom_e2br3_g_k_2_3_r tgt
            using (
                select  /*+ LEADING(M) ORDERED */
                    s.id,
                    sb.halo_code
                from
                         map_icsr_substance_term m
                    join gom_e2br3_g_k_2_3_r s on m.map_icsr_substance_term_id = s.map_icsr_substance_term_id
                    join mpd_substance       sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.subid_target_override is null
                    and m.mpd_substance_id is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.subid_target_override = src.halo_code;   -- TODO: Change to a local code outbound
            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating ICSR Drug Substance with target Substance ID...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps ICSR Substance records merged!');

         -- Update the ICSR, set the fixed SUBID (but which Source?)
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR PTPD Substance with target Substance ID...');
            merge into gom_e2br3_d_8_r_substance tgt
            using (
                select  /*+ LEADING(M) ORDERED */
                    s.id,
                    sb.halo_code
                from
                         map_icsr_substance_term m
                    join gom_e2br3_d_8_r_substance s on m.map_icsr_substance_term_id = s.map_icsr_substance_term_id
                    join mpd_substance             sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.subid_target_override is null
                    and m.mpd_substance_id is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.subid_target_override = src.halo_code;   -- TODO: Change to a local code outbound
            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating ICSR PTPD Substance with target Substance ID...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps ICSR Substance records merged!');

         -- Update the ICSR, set the fixed SUBID (but which Source?)
            log_debug('CODE_ICSR_SUBSTANCE_BULK', 'Lock-In: Updating ICSR PRPD Substance with target Substance ID...');
            merge into gom_e2br3_d_10_8_r_substance tgt
            using (
                select  /*+ LEADING(M) ORDERED */
                    s.id,
                    sb.halo_code
                from
                         map_icsr_substance_term m
                    join gom_e2br3_d_10_8_r_substance s on m.map_icsr_substance_term_id = s.map_icsr_substance_term_id
                    join mpd_substance                sb on m.mpd_substance_id = sb.mpd_substance_id
                where
                    s.subid_target_override is null
                    and m.mpd_substance_id is not null
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.subid_target_override = src.halo_code;   -- TODO: Change to a local code outbound
            v_count := sql%rowcount;
            log_info('CODE_ICSR_SUBSTANCE_BULK',
                     'Lock-In: Updating ICSR PRPD Substance with target Substance ID...   '
                     || halo_db_util.format_number(v_count)
                     || ' maps ICSR Substance records merged!');
        end if;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

      -- ************************************************ KOREA-LINK ************************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_DRUG_SUB', 'Calling CODE_ICSR_KR_DRUG_SUB...');
            code_icsr_kr_drug_sub;
        else
            log_info('CODE_ICSR_DRUG_SUB', 'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_KR_DRUG_SUB');
        end if;

        log_debug('CODE_ICSR_SUBSTANCE_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_SUBSTANCE_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_substance_bulk;

    procedure code_icsr_drug_whodd_bulk is

        v_whodd_version number := global_root_config.get_value_number(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG',
            p_entity_id => global_root_config.k_root_entity_id
        );
        v_rows_affected number;
    begin

      -- 4.1 WHODD ID + Version fields for DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_BULK', 'Set the WHODD ID + Version fields in Drug...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.whodd_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid whodd_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result 
                    from
                             gom_e2br3_g_k d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who   -- 'WHODD'          -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who   -- 'WHODD'  -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.whodrug_id = src.whodd_mp_mpid,   -- Peter says its OK to overwrite the WhoDD code
            tgt.whodrug_version = v_whodd_version;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_BULK',
                 'Set the WHODD ID + Version fields in Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 4.1 WHODD ID + Version fields for PATIENT PAST DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_BULK', 'Set the WHODD ID + Version fields in Patient Past Drug...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.whodd_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid whodd_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result
                    from
                             gom_e2br3_d_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who   -- 'WHODD'          -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who   -- 'WHODD'  -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.whodrug_id = src.whodd_mp_mpid,   -- Peter says its OK to overwrite the WhoDD code
            tgt.whodrug_version = v_whodd_version;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_BULK',
                 'Set the WHODD ID + Version fields in Patient Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 4.1 WHODD ID + Version fields for PARENT PAST DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_BULK', 'Set the WHODD ID + Version fields in Parent Past Drug...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.whodd_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid whodd_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result
                    from
                             gom_e2br3_d_10_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who   -- 'WHODD'          -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who   -- 'WHODD'  -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.whodrug_id = src.whodd_mp_mpid,   -- Peter says its OK to overwrite the WhoDD code
            tgt.whodrug_version = v_whodd_version;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_BULK',
                 'Set the WHODD ID + Version fields in Parent Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end code_icsr_drug_whodd_bulk;

    procedure code_icsr_drug_whodd_kr_bulk is

        v_whodd_kr_version number := global_root_config.get_value_number(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA',
            p_entity_id => global_root_config.k_root_entity_id
        );
        v_rows_affected    number;
    begin

      -- Dedicated KR fields:
      -- G_K_2_1_KR_1B = WHODRUG ID code
      -- G_K_2_1_KR_1A = WHODRUG version

      -- 5.1 Korean coding for DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_KR_BULK', 'Set the KR Link WHODD ID + Version fields in Drug...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.kr_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid kr_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result
                    from
                             gom_e2br3_g_k d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who                   -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link   -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_2_1_kr_1b = src.kr_mp_mpid,
            tgt.g_k_2_1_kr_1a = v_whodd_kr_version
        where
            tgt.g_k_2_1_kr_1b is null;   -- Don't overwrite
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_KR_BULK',
                 'Set the KR Link WHODD ID + Version fields in Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 5.2 Korean coding for PATIENT PAST DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_KR_BULK', 'Set the KR Link WHODD ID + Version fields in Patient Past Drug...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.kr_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid kr_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result
                    from
                             gom_e2br3_d_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who                   -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link   -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.d_8_r_1_kr_1b = src.kr_mp_mpid,
            tgt.d_8_r_1_kr_1a = v_whodd_kr_version
        where
            tgt.d_8_r_1_kr_1b is null;   -- Don't overwrite
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_KR_BULK',
                 'Set the KR Link WHODD ID + Version fields in Patient Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 5.3 Korean coding for PARENT PAST DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_KR_BULK', 'Set the KR Link WHODD ID + Version fields in Parent Past Drug...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.kr_mp_mpid
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpid.public_mpid kr_mp_mpid,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpid.public_mpid
                        )                rn   -- Ensure deterministic result
                    from
                             gom_e2br3_d_10_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who                   -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link   -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.d_10_8_r_1_kr_1b = src.kr_mp_mpid,
            tgt.d_10_8_r_1_kr_1a = v_whodd_kr_version
        where
            tgt.d_10_8_r_1_kr_1b is null;   -- Don't overwrite
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_KR_BULK',
                 'Set the KR Link WHODD ID + Version fields in Parent Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end code_icsr_drug_whodd_kr_bulk;

    procedure code_icsr_drug_whodd_zh_bulk is
        v_rows_affected number;
    begin

      -- Dedicated ZH fields:
      -- G_K_2_2_CN       = Chinese translation of G.k.2.2 (OUTPUT only, never input to coding)

      -- 6.1 Korean coding for DRUG
        log_debug('CODE_ICSR_DRUG_WHODD_ZH_BULK', 'Set the Chinese Product Name Translation in Drug...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                mpid.id,
                mpid.master_id,
                mpid.revision,
                mpid.zh_mp_name
            from
                (
                    select /*+ LEADING(M) */
                        d.id,
                        d.master_id,
                        d.revision,
                        mpn.name_variation zh_mp_name,
                        row_number()
                        over(partition by d.id, d.master_id, d.revision
                             order by
                                 mp.mpd_mp_id, mpn.name_variation
                        )                  rn   -- Ensure deterministic result
                    from
                             gom_e2br3_g_k d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who  -- Products loaded from WhoDD
                        join mpd_mp_name       mpn on mp.mpd_mp_id = mpn.mpd_mp_id
                                                and mpn.language_code = 'ZH'
                    where
                        nvl(mp.suppress_coding_flag, 0) = 0
                ) mpid
            where
                rn = 1
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_2_2_cn = src.zh_mp_name   -- Set specific Drug Name in Chinese field
        where
            tgt.g_k_2_2_cn is null;   -- Don't overwrite
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_WHODD_ZH_BULK',
                 'Set the Chinese Product Name Translation in Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end code_icsr_drug_whodd_zh_bulk;

    procedure move_specific_halo_code_refs is
        v_rows_affected number;
    begin
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'BEGIN');

      -- Clean (PRD|PHP|SUB|PGR|SIG|LIC|UNS) HALO codes from Drug Name fields, moving them into either MPID_TARGET_OVERRIDE or MPID_TARGET_OVERRIDE

      -- DRUG: Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE to MPID/PhPID field
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE to MPID/PhPID field...'
        );
        update gom_e2br3_g_k tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)(PHP[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' );   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE to MPID/PhPID field...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- DRUG: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE 
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...'
        );
        update gom_e2br3_g_k tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2);   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- PTPD: Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field...'
        );
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)(PHP[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' );   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- PTPD: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...'
        );
        update gom_e2br3_d_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2);   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- PRPD: Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)(PHP[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' );   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- PRPD: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...'
        );
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2);   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
        v_rows_affected := sql%rowcount;
        commit;
        log_info('MOVE_SPECIFIC_HALO_CODE_REFS',
                 'Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
        log_debug('MOVE_SPECIFIC_HALO_CODE_REFS', 'END');
    end move_specific_halo_code_refs;

    procedure code_icsr_drug_bulk is
        k_blinded_terms_regexp varchar2(2000 char);
        v_rows_affected        number;
    begin
        log_debug('CODE_ICSR_DRUG_BULK', 'BEGIN');

      -- First move any specific HALO_CODE refs from the name field, to the dedicated MPID and PhPID fields
        move_specific_halo_code_refs;

      -- Map-based coding

      -- Generate maps from ICSR Drugs
        log_info('CODE_ICSR_DRUG_BULK', 'Dropping Indexes for ICSR Drugs...');
        do_noidx_reported_term;
        log_info('CODE_ICSR_DRUG_BULK', 'Generating Coding Maps for ICSR Drugs...');
        generate_drug_map_bulk;
        log_info('CODE_ICSR_DRUG_BULK', 'Generating Coding Maps for ICSR Patient Past Drugs...');
        generate_patient_drug_map_bulk;
        log_info('CODE_ICSR_DRUG_BULK', 'Generating Coding Maps for ICSR Parent Past Drugs...');
        generate_parent_drug_map_bulk;
        log_info('CODE_ICSR_DRUG_BULK', 'Recreating Indexes for ICSR Drugs...');
        do_idx_map_reported_term;

      -- Apply the Maps to the ICSR Drugs
        log_info('CODE_ICSR_DRUG_BULK', 'Applying Coding Maps to ICSR Drugs...');
        apply_drug_map_bulk;
        log_info('CODE_ICSR_DRUG_BULK', 'Applying Coding Maps to ICSR Patient Past Drugs...');
        apply_patient_drug_map_bulk;
        log_info('CODE_ICSR_DRUG_BULK', 'Applying Coding Maps to ICSR Parent Past Drugs...');
        apply_parent_drug_map_bulk;

      -- Code the Maps
        log_info('CODE_ICSR_DRUG_BULK', 'Coding Maps for ICSR Drugs...');
        code_map_reported_term_bulk;

      -- Lower the coding
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_lower) then
            log_info('CODE_ICSR_DRUG_BULK', 'Lowering Coding level for ICSR Drugs...');
            lower_coding;
        end if;

      -- ================ ICSR updates NOT SCALABLE ================

      -- ICSR specific updates - these should be avoided at all costs, as they break the design and purpose of the decoupled map-coding

      -- ************************************************ BLINDED DERIVED FLAG ************************************************

        k_blinded_terms_regexp := get_coding_preference(p_key => halo.icsr_coding.k_coding_icsr_drug_blinded_terms);

      -- 1. DRUG only:  Set the Blinded Derived flag
        log_debug('CODE_ICSR_DRUG_BULK', 'Set the Blinded Derived flag...');
        update gom_e2br3_g_k d
        set
            d.blinded_derived_flag =
                case
                    when regexp_count(
                        coalesce(drug_name_override, g_k_2_2),
                        k_blinded_terms_regexp
                    ) > 0 then
                        1
                    else
                        0
                end
        where
            d.g_k_2_5 is null;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_BULK',
                 'Set the Blinded Derived flag...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- ************************************************ ADDITIONAL MONITORING FLAG ************************************************

      -- 2.1 DRUG:  Set the Additional Monitoring flag
        log_debug('CODE_ICSR_DRUG_BULK', 'Set the Additional Monitoring flag in Drug...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                m.map_reported_term_id,
                count(1)
            from
                     map_reported_term m
                join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                  and pi.nullified_date is null
                join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                         and l.nullified_date is null
                join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                  and mp.revision = gpm_mp.revision
                                                  and nvl(gpm_mp.master_deactivated, 0) = 0
            where
                mp.additional_monitoring = 1
            group by
                m.map_reported_term_id
            having
                count(1) >= 1
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.black_triangle_flag = 1;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_BULK',
                 'Set the Additional Monitoring flag in Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 2.2 PATIENT PAST DRUG:  Set the Additional Monitoring flag
        log_debug('CODE_ICSR_DRUG_BULK', 'Set the Additional Monitoring flag in Patient Past Drug...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                m.map_reported_term_id,
                count(1)
            from
                     map_reported_term m
                join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                  and pi.nullified_date is null
                join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                         and l.nullified_date is null
                join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                  and mp.revision = gpm_mp.revision
                                                  and nvl(gpm_mp.master_deactivated, 0) = 0
            where
                mp.additional_monitoring = 1
            group by
                m.map_reported_term_id
            having
                count(1) >= 1
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.black_triangle_flag = 1;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_BULK',
                 'Set the Additional Monitoring flag in Patient Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- 2.3 PARENT PAST DRUG:  Set the Additional Monitoring flag
        log_debug('CODE_ICSR_DRUG_BULK', 'Set the Additional Monitoring flag in Parent Past Drug...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                m.map_reported_term_id,
                count(1)
            from
                     map_reported_term m
                join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                  and pi.nullified_date is null
                join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                         and l.nullified_date is null
                join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                  and mp.revision = gpm_mp.revision
                                                  and nvl(gpm_mp.master_deactivated, 0) = 0
            where
                mp.additional_monitoring = 1
            group by
                m.map_reported_term_id
            having
                count(1) >= 1
        ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
        when matched then update
        set tgt.black_triangle_flag = 1;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_BULK',
                 'Set the Additional Monitoring flag in Parent Past Drug...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- ************************************************ MARTINS SINGLE DRUG NAME OVERRIDE LOCK-IN ************************************************

      -- 3. Lock-in for Martin:  Lock in MPID coding if the target is one unique Medicinal Product
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_set_drug_name_or) then

         -- ========== FOR DRUG

         -- Copy the MP Full Name back to the ICSR Drug, where there is a match to a single unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Drug Full Name back to the ICSR Drug, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_g_k tgt
            using (
            -- We can't use the lowered-coding PI target directly, because the lower feature is switchable.  The Drug could be coded to any level in the PI.  Just need to check if it maps to a single MP.
            -- We could go further and check if the Drug Name itself is unique, this would give more matches, but there would be no corresponding MPID or PhPID, and it causes an undue lock-in.
                select
                    m.map_reported_term_id,
                    min(upper(gpm_mp.master_title)) drug_name,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    gpm_mp.master_title is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.drug_name_override = src.drug_name
            where
                tgt.drug_name_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Drug Full Name back to the ICSR Drug, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PATIENT PAST DRUG

         -- Copy the MP Full Name back to the ICSR Drug, where there is a match to a single unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Drug Full Name back to the ICSR PTPD, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_d_8_r tgt
            using (
            -- We can't use the lowered-coding PI target directly, because the lower feature is switchable.  The Drug could be coded to any level in the PI.  Just need to check if it maps to a single MP.
            -- We could go further and check if the Drug Name itself is unique, this would give more matches, but there would be no corresponding MPID or PhPID, and it causes an undue lock-in.
                select
                    m.map_reported_term_id,
                    min(upper(gpm_mp.master_title)) drug_name,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    gpm_mp.master_title is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.drug_name_override = src.drug_name
            where
                tgt.drug_name_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Drug Full Name back to the ICSR PTPD, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PARENT PAST DRUG

         -- Copy the MP Full Name back to the ICSR Drug, where there is a match to a single unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Drug Full Name back to the ICSR PRPD, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_d_10_8_r tgt
            using (
            -- We can't use the lowered-coding PI target directly, because the lower feature is switchable.  The Drug could be coded to any level in the PI.  Just need to check if it maps to a single MP.
            -- We could go further and check if the Drug Name itself is unique, this would give more matches, but there would be no corresponding MPID or PhPID, and it causes an undue lock-in.
                select
                    m.map_reported_term_id,
                    min(upper(gpm_mp.master_title)) drug_name,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    gpm_mp.master_title is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.drug_name_override = src.drug_name
            where
                tgt.drug_name_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Drug Full Name back to the ICSR PRPD, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');
        end if;   -- End of Lock-in for Martin:  Lock in MPID coding if the target is one unique Medicinal Product

      -- ************************************************ MARTINS SINGLE MPID LOCK-IN ************************************************

      -- 3. Lock-in for Martin:  Lock in MPID coding if the target is one unique Medicinal Product
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_set_mpid_or) then

         -- ========== FOR DRUG

         -- Copy the MP ID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_g_k tgt
            using (
                select
                    m.map_reported_term_id,
                    min(mp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpid_target_override = src.halo_code
            where
                tgt.mpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PATIENT PAST DRUG

         -- Copy the MP ID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Patient Past Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_d_8_r tgt
            using (
                select
                    m.map_reported_term_id,
                    min(mp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpid_target_override = src.halo_code
            where
                tgt.mpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Patient Past Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PARENT PAST DRUG

         -- Copy the MP ID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Parent Past Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...'
            );
            merge into gom_e2br3_d_10_8_r tgt
            using (
                select
                    m.map_reported_term_id,
                    min(mp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.mpid_target_override = src.halo_code
            where
                tgt.mpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Parent Past Drug MPID (HALO CODE PRD*) back to the ICSR, where there is a match to 1 unique MP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');
        end if;   -- End of Lock-in for Martin:  Lock in MPID coding if the target is one unique Medicinal Product

      -- ************************************************ MARTINS SINGLE PHPID LOCK-IN ************************************************

      -- 3. Lock-in for Martin:  Lock in PhPID coding if the target is one unique Pharmaceutical Product
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_set_phpid_or) then

         -- ========== FOR DRUG

         -- Copy the PhP ID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Drug PhPID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...'
            );
            merge into gom_e2br3_g_k tgt
            using (
                select
                    m.map_reported_term_id,
                    min(pp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.phpid_target_override = src.halo_code
            where
                tgt.phpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Drug PhPID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PATIENT PAST DRUG

         -- Copy the PhP ID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Patient Past Drug PhPID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...'
            );
            merge into gom_e2br3_d_8_r tgt
            using (
                select
                    m.map_reported_term_id,
                    min(pp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.phpid_target_override = src.halo_code
            where
                tgt.phpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Patient Past Drug PhPID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');

         -- ========== FOR PARENT PAST DRUG

         -- Copy the PhP ID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP
            log_debug('CODE_ICSR_DRUG_BULK', 'Lock-in:  Copy the Parent Past Drug PhP ID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...'
            );
            merge into gom_e2br3_d_10_8_r tgt
            using (
                select
                    m.map_reported_term_id,
                    min(pp.halo_code) halo_code,
                    count(1)
                from
                         map_reported_term m
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                             and l.nullified_date is null
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                where
                    reported_mpid is null
                    and reported_phpid is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(mp.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_term_id
                having
                    count(1) = 1
            ) src on ( src.map_reported_term_id = tgt.map_reported_term_id )
            when matched then update
            set tgt.phpid_target_override = src.halo_code
            where
                tgt.phpid_target_override is null;

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Lock-in:  Copy the Parent Past Drug PhP ID (HALO CODE PHP*) back to the ICSR, where there is a match to 1 unique PhP...   ...'
                     || halo_db_util.format_number(v_rows_affected)
                     || ' rows merged!');
        end if;   -- End of Lock-in for Martin:  Lock in PhPID coding if the target is one unique Pharmaceutical Product

      -- ************************************************ WHODD FIELDS ************************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_via_whodd) then
            log_info('CODE_ICSR_DRUG_BULK', 'Calling CODE_ICSR_DRUG_WHODD_BULK...');
            code_icsr_drug_whodd_bulk;
        end if;

      -- ************************************************ KOREA-LINK ************************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_DRUG_BULK', 'Calling CODE_ICSR_DRUG_WHODD_KR_BULK...');
            code_icsr_drug_whodd_kr_bulk;
        end if;

      -- ************************************************ CHINESE TRANSLATIONS ************************************************

        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_via_whodd_zh) then
            log_info('CODE_ICSR_DRUG_BULK', 'Calling CODE_ICSR_DRUG_WHODD_ZH_BULK...');
            code_icsr_drug_whodd_zh_bulk;
        end if;

        log_debug('CODE_ICSR_DRUG_BULK', 'END');

      -- ************************************************ DISSOLVE AGGREGATE-LEVEL CODING TO SUBSTANCES FOR DKMA ************************************************

      -- HLP-4175: Dissolve Products into Substances for DKMA.
        if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_augment_substances) then

         -- TODO: For specific target MPs if set:  GET_CODING_PREFERENCE_BOOL (p_Key => HALO.ICSR_CODING.k_CODING_ICSR_DRUG_AUGMENT_SUBSTANCES_EVEN_FOR_MP)

         -- HLP-xxx: Delete reported Substances first
            log_debug('CODE_ICSR_DRUG_BULK', 'Deleting ICSR Substances prior to augmenting substances from Drug...');
            if get_coding_preference_bool(p_key => halo.icsr_coding.k_coding_icsr_drug_augment_substances_delete_first) then

            -- Augment the Substance table
                log_debug('CODE_ICSR_DRUG_BULK', 'Deleting Drug Substances not belonging to coded product for coded products prior to augmentation...'
                );
                delete gom_e2br3_g_k_2_3_r tgt
                where
                    not exists (
               -- Substances belonging to the coded product
                        select
                            1
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term       m on d.map_reported_term_id = m.map_reported_term_id   -- Get the coded Drug
                            join mpd_pi                  pi on m.mpd_pi_id = pi.mpd_pi_id --AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment
                            join mpd_sp_link_pi          x on pi.mpd_pi_id = x.mpd_pi_id   -- Go to Scientific Product
                            join mpd_sp_ing              i on x.mpd_sp_id = i.mpd_sp_id   -- Get the Ingredients
                            join gom_e2br3_g_k_2_3_r     s on tgt.id = s.id
                            join map_icsr_substance_term sm on s.map_icsr_substance_term_id = sm.map_icsr_substance_term_id
                                                               and sm.mpd_substance_id = i.mpd_substance_id
                        where
                                d.id = tgt.product_id
                            and d.master_id = tgt.master_id
                            and d.revision = tgt.revision
                    )
            -- Jims new DKMA version (correct)
                        and exists (
              -- Substance belongs to a coded product
                        select
                            2
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        where
                                d.id = tgt.product_id
                            and d.master_id = tgt.master_id
                            and d.revision = tgt.revision
                            and m.mpd_pi_id is not null
                    );

                v_rows_affected := sql%rowcount;
                log_info('CODE_ICSR_DRUG_BULK',
                         'Deleting Drug Substances not belonging to coded product for coded products prior to augmentation...  deleted '
                         || to_char(v_rows_affected)
                         || ' records!');
            end if;  -- Delete Substances first

         -- Augment the Substance table
            log_debug('CODE_ICSR_DRUG_BULK', 'Augmenting reported Drug Substances...');
            merge into gom_e2br3_g_k_2_3_r tgt
            using (
                select
                    os.pk,
                    nvl(os.master_id, dd.master_id)           as master_id,
                    nvl(os.revision, dd.revision)             as revision,
                    nvl(os.drug_id, dd.drug_id)               as drug_id,
                    nvl(os.halo_code, dd.halo_code)           as halo_code,
                    nvl(os.substance_name, dd.substance_name) as substance_name,
                    nvl(
                  -- Prefer Original Substance strength if consistent
                        case
                            when os.strength_val_min = os.strength_val_max then
                                os.strength_val_min
                        end,
                        case
                            when dd.strength_val_min = dd.strength_val_max then
                                dd.strength_val_min
                        end
                    )                                         as strength_val,
                    nvl(
               -- Prefer Original Substance UoM if consistent
                        case
                            when os.strength_uom_min = os.strength_uom_max then
                                os.strength_uom_min
                        end,
                        case
                            when dd.strength_uom_min = dd.strength_uom_max then
                                dd.strength_uom_min
                        end
                    )                                         as strength_uom
                from
                    (
               -- Dissolved Drug
                        select
                            null                                                                                                                                      as
                            pk,
                            d.id                                                                                                                                      as
                            drug_id,
                            d.master_id,
                            d.revision,
                            s.halo_code,
                            min(s.substance_preferred_name) keep(dense_rank first order by s.nullified_date nulls first, s.replaced_date
                            nulls first, s.mpd_substance_id) as substance_name,
                            min(i.low_amount_numer_value)                                                                                                             as
                            strength_val_min,
                            max(i.low_amount_numer_value)                                                                                                             as
                            strength_val_max,  -- Get both min+max to see if its unique.  If mixed, we cant use it.
                            min(lk_uom.lv_charval1)                                                                                                                   as
                            strength_uom_min,
                            max(lk_uom.lv_charval1)                                                                                                                   as
                            strength_uom_max               -- Get both min+max to see if its unique.  If mixed, we cant use it.
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id   -- Get the coded Drug
                            join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                                              and pi.nullified_date is null   --  AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment  -- HLP-7144: Added MPD_SP for nullification check
                            join mpd_sp_link_pi    x on pi.mpd_pi_id = x.mpd_pi_id
                                                     and x.nullified_date is null   -- Go to Scientific Product  -- HLP-7144: Added MPD_SP for nullification check
                            join mpd_sp_ing        i on x.mpd_sp_id = i.mpd_sp_id   -- Get the Ingredients
                            join mpd_sp            sp on x.mpd_sp_id = sp.mpd_sp_id
                                              and sp.nullified_date is null  -- Added MPD_SP per HLP-7144
                            join mpd_substance     s on i.mpd_substance_id = s.mpd_substance_id   -- We need to get the HALO_CODE of the coded Substances
                            left join gom_lv            lk_uom on lk_uom.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                                                       and lk_uom.lv_numval1 = i.low_amount_numer_unit_id   -- Get UoM which may be absent
                        where
                            nvl(i.ingredient_role_id,
                                halo.mpd_pi_sp.k_irt_active_id) = halo.mpd_pi_sp.k_irt_active_id
                        group by
                            d.id,
                            d.master_id,
                            d.revision,
                            s.halo_code   -- One record per Drug and distinct Substance ingredient from the coded Drug
                    ) dd
            -- Behold the genius
                    full outer join (
               -- Original Substances in ICSR
                        select
                            rs.id                                                                                                                                     as
                            pk,
                            d.id                                                                                                                                      as
                            drug_id,
                            d.master_id,
                            d.revision,
                            s.halo_code,
                            min(s.substance_preferred_name) keep(dense_rank first order by s.nullified_date nulls first, s.replaced_date
                            nulls first, s.mpd_substance_id) as substance_name,
                            min(rs.g_k_2_3_r_3a)                                                                                                                      as
                            strength_val_min,
                            max(rs.g_k_2_3_r_3a)                                                                                                                      as
                            strength_val_max,
                            min(rs.g_k_2_3_r_3b)                                                                                                                      as
                            strength_uom_min,
                            max(rs.g_k_2_3_r_3b)                                                                                                                      as
                            strength_uom_max
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term       m on d.map_reported_term_id = m.map_reported_term_id
                            join mpd_pi                  pi on m.mpd_pi_id = pi.mpd_pi_id --AND PI.NAME_VARIATION_TYPE_ID NOT IN (HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, HALO.MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment
                            join gom_e2br3_g_k_2_3_r     rs on d.id = rs.product_id   -- Get all reported Substances
                            join map_icsr_substance_term ms on rs.map_icsr_substance_term_id = ms.map_icsr_substance_term_id   -- Only those which are coded
                            join mpd_substance           s on ms.mpd_substance_id = s.mpd_substance_id   -- We need to get the HALO_CODE of the coded Substances
                        group by
                            rs.id,
                            d.id,
                            d.master_id,
                            d.revision,
                            s.halo_code  -- One record per Drug + Reported, Coded Substance
                    ) os
            -- Align on the coded Substance.
            -- If we would have matched on name, both sides would have been coded anyway, because if the dissolved drug's substance is known, then so is the reported substance.
            -- Better to join on code, so that misspellings, aliases and translations are out of the way.  This means they are the same Substance.
                     on ( ( dd.master_id = os.master_id )
                              and ( dd.revision = os.revision )
                              and ( dd.drug_id = os.drug_id )
                              and ( dd.halo_code = os.halo_code ) )
            ) src
         -- New records generated by dissolution wont have a PK from the reported Substance table
             on ( src.pk = tgt.id )
            when matched then
            -- Update existing reported Substances, with augmented info.
             update
            set tgt.substance_name_override = src.substance_name,            -- Like coding dunnit
                tgt.subid_target_override = src.halo_code,                   -- Like coding dunnit
                tgt.g_k_2_3_r_2a = strength_val,                             -- The most consistent strength value
                tgt.g_k_2_3_r_2b = strength_uom,                             -- The most consistent strength UoM
                tgt.g_k_2_3_r_1 = nvl(tgt.g_k_2_3_r_1, src.substance_name)   -- PSP: Augment the reported name as well (Only if blank, if populated, keep the value)
            when not matched then
            -- Add new dissolved Substance which doesn't seem to match with any existing one (PSP: including population of the reported name - HLP-6014)
            insert (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.product_id,
                tgt.substance_name_override,
                subid_target_override,
                g_k_2_3_r_2a,
                g_k_2_3_r_2b,
                g_k_2_3_r_1 )
            values
                ( halo.gom_e2br3_g_k_2_3_r_seq.nextval,
                  src.master_id,
                  src.revision,
                  src.drug_id,
                  src.substance_name,
                  src.halo_code,
                  src.strength_val,
                  src.strength_uom,
                  src.substance_name );

            v_rows_affected := sql%rowcount;
            commit;
            log_info('CODE_ICSR_DRUG_BULK',
                     'Augmented reported Drug Substances...  merged '
                     || to_char(v_rows_affected)
                     || ' records!');
        end if;  -- Augment Substances
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_drug_bulk;

    procedure code_icsr_drug_dosage_phf_bulk is
        v_rows_affected number;
    begin
        log_debug('CODE_ICSR_DRUG_DOSAGE_PHF_BULK', 'BEGIN');

      -- **** PHARM FORM ***

      -- Pharm Form fields:
      -- G_K_4_R_9_1            = RoA free text
      -- G_K_4_R_9_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_9_2A           = RoA Term ID Version/Date
      -- G_K_4_R_9_2B           = RoA Term ID (ICH / EDQM?)

      -- Make sure Triggers and Constraints are disabled
        do_noidx_icsr_drug_dosage;

      -- Nullify invalid CODELIST values
        log_debug('CODE_ICSR_DRUG_DOSAGE_PHF_BULK', 'Nullifying invalid Pharm Form CODELIST values...');
        update gom_e2br3_g_k_4_r tgt
        set
            tgt.g_k_4_r_9_1_codelist = null
        where
            not exists (
                select
                    1
                from
                    mpd_st_pharm_form lk
                where
                    lk.mpd_st_pharm_form_id = tgt.g_k_4_r_9_1_codelist
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_PHF_BULK',
                 'Nullifying invalid Pharm Form CODELIST values...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Augment the report if G_K_4_R_9_1_CODELIST is already valid
      -- Keep R3 reported field values
        log_debug('CODE_ICSR_DRUG_DOSAGE_PHF_BULK', 'Augment Pharm Forms for coded terms...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                d.master_id,
                d.revision,
                lk.pharm_form_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join mpd_st_pharm_form lk on g_k_4_r_9_1_codelist = lk.mpd_st_pharm_form_id   -- Match Halo PK
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1, src.pharm_form_name),      -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_9_2a = nvl(tgt.g_k_4_r_9_2a,
                                   to_char(src.version_date, 'RRRR-MM-DD')),        -- Set TermID Version/Date if coded, but don't overwrite verbatim
            tgt.g_k_4_r_9_2b = nvl(tgt.g_k_4_r_9_2b, src.sender_local_code);   -- Set TermID ICH/EDQM Code if coded, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_PHF_BULK',
                 'Augment Pharm Forms for coded terms...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Code Pharm Forms by Code (prefer EDQM)
        log_debug('CODE_ICSR_DRUG_DOSAGE_PHF_BULK', 'Code Pharm Forms by Code...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_pharm_form_id,
                    a.pharm_form_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_pharm_form_id,
                            a.pharm_form_name,
                            a.version_date,
                            upper(a.sender_local_code) sender_local_code,
                            s.sender_local_code        as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.sender_local_code)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(lk.lk_mpd_term_type_coding_scope,
                                         halo.mpd_lookups.k_tt_standard_id) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc
                            )                          rn
                        from
                            mpd_st_pharm_form   a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_pharm_form_id,
                lk.pharm_form_name,
                lk.version_date
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_9_2b) = lk.sender_local_code                                     -- Match code
            where
                d.g_k_4_r_9_2b is not null                                                             -- ICH / EDQM? Code present (needs coding)
                and upper(d.g_k_4_r_9_2b) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                   'NASK', 'OTHER' )   -- Code isnt junk
                and not exists (
            -- Existing G_K_4_R_9_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_pharm_form a
                    where
                        a.mpd_st_pharm_form_id = nvl(d.g_k_4_r_9_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1, src.pharm_form_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_9_1_codelist = nvl(src.mpd_st_pharm_form_id, tgt.g_k_4_r_9_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_9_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_9_2a
        );                           -- Set TermID Version/Date if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_PHF_BULK',
                 'Code Pharm Forms by Code...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Pharm Form fields:
      -- G_K_4_R_9_1            = RoA free text
      -- G_K_4_R_9_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_9_2A           = RoA Term ID Version/Date
      -- G_K_4_R_9_2B           = RoA Term ID (ICH / EDQM?)

      -- Code Pharm Forms by Name (prefer EDQM) if still not coded by the above step
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Code Pharm Forms by Name...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_pharm_form_id,
                    a.pharm_form_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_pharm_form_id,
                            upper(a.pharm_form_name) pharm_form_name,
                            a.version_date,
                            a.sender_local_code      sender_local_code,
                            s.sender_local_code      as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.pharm_form_name)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(lk.lk_mpd_term_type_coding_scope,
                                         halo.mpd_lookups.k_tt_standard_id) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc
                            )                        rn
                        from
                            mpd_st_pharm_form   a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_pharm_form_id,
                lk.pharm_form_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_9_1) = lk.pharm_form_name
            where
                d.g_k_4_r_9_1 is not null                                                             -- Free text is provided (needs coding)
                and upper(d.g_k_4_r_9_1) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                  'NASK', 'OTHER' )   -- Free text isnt junk
                and d.g_k_4_r_9_2b is null                                                                -- Not coded already by above step
                and not exists (
            -- Existing G_K_4_R_9_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_pharm_form a
                    where
                        a.mpd_st_pharm_form_id = nvl(d.g_k_4_r_9_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1, src.pharm_form_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_9_1_codelist = nvl(src.mpd_st_pharm_form_id, tgt.g_k_4_r_9_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_9_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_9_2a
        ),     -- Set TermID Version/Date if coded, otherwise keep verbatim
            tgt.g_k_4_r_9_2b = nvl(src.sender_local_code, tgt.g_k_4_r_9_2b);                      -- Set TermID if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_PHF_BULK',
                 'Code Pharm Forms by Name...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Reenable Indexes etc
      --DO_IDX_ICSR_DRUG_DOSAGE;
        log_debug('CODE_ICSR_DRUG_DOSAGE_PHF_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_DOSAGE_PHF_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_drug_dosage_phf_bulk;

    procedure code_icsr_drug_dosage_adm_bulk is
        v_rows_affected number;
    begin

      -- **** ADMIN ROUTES ***

      -- Admin Route fields:
      -- G_K_4_R_10_1            = RoA free text
      -- G_K_4_R_10_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_10_2A           = RoA Term ID Version/Date
      -- G_K_4_R_10_2B           = RoA Term ID (ICH / EDQM?)

      -- Make sure Triggers and Constraints are disabled
        do_noidx_icsr_drug_dosage;

      -- Nullify invalid CODELIST values
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Nullifying invalid Admin Route CODELIST values...');
        update gom_e2br3_g_k_4_r tgt
        set
            tgt.g_k_4_r_10_1_codelist = null
        where
            tgt.g_k_4_r_10_1_codelist is not null
            and not exists (
                select
                    1
                from
                    mpd_st_admin_route lk
                where
                    lk.mpd_st_admin_route_id = tgt.g_k_4_r_10_1_codelist
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Nullifying invalid Admin Route CODELIST values...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Augment the report if G_K_4_R_10_1_CODELIST is already valid
      -- Keep R3 reported field values
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Augment Admin Routes for coded terms...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                d.master_id,
                d.revision,
                lk.admin_route_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join mpd_st_admin_route lk on g_k_4_r_10_1_codelist = lk.mpd_st_admin_route_id   -- Match Halo PK
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_10_1 = nvl(tgt.g_k_4_r_10_1, src.admin_route_name),      -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_10_2a = nvl(tgt.g_k_4_r_10_2a,
                                    to_char(src.version_date, 'RRRR-MM-DD')),        -- Set TermID Version/Date if coded, but don't overwrite verbatim
            tgt.g_k_4_r_10_2b = nvl(tgt.g_k_4_r_10_2b, src.sender_local_code);   -- Set TermID ICH/EDQM Code if coded, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Augment Admin Routes for coded terms...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Code Admin Routes by Code (prefer EDQM)
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Code Admin Routes by Code');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_admin_route_id,
                    a.admin_route_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_admin_route_id,
                            a.admin_route_name,
                            a.version_date,
                            upper(a.sender_local_code) sender_local_code,
                            s.sender_local_code        as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.sender_local_code)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(
                                         nvl(lk.lk_mpd_term_type_coding_scope,
                                             halo.mpd_lookups.k_tt_standard_id),
                                         halo.mpd_lookups.k_tt_standard_id
                                     ) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc,
                                     a.mpd_st_admin_route_id
                            )                          rn
                        from
                            mpd_st_admin_route  a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_admin_route_id,
                lk.admin_route_name,
                lk.version_date
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_10_2b) = lk.sender_local_code                                    -- Match code
            where
                d.g_k_4_r_10_2b is not null                                                            -- ICH / EDQM? Code present (needs coding)
                and upper(d.g_k_4_r_10_2b) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                    'NASK', 'OTHER' )  -- Code isnt junk
                and not exists (
            -- Existing G_K_4_R_10_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_admin_route a
                    where
                        a.mpd_st_admin_route_id = nvl(d.g_k_4_r_10_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_10_1 = nvl(tgt.g_k_4_r_10_1, src.admin_route_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_10_1_codelist = nvl(src.mpd_st_admin_route_id, tgt.g_k_4_r_10_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_10_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_10_2a
        );     -- Set TermID Version/Date if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Code Admin Routes by Code...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Admin Route fields:
      -- G_K_4_R_10_1            = RoA free text
      -- G_K_4_R_10_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_10_2A           = RoA Term ID Version/Date
      -- G_K_4_R_10_2B           = RoA Term ID (ICH / EDQM?)

      -- Code Admin Routes by Name (prefer EDQM) if still not coded by the above step
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Code Admin Routes by Name');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_admin_route_id,
                    a.admin_route_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_admin_route_id,
                            upper(a.admin_route_name) admin_route_name,
                            a.version_date,
                            a.sender_local_code       sender_local_code,
                            s.sender_local_code       as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.admin_route_name)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(
                                         nvl(lk.lk_mpd_term_type_coding_scope,
                                             halo.mpd_lookups.k_tt_standard_id),
                                         halo.mpd_lookups.k_tt_standard_id
                                     ) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc
                            )                         rn
                        from
                            mpd_st_admin_route  a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_admin_route_id,
                lk.admin_route_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_10_1) = lk.admin_route_name
            where
                d.g_k_4_r_10_1 is not null                                                             -- Free text is provided (needs coding)
                and upper(d.g_k_4_r_10_1) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                   'NASK', 'OTHER' )   -- Free text isnt junk
                and d.g_k_4_r_10_2b is null                                                                -- Not coded already by above step
                and not exists (
            -- Existing G_K_4_R_10_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_admin_route a
                    where
                        a.mpd_st_admin_route_id = nvl(d.g_k_4_r_10_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_10_1 = nvl(tgt.g_k_4_r_10_1, src.admin_route_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_10_1_codelist = nvl(src.mpd_st_admin_route_id, tgt.g_k_4_r_10_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_10_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_10_2a
        ),                            -- Set TermID Version/Date if coded, otherwise keep verbatim
            tgt.g_k_4_r_10_2b = nvl(src.sender_local_code, tgt.g_k_4_r_10_2b);                       -- Set TermID if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Code Admin Routes by Name...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- **** PARENT ADMIN ROUTES ***

      -- Parent Admin Route fields:
      -- G_K_4_R_11_1            = RoA free text
      -- G_K_4_R_11_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_11_2A           = RoA Term ID Version/Date
      -- G_K_4_R_11_2B           = RoA Term ID (ICH / EDQM?)

      -- Nullify invalid CODELIST values
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Nullifying invalid Parent Admin Route CODELIST values...');
        update gom_e2br3_g_k_4_r tgt
        set
            tgt.g_k_4_r_11_1_codelist = null
        where
            tgt.g_k_4_r_11_1_codelist is not null
            and not exists (
                select
                    1
                from
                    mpd_st_admin_route lk
                where
                    lk.mpd_st_admin_route_id = tgt.g_k_4_r_11_1_codelist
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Nullifying invalid Parent Admin Route CODELIST values...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Augment the report if G_K_4_R_11_1_CODELIST is already valid
      -- Keep R3 reported field values
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Augment Parent Admin Routes for coded terms...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                d.master_id,
                d.revision,
                lk.admin_route_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join mpd_st_admin_route lk on g_k_4_r_11_1_codelist = lk.mpd_st_admin_route_id   -- Match Halo PK
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_11_1 = nvl(tgt.g_k_4_r_11_1, src.admin_route_name),      -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_11_2a = nvl(tgt.g_k_4_r_11_2a,
                                    to_char(src.version_date, 'RRRR-MM-DD')),        -- Set TermID Version/Date if coded, but don't overwrite verbatim
            tgt.g_k_4_r_11_2b = nvl(tgt.g_k_4_r_11_2b, src.sender_local_code);   -- Set TermID ICH/EDQM Code if coded, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Augment Parent Admin Routes for coded terms...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Code Parent Admin Routes by Code (prefer EDQM)
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Code Parent Admin Routes by Code');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_admin_route_id,
                    a.admin_route_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_admin_route_id,
                            a.admin_route_name,
                            a.version_date,
                            upper(a.sender_local_code) sender_local_code,
                            s.sender_local_code        as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.sender_local_code)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(
                                         nvl(lk.lk_mpd_term_type_coding_scope,
                                             halo.mpd_lookups.k_tt_standard_id),
                                         halo.mpd_lookups.k_tt_standard_id
                                     ) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc
                            )                          rn
                        from
                            mpd_st_admin_route  a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_admin_route_id,
                lk.admin_route_name,
                lk.version_date
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_11_2b) = lk.sender_local_code                                    -- Match code
            where
                d.g_k_4_r_11_2b is not null                                                            -- ICH / EDQM? Code present (needs coding)
                and upper(d.g_k_4_r_11_2b) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                    'NASK', 'OTHER' )  -- Code isnt junk
                and not exists (
            -- Existing G_K_4_R_11_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_admin_route a
                    where
                        a.mpd_st_admin_route_id = nvl(d.g_k_4_r_11_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_11_1 = nvl(tgt.g_k_4_r_11_1, src.admin_route_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_11_1_codelist = nvl(src.mpd_st_admin_route_id, tgt.g_k_4_r_11_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_11_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_11_2a
        );                            -- Set TermID Version/Date if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Code Parent Admin Routes by Code...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Parent Admin Route fields:
      -- G_K_4_R_11_1            = RoA free text
      -- G_K_4_R_11_1_CODELIST   = RoA Halo drop-down coded field (output of coding)
      -- G_K_4_R_11_2A           = RoA Term ID Version/Date
      -- G_K_4_R_11_2B           = RoA Term ID (ICH / EDQM?)

      -- Code Parent Admin Routes by Name (prefer EDQM)
      -- if code is invalid
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'Code Parent Admin Routes by Name');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            with lk as (
                select
                    a.mpd_st_admin_route_id,
                    a.admin_route_name,
                    a.version_date,
                    a.sender_local_code,
                    a.src_sender_local_code
                from
                    (
                        select
                            a.mpd_st_admin_route_id,
                            upper(a.admin_route_name) admin_route_name,
                            a.version_date,
                            a.sender_local_code       sender_local_code,
                            s.sender_local_code       as src_sender_local_code,
                            row_number()
                            over(partition by upper(a.admin_route_name)
                                 order by
                                     a.nullified_date desc nulls first,
                                     a.replaced_date desc nulls first,
                                     nvl(
                                         nvl(lk.lk_mpd_term_type_coding_scope,
                                             halo.mpd_lookups.k_tt_standard_id),
                                         halo.mpd_lookups.k_tt_standard_id
                                     ) desc,
                                     nvl(a.deprecated_flag, 0),
                                     case
                                             when s.sender_local_code = 'EDQM' then
                                                 1
                                             when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                                  and s.mpd_st_source_id is not null then
                                                 2
                                             else
                                                 3
                                     end,
                                     a.version_date desc
                            )                         rn
                        from
                            mpd_st_admin_route  a
                            left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                            left join vw_lk_mpd_term_type lk on nvl(a.term_type_id,
                                                                    halo.mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    ) a
                where
                    rn = 1
            )
            select
                d.id,
                d.master_id,
                d.revision,
                lk.mpd_st_admin_route_id,
                lk.admin_route_name,
                lk.version_date,
                lk.sender_local_code
            from
                     gom_e2br3_g_k_4_r d
                join lk on upper(d.g_k_4_r_11_1) = lk.admin_route_name
            where
                d.g_k_4_r_11_1 is not null                                                             -- Free text is provided (needs coding)
                and upper(d.g_k_4_r_11_1) not in ( 'UNK', 'UNKNOWN', 'NA', 'N/A', 'NOS',
                                                   'NASK', 'OTHER' )   -- Free text isnt junk
                and d.g_k_4_r_11_2b is null                                                                -- Not coded already by above step
                and not exists (
            -- Existing G_K_4_R_11_1_CODELIST value is invalid
                    select
                        1
                    from
                        mpd_st_admin_route a
                    where
                        a.mpd_st_admin_route_id = nvl(d.g_k_4_r_11_1_codelist, -1)
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.id = tgt.id ) )
        when matched then update
        set tgt.g_k_4_r_11_1 = nvl(tgt.g_k_4_r_11_1, src.admin_route_name),                          -- Set Term text, but don't overwrite verbatim
            tgt.g_k_4_r_11_1_codelist = nvl(src.mpd_st_admin_route_id, tgt.g_k_4_r_11_1_codelist),   -- Halo drop-down code choice if coded, otherwise keep verbatim
            tgt.g_k_4_r_11_2a = nvl(
            to_char(src.version_date, 'RRRR-MM-DD'),
            tgt.g_k_4_r_11_2a
        ),                            -- Set TermID Version/Date if coded, otherwise keep verbatim
            tgt.g_k_4_r_11_2b = nvl(src.sender_local_code, tgt.g_k_4_r_11_2b);                       -- Set TermID if coded, otherwise keep verbatim
        v_rows_affected := sql%rowcount;
        commit;
        log_info('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                 'Code Parent Admin Routes by Name...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Reenable Indexes etc
      --DO_IDX_ICSR_DRUG_DOSAGE;
        log_debug('CODE_ICSR_DRUG_DOSAGE_ADM_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_DOSAGE_ADM_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         --RAISE;   -- No need to abort coding for this - its not a dependency for anything
    end code_icsr_drug_dosage_adm_bulk;

    procedure code_icsr_bulk is
        v_count number;
    begin
        log_debug('CODE_ICSR_BULK', 'BEGIN');
        if k_do_bulk_tag_creation then

         -- Add tag for Blinded Suggested
            log_debug('CODE_ICSR_BULK', 'Adding tag for Blinded Suggested...');
            merge into gom_process_master_x_keywords tgt
            using (
                select
                    drugs.master_id,
                    'Blinded Drug suggested' keyword,
                    'TAG'                    context
                from
                    (
                        select
                            d.master_id
                        from
                            gom_e2br3_g_k d
                        where
                            d.blinded_derived_flag = 1
                        union
                        select
                            d.master_id
                        from
                            gom_e2br3_d_10_8_r d
                        where
                            d.blinded_derived_flag = 1
                        union
                        select
                            d.master_id
                        from
                            gom_e2br3_d_8_r d
                        where
                            d.blinded_derived_flag = 1
                    ) drugs
            ) src on ( ( src.master_id = tgt.master_id )
                       and ( src.keyword = tgt.keyword )
                       and ( src.context = tgt.context ) )
            when not matched then
            insert (
                tgt.id,
                tgt.master_id,
                tgt.keyword,
                tgt.context,
                tgt.modified_time,
                tgt.confidence,
                tgt.create_time )
            values
                ( halo.gom_master_keywords_seq.nextval,
                  src.master_id,
                  src.keyword,
                  src.context,
                  current_timestamp,
                  null,
                  current_timestamp )
            when matched then update
            set tgt.modified_time = current_timestamp;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_BULK',
                     'Adding tag for Blinded Suggested...   '
                     || halo_db_util.format_number(v_count)
                     || ' tags generated!');
            commit;

         -- Add tag for CAPs
            log_debug('CODE_ICSR_BULK', 'Adding tag for CAPs...');
            merge into gom_process_master_x_keywords tgt
            using (
                select /*+ ORDERED */
                    d.master_id,
                    'Centrally Authorised Product (CAP)' keyword,
                    'TAG'                                context
                from
                         gom_e2br3_g_k d
                    join map_reported_term  m on d.map_reported_term_id = m.map_reported_term_id
                    join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                    join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                    join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                        and ( mp.revision = gpm_mp.revision )
                                                        and ( gpm_mp.current_revision = 1 )
                                                        and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                    join mpd_mp_license     lic on ( ( lic.master_id = mp.master_id )
                                                 and ( lic.revision = mp.revision ) )
                where
                    lic.auth_procedure_id = 1
            ) src on ( ( src.master_id = tgt.master_id )
                       and ( src.keyword = tgt.keyword )
                       and ( src.context = tgt.context ) )
            when not matched then
            insert (
                tgt.id,
                tgt.master_id,
                tgt.keyword,
                tgt.context,
                tgt.modified_time,
                tgt.confidence,
                tgt.create_time )
            values
                ( halo.gom_master_keywords_seq.nextval,
                  src.master_id,
                  src.keyword,
                  src.context,
                  current_timestamp,
                  null,
                  current_timestamp )
            when matched then update
            set tgt.modified_time = current_timestamp;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_BULK',
                     'Adding tag for CAPs...   '
                     || halo_db_util.format_number(v_count)
                     || ' tags generated!');
            commit;

         -- Add tag for Product Type mismatch
            log_debug('CODE_ICSR_BULK', 'Adding tag for Product Type Mismatch...');
            merge into gom_process_master_x_keywords tgt
            using (
                select /*+ ORDERED */
                    d.master_id,
                    'Product Type mismatch' keyword,
                    'TAG'                   context
                from
                         gom_e2br3_g_k d
                    join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                    join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                    pi.product_type_id in (
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_UNKNOWN_ID,                      -- -0   Unknown
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_MEDICINE_ID,                     --  001 Medicinal product / Drug / Scientific Product / Substance
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_HERBAL_ID,                         --  002 Herbal remedy
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_VACCINE_ID,                        --  003 Vaccine
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_HOMEOPATHIC_ID,                    --  005 Homeopathic remedy
                     halo.mpd_lookups.k_product_type_dietary_supp_id,                   --  006 Dietary supplement
                     halo.mpd_lookups.k_product_type_radio_id,                          --  007 Radio-pharmaceutical
                     halo.mpd_lookups.k_product_type_blood_prd_id,                      --  008 Blood product
                     halo.mpd_lookups.k_product_type_diag_agent_id,                     --  009 Diagnostic agent
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_TRAD_MED_ID,                       --  010 Traditional Medicine
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_HERBAL_ID,                --  011 Medicinal product with herbal
                     halo.mpd_lookups.k_product_type_device_id,                         --  020 Devices
               --HALO.MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID,              --  021 Combined Medicinal Products + Devices
                                            halo.mpd_lookups.k_product_type_counterfeit_id,                    --  040 Counterfeits?
                                             halo.mpd_lookups.k_product_type_efag_id,                           --  050 E-Cigarettes
                                             halo.mpd_lookups.k_product_type_cosmetic_id                        --  015 Cosmetic
                                             )
            ) src on ( ( src.master_id = tgt.master_id )
                       and ( src.keyword = tgt.keyword )
                       and ( src.context = tgt.context ) )
            when not matched then
            insert (
                tgt.id,
                tgt.master_id,
                tgt.keyword,
                tgt.context,
                tgt.modified_time,
                tgt.confidence,
                tgt.create_time )
            values
                ( halo.gom_master_keywords_seq.nextval,
                  src.master_id,
                  src.keyword,
                  src.context,
                  current_timestamp,
                  null,
                  current_timestamp )
            when matched then update
            set tgt.modified_time = current_timestamp;

            v_count := sql%rowcount;
            log_info('CODE_ICSR_BULK',
                     'Adding tag for Product Type Mismatch...   '
                     || halo_db_util.format_number(v_count)
                     || ' tags generated!');
            commit;
        end if;

      -- Derive Primary Source country from Events
        log_debug('CODE_ICSR_BULK', 'Adding missing Primary Source country based on Events...');
        merge into gom_e2br3_c_2_r tgt
        using (
         -- Get country from events
            select
                p.id                      ps_id,
                max(upper(trim(e.e_i_9))) country_code
            from
                     gom_e2br3_e e
                join gom_e2br3_c_2_r p on e.master_id = p.master_id
                                          and e.revision = p.revision
                                          and p.c_2_r_5 = 1
            where
                not exists (
            -- Country in Primary Source (for regulatory purposes) is a valid ISO2 Country Code
                    select
                        1
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = 1
                        and lk.lv_charval2 = upper(trim(p.c_2_r_3))
                )
                    and not exists (
            -- Country in Primary Source (for regulatory purposes) is a valid ISO3 Country Code
                    select
                        1
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = 1
                        and lk.lv_charval3 = upper(trim(p.c_2_r_3))
                )
                    and exists (
            -- Country in event *IS* an ISO2 Country Code
                    select
                        1
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = 1
                        and lk.lv_charval2 = upper(trim(e.e_i_9))
                )
            group by
                e.master_id,
                e.revision,
                p.id
            having
                count(distinct upper(trim(e.e_i_9))) = 1
        ) src on ( src.ps_id = tgt.id )
        when matched then update
        set tgt.c_2_r_3 = src.country_code
        where
            tgt.c_2_r_3 is null;

        v_count := sql%rowcount;
        log_info('CODE_ICSR_BULK',
                 'Adding missing Primary Source country based on Events...   '
                 || halo_db_util.format_number(v_count)
                 || ' tags generated!');
        commit;

      -- Identify ICSRs
      -- unavoidable loop, if we are to use ADD/REMOVE_TAG
      -- Turn this back on if you put anything in CODE_PER_ICSR_COMMON
        if k_do_icsr_common_logic then
            for c_tenant in (
                select distinct
                    t.entity_id as tenant_id
                from
                    gom_halo_entities t
                where
                    t.nullified_date is null
                order by
                    t.entity_id
            ) loop
                log_debug('CODE_ICSR_BULK',
                          'Executing common ICSR coding for Tenant '
                          || to_char(c_tenant.tenant_id)
                          || '...');

            -- Set the Tenant context
                prohalo_root.set_halo_entity_id(c_tenant.tenant_id);

            -- Process all ICSRs in this Tenant
                for c_sr in (
                    select /*+ ORDERED */ distinct
                        c.master_id,
                        c.revision
                    from
                             gom_e2br3_c c
                        join gom_process_master gpm on ( ( c.master_id = gpm.master_id )
                                                         and ( c.revision = gpm.revision )
                                                         and ( gpm.current_revision = 1 ) )
                    where
                            c.entity_id = c_tenant.tenant_id
                        and gpm.entity_id = c_tenant.tenant_id
                    order by
                        c.master_id,
                        c.revision
                ) loop
            -- Unavoidable procedural bits, common to per ICSR coding
                    halo.icsr_coding.code_per_icsr_common(c_sr.master_id, c_sr.revision);
                end loop;

                log_info('CODE_ICSR_BULK',
                         'Executing common ICSR coding for Tenant '
                         || to_char(c_tenant.tenant_id)
                         || '...   ... done!');
            end loop;
        end if;

        log_debug('CODE_ICSR_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_bulk;

    procedure delete_unused_drug_maps is
        v_rows_affected number;
    begin
      -- Delete unused Drug Maps
        log_debug('DELETE_UNUSED_DRUG_MAPS', 'Deleting unused Drug Maps...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            )
                and not exists (
                select
                    1
                from
                    gom_e2br3_d_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            )
                and not exists (
                select
                    1
                from
                    gom_e2br3_d_10_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('DELETE_UNUSED_DRUG_MAPS',
                 'Deleting unused Drug Maps...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end delete_unused_drug_maps;

    procedure delete_unused_substance_maps is
        v_rows_affected number;
    begin
      -- Delete unused Substance Maps
        log_debug('DELETE_UNUSED_SUBSTANCE_MAPS', 'Deleting unused Substance Maps...');
        delete map_icsr_substance_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k_2_3_r d
                where
                    d.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            )
                and not exists (
                select
                    1
                from
                    gom_e2br3_d_8_r_substance d
                where
                    d.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            )
                and not exists (
                select
                    1
                from
                    gom_e2br3_d_10_8_r_substance d
                where
                    d.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('DELETE_UNUSED_SUBSTANCE_MAPS',
                 'Deleting unused Substance Maps...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end delete_unused_substance_maps;

    procedure unlink_invalid_drug_maps is
        v_rows_affected number;
    begin

      -- Unlink non-existent Drug Maps
        log_debug('UNLINK_INVALID_DRUG_MAPS', 'Unlinking unused Drug Maps in GOM_E2BR3_G_K...');
        update gom_e2br3_g_k tgt
        set
            map_reported_term_id = null
        where
            not exists (
                select
                    1
                from
                    map_reported_term m
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('UNLINK_INVALID_DRUG_MAPS',
                 'Deleting unused Drug Maps in GOM_E2BR3_G_K...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Unlink non-existent Patient Past Drug Maps
        log_debug('UNLINK_INVALID_DRUG_MAPS', 'Unlinking unused Drug Maps in GOM_E2BR3_D_8_R...');
        update gom_e2br3_d_8_r tgt
        set
            map_reported_term_id = null
        where
            not exists (
                select
                    1
                from
                    map_reported_term m
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('UNLINK_INVALID_DRUG_MAPS',
                 'Deleting unused Drug Maps in GOM_E2BR3_D_8_R...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');

      -- Unlink non-existent Parent Past Drug Maps
        log_debug('UNLINK_INVALID_DRUG_MAPS', 'Unlinking unused Drug Maps in GOM_E2BR3_D_10_8_R...');
        update gom_e2br3_d_10_8_r tgt
        set
            map_reported_term_id = null
        where
            not exists (
                select
                    1
                from
                    map_reported_term m
                where
                    m.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('UNLINK_INVALID_DRUG_MAPS',
                 'Deleting unused Drug Maps in GOM_E2BR3_D_10_8_R...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end unlink_invalid_drug_maps;

    procedure unlink_invalid_substance_maps is
        v_rows_affected number;
    begin

      -- Unlink non-existent Substance Maps
        log_debug('UNLINK_INVALID_SUBSTANCE_MAPS', 'Unlinking unused Substance Maps in GOM_E2BR3_G_K_2_3_R...');
        update gom_e2br3_g_k_2_3_r tgt
        set
            map_icsr_substance_term_id = null
        where
            not exists (
                select
                    1
                from
                    map_icsr_substance_term m
                where
                    m.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('UNLINK_INVALID_SUBSTANCE_MAPS',
                 'Deleting unused Substance Maps in GOM_E2BR3_G_K...   ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows merged!');
    end unlink_invalid_substance_maps;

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
      --v_email_log := v_email_log || 'Halo environment descriptor: ' || GLOBAL_ROOT_CONFIG.GET_VALUE (p_Parameter => 'Core config', p_Key => 'Environment Name') || chr(13) || chr(10);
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
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'ICSR Coding succeeded', v_email_log, NULL, NULL, NULL, k_SMTP_SERVER, k_SMTP_PORT);
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'ICSR Bulk Coding succeeded',
                p_text_msg => v_email_log
            );
        else
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER_ALARM, 'ICSR Coding FAILED', v_email_log, NULL, NULL, NULL, k_SMTP_SERVER, k_SMTP_PORT);
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender_alarm,
                p_subject  => 'ICSR Bulk Coding FAILED',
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

   -- Calculate the SIMHASH for the Reported Substance.  Deprecated.
    procedure do_hashing_map_substance is

        v_count        number := 0;
        v_rows_updated number := 0;
        v_end_ts       timestamp := current_timestamp + ( k_hashing_timebox_hrs / 24 );
    begin
        log_debug('DO_HASHING_MAP_SUBSTANCE', 'Calculating Simhashes for Uncoded Substance Names in Coding Maps...');
        loop
         -- Check if any need Simhashing
            select
                count(1)
            into v_count
            from
                dual
            where
                exists (
                    select
                        1
                    from
                        map_icsr_substance_term m
                    where
                        m.mpd_substance_id is null
                        and m.reported_substance_name is not null
                        and m.simhash is null
                );

            if v_count > 0 then
            -- Do hashes
                update map_icsr_substance_term tgt
                set
                    tgt.simhash = halo.hash_util.simhash(
                        p_term => tgt.reported_substance_name,
                        p_k    => 2
                    )
                where
                    tgt.mpd_substance_id is null
                    and tgt.reported_substance_name is not null
                    and tgt.simhash is null
                    and tgt.map_icsr_substance_term_id in (
                        select
                            s.map_icsr_substance_term_id
                        from
                            (
                                select
                                    dense_rank()
                                    over(
                                        order by
                                            count_instances desc
                                    ) r, t.map_icsr_substance_term_id
                                from
                                    map_icsr_substance_term t
                                where
                                    t.mpd_substance_id is null
                                    and t.reported_substance_name is not null
                                    and t.simhash is null
                            ) s
                        where
                            s.r <= 1000
                    );

                v_rows_updated := v_rows_updated + sql%rowcount;
                commit;
            else
            -- Nothing to do
                exit;
            end if;

         -- Timeout
            if current_timestamp >= v_end_ts then
                log_warn('DO_HASHING_MAP_SUBSTANCE', 'Timed out generating Simhashes for Uncoded Substance Names in Coding Maps');
                exit;
            end if;
        end loop;

        log_info('DO_HASHING_MAP_SUBSTANCE',
                 'Calculating Simhashes for Uncoded Substance Names in Coding Maps...   ...done! (Generated '
                 || halo_db_util.format_number(v_rows_updated)
                 || ' Simhashes!)');
    exception
        when others then
            log_error('DO_HASHING_MAP_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_hashing_map_substance;

   -- Calculate the SIMHASH for the Reported Drug.  Deprecated.
    procedure do_hashing_map_drug is

        v_count        number := 0;
        v_rows_updated number := 0;
        v_end_ts       timestamp := current_timestamp + ( k_hashing_timebox_hrs / 24 );
    begin
        log_debug('DO_HASHING_MAP_DRUG', 'Calculating Simhashes for Uncoded Drug Names in Coding Maps...');
        loop
         -- Check if any need Simhashing
            select
                count(1)
            into v_count
            from
                dual
            where
                exists (
                    select
                        1
                    from
                        map_reported_term m
                    where
                        nvl(m.reported_drug_name, m.reported_drug_name_cn) is not null
                        and m.mpd_pi_id is null
                        and m.reported_drug_name is not null
                        and m.simhash is null
                );

            if v_count > 0 then
            -- Do hashes
                update map_reported_term tgt
                set
                    tgt.simhash = halo.hash_util.simhash(
                        p_term => nvl(tgt.reported_drug_name, tgt.reported_drug_name_cn),
                        p_k    => 2
                    )
                where
                    nvl(tgt.reported_drug_name, tgt.reported_drug_name_cn) is not null
                    and tgt.mpd_pi_id is null
                    and tgt.reported_drug_name is not null
                    and tgt.map_reported_term_id in (
                        select
                            s.map_reported_term_id
                        from
                            (
                                select
                                    dense_rank()
                                    over(
                                        order by
                                            count_instances desc
                                    ) r, t.map_reported_term_id
                                from
                                    map_reported_term t
                                where
                                    t.mpd_pi_id is null
                                    and t.reported_drug_name is not null
                                    and t.simhash is null
                            ) s
                        where
                            s.r <= 1000
                    );

                v_rows_updated := v_rows_updated + sql%rowcount;
                commit;
            else
            -- Nothing to do
                exit;
            end if;

         -- Timeout
            if current_timestamp >= v_end_ts then
                log_warn('DO_HASHING_MAP_DRUG', 'Timed out generating Simhashes for Uncoded Drug Names in Coding Maps');
                exit;
            end if;
        end loop;

        log_info('DO_HASHING_MAP_DRUG',
                 'Calculating Simhashes for Uncoded Drug Names in Coding Maps...   ...done! (Generated '
                 || halo_db_util.format_number(v_rows_updated)
                 || ' Simhashes!)');
    exception
        when others then
            log_error('DO_HASHING_MAP_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_hashing_map_drug;

    procedure do_top_suggestions_substance_simhash is

        v_tbl_names  halo.typ_tbl_of_string;
        v_suggestion varchar2(2000 char);
        v_count      number;
        v_stop_ts    timestamp := current_timestamp + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );
    begin
        log_debug('DO_TOP_SUGGESTIONS_SUBSTANCE', 'BEGIN');

      -- Try to put MPD_SUBSTANCE +  MPD_SUBSTANCE_NAME in memory
      --HALO_DB_UTIL.MAKE_TBL_INMEMORY ('MPD_SUBSTANCE_NAME');
      --HALO_DB_UTIL.MAKE_TBL_INMEMORY ('MPD_SUBSTANCE');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MAP_ICSR_SUBSTANCE_TERM CACHE'
        );

      -- Load Substance names into memory
        log_debug('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Loading list of all Substances into a memory table......');
        select distinct
            upper(sn.substance_name) target_name
        bulk collect
        into v_tbl_names
        from
                 mpd_substance_name sn
            join mpd_substance s on sn.mpd_substance_id = s.mpd_substance_id
        where
            s.replaced_date is null
            and s.nullified_date is null
            and sn.substance_name is not null
            and nvl(s.suppress_coding_flag, 0) = 0;

        log_info('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Loading list of all Substances into a memory table...   ...done!');

      -- Substance Suggestions
        log_info('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Looking for Substance suggestions...');
        v_count := 0;

      -- Loop over ICSR substance terms
        for c_sub in (
            select
                m.map_icsr_substance_term_id,
                m.reported_substance_name
            from
                map_icsr_substance_term m
            where
                m.reported_substance_name is not null
                and m.mpd_substance_id is null
                and m.top_suggestion is null
            order by
                m.count_instances desc
        ) loop
            v_suggestion := null;
            begin
            -- Get the top hit, if over threshold
                select
                    target_name
                into v_suggestion
                from
                    (
               -- Query substance names using in-memory TABLE
                        select
                            column_value                                                         target_name,
                            utl_match.edit_distance(c_sub.reported_substance_name, column_value) edit_dist
                        from
                            table ( v_tbl_names )
                        where
                            length(column_value) between floor(k_auto_suggestion_threshold * length(c_sub.reported_substance_name)) and
                            ceil(length(c_sub.reported_substance_name) / k_auto_suggestion_threshold)   -- Reduce set by length
                        order by
                            edit_dist
                    )
                where
                        rownum = 1
                    and edit_dist >= k_auto_suggestion_threshold;

            -- Update Substance term in the map with the Top Suggestion
                update map_icsr_substance_term tgt
                set
                    tgt.top_suggestion = nvl(v_suggestion, '-')
                where
                    tgt.map_icsr_substance_term_id = c_sub.map_icsr_substance_term_id;

                commit;
                v_count := v_count + 1;

            -- Check for timeout
                if current_timestamp >= v_stop_ts then
                    log_info('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Looking for Substance suggestions...   ...stopping due to timeout!');
                    exit;
                end if;
            exception
                when no_data_found then
                    update map_icsr_substance_term tgt
                    set
                        tgt.top_suggestion = '-'
                    where
                        tgt.map_icsr_substance_term_id = c_sub.map_icsr_substance_term_id;

                    commit;
                when others then
                    log_warn('DO_TOP_SUGGESTIONS_SUBSTANCE',
                             'Unhandled exception whilst trying to find suggestions for uncoded Substance "'
                             || c_sub.reported_substance_name
                             || '": '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace());
            end;

        end loop;

        log_info('DO_TOP_SUGGESTIONS_SUBSTANCE',
                 'Looking for Substance suggestions...   Found '
                 || halo_db_util.format_number(v_count)
                 || ' suggestions.');

      -- Unload to put MPD_SUBSTANCE +  MPD_SUBSTANCE_NAME in memory
      --HALO_DB_UTIL.MAKE_TBL_NOTINMEMORY ('MPD_SUBSTANCE');
      --HALO_DB_UTIL.MAKE_TBL_NOTINMEMORY ('MPD_SUBSTANCE_NAME');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MAP_ICSR_SUBSTANCE_TERM NOCACHE'
        );
        log_debug('DO_TOP_SUGGESTIONS_SUBSTANCE', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_TOP_SUGGESTIONS_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_top_suggestions_substance_simhash;

    procedure do_top_suggestions_substance is

        v_suggestion varchar2(2000 char);
        v_count      number;
        v_stop_ts    timestamp := current_timestamp + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );
    begin

      -- Try to put MPD_PI in memory
        halo_db_util.make_tbl_inmemory('MPD_SUBSTANCE_NAME');
        halo_db_util.make_tbl_inmemory('MPD_SUBSTANCE');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MPD_SUBSTANCE_NAME CACHE'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MPD_SUBSTANCE CACHE');

      -- Loop through Tenants to avoid switching context too often
        for c_tenant in (
            select distinct
                m.entity_id
            from
                map_icsr_substance_term m
            order by
                m.entity_id
        ) loop
            log_info('DO_TOP_SUGGESTIONS_SUBSTANCE',
                     'Processing Substance suggestions for Tenant '
                     || to_char(c_tenant.entity_id)
                     || '...');

         -- Set the Tenant
            prohalo_root.set_halo_entity_id(c_tenant.entity_id);

         -- Substance Suggestions
            log_info('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Looking for Substance suggestions...');
            v_count := 0;
            for c_sub in (
                select
                    m.map_icsr_substance_term_id,
                    m.reported_substance_name
                from
                    map_icsr_substance_term m
                where
                    m.reported_substance_name is not null
                    and m.mpd_substance_id is null
                    and m.top_suggestion is null   -- Excludes those already processed which have '-'
                    and m.entity_id = c_tenant.entity_id
                order by
                    decode(m.origin,
                           halo.icsr_coding.k_origin_drug_substance,
                           1,
                           2),
                    m.count_instances desc
            ) loop
            -- Term may throw an error if it contains special characters
                begin
               -- Call common Top Suggestion in HALO.ICSR_CODING single
                    v_suggestion := halo.icsr_coding.get_top_suggestion_substance(c_sub.reported_substance_name);

               -- Save the top suggestion!
                    update map_icsr_substance_term tgt
                    set
                        tgt.top_suggestion = v_suggestion
                    where
                            tgt.map_icsr_substance_term_id = c_sub.map_icsr_substance_term_id
                        and tgt.entity_id = c_tenant.entity_id;

                    commit;
                    v_count := v_count + 1;

               -- Automatically create misspelling?
                    if upper(trim(v_suggestion)) <> upper(trim(c_sub.reported_substance_name)) then
                        halo.product_management.auto_misspelling_substance(
                            p_term        => v_suggestion,
                            p_target_term => c_sub.reported_substance_name,
                            p_org_id      => null,
                            p_user        => 'ICSR_CODING_BULK Auto'
                        );
                    else
                        log_warn('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Suspicious that this Substance term should have coded: '
                                                                 || c_sub.reported_substance_name
                                                                 || ', because the Top Suggestion has the same name!');
                    end if;

               -- Check for timeout
                    if current_timestamp >= v_stop_ts then
                        log_info('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Looking for Substance Suggestions...   ...stopping due to timeout!'
                        );
                        exit;
                    end if;
                exception
                    when no_data_found then
                        update map_icsr_substance_term tgt
                        set
                            tgt.top_suggestion = nvl(v_suggestion, '-')
                        where
                                tgt.map_icsr_substance_term_id = c_sub.map_icsr_substance_term_id
                            and tgt.entity_id = c_tenant.entity_id;

                        commit;
                    when others then
                        log_warn('DO_TOP_SUGGESTIONS_SUBSTANCE',
                                 'Unhandled exception whilst trying to find Substance Suggestions for uncoded Substance "'
                                 || c_sub.reported_substance_name
                                 || '": '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
                end;
            end loop;

            log_info('DO_TOP_SUGGESTIONS_SUBSTANCE',
                     'Looking for Substance suggestions...   Found '
                     || halo_db_util.format_number(v_count)
                     || ' suggestions.');

         -- Remove Top Suggestions for coded terms
            log_debug('DO_TOP_SUGGESTIONS_SUBSTANCE', 'Removed Top Substance Suggestions from coded Substances...');
            update map_icsr_substance_term tgt
            set
                tgt.top_suggestion = null
            where
                tgt.mpd_substance_id is not null
                and tgt.top_suggestion is not null
                and tgt.entity_id = c_tenant.entity_id;

            v_count := sql%rowcount;
            commit;
            log_info('DO_TOP_SUGGESTIONS_SUBSTANCE',
                     'Removed Top Substance Suggestions from coded Substances...   '
                     || halo_db_util.format_number(v_count)
                     || ' records updated!');
            log_info('DO_TOP_SUGGESTIONS_SUBSTANCE',
                     'Processing Substance suggestions for Tenant '
                     || to_char(c_tenant.entity_id)
                     || '...   ...done!');
        end loop;

      -- Revert to root
        prohalo_root.set_halo_entity_id(1);

      -- Disable IN-MEMORY
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MPD_SUBSTANCE_NAME NOCACHE'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_SUBSTANCE', 'ALTER TABLE MPD_SUBSTANCE NOCACHE');
        halo_db_util.make_tbl_notinmemory('MPD_SUBSTANCE_NAME');
        halo_db_util.make_tbl_notinmemory('MPD_SUBSTANCE');
        log_debug('DO_TOP_SUGGESTIONS_SUBSTANCE', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_TOP_SUGGESTIONS_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_top_suggestions_substance;

    procedure do_top_suggestions_drug_simhash is

      --v_tbl_names    TYP_TBL_OF_STRING;
        v_tbl_names  halo.icsr_coding.typ_suggestion_table;
        v_suggestion varchar2(2000 char);
        v_count      number;
        v_stop_ts    timestamp := current_timestamp + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );

      -- For reference only - do not uncomment
      --   TYPE TYP_SUGGESTION IS RECORD
      --   (
      --      TERM      VARCHAR2(2000 CHAR),
      --      SIMHASH   NUMBER
      --   );
      --
      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
    begin

      -- Try to put MPD_PI in memory
      --HALO_DB_UTIL.MAKE_TBL_INMEMORY ('MPD_PI');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS', 'ALTER TABLE MPD_PI CACHE');

      -- Load Drug names into memory
        log_debug('DO_TOP_SUGGESTIONS_DRUG', 'Loading list of all Product Name Variations into a memory table...');
        select distinct
            pi.product_name_variation_display target_name,
            pi.simhash
        bulk collect
        into v_tbl_names
        from
            mpd_pi pi
        where
                pi.product_type_id < 20
            and pi.nullified_date is null
            and pi.product_name_variation_display is not null
            and nvl(pi.suppress_coding_flag, 0) = 0;

        log_info('DO_TOP_SUGGESTIONS_DRUG', 'Loading list of all Product Name Variations into a memory table...   ...done!');

      -- Drug Suggestions
        log_info('DO_TOP_SUGGESTIONS_DRUG', 'Looking for Drug suggestions...');
        v_count := 0;
        for c_drg in (
            select
                m.map_reported_term_id,
                nvl(m.reported_drug_name, m.reported_drug_name_cn) reported_drug_name,
                simhash
            from
                map_reported_term m
            where
                nvl(m.reported_drug_name, m.reported_drug_name_cn) is not null
                and m.mpd_pi_id is null
                and m.top_suggestion is null
            order by
                decode(m.origin,
                       halo.icsr_coding.k_origin_drug,
                       1,
                       halo.icsr_coding.k_origin_patient_past_drug,
                       2,
                       halo.icsr_coding.k_origin_parent_past_drug,
                       3,
                       4),
                m.count_instances desc
        ) loop
            v_suggestion := null;
            begin

            -- Get the best match within the fast matches
                select
                    sugg.target_name
                into v_suggestion
                from
                    (
               -- Query substance names using in-memory TABLE
                        select
                            tgt.term                                                target_name,
                            utl_match.edit_distance(c_drg.reported_drug_name, term) edit_dist
                        from
                            table ( v_tbl_names ) tgt
                        where
                                halo.hash_util.hash_similarity(
                                    nvl(tgt.simhash,
                                        halo.hash_util.simhash(
                                        p_term => tgt.term,
                                        p_k    => 2
                                    )),                    -- Target Term hash.  Of if not hashed yet; hash the term.
                                    nvl(c_drg.simhash,
                                        halo.hash_util.simhash(
                                        p_term => c_drg.reported_drug_name,
                                        p_k    => 2
                                    ))   -- Reported Term hash.  Of if not hashed yet; hash the term.
                                ) <= 4
                            and length(tgt.term) between floor(k_auto_suggestion_threshold * length(c_drg.reported_drug_name)) and ceil
                            (length(c_drg.reported_drug_name) / k_auto_suggestion_threshold)   -- Reduce set by length
                        order by
                            edit_dist
                    ) sugg
                where
                        sugg.edit_dist >= k_auto_suggestion_threshold
                    and rownum = 1;

            -- Save the top suggestion!
                update map_reported_term tgt
                set
                    tgt.top_suggestion = nvl(v_suggestion, '-')
                where
                    tgt.map_reported_term_id = c_drg.map_reported_term_id;

                commit;
                v_count := v_count + 1;

            -- Check for timeout
                if current_timestamp >= v_stop_ts then
                    log_info('DO_TOP_SUGGESTIONS_DRUG', 'Looking for Drug suggestions...   ...stopping due to timeout!');
                    exit;
                end if;
            exception
                when no_data_found then
                    update map_reported_term tgt
                    set
                        tgt.top_suggestion = nvl(v_suggestion, '-')
                    where
                        tgt.map_reported_term_id = c_drg.map_reported_term_id;

                    commit;
                when others then
                    log_warn('DO_TOP_SUGGESTIONS_DRUG',
                             'Unhandled exception whilst trying to find suggestions for uncoded Drug "'
                             || c_drg.reported_drug_name
                             || '": '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace());
            end;

        end loop;

        log_info('DO_TOP_SUGGESTIONS_DRUG',
                 'Looking for Drug suggestions...   Found '
                 || halo_db_util.format_number(v_count)
                 || ' suggestions.');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_TOP_SUGGESTIONS_DRUG', 'ALTER TABLE MPD_PI NOCACHE');
      --HALO_DB_UTIL.MAKE_TBL_NOTINMEMORY ('MPD_PI');

        log_debug('DO_TOP_SUGGESTIONS_DRUG', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_TOP_SUGGESTIONS_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_top_suggestions_drug_simhash;

    procedure do_top_suggestions_drug is

        v_suggestion varchar2(2000 char);
        v_count      number;
        v_stop_ts    timestamp := current_timestamp + ( nvl(k_top_suggestions_timebox_hrs, 1) / 24 );
    begin
        log_info('DO_TOP_SUGGESTIONS_DRUG', 'BEGIN');

      -- Try to put MPD_PI in memory
        halo_db_util.make_tbl_inmemory('MPD_PI');

      -- Loop through Tenants to avoid switching context too often
        for c_tenant in (
            select distinct
                m.entity_id
            from
                map_reported_term m
            order by
                m.entity_id
        ) loop
            log_info('DO_TOP_SUGGESTIONS_DRUG',
                     'Processing Drug suggestions for Tenant '
                     || to_char(c_tenant.entity_id)
                     || '...');

         -- Set the Tenant
            prohalo_root.set_halo_entity_id(c_tenant.entity_id);

         -- Drug Suggestions
            log_info('DO_TOP_SUGGESTIONS_DRUG', 'Looking for Drug suggestions...');
            v_count := 0;
            for c_drg in (
                select
                    m.map_reported_term_id,
                    nvl(m.reported_drug_name, m.reported_drug_name_cn) reported_drug_name
                from
                    map_reported_term m
                where
                    nvl(m.reported_drug_name, m.reported_drug_name_cn) is not null
                    and m.entity_id = c_tenant.entity_id
                    and m.mpd_pi_id is null
                    and m.top_suggestion is null   -- Excludes those already processed which have '-'
                order by
                    decode(m.origin,
                           halo.icsr_coding.k_origin_drug,
                           1,
                           halo.icsr_coding.k_origin_patient_past_drug,
                           2,
                           halo.icsr_coding.k_origin_parent_past_drug,
                           3,
                           4),
                    m.count_instances desc
            ) loop
            -- Term may throw an error if it contains special characters
                begin
               -- Call common Top Suggestion in HALO.ICSR_CODING single
                    v_suggestion := halo.icsr_coding.get_top_suggestion_drug(c_drg.reported_drug_name);

               -- Save the top suggestion!
                    update map_reported_term tgt
                    set
                        tgt.top_suggestion = v_suggestion
                    where
                            tgt.map_reported_term_id = c_drg.map_reported_term_id
                        and tgt.entity_id = c_tenant.entity_id;

                    commit;
                    v_count := v_count + 1;

               -- Automatically create misspelling?
                    if upper(trim(v_suggestion)) <> upper(trim(c_drg.reported_drug_name)) then
                        halo.product_management.auto_misspelling_drug(
                            p_term        => v_suggestion,
                            p_target_term => c_drg.reported_drug_name,
                            p_org_id      => null,
                            p_user        => 'ICSR_CODING_BULK Auto'
                        );
                    else
                        log_warn('DO_TOP_SUGGESTIONS_DRUG', 'Suspicious that this Drug term should have coded: '
                                                            || c_drg.reported_drug_name
                                                            || ', because the Top Suggestion has the same name!');
                    end if;

               -- Check for timeout
                    if current_timestamp >= v_stop_ts then
                        log_info('DO_TOP_SUGGESTIONS_DRUG', 'Looking for Drug suggestions...   ...stopping due to timeout!');
                        exit;
                    end if;
                exception
                    when no_data_found then
                        update map_reported_term tgt
                        set
                            tgt.top_suggestion = nvl(v_suggestion, '-')
                        where
                                tgt.map_reported_term_id = c_drg.map_reported_term_id
                            and tgt.entity_id = c_tenant.entity_id;

                        commit;
                    when others then
                        log_warn('DO_TOP_SUGGESTIONS_DRUG',
                                 'Unhandled exception whilst trying to find Drug suggestions for uncoded Drug "'
                                 || c_drg.reported_drug_name
                                 || '": '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
                end;
            end loop;

            log_info('DO_TOP_SUGGESTIONS_DRUG',
                     'Looking for Drug suggestions...   Found '
                     || halo_db_util.format_number(v_count)
                     || ' suggestions.');

         -- Remove Top Suggestions for coded terms
            log_debug('DO_TOP_SUGGESTIONS_DRUG', 'Removed Top Drug Suggestions from coded Drugs...');
            update map_reported_term tgt
            set
                tgt.top_suggestion = null
            where
                tgt.mpd_pi_id is not null
                and tgt.top_suggestion is not null
                and tgt.entity_id = c_tenant.entity_id;

            v_count := sql%rowcount;
            commit;
            log_info('DO_TOP_SUGGESTIONS_DRUG',
                     'Removed Top Drug Suggestions from coded Drugs...   '
                     || halo_db_util.format_number(v_count)
                     || ' records updated!');
            log_info('DO_TOP_SUGGESTIONS_DRUG',
                     'Processing Drug suggestions for Tenant '
                     || to_char(c_tenant.entity_id)
                     || '...   ...done!');
        end loop;

      -- Revert to root
        prohalo_root.set_halo_entity_id(1);

      -- Disable IN-MEMORY
        halo_db_util.make_tbl_notinmemory('MPD_PI');
        log_debug('DO_TOP_SUGGESTIONS_DRUG', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_TOP_SUGGESTIONS_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_top_suggestions_drug;

    procedure calculate_metrics is
    begin
        log_debug('CALCULATE_METRICS', 'BEGIN');
        for c_tenant in (
            select distinct
                t.entity_id as tenant_id
            from
                gom_halo_entities t
            where
                t.nullified_date is null
            order by
                t.entity_id
        ) loop
            log_debug('CALCULATE_METRICS',
                      'Calculating coding level for Tenant '
                      || to_char(c_tenant.tenant_id)
                      || '...');

         -- Refresh metrics for this Tenant only
            prohalo_root.set_halo_entity_id(c_tenant.tenant_id);
            halo.icsr_coding.calculate_metrics;
            log_info('CALCULATE_METRICS',
                     'Calculating coding level for Tenant '
                     || to_char(c_tenant.tenant_id)
                     || '...   ...done!');
        end loop;

        log_debug('CALCULATE_METRICS', 'END');
    exception
        when others then
         -- Log Error
            log_error('CALCULATE_METRICS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end calculate_metrics;

   -- Code the whole DB
    procedure do_all (
        p_code_drugs           in boolean,
        p_code_drug_dosage_adm in boolean,
        p_code_drug_dosage_phf in boolean,
        p_code_subs            in boolean
    ) is
        v_start_ts timestamp;
        v_end_ts   timestamp;
    begin
      -- Initialise
        log_debug('DO_ALL', 'BEGIN');
        v_start_ts := current_timestamp;
        halo_db_util.set_lock_timeout(600);

      -- ProHalo root mode
        prohalo_root.set_halo_entity_id(p_value => 1);

      -- Make sure all PI/SP indexes are in place
        log_debug('DO_ALL', 'Checking Indexes are in place...');
        halodb.mpd_pi_sp_bulk.do_all_indexes;
        log_info('DO_ALL', 'Checking Indexes are in place...   ...done!');

      -- Clear Event-Driven Coding queue FOR ALL ENTITIES!
        log_debug('DO_ALL', 'Clearing Event-Driven Coding queue...');
      --EVENT_MANAGEMENT.CLEAR_QUEUE;
        update mpd_event_queue tgt
        set
            tgt.status = halo.event_management.k_queue_skipped
        where
            tgt.status = halo.event_management.k_queue_added;

        commit;
        log_info('DO_ALL', 'Clearing Event-Driven Coding queue...   ...done!');

      -- Disable Triggers - before uncoding!
        if p_code_drugs then
            log_debug('DO_ALL', 'Disabling Triggers on Drug tables to be mass-updated...');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R');
            halo_db_util.disable_tbl_triggers('MAP_REPORTED_TERM');
            log_info('DO_ALL', 'Disabling Triggers on Drug tables to be mass-updated...   ...done!');
        end if;

      -- Disable Triggers - before uncoding!
        if p_code_subs then
            log_debug('DO_ALL', 'Disabling Triggers on Substance tables to be mass-updated...');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_G_K_2_3_R');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_8_R_SUBSTANCE');
            halo_db_util.disable_tbl_triggers('GOM_E2BR3_D_10_8_R_SUBSTANCE');
            halo_db_util.disable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');
            log_info('DO_ALL', 'Disabling Triggers on Substance tables to be mass-updated...   ...done!');
        end if;

      -- Uncode Drug Dosage Pharm Forms, Admin Routes and Parent Admin Routes (should never be necessary)
        if k_uncode_drug_dosage_terms then
            log_debug('DO_ALL', 'Uncoding Drug Dosage terms...');
            uncode_icsr_drug_dosage;
            log_info('DO_ALL', 'Uncoding Drug Dosage terms...   ...done!');
        end if;

      -- Uncode (unlink) ICSRs from Maps
        if k_unlink_maps
        or k_truncate_maps then
            log_debug('DO_ALL', 'Unlinking Maps...');
            if p_code_subs then
                uncode_icsr_substance;
            end if;
            if p_code_drugs then
                uncode_icsr_drug;
            end if;
            log_info('DO_ALL', 'Unlinking Maps...   ...done!');
        else
         -- Just unlink invalid ones
            unlink_invalid_substance_maps;
            unlink_invalid_drug_maps;
        end if;

      -- Uncode Maps
        if
            k_uncode_maps
            and not k_truncate_maps
        then
            log_debug('DO_ALL', 'Uncoding...');
            if p_code_subs then
                uncode_map_substance;
            end if;
            if p_code_drugs then
                uncode_map_drug;
            end if;
            log_info('DO_ALL', 'Uncoding...   ...done!');
        end if;

      -- Truncate maps
        if k_truncate_maps then
            log_debug('DO_ALL', 'Truncating Maps...');
            if p_code_subs then
                halo_db_util.truncate_and_analyze('MAP_ICSR_SUBSTANCE_TERM');
            end if;
            if p_code_drugs then
                halo_db_util.truncate_and_analyze('MAP_REPORTED_TERM');
            end if;
            log_info('DO_ALL', 'Truncating Maps...   ...done!');
        else
         -- Just delete the invalid ones
            log_debug('DO_ALL', 'Deleting unused Maps...');
            delete_unused_substance_maps;
            delete_unused_drug_maps;
            log_info('DO_ALL', 'Deleting unused Maps...   ...done!');
        end if;

        if
            k_fix_invalid_refs
            and not k_unlink_maps
        then
            log_debug('DO_ALL', 'Checking for invalid references...');
            fix_refs;
            log_info('DO_ALL', 'Checking for invalid references...   ...done!');
        end if;

      -- Generate REPORT_VISIBILITY_TYPE flag on GOM_E2BR3_C, needed for TERM_TYPE filtering
        if p_code_subs
        or p_code_drugs then
            log_debug('DO_ALL', 'Building Report Visibility Type...');
            build_report_visibility_type_bulk;
            log_info('DO_ALL', 'Building Report Visibility Type...   ...done!');
        end if;

      -- Bulk code Substances
        if p_code_subs then
            log_debug('DO_ALL', 'Coding Reported Substances...');
            code_icsr_substance_bulk;
            log_info('DO_ALL', 'Coding Reported Substances...   ...done!');
        end if;

      -- Bulk code Drug Dosages Pharm Forms - dependency for coding Drugs to Sci. Prd.
        if p_code_drug_dosage_phf then
            log_debug('DO_ALL', 'Coding Reported Drug Dosage Pharm Forms...');
            code_icsr_drug_dosage_phf_bulk;
            log_info('DO_ALL', 'Coding Reported Drug Dosage Pharm Forms...   ...done!');
        end if;

      -- Bulk code Drugs - N.B. Depends on Substance + Pharm Form coding above
        if p_code_drugs then
            log_debug('DO_ALL', 'Coding Reported Drugs...');
            code_icsr_drug_bulk;
            log_info('DO_ALL', 'Coding Reported Drugs...   ...done!');
        end if;

      --Bulk tasks at ICSR level
        log_debug('DO_ALL', 'Coding ICSR levels...');
        code_icsr_bulk;
        log_info('DO_ALL', 'Coding ICSR levels...   ...done!');

      -- Bulk code Drug Dosage Admin Routes - nothing needs this (that's why it's last)
        if p_code_drug_dosage_adm then
            log_debug('DO_ALL', 'Coding Reported Drug Dosage Admin Routes...');
            code_icsr_drug_dosage_adm_bulk;
            log_info('DO_ALL', 'Coding Reported Drug Dosage Admin Routes...   ...done!');
        end if;

      -- Recreate ICSR Indexes
      -- TODO:  Need ICSR Management package to cover Indexes
        do_idx_icsr_drug_dosage;

      -- Enable Table Constraints
        log_debug('DO_ALL', 'Reenabling ICSR tables Constraints...');
        halo_db_util.enable_tbls_constraints(
            p_pattern      => 'GOM_E2BR3_%',
            p_raise_errors => false
        );
        log_info('DO_ALL', 'Reenabling ICSR table Constraints... ...done!');

      -- Enable Triggers
        log_debug('DO_ALL', 'Reenabling ICSR tables Triggers...');
        halo_db_util.enable_tbls_triggers('GOM_E2BR3_%');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_C');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_G_K_2_3_R');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_G_K_4_R');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_G_K');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_D_8_R');
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_E2BR3_D_10_8_R');
        log_info('DO_ALL', 'Reenabling ICSR tables Triggers... ...done!');

      -- Add top sugestions!
        if k_do_top_suggestions then
            if k_use_custom_simhash then
            -- Custom Simhash - calculate hashes and use it for suggestions
                log_debug('DO_ALL', 'Generating custom Simhashes for uncoded terms...');
                do_hashing_map_substance;
                do_hashing_map_drug;
                log_info('DO_ALL', 'Generating custom Simhashes for uncoded terms...   ...done!');

            -- Top Suggestions using Simhash
                log_debug('DO_ALL', 'Processing Top Suggestions using Simhash...');
                do_top_suggestions_substance_simhash;
                do_top_suggestions_drug_simhash;
                log_info('DO_ALL', 'Processing Top Suggestions using Simhash...   ...done!');
            else
            -- Use Oracle Text index
                log_debug('DO_ALL', 'Processing Top Suggestions...');
                do_top_suggestions_substance;
                do_top_suggestions_drug;
                log_info('DO_ALL', 'Processing Top Suggestions...   ...done!');
            end if;
        end if;

      -- Enable Triggers
        log_debug('DO_ALL', 'Reenabling Map Triggers...');
        halo_db_util.enable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');
        halo_db_util.enable_tbl_triggers('MAP_REPORTED_TERM');
        log_info('DO_ALL', 'Reenabling Map Triggers... ...done!');

      -- Finish
        log_info('DO_ALL', 'ICSR Coding completed successfully!');

      -- Calculate coding level for dashboard
        calculate_metrics;

      -- Send summary email
        v_end_ts := current_timestamp;
        do_summary_mail(
            p_start_date => v_start_ts,
            p_end_date   => v_end_ts,
            p_succeeded  => true,
            p_run_type   => 'Full ICSR Bulk coding run'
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

         -- Make sure triggers are reenabled
            log_debug('DO_ALL', 'Reenabling Triggers in exception...');
            halo_db_util.enable_tbls_triggers('GOM_%');
            halo_db_util.enable_tbls_triggers('MAP_%');
            log_debug('DO_ALL', 'Reenabling Triggers in exception...   ...done!');

         -- FINISH, disable parallel, Send summary email
            commit;
            v_end_ts := current_timestamp;
            do_summary_mail(
                p_start_date => v_start_ts,
                p_end_date   => v_end_ts,
                p_succeeded  => false,
                p_run_type   => 'Full ICSR Bulk coding run'
            );

         -- Make the caller aware
            raise;
    end do_all;

    procedure do_all is
    begin
        do_all(
            p_code_drugs           => k_code_drugs,
            p_code_drug_dosage_adm => k_code_drug_dosage_adm,
            p_code_drug_dosage_phf => k_code_drug_dosage_phf,
            p_code_subs            => k_code_substances
        );
      --DO_ALL (p_Code_Drugs => TRUE, p_Code_Drug_Dosage_ADM => TRUE, p_Code_Drug_Dosage_PHF => TRUE, p_Code_Subs => FALSE);
    end do_all;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(
            p_job_name   => k_job_name,
            p_job_action => k_job_str,
            p_job_type   => null,
            p_auto_drop  => true
        );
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
        log_debug('DO_ALL_BACKGROUND', 'BEGIN');
        job_schedule;
        start_scheduled_job;
        log_debug('DO_ALL_BACKGROUND', 'END');
    end do_all_background;

end icsr_coding_bulk;
/

