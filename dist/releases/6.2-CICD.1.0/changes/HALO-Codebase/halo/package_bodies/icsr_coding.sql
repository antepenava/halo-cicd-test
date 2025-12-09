-- liquibase formatted sql
-- changeset HALO:1764324715399 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\icsr_coding.sql
-- sqlcl_snapshot src/database/halo/package_bodies/icsr_coding.sql:null:f90d5c38a4c02dac614038b3d37ca67d3ef5adfd:create

create or replace package body halo.icsr_coding is
/******************************************************************************
   NAME:       ICSR_CODING
   PURPOSE:    Code incoming ICSRs Drugs, Drug Dosages and Substances
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   8.22       2025/11/25  lomaxd     94. HLP-xxxxx: Fix Substance Augmentation in case Substances unavailable via MPD_PI --> MPD_PI_LINK_SP --> MPD_SP --> MPD_SP_ING.  Added fallback via MP PP Ing instead.
   8.21       2025/10/14  lomaxd     93. HLP-15436: Fix use of LEAST/GREATEST to handle NULLs.
   8.2        2025/08/13  lomaxd     92. Added delegation procedure for adding Top Suggestion to Map from an asynchronous job.
   8.1        2025/08/13  lomaxd     91. Added missing RETURNS in functions.  Fixed Exception handling issues.
   8.0        2025/06/27  lomaxd     90. HLP-13831: Rework WHODD coding to use Map, so that Misspellings apply globally and retrospectively.
   7.2        2025/06/26  lomaxd     89. HLP-13831: Added Version + Language parameters to WHODD lookup functions.
   7.1        2024/12/24  veddran    88. HLP-11314: Commented out Product Type filter.
   7.01       2024/12/04  lomaxd     87. HLP-11057: Tweak GET_TARGET_WHODD_DESC to use WHODD_C_MED_PROD rather than WHODD_C_FULL for envs with bad data (Val). 
   7.0        2024/12/03  lomaxd     86. HLP-11255: Refactor to be able to derive IDF Code from WHODD Direct coding, but also WHODD Code from IDF Direct coding (Martins request).
   6.4        2024/12/03  lomaxd     85. Added smarter conversion of WHODD to KR / IDF.  Call from inside LOOKUP_WHODD_C_FULL.  Eliminate duplicate KR / IDF lookup functions.
   6.3        2024/12/02  lomaxd     84. HLP-11057: Added GET_TARGET_PI_DESC, GET_TARGET_WHODD_DESC + GET_TARGET_IDF_DESC functions for Halo coded Drug/Substance display.
   6.2        2024/11/04  ag(aryan)  83. HLP-10603: case_ser_calculated field logic added.
   6.1        2024/10/11  lomaxd     82. Local language coding.
   6.0        2024/10/09  lomaxd     81. Added functions to report if Drug/Substance is coded.   Added IDF JP Direct Coding.
   5.92       2024/10/04  lomaxd     80. HLP-10582: GET_PI_BY_NAME was not uppering the search drug name or drug name override, causing coding by name to fail.
   5.91       2024/09/03  vk         79. HLP-10097: Changed that MPID overide is populated every time the case is coded.
   5.90       2024/08/28  lomaxd     78. HLP-9411: Added WHODD Direct coding.  Testing bugfixes.  Added discrete functions for Lower WHODD Coding, Link KR and IDF JP lookups.
   5.80       2024/07/05  vk         77. HLP-9659: Added new calculation for patient age
   5.70       2023/11/01  PSP        76. HLP-6924: Updated call to GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY to use GOM_DEPRECATED_MEDDRA_LLT_RECODE instead (DL: Branch exists for DKMA)
   5.60       2024/06/11  lomaxd     98. HLP-9411: Added WHODD Direct coding.
   5.50       2024/06/10  lomaxd     97. HLP-9242: Added PTPD/PRPD Drug Substance coding.
   5.42       2024/04/09  lomaxd     96. Eliminated INPUT_KEY.
   5.41       2024/02/05  lomaxd     95. Added CALCULATE_METRICS.  Added SET_CODING_PREFERENCE overload with p_Entity_Specific parameter.
   5.40       2024/02/02  lomaxd     94. Sync with JK fixes for DKMA.  Merge.
   5.30       2024/02/02  lomaxd     93. HLP-7546: Fixed GROUP BY Vs. ORDER BY inconsistency in GET_SUBSTANCE_BY_NAME + GET_MP_BY_NAME.  Fixed lots of missing RAISE statements in Function error handlers.
   5.29       2024/01/18  jk         92. HLP-7683: Added logic to get_scientific_code to use configuration to determine what source to use for pharm form and added configuration item to set_defaults/set_defaults_dkma   
   5.28       2024/01/08  VK         91. HLP-7081: Added CODE_ICSR_ZH_AUTH_NUMB - Codes China approval fields for company products 
   5.27       2024/01/05  lomaxd     90. HLP-7411: Tweak Regular Expressions for Scientific Code matching.  (Ascendis/DKMA).
   5.26       2024/01/04  jk         89. HLP-7546: Fix GET_SUBSTANCE_BY_PREF_NAME, GET_SUBSTANCE_BY_NAME for RAISE exception if error occurs.  Update GET_SUBSTANCE_BY_NAME for not group by error
                                     88. HLP-7555: Fix for strength lookup (RegEx?).
   5.25       2023/12/15  lomaxd     87. HLP-7461: Closed DKMA branch by using new switch: k_CODING_ICSR_EVENT_RECODE_DEPRECATED_MEDDRA.
   5.241      2023/12/20  lomaxd     86. Fixed logging procedure name in SET_DEFAULTS.
   5.24       2023/12/14  lomaxd     85. Added control flags around WHODD updates.  Split WHODD KR Substance code update from CODE_ICSR_KR_DRUG into CODE_ICSR_KR_DRUG_SUB.
   5.23       2023/12/12  lomaxd     84. HLP-7447: EU Name part fields (DKMA) - allow crossover between Drug/Invented/Trademark Name fields (DKMA use Invented name).
   5.22       2023/12/12  lomaxd     83. HLP-7446: EU Name part fields (DKMA) - handle NULL Drug/Invented/Trademark Name fields.   
   5.21       2023/12/11  lomaxd     82. HLP-7411: Several significant bugfixes around building the Sci. Code for coding with Strength and/or Pharm Form, and Scientific Level coding.  (Ascendis Prod).
   5.2        2023/12/07  lomaxd     81. HLP-7115: Disable WHODD steps by configuration switches to address performance when not required.  Added SET_DEFAULTS_LEO. (ProHalo)
   5.12       2023/11/27  lomaxd     80. HLP-6225: Fix Stage #2 performance of GET_PI_BY_NAME by removing UPPER() which should be redundant.
   5.11       2023/11/20  jk         79. HLP-7144: Added checks on nullified date columns for MPD_PI, MPD_SP, MPD_SP_LINK_PI to ensure they are still valid for substance augmentation.
   5.1        2023/11/13  lomaxd     78. Consolidated and alphabetically sorted the configuration options.
   5.0        2023/09/26  lomaxd     77. ProHalo 5.0 version - refactored.
   4.91       2023/09/13  lomaxd     76. Added index in RECODE_DRUG_MAPS on demand.
   4.9        2023/09/06  PSP        75. HLP-6299: Added call to GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY
   4.8        2023/08/29  jk         74. HLP-6225: Updated GET_PI_BY_NAME to upper case the value in pi table as it is mixed case but comparer is in upper.
   4.7        2023/08/25  jk         73. HLP-6185: The substance deletion logic was not correct so got updated to delete any substances not associated with the coded product
   4.6        2023/08/22  lomaxd     72. HLP-6175: Ignore Strength case for now (DKMA bad data).  Strength + Scientific Code (contains Strength) are case-sensitive in maps, and PI, but not coding lookups.
   4.52       2023/08/22  lomaxd     71. HLP-6185: In Substance Augmentation for DKMA, first delete reported, uncoded Substances.
   4.51       2023/08/22  lomaxd     70. HLP-6176: In Substance Augmentation for DKMA, treat unknown Ingredient Role as Active.
   4.5        2023/08/11  lomaxd     69. Added UNCODE procedures.  Added RECODE_*_MAPS procedures.
   4.4        2023/08/09  lomaxd     68. Moved SET_DEFAULT_CONFIG to ICSR_CODING_BULK.
   4.3        2023/08/08  PSP        67. HLP-6014: CODE_ICSR_DRUG updated to populate the substance name when augmenting substance data (if new row - or if augmenting existing row with no reported name) - DL Merged PSP into DL master OK.
   4.2        2023/07/14  lomaxd     66. Recalculate Top Suggestion when coding Map.
   4.1        2023/07/12  lomaxd     65. Added FAST_CODE_SUB_BY_MISSPELLING + FAST_CODE_BY_MISSPELLING.  Moved Substance procs together, and Drug procs together.
   4.02       2023/07/10  lomaxd     64. HLP-5665: Always augment Drug with Substances from coded Drug (for DKMA).
   4.01       2023/07/08  lomaxd     63. Fix GET_MISSPELLING + GET_PI_BY_MISSPELLING + GET_SUBSTANCE_BY_MISSPELLING - only revert to secondary misspelling table if no result found in primary.  Fixed GET_MISSPELLING exception handling.
   4.0        2023/06/29  lomaxd     62. HLP-5412: Major improvements to GET_PI_BY_NAME to try HALO_CODE, Full Term, then Name only, using RegEx.
   3.9        2023/06/28  lomaxd     61. HLP-5412: Fixed GET_PI_BY_NAME to select from PI in groups, and take the match with the fewest entries in the group.  Fix Specific* RegEx match.
   3.89       2023/06/27  lomaxd     60. HLP-7109: Replaced GET_ICSR_TYPE with GET_ICSR_REPORT_TYPE + GET_ICSR_CODING_SCOPE.  Fixed TOP_SUGGESTION update when not coded.
   3.88       2023/06/26  lomaxd     59. Updated GET_MP_NAME to remove constants because of Oracle bug with GROUP BY + COUNT(DISTINCT... ) 
   3.87       2023/06/18  lomaxd     58. Changed order of checks in GET_ICSR_TYPE for clarity.
   3.86       2023/06/15  lomaxd     57. Added GET_TARGET_MP_FROM_MAP.
   3.85       2023/06/15  lomaxd     56. Added special manual coding step in CODE_MAP_REPORTED_TERM + CODE_MAP_ICSR_SUBSTANCE to detect (Specific xxx HALO_CODE).
   3.84       2023/06/15  lomaxd     55. Added 5s timeout to public single calls to avoid lock timeout error on UI.
   3.83       2023/06/14  lomaxd     54. HLP-5300: Fixed GET_SUBSTANCE_BY_NON_PREF_NAME + GET_MP_BY_NAME Group by exception.
   3.82       2023/06/08  lomaxd     53. Fixed debug logging for building of Scientific Code with/without Strength info and Dosage Text.
   3.81       2023/06/08  lomaxd     52. HLP-5212, HLP-5321, HLP-5322: Add missing Migration-coding blocks to check MPD_SUBSTANCE_NAME.SENDER_LOCAL_CODE + MPD_MP_NAME.SENDER_LOCAL_CODE.
   3.8        2023/06/08  lomaxd     51. Significant review.  Removed Mig. Coding by Name only, because its the same as PNV lookup (after name parts only).  Fixed filters by Report Type, Suppress Coding.  Fixed License to Product M:M link lookup by Auth Num.  Replaced literals with constants.  Check currency of Unspecific term for Migrated Coding.
   3.72       2023/06/02  lomaxd     50. Replaced OWNER_ORG_ID Nvl from 1 to MPD_PI_SP.k_DEFAULT_OWNER_ID.  Added Oracle Text (non-Simhash) version of GET_TOP_SUGGESTION_*.  Moved term cleaning for suggestion into these functions.  Added CLEAN_TERM + CLEAN_STRIP_TERM.
   3.71       2023/05/19  lomaxd     49. Bugfix: Fixed GROUP BY in KR lookup.
   3.7        2023/05/19  lomaxd     48. Added batch processing of uncoded maps.  Added background job.  Disabled visibility (Term type) filter - no requirements yet.
   3.6        2023/04/25  lomaxd     47. Updated switches.  Handle code portion from Drug Name Override in GET_PI_BY_NAME.
   3.5        2023/04/19  lomaxd     46. Added Get Top Suggestions functions.
   3.41       2023/04/10  lomaxd     45. Bugfix: NVL Report Type to 0 not "<NULL>", because its a number!  Added missing value for MAP_REPORTED_TERM_ID.
   3.4        2023/04/05  lomaxd     44. Updated Migration Coding with Regular Expression for SENDER_LOCAL_CODE:VERSION format.  Aligned Migration Coding stages with Bulk.
   3.3        2023/03/30  lomaxd     43. HLP-4458: New EU extension fields for DKMA.
   3.2        2023/03/24  lomaxd     42. HLP-4175: Dissolve Products into Substances for DKMA.
   3.1        2023/03/22  lomaxd     41. Alignment with ICSR_CODING_BULK.
   3.0        2023/03/21  lomaxd     40. Add coding config switches for DKMA.
	2.9        2023/03/19  lomaxd     39. HLP-4222: Use Strength + Pharm Form in conjunction with Misspellings.
	2.8        2023/03/19  lomaxd     39. Get Drug Dosage Strength + Pharm Form into Sci. Code.  Try to code using all 4 levels of Sci Code.
	2.71       2023/03/13  lomaxd     38. Renamed Inspecific to Unspecific.
   2.7        2023/02/22  lomaxd     37. HLP-3677: Add coding of Admin Routes and Pharm Forms (CODE_ICSR_DRUG_DOSAGE_BULK)
   2.6        2023/02/20  lomaxd     36. Moved MedDRA term coding of Events to MEDDRA_CODING package
   2.5        2023/02/17  lomaxd     35. HLP-2330: Suppress Coding.
   2.4        2023/02/14  lomaxd     34. HLP-3609: Populate missing Primary Reporter Country from Events if possible.
   2.31       2023/02/07  lomaxd     33. Added config switch for fuzzy matching of MedDRA coding.
   2.3        2023/01/26  lomaxd     32. Bugfix for MPID lock-in.  Regenerate and code new Map.
   2.2        2023/01/24  lomaxd     31. Added new MedDRA coding.
   2.1        2023/01/19  lomaxd     30. HLP-3271: Added reset coding procedures.
   2.0        2022/10/17  lomaxd     29. Split ICSR Coding single vs. bulk.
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
   1.13       2022/05/30  psp        16. HLP-1283: Fixed bug in join looking up WhoDrug ID. Added dense rank statement to the suspect product selection, to ensure that records with matching event country are prioritized
   1.12       2022/06/06  psp        15. HLP-1283: Added coding of Substances against WhoDrug and Korea link - utilizing direct and simple lookup in WHODrug source tables 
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

    procedure log_trace (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_trace, p_logtext);
    end log_trace;

   -- *************************************************** HELPER CODE ***************************************************

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

    function get_coding_preference_txt (
        p_key in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
      -- Get Config parameter
        v_result := global_config.get_value(
            p_parameter => 'Coding',
            p_key       => p_key
        );
        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference_txt;

    function get_coding_preference (
        p_key in varchar2
    ) return boolean is
        v_result boolean := true;
    begin
      -- Get Config parameter
        v_result := global_config.get_value_boolean(
            p_parameter => 'Coding',
            p_key       => p_key
        );
        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference;

   -- Used for Calculate metrics only
    procedure set_coding_preference (
        p_key             in varchar2,
        p_value           in varchar2,
        p_description     in varchar2,
        p_visible         in number,
        p_entity_specific in number
    ) is
    begin
        global_config.set_value(
            p_parameter       => 'Coding',
            p_key             => p_key,
            p_value           => p_value,
            p_description     => p_description,
            p_visible         => nvl(p_visible, 1),
            p_entity_specific => p_entity_specific
        );
    end set_coding_preference;

   -- Used below to initialize default settings with Description etc.
    procedure set_coding_preference (
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number
    ) is
    begin
        global_config.set_value(
            p_parameter   => 'Coding',
            p_key         => p_key,
            p_value       => p_value,
            p_description => p_description,
            p_visible     => nvl(p_visible, 1)
        );
    end set_coding_preference;

   -- Used to override the default preference for a particular client.
    procedure set_coding_preference (
        p_key   in varchar2,
        p_value in varchar2
    ) is
    begin
        global_config.set_value(
            p_parameter => 'Coding',
            p_key       => p_key,
            p_value     => p_value
        );
    end set_coding_preference;

    procedure set_defaults is
    begin
      -- ICSR Coding settings (all)
      -- Keep list sorted alphabetically
        log_debug('SET_DEFAULTS', 'Setting global default [ICSR Coding] initial configuration...');
        set_coding_preference(
            p_key         => k_coding_icsr_drug_augment_substances,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding add the coded Drug''s Ingredients as Substances in the report, if the Drug is not a specific Medicinal/Pharmaceutical Product? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- DKMA cant understand aggregate terms
        set_coding_preference(
            p_key         => k_coding_icsr_drug_augment_substances_delete_first,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding first delete reported, uncoded Substances prior to augmenting them? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- DKMA dont want rogue Substances
        set_coding_preference(
            p_key         => k_coding_icsr_drug_augment_substances_even_for_mp,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding add the coded Drug''s Ingredients as Substances in the report; even if the Drug is a specific Medicinal/Pharmaceutical Product? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- DKMA always want the Substances
        set_coding_preference(
            p_key         => k_coding_icsr_drug_blinded_terms,
            p_value       => 'BLINDED|PLACEBO|COMPARATOR|NOT BROKEN',
            p_description => 'Which terms appearing in Drug names suggests it is blinded? (Pipe separated)',
            p_visible     => 1
        );   -- Blinded Terms
        set_coding_preference(
            p_key         => k_coding_icsr_drug_direct_using_eu_name_part_fields,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding code directly to an MP using the new EU Drug Name Part field extensions? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Use EU Drug Name Part extensions
        set_coding_preference(
            p_key         => k_coding_icsr_drug_lower,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding try to ''lower'' the coding level if the target term corresponds to a single unique Medicinal Product? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lower Drug Coding
        set_coding_preference(
            p_key         => k_coding_icsr_drug_report_type_ct_terms,
            p_value       => 'STUDY|CLINICAL|TRIAL|INVEST|DEVEL',
            p_description => 'Which terms appearing in Report Type (C.1.3) suggest it is a Study/Clinical-Trial? (Pipe separated)',
            p_visible     => 1
        );   -- Study/CT Terms
        set_coding_preference(
            p_key         => k_coding_icsr_drug_set_drug_name_or,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding ''lock in'' coding to a specific Medicinal Product, by copying the MP Full Name into the ICSR Drug [Drug Name Override]? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lock-in / Copy Drug Name Override
        set_coding_preference(
            p_key         => k_coding_icsr_drug_set_mpid_or,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding ''lock in'' coding to a specific Medicinal Product, by copying the MPID into the ICSR Drug [MPID Target Override]? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lock-in / Copy MPID Override
        set_coding_preference(
            p_key         => k_coding_icsr_drug_set_phpid_or,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding ''lock in'' coding to a specific Pharmaceutical Product, by copying the PhPID into the ICSR Drug [PhPID Target Override]? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lock-in / Copy PhPID Override
        set_coding_preference(
            p_key         => k_coding_icsr_drug_substitute_misspellings,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding substitute misspellings for standard terms? (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_icsr_drug_sub_set_subid_or,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Substance Coding ''lock in'' coding to a specific Substance, by copying the SUBID into the ICSR Drug Substance [SUBID Override]? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lock-in / Copy SUBID Target Override
        set_coding_preference(
            p_key         => k_coding_icsr_drug_sub_set_sub_name_or,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Substance Coding ''lock in'' coding to a specific Substance, by copying the coded target Substance Name into the ICSR Drug Substance [Substance Name Override]? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Lock-in / Copy Substance Name Override
        set_coding_preference(
            p_key         => k_coding_icsr_drug_sub_via_drug_misspelling,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Substance Coding use Drug Misspellings? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Use Substance Misspellings for coding Drugs
        set_coding_preference(
            p_key         => k_coding_icsr_drug_use_auth_num,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use the value in the reported Authorisation Number field ()? (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_icsr_drug_use_reported_name_cn,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use the value in the Drug Name China extension field (G.k.2.2.CN)? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_icsr_drug_use_scientific_product,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding build and use the Scientific Product from the reported child Substances (G.k.2.3.r.*)? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_icsr_drug_via_misspelling_phf,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Pharm Form? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Use Misspelling with PhF
        set_coding_preference(
            p_key         => k_coding_icsr_drug_via_misspelling_str,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Strength? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Use Misspelling with Str
        set_coding_preference(
            p_key         => k_coding_icsr_drug_via_misspelling_str_phf,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Strength + Pharm Form? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Use Misspelling with Str + PhF
        set_coding_preference(
            p_key         => k_coding_icsr_drug_via_sub_misspelling,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use Substance Misspellings? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Use Substance Misspellings for coding Drugs
        set_coding_preference(
            p_key         => k_coding_icsr_drug_phf_by_source_slc,
            p_value       => 'EDQM',
            p_description => 'Sender local code of the MPD Source you want Pharm Forms to be coded to in scientific code.  Default is EDQM if not present'
            ,
            p_visible     => 1
        );     -- HLP-7683 - to set default to be EDQM
        set_coding_preference(
            p_key         => k_coding_icsr_drug_adm_by_source_slc,
            p_value       => 'EDQM',
            p_description => 'Sender local code of the MPD Source you want Admin Routes to be coded to in scientific code.  Default is EDQM if not present'
            ,
            p_visible     => 1
        );     -- HLP-7683 - to set default to be EDQM
        set_coding_preference(
            p_key         => k_coding_via_whodd,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding code especially against the WHODD? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding code especially against the WHODD [via MPD]?
        set_coding_preference(
            p_key         => k_coding_via_whodd_kr_link,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding use and add WHODD Korea (KR) Link? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding use and add WHODD Korea (KR) Link?
        set_coding_preference(
            p_key         => k_coding_via_whodd_kr_link_only_unq,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding to WHODD Korea (KR) Link, only returning a single unique MPID? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding to WHODD Korea (KR) Link, only returning a single unique MPID?
        set_coding_preference(
            p_key         => k_coding_via_whodd_idf_jp_only_unq,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding to IDF JP Code, only return a single unique MPID? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding to IDF JP Code, only return a single unique MPID?
        set_coding_preference(
            p_key         => k_coding_via_whodd_zh,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding use WHODD Chinese? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding use WHODD Chinese?
        set_coding_preference(
            p_key         => k_coding_auth_numb_zh,
            p_value       => 'FALSE',
            p_description => 'Should ICSR Drug Coding set Chinese AUTH_NUMBS(G.K.CN.4)? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding set Chinese AUTH_NUMBS(G.K.CN.4)?
        set_coding_preference(
            p_key         => k_coding_via_whodd_direct,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding code to WHODD directly? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding code to WHODD directly?
      --SET_CODING_PREFERENCE (p_Key => k_CODING_VIA_WHODD_DIRECT_TRANSLATE_PHF_LOCAL, p_Value => 'TRUE', p_Description => 'Should ICSR Drug Coding to WHODD attempt to translate native Pharm Form dosage text local? (TRUE/FALSE)', p_Visible => 1);   -- Should ICSR Drug Coding to WHODD attempt to translate native Pharm Form dosage text local?
        set_coding_preference(
            p_key         => k_coding_via_whodd_direct_match_phf_substr,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding to WHODD attempt to match Pharm Forms contained in the Drug Name? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Should ICSR Drug Coding to WHODD attempt to match Pharm Forms contained in the Drug Name?
        set_coding_preference(
            p_key         => k_coding_via_whodd_direct_lower_coding,
            p_value       => 'FALSE',
            p_description => 'Should WHODD Direct coding try to lower the coded code? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should WHODD Direct coding try to lower the coded code?
        set_coding_preference(
            p_key         => k_coding_idf_jp_direct,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug coding code to IDF JP directly? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug coding code to IDF JP directly?

        log_info('SET_DEFAULTS', 'Setting default [ICSR Coding] initial configuration...   ...done!');
    end set_defaults;

    procedure set_defaults_dkma is
    begin
      -- Set Generic configuration
        set_defaults;

      -- ICSR Coding preferred defaults for DKMA
      -- Keep list sorted alphabetically
        log_debug('SET_DEFAULTS_DKMA', 'Setting default [ICSR Coding] configuration for DKMA...');
        set_coding_preference(
            p_key   => k_coding_icsr_drug_augment_substances,
            p_value => 'TRUE'
        );   -- DKMA cant understand aggregate terms
        set_coding_preference(
            p_key   => k_coding_icsr_drug_augment_substances_delete_first,
            p_value => 'TRUE'
        );   -- DKMA dont want rogue Substances
        set_coding_preference(
            p_key   => k_coding_icsr_drug_augment_substances_even_for_mp,
            p_value => 'TRUE'
        );   -- DKMA always want the Substances
        set_coding_preference(
            p_key   => k_coding_icsr_drug_blinded_terms,
            p_value => 'BLINDED|PLACEBO|CODE NOT BROKEN'
        );   -- Blinded Terms
        set_coding_preference(
            p_key   => k_coding_icsr_drug_direct_using_eu_name_part_fields,
            p_value => 'TRUE'
        );   -- Use EU Drug Name Part extensions
        set_coding_preference(
            p_key   => k_coding_icsr_drug_lower,
            p_value => 'TRUE'
        );   -- Lower Drug Coding
        set_coding_preference(
            p_key   => k_coding_icsr_drug_set_drug_name_or,
            p_value => 'TRUE'
        );   -- Lock-in / Copy Drug Name Override
        set_coding_preference(
            p_key   => k_coding_icsr_drug_set_mpid_or,
            p_value => 'TRUE'
        );   -- Lock-in / Copy MPID Override
        set_coding_preference(
            p_key   => k_coding_icsr_drug_set_phpid_or,
            p_value => 'FALSE'
        );   -- Lock-in / Copy PhPID Override
        set_coding_preference(
            p_key   => k_coding_icsr_drug_substitute_misspellings,
            p_value => 'TRUE'
        );
        set_coding_preference(
            p_key   => k_coding_icsr_drug_sub_set_subid_or,
            p_value => 'TRUE'
        );   -- Lock-in / Copy SUBID Target Override
        set_coding_preference(
            p_key   => k_coding_icsr_drug_sub_set_sub_name_or,
            p_value => 'TRUE'
        );   -- Lock-in / Copy Substance Name Override
        set_coding_preference(
            p_key   => k_coding_icsr_drug_use_reported_name_cn,
            p_value => 'TRUE'
        );
        set_coding_preference(
            p_key   => k_coding_icsr_drug_via_misspelling_phf,
            p_value => 'TRUE'
        );   -- Use Misspelling with PhF
        set_coding_preference(
            p_key   => k_coding_icsr_drug_via_misspelling_str,
            p_value => 'TRUE'
        );   -- Use Misspelling with Str
        set_coding_preference(
            p_key   => k_coding_icsr_drug_via_misspelling_str_phf,
            p_value => 'TRUE'
        );   -- Use Misspelling with Str + PhF
        set_coding_preference(
            p_key         => k_coding_icsr_drug_phf_by_source_slc,
            p_value       => 'PRODUCT_SOURCE',
            p_description => 'Sender local code of the MPD Source you want the Pharm form to be coded to in scientific code.  Default is EDQM if not present'
            ,
            p_visible     => 1
        );   -- HLP-7683 - added key to get PhF to be coding to LEOPARD
        set_coding_preference(
            p_key         => k_coding_icsr_drug_adm_by_source_slc,
            p_value       => 'PRODUCT_SOURCE',
            p_description => 'Sender local code of the MPD Source you want the Pharm form to be coded to in scientific code.  Default is EDQM if not present'
            ,
            p_visible     => 1
        );   -- HLP-7683 - added key to get Adm to be coding to LEOPARD
        log_info('SET_DEFAULTS_DKMA', 'Setting default [ICSR Coding] configuration for DKMA...   ...done!');
    end set_defaults_dkma;

    procedure set_defaults_mhra is
    begin
      -- Set Generic configuration
        set_defaults;

      -- ICSR Coding preferred defaults for MHRA
      -- Keep list sorted alphabetically
        log_debug('SET_DEFAULTS_DKMA', 'Setting default [ICSR Coding] configuration for MHRA...');
        set_coding_preference(
            p_key   => k_coding_icsr_drug_augment_substances,
            p_value => 'FALSE'
        );   -- DKMA cant understand aggregate terms
        set_coding_preference(
            p_key   => k_coding_icsr_drug_blinded_terms,
            p_value => 'BLINDED|PLACEBO|CODE NOT BROKEN'
        );   -- Blinded Terms
        set_coding_preference(
            p_key   => k_coding_icsr_drug_direct_using_eu_name_part_fields,
            p_value => 'FALSE'
        );   -- Use EU Drug Name Part extensions
        set_coding_preference(
            p_key   => k_coding_icsr_drug_substitute_misspellings,
            p_value => 'TRUE'
        );
        set_coding_preference(
            p_key   => k_coding_icsr_drug_use_auth_num,
            p_value => 'TRUE'
        );
        set_coding_preference(
            p_key   => k_coding_icsr_drug_use_reported_name_cn,
            p_value => 'FALSE'
        );
        set_coding_preference(
            p_key   => k_coding_icsr_drug_use_scientific_product,
            p_value => 'TRUE'
        );
        log_info('SET_DEFAULTS_DKMA', 'Setting default [ICSR Coding] configuration for MHRA...   ...done!');
    end set_defaults_mhra;

    procedure set_defaults_leo is
    begin
      -- Set Generic configuration
        set_defaults;

      -- ICSR Coding preferred defaults for LEO
      -- Keep list sorted alphabetically
        log_debug('SET_DEFAULTS_LEO', 'Setting default [ICSR Coding] configuration for LEO...');
        set_coding_preference(
            p_key         => k_coding_via_whodd,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding code especially against the WHODD? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding code especially against the WHODD?
        set_coding_preference(
            p_key         => k_coding_via_whodd_kr_link,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use and add WHODD Korea (KR) Link? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding use and add WHODD Korea (KR) Link?
        set_coding_preference(
            p_key         => k_coding_via_whodd_zh,
            p_value       => 'TRUE',
            p_description => 'Should ICSR Drug Coding use WHODD Chinese? (TRUE/FALSE)',
            p_visible     => 1
        );   -- Should ICSR Drug Coding use WHODD Chinese?
        log_info('SET_DEFAULTS_LEO', 'Setting default [ICSR Coding] configuration for LEO...   ...done!');
    end set_defaults_leo;

    procedure add_tag (
        p_master_id in number,
        p_tag_name  in varchar2
    ) is
    begin
        gom_add_keywords(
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
        gom_remove_keywords(
            p_master_id => p_master_id,
            p_keyword   => p_tag_name,
            p_context   => 'TAG'
        );
    end remove_tag;

    function get_whodd_c_version_id (
        p_short_version in varchar2,
        p_lang_code     in varchar2
    ) return number is
        v_result_id number;
    begin

      -- Get the latest Dictionary version
        select
            max(src.whodd_c_version_id) as whodd_c_version_id
        into v_result_id
        from
            (
                select
                    v.whodd_c_version_id
                from
                    whodd_c_version v
                where
                        v.short_version = nvl(p_short_version, v.short_version)
                    and v.language_code = nvl(p_lang_code, k_default_language)
                order by
                    v.version_date_number desc,
                    v.whodd_c_version_id desc
            ) src;

        return v_result_id;
    exception
        when others then
            return v_result_id;
    end get_whodd_c_version_id;

    function get_whodd_c_version return varchar2 is
        v_result_str varchar2(100 char);
        v_result_id  number;
    begin
      -- Get Dictionary version from config item: WHODD_C_VERSION
        v_result_str := global_config.get_value(
            p_parameter => 'Coding',
            p_key       => 'WHODD_C_VERSION'
        );
        if v_result_str is not null then
         -- Check the dictionary is loaded
            v_result_id := get_whodd_c_version_id(
                p_short_version => v_result_str,
                p_lang_code     => k_default_language
            );
        end if;

      -- Fallback #1: Get Dictionary version from config item: WHODD_VERSION
        if v_result_id is null then
            v_result_str := global_config.get_value(
                p_parameter => 'Coding',
                p_key       => 'WHODD_VERSION'
            );
            if v_result_str is not null then
            -- Check the dictionary is loaded
                v_result_id := get_whodd_c_version_id(
                    p_short_version => v_result_str,
                    p_lang_code     => k_default_language
                );
            end if;

        end if;

      -- Fallback #2: Get the latest Dictionary version
        if v_result_id is null then
            select
                src.short_version
            into v_result_str
            from
                (
                    select
                        v.short_version
                    from
                        whodd_c_version v
                    order by
                        v.version_date_number desc,
                        v.whodd_c_version_id desc,
                        decode(v.language_code, k_default_language, 1, k_lang_code_english, 2,
                               3)
                ) src
            where
                rownum = 1;

        end if;

        return v_result_str;
    exception
        when others then
            return v_result_str;
    end get_whodd_c_version;

    function clean_dbl_spaces (
        p_term in varchar2
    ) return varchar2 is
    begin
      -- Clean multiple spaces
        return trim(regexp_replace(p_term, '\s+', ' '));
    exception
        when others then
            return trim(p_term);
    end clean_dbl_spaces;

    function get_override_name (
        p_term in varchar2
    ) return varchar2 is
    begin
      -- Get the rest of the term, without the part:  (Specific MP: PRD1234)
        return clean_dbl_spaces(regexp_replace(p_term, '\s+\(SPECIFIC\s+.*\)', '', 1, 0,
                                               'i'));
    exception
        when others then
            return clean_dbl_spaces(p_term);
    end get_override_name;

    function get_specific_halo_code (
        p_term in varchar2
    ) return varchar2 is
        v_cleaned varchar2(4000 char);
    begin
        v_cleaned := upper(trim(regexp_replace(p_term, '\s+', ' ')));
      -- Get just the HALO_CODE from a term like "Fred Flintstone (Specific MP: PRD1234)"
        return regexp_substr(v_cleaned, '\s+\(SPECIFIC\s+.*([A-Z][A-Z][A-Z]\d+)\)', 1, 1, 'i',
                             1);
    exception
        when others then
            return null;
    end get_specific_halo_code;

    function clean_term (
        p_term in varchar2
    ) return varchar2 is
        v_term varchar2(4000 char) := upper(p_term);
    begin
      -- Clean multiple spaces
        v_term := trim(regexp_replace(v_term, '\s+', ' '));

      -- Strip code portion
        v_term := trim(regexp_replace(v_term, '\s+\(SPECIFIC\s+.*\)$', ''));
        return v_term;
    end clean_term;

    function clean_strip_term (
        p_term in varchar2
    ) return varchar2 is
    begin
      -- ?
        return clean_term(regexp_replace(p_term, '[^0-9a-zA-Z\(\)]+', ' '));
    exception
        when others then
            return clean_term(p_term);
    end clean_strip_term;

    function get_substance_by_pref_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number is
        v_result mpd_substance.mpd_substance_id%type;
    begin
        log_debug('GET_SUBSTANCE_BY_PREF_NAME', 'BEGIN p_Substance_Name='
                                                || p_substance_name
                                                || ', p_Exclude_Suppressed='
                                                || p_exclude_suppressed);
        select
            src.mpd_substance_id
        into v_result
        from
            (
                select
                    s.mpd_substance_id
                from
                    mpd_substance       s
                    left join vw_lk_mpd_term_type lk on nvl(s.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                where
                        upper(s.substance_preferred_name) = upper(trim(p_substance_name))
                    and s.replaced_date is null
                    and s.nullified_date is null
                    and ( ( nvl(s.suppress_coding_flag, 0) = 0 )
                          and ( p_exclude_suppressed = 1 ) )
                order by
                    nvl(s.suppress_coding_flag, 0),                                             -- Prefer Non-Suppressed
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Auth over Dev, but use custom scope
                    nvl(s.deprecated_flag, 0),                                                  -- Prefer Non-Deprecated
                    s.name_variation_type_id,                                                   -- Prefer Substance over Variant
                    s.mpd_substance_id                                                          -- Deterministic fix.  Take oldest to avoid continuous change in ETL.
            ) src
        where
            rownum = 1;

        log_debug('GET_SUBSTANCE_BY_PREF_NAME', 'END p_Substance_Name='
                                                || p_substance_name
                                                || ', p_Exclude_Suppressed='
                                                || p_exclude_suppressed
                                                || ', Result='
                                                || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_BY_PREF_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;  -- Added per HLP-7546
    end get_substance_by_pref_name;

   -- New consolidated
    function get_substance_by_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number,
        p_exclude_preferred  in number
    ) return number is

        v_term               varchar2(4000 char) := upper(trim(p_substance_name));
        v_exclude_suppressed number :=
            case nvl(p_exclude_suppressed, 0)
                when 1 then
                    1
                else
                    0
            end;
        v_exclude_preferred  number :=
            case nvl(p_exclude_preferred, 0)
                when 1 then
                    1
                else
                    0
            end;
        v_result             mpd_substance.mpd_substance_id%type;
    begin
        log_debug('GET_SUBSTANCE_BY_NAME',
                  'BEGIN p_Substance_Name='
                  || p_substance_name
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', p_Exclude_Preferred='
                  || to_char(p_exclude_preferred));

        select
            src.mpd_substance_id
        into v_result
        from
            (
         -- Reworked
                select
                    min(s.mpd_substance_id) as mpd_substance_id
                from
                         mpd_substance s
                    join mpd_substance_name  sn on s.mpd_substance_id = sn.mpd_substance_id
                    left join vw_lk_mpd_term_type lk on nvl(s.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                where
                        upper(sn.substance_name) = v_term
                    and ( ( ( v_exclude_preferred = 1 )
                            and ( nvl(sn.substance_name_type_id, -1) <> k_snt_preferred ) )
                          or ( v_exclude_preferred = 0 ) )
                    and s.replaced_date is null
                    and s.nullified_date is null
                    and ( ( ( nvl(s.suppress_coding_flag, 0) = 0 )
                            and ( v_exclude_suppressed = 1 ) )
                          or ( v_exclude_suppressed = 0 ) )
                group by
                    nvl(s.suppress_coding_flag, 0),                      -- Prefer Not-Suppressed if Suppressed are not excluded
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),   -- Prefer Auth over Dev, but use custom scope
                    nvl(s.deprecated_flag, 0),                           -- Prefer Non-Deprecated Substance
                    nvl(sn.deprecated_flag, 0),                          -- Prefer Non-Deprecated Substance Name
                    s.name_variation_type_id,                            -- Prefer Substance over Variant
                    nvl(sn.substance_name_type_id, 999)                  -- Prefer Alternate > Alias > Translation > Misspelling > others
                having
                    count(1) = 1           -- Only if the group has 1 distinct Substance   -- HLP-7546
                order by
                    nvl(s.suppress_coding_flag, 0),                                             -- Prefer Non-Suppressed
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Auth over Dev, but use custom scope
                    nvl(s.deprecated_flag, 0),                                                  -- Prefer Non-Deprecated Substance
                    nvl(sn.deprecated_flag, 0),                                                 -- Prefer Non-Deprecated Substance Name
                    s.name_variation_type_id,                                                   -- Prefer Substance over Variant
                    nvl(sn.substance_name_type_id, 999)                                         -- Prefer Alternate > Alias > Translation > Misspelling > others
            ) src
        where
            rownum = 1;   -- Top Group based on preference
        log_debug('GET_SUBSTANCE_BY_NAME',
                  'END p_Substance_Name='
                  || p_substance_name
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', p_Exclude_Preferred='
                  || to_char(p_exclude_preferred)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;  -- Added per HLP-7546
    end get_substance_by_name;   

   -- New wrapper
    function get_substance_by_non_pref_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number is
    begin
        return get_substance_by_name(
            p_substance_name     => p_substance_name,
            p_exclude_suppressed => p_exclude_suppressed,
            p_exclude_preferred  => 1
        );
    end get_substance_by_non_pref_name;   
      
   -- New wrapper
    function get_substance_by_any_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number is
    begin
        return get_substance_by_name(
            p_substance_name     => p_substance_name,
            p_exclude_suppressed => p_exclude_suppressed,
            p_exclude_preferred  => 0
        );
    end get_substance_by_any_name;

    function get_substance_by_misspelling (
        p_substance_name_variation in varchar2,
        p_exclude_suppressed       in number
    ) return number is

        v_result             mpd_substance.mpd_substance_id%type;
        v_term               varchar2(4000 char) := upper(trim(p_substance_name_variation));
        v_exclude_suppressed number :=
            case nvl(p_exclude_suppressed, 0)
                when 1 then
                    1
                else
                    0
            end;
    begin
        log_debug('GET_SUBSTANCE_BY_MISSPELLING',
                  'BEGIN p_Substance_Name_Variation='
                  || p_substance_name_variation
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));
   
      -- Use Substance Misspelling
        begin
            select
                src.mpd_substance_id
            into v_result
            from
                (
            -- Reworked
                    select
                        min(s.mpd_substance_id) as mpd_substance_id
                    from
                             mpd_substance_name_misspelling m
                        join mpd_substance_name  sn on m.standard_name = upper(sn.substance_name)
                        join mpd_substance       s on s.mpd_substance_id = sn.mpd_substance_id
                        left join vw_lk_mpd_term_type lk on nvl(s.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            m.misspelling_name = v_term
                        and m.nullified_date is null
                        and s.replaced_date is null
                        and s.nullified_date is null
                        and ( ( ( nvl(s.suppress_coding_flag, 0) = 0 )
                                and ( v_exclude_suppressed = 1 ) )
                              or ( v_exclude_suppressed = 0 ) )
                    group by
                        nvl(s.suppress_coding_flag, 0),                      -- Prefer Not-Suppressed if Suppressed are not excluded
                        nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),  -- Added per HLP-7546
                        nvl(s.deprecated_flag, 0),                           -- Prefer Non-Deprecated Substance
                        nvl(sn.deprecated_flag, 0),                          -- Prefer Non-Deprecated Substance Name
                        s.name_variation_type_id,                            -- Prefer Substance over Variant -- Added per HLP-7546
                        nvl(sn.substance_name_type_id, 999)                  -- Prefer Alternate > Alias > Translation > Misspelling > others
                    having
                        count(1) = 1                                     -- Only if the group has 1 distinct Substance  -- changed per HLP-7546
                    order by
                        nvl(s.suppress_coding_flag, 0),                                             -- Prefer Non-Suppressed
                        nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Auth over Dev, but use custom scope
                        nvl(s.deprecated_flag, 0),                                                  -- Prefer Non-Deprecated Substance
                        nvl(sn.deprecated_flag, 0),                                                 -- Prefer Non-Deprecated Substance Name
                        s.name_variation_type_id,                                                   -- Prefer Substance over Variant
                        nvl(sn.substance_name_type_id, 999)                                         -- Prefer Alternate > Alias > Translation > Misspelling > others
                ) src
            where
                rownum = 1;   -- Top Group based on preference
        exception
            when no_data_found then
                v_result := null;
        end;

      -- Use Drug Misspelling?
        if
            ( v_result is null )
            and get_coding_preference(p_key => k_coding_icsr_drug_sub_via_drug_misspelling)
        then
            begin
                select
                    src.mpd_substance_id
                into v_result
                from
                    (
               -- Reworked
                        select
                            min(s.mpd_substance_id) as mpd_substance_id
                        from
                                 mpd_pi_misspelling m
                            join mpd_substance_name  sn on m.standard_name = upper(sn.substance_name)
                            join mpd_substance       s on s.mpd_substance_id = sn.mpd_substance_id
                            left join vw_lk_mpd_term_type lk on nvl(s.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.misspelling_name = v_term
                            and m.nullified_date is null
                            and s.replaced_date is null
                            and s.nullified_date is null
                            and ( ( ( nvl(s.suppress_coding_flag, 0) = 0 )
                                    and ( v_exclude_suppressed = 1 ) )
                                  or ( v_exclude_suppressed = 0 ) )
                        group by
                            nvl(s.suppress_coding_flag, 0),                      -- Prefer Not-Suppressed if Suppressed are not excluded
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),   -- Added per HLP-7546
                            nvl(s.deprecated_flag, 0),                           -- Prefer Non-Deprecated Substance
                            nvl(sn.deprecated_flag, 0),                          -- Prefer Non-Deprecated Substance Name
                            s.name_variation_type_id,                            -- Prefer Substance over Variant -- Added per HLP-7546
                            nvl(sn.substance_name_type_id, 999)                  -- Prefer Alternate > Alias > Translation > Misspelling > others
                        having
                            count(1) = 1           -- Only if the group has 1 distinct Substance -- Added per HLP-7546
                        order by
                            nvl(s.suppress_coding_flag, 0),                                             -- Prefer Non-Suppressed
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Auth over Dev, but use custom scope
                            nvl(s.deprecated_flag, 0),                                                  -- Prefer Non-Deprecated Substance
                            nvl(sn.deprecated_flag, 0),                                                 -- Prefer Non-Deprecated Substance Name
                            s.name_variation_type_id,                                                   -- Prefer Substance over Variant
                            nvl(sn.substance_name_type_id, 999)                                         -- Prefer Alternate > Alias > Translation > Misspelling > others   -- HLP-7546
                    ) src
                where
                    rownum = 1;   -- Top Group based on preference
            exception
                when no_data_found then
                    v_result := null;
            end;
        end if;

        log_debug('GET_SUBSTANCE_BY_MISSPELLING',
                  'END p_Substance_Name_Variation='
                  || p_substance_name_variation
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SUBSTANCE_BY_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;  -- Added per HLP-7546
    end get_substance_by_misspelling;

    function get_specific_pi_from_mp (
        p_mpd_mp_id          in number,
        p_exclude_suppressed in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_SPECIFIC_PI_FROM_MP', 'BEGIN p_MPD_MP_ID='
                                             || p_mpd_mp_id
                                             || ', p_Exclude_Suppressed='
                                             || p_exclude_suppressed);
        select
            mpd_pi_id
        into v_result
        from
            (
                select
                    src.mpd_pi_id
                from
                    (
                        select
                            lnk.mpd_pi_id,
                            lnk.mpd_mp_id,
                            pi.product_name_variation,
                            pi.product_name_variation_display,
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) coding_scope_id,
                            pi.product_type_id,
                            pi.suppress_coding_flag,
                            (
                                select
                                    count(1)
                                from
                                    mpd_pi_link_mp lnk2
                                where
                                        lnk2.mpd_pi_id = lnk.mpd_pi_id
                                    and lnk2.nullified_date is null
                            )                                                                   c
                        from
                                 mpd_pi_link_mp lnk
                            join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                lnk.mpd_mp_id = p_mpd_mp_id
                            and lnk.nullified_date is null
                            and pi.nullified_date is null
                            and ( ( ( nvl(pi.suppress_coding_flag, 0) = 0 )
                                    and ( p_exclude_suppressed = 1 ) )
                                  or ( p_exclude_suppressed = 0 ) )
                    ) src
                order by
                    nvl(src.suppress_coding_flag, 0),
                    src.coding_scope_id desc,
                    src.name_variation_type_id desc,
                    nvl(src.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                    length(nvl(src.product_name_variation_display, src.product_name_variation)) desc,   -- Code to the lowest level which matches
                    src.c,
                    src.mpd_pi_id
            )
        where
            rownum = 1;

        log_debug('GET_SPECIFIC_PI_FROM_MP', 'END p_MPD_MP_ID='
                                             || p_mpd_mp_id
                                             || ', p_Exclude_Suppressed='
                                             || p_exclude_suppressed
                                             || ', Result='
                                             || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SPECIFIC_PI_FROM_MP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;   -- HLP-7546
    end get_specific_pi_from_mp;

    function get_specific_pi_from_pp (
        p_mpd_mp_pp_id       in number,
        p_exclude_suppressed in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_SPECIFIC_PI_FROM_PP',
                  'BEGIN p_MPD_MP_PP_ID='
                  || p_mpd_mp_pp_id
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));

        select
            mpd_pi_id
        into v_result
        from
            (
                select
                    src.mpd_pi_id
                from
                    (
                        select
                            lnk.mpd_pi_id,
                            lnk.mpd_mp_id,
                            pi.product_name_variation,
                            pi.product_name_variation_display,
                            pi.name_variation_type_id,
                            lk.lk_mpd_term_type_coding_scope as coding_scope_id,
                            pi.product_type_id,
                            pi.suppress_coding_flag,
                            (
                                select
                                    count(1)
                                from
                                    mpd_pi_link_mp lnk2
                                where
                                        lnk2.mpd_pi_id = lnk.mpd_pi_id
                                    and lnk2.nullified_date is null
                            )                                c
                        from
                                 mpd_mp_pp pp
                            join mpd_pi_link_mp      lnk on pp.mpd_mp_id = lnk.mpd_mp_id
                            join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                pp.mpd_mp_pp_id = p_mpd_mp_pp_id
                            and lnk.nullified_date is null
                            and pi.nullified_date is null
                            and ( ( nvl(pi.suppress_coding_flag, 0) = 0 )
                                  and ( p_exclude_suppressed = 1 ) )
                    ) src
                order by
                    nvl(src.suppress_coding_flag, 0),
                    src.coding_scope_id desc,
                    src.name_variation_type_id desc,
                    nvl(src.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                    length(src.product_name_variation) desc,   -- Code to the lowest level which matches
                    src.c,
                    src.mpd_pi_id
            )
        where
            rownum = 1;

        log_debug('GET_SPECIFIC_PI_FROM_PP',
                  'END p_MPD_MP_PP_ID='
                  || p_mpd_mp_pp_id
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_SPECIFIC_PI_FROM_PP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;   -- HLP-7546
    end get_specific_pi_from_pp;

    function get_specific_mp_from_pi (
        p_mpd_pi_id          in number,
        p_exclude_suppressed in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_SPECIFIC_MP_FROM_PI',
                  'BEGIN p_MPD_PI_ID='
                  || p_mpd_pi_id
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));

        select
            lnk.mpd_mp_id
        into v_result
        from
                 mpd_pi_link_mp lnk
            join mpd_mp mp on lnk.mpd_mp_id = mp.mpd_mp_id
        where
                lnk.mpd_pi_id = p_mpd_pi_id
            and lnk.nullified_date is null
            and ( ( nvl(mp.suppress_coding_flag, 0) = 0 )
                  and ( p_exclude_suppressed = 1 ) );

        log_debug('GET_SPECIFIC_MP_FROM_PI',
                  'END p_MPD_PI_ID='
                  || p_mpd_pi_id
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
         -- Nothing to return
            return null;
        when too_many_rows then
         -- Don't return anything if there is more than one match
            return null;
        when others then
         -- Log Error
            log_error('GET_SPECIFIC_MP_FROM_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;   -- HLP-7546
    end get_specific_mp_from_pi;

    function get_specific_mp_halo_code_from_pi (
        p_mpd_pi_id          in number,
        p_exclude_suppressed in number
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_SPECIFIC_MP_HALO_CODE_FROM_PI',
                  'BEGIN p_MPD_PI_ID='
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));
        select
            min(lnk.halo_code_mp)
        into v_result
        from
                 mpd_pi_link_mp lnk
            join mpd_mp             mp on lnk.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm on mp.master_id = gpm.master_id
                                           and mp.revision = gpm.revision
                                           and current_revision = 1 --needed as we there could be links to older MP_IDs  -- DL: REVIEW
        where
                lnk.mpd_pi_id = p_mpd_pi_id
            and lnk.nullified_date is null
            and ( ( nvl(mp.suppress_coding_flag, 0) = 0 )
                  and ( p_exclude_suppressed = 1 ) )
        having
            count(1) = 1;

        log_debug('GET_SPECIFIC_MP_HALO_CODE_FROM_PI',
                  'END p_MPD_PI_ID='
                  || p_mpd_pi_id
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
         -- Nothing to return
            return null;
        when too_many_rows then
         -- Don't return anything if there is more than one match
            return null;
        when others then
         -- Log Error
            log_error('GET_SPECIFIC_MP_HALO_CODE_FROM_PI',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_specific_mp_halo_code_from_pi;

    function get_specific_php_halo_code_from_prd_halo_code (
        p_halo_code_mp in varchar2
    ) return varchar2 is
        v_result varchar2(60 char);
    begin
        log_debug('GET_SPECIFIC_PHP_HALO_CODE_FROM_PRD_HALO_CODE', 'BEGIN p_Halo_Code_MP=' || p_halo_code_mp);
        select
            min(pp.halo_code)
        into v_result
        from
                 mpd_mp mp
            join gom_process_master gpm on mp.master_id = gpm.master_id
                                           and mp.revision = gpm.revision
                                           and gpm.current_revision = 1
            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
        where
            mp.halo_code = upper(p_halo_code_mp)
        having
            count(1) = 1;

        log_debug('GET_SPECIFIC_PHP_HALO_CODE_FROM_PRD_HALO_CODE', 'END p_Halo_Code_MP='
                                                                   || p_halo_code_mp
                                                                   || ', Result='
                                                                   || v_result);
        return v_result;
    exception
        when no_data_found then
         -- Nothing to return
            return null;
        when too_many_rows then
         -- Don't return anything if there is more than one match
            return null;
        when others then
         -- Log Error
            log_error('GET_SPECIFIC_PHP_HALO_CODE_FROM_PRD_HALO_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_specific_php_halo_code_from_prd_halo_code;

    procedure get_icsr_master_revision_by_id (
        p_icsr_id   in number,
        p_master_id out number,
        p_revision  out number
    ) is
        v_icsr_master_id gom_e2br3_g_k.master_id%type;
        v_icsr_revision  gom_e2br3_g_k.revision%type;
    begin
        log_debug('GET_ICSR_MASTER_REVISION_BY_ID', 'BEGIN p_ICSR_ID=' || p_icsr_id);

      -- Get the Master ID + Revision for this Safety Report ID
        select
            master_id,
            revision
        into
            v_icsr_master_id,
            v_icsr_revision
        from
            gom_e2br3_c sr
        where
            sr.id = p_icsr_id;     
   
      -- Return result
        p_master_id := v_icsr_master_id;
        p_revision := v_icsr_revision;
        log_debug('GET_ICSR_MASTER_REVISION_BY_ID', 'END p_ICSR_ID='
                                                    || p_icsr_id
                                                    || ', Result p_Master_ID='
                                                    || p_master_id
                                                    || ', p_Revision='
                                                    || p_revision);

    exception
        when no_data_found then
            null;
        when others then
         -- Log Error
            log_error('GET_ICSR_MASTER_REVISION_BY_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_icsr_master_revision_by_id;

   -- Build a Scientific Code only for a given Drug (don't code)
    function get_sci_code_for_icsr_drug (
        p_drug_id in number
    ) return varchar2 is

        v_pharm_form_halo_code  varchar2(60 char);
        v_pharm_form_who_code   varchar2(60 char);
        v_dosage_strength       varchar2(4000 char);
        v_sci_code_subs         varchar2(4000 char);
        v_sci_code_str          varchar2(4000 char);
        v_sci_code              varchar2(4000 char);
        v_phf_coding_source_slc varchar2(100 char);
        v_count                 number;
        v_count_str             number;
    begin
        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'BEGIN p_Drug_ID=' || p_drug_id);

      -- ********************* Get Substances from reported Drug Substances *********************

      -- Build the Scientific Code for Substances alone (use distinct - Substances could be duplicated)
        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Drug...');
        begin
            select
                rtrim(
                    listagg(distinct 'AI=' || s.halo_code, ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_subs,
                count(1)   c  -- Ingredients
            into
                v_sci_code_subs,
                v_count
            from
                     gom_e2br3_g_k_2_3_r rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.product_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'No coded Substances found for building Scientific Code or not all substances coded!'
                );
                v_sci_code_subs := null;
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                          'Error building Scientific Code for Drug, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Drug result: '
                                               || v_sci_code_subs
                                               || ';'
                                               || v_sci_code_str);

      -- No Substances?
        if nvl(v_sci_code_subs, 'AI=') in ( 'AI=', 'AI=;' )
           or ( nvl(v_count, 0) = 0 ) then
         -- No Substances:  Clean the codes
         -- N.B. We can continue to gather Strength + Pharm form for trial by reported Drug name (not Substance)
            v_sci_code_subs := null;
            v_sci_code := null;
        else
         -- Build Scientific Code, starting with Substances.
            v_sci_code := upper(trim(v_sci_code_subs));
        end if;

      -- ********************* Get Strength info from reported Substances *********************

      -- Many Substances with Strength info (value + UoM)
      -- Build the Scientific Code for Strengths for >=1 reported Substance.  Cant use Dosage text.
        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Many Substances with Strength info...');
        begin
            select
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
                    ';') as sci_code_str,   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_g_k_2_3_r rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.product_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.g_k_2_3_r_3a, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.g_k_2_3_r_3b, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'No coded Substances found for building Scientific Code with Strength info!')
                ;
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                          'Error building Scientific Code with Strength info, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Many Substances with Strength info, result: '
                                               || v_sci_code_subs
                                               || ';'
                                               || v_sci_code_str);

      -- Many Substances without Strength info
      -- Build the Scientific Code for Strengths for >1 reported Substance.  Cant use Dosage text.
        if v_sci_code_str is null then
            log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Many Substances without Strength info...');
            begin
                select
                    count(1) c  -- Ingredients
                into v_count_str
                from
                         gom_e2br3_g_k_2_3_r rs
                    join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                where
                    rs.product_id = p_drug_id
                having count(1) > 1   -- Drug has MORE THAN ONE child Substance
                       and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
            exception
                when no_data_found then
                    log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'No coded Substances found for building Scientific Code without Strength info!'
                    );
                when others then
                    log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                              'Error building Scientific Code without Strength info, exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

            log_info('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Many Substances without Strength info, result: ' || v_sci_code_subs
            );
        end if;

      -- Aggregate Strength from GOM_E2BR3_G_K_2_3_R
        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text...');
        begin
            select
                rtrim(
                    listagg(distinct 'ST=('
                                     || v_dosage_strength
                                     || ')', ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_str,  -- Get Strength, even as text   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_g_k_2_3_r rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.product_id = p_drug_id
            having count(1) = 1   -- Drug has only ONE child Substance
                   and sum(
                case
                    when v_dosage_strength is not null then
                        1
                    else
                        0
                end
            ) = count(1)  -- All (1) Substance records have a Strength value + UoM, or a Dosage Text   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'No coded Substances found for building Scientific Code without Strength info or Dosage Text!'
                );
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                          'Error building Scientific Code without Strength info or Dosage Text, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text, result: '
                                               || v_sci_code_subs
                                               || ';'
                                               || v_sci_code_str);

      -- ********************* Get Strength info from reported Drug Dosage *********************

      -- Single Substance
      -- Build the Scientific Code for Strengths for ==1 reported Substance.  Can use Dosage text.
        if v_sci_code_str is null then

         -- Get distinct Dosage Strength from G.k.4.r.1a + G.k.4.r.1b
            log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Get Dosage Strength from Drug Dosage...');
            begin
                select distinct
                    trim(replace(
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
                    ))   -- Prefer Value + UoM.  Otherwise Dosage free text.  -- HLP-7411: Delimiter to match.  HLP-7555: Added PIPE to be consistent between quantity and UoM
                into v_dosage_strength
                from
                    gom_e2br3_g_k_4_r dd
                where
                    dd.product_id = p_drug_id;

            -- HLP-7411: Add leading zero if missing
                if substr(v_dosage_strength, 1, 1) in ( '.', ',' ) then
                    v_dosage_strength := '0' || v_dosage_strength;
                end if;

            exception
                when too_many_rows then
                    log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Performing lookup for Dosage Strength for p_Drug_ID='
                                                            || p_drug_id
                                                            || ', yields multiple Pharm Form HALO_CODEs.');
                when no_data_found then
                    log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Performing lookup for Dosage Strength for p_Drug_ID='
                                                            || p_drug_id
                                                            || ', yields no Pharm Form HALO_CODEs.');
                when others then
                    log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                              'Error fetching Dosage Strength, exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

            log_info('GET_SCI_CODE_FOR_ICSR_DRUG', 'Get Dosage Strength from Drug Dosage, result: '
                                                   || v_sci_code_subs
                                                   || ';'
                                                   || v_sci_code_str);
        end if;

      -- Append Strength
        if ( v_sci_code_str is not null ) then
            v_sci_code := v_sci_code
                          || ';'
                          || trim(v_sci_code_str);
        end if;

      -- ********************* Get Pharm Form info *********************

      --   MPD_ST_PHARM_FORM_ID   = MPD Coding result
      --   WHO_PHARM_FORM_ID      = WHO Coding result

      -- 1. Get Coded Pharm Form from Drug GOM_E2BR3_G_K
        select
            lk.halo_code,
            d.who_pharm_form_id
        into
            v_pharm_form_halo_code,
            v_pharm_form_who_code
        from
            gom_e2br3_g_k     d
            left join mpd_st_pharm_form lk on d.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
        where
                d.id = p_drug_id
            and rownum = 1;

        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Fetched Drug Pharm Form v_Pharm_Form_HALO_CODE='
                                                || v_pharm_form_halo_code
                                                || ', v_Pharm_Form_WHO_CODE='
                                                || v_pharm_form_who_code);

      -- 2. Get MPD Coded Pharm Form from Drug Dosage GOM_E2BR3_G_K_4_R (Fallback)
        if ( v_pharm_form_halo_code is null ) then
            begin
                select distinct
                    lk.halo_code
                into v_pharm_form_halo_code
                from
                    gom_e2br3_g_k_4_r dd
                    left join mpd_st_pharm_form lk on dd.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
                where
                    dd.product_id = p_drug_id;

                log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Fetched Drug Pharm Form v_Pharm_Form_HALO_CODE=' || v_pharm_form_halo_code);
            exception
                when others then
                    null;
            end;
        end if;

      -- 3. Get WHO Coded Pharm Form from Drug Dosage GOM_E2BR3_G_K_4_R (Fallback)
        if ( v_pharm_form_who_code is null ) then
            begin
                select distinct
                    dd.who_pharm_form_id
                into v_pharm_form_who_code
                from
                    gom_e2br3_g_k_4_r dd
                where
                    dd.product_id = p_drug_id;

                log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Fetched Drug Pharm Form v_Pharm_Form_WHO_CODE=' || v_pharm_form_who_code);
            exception
                when others then
                    null;
            end;
        end if;

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- ICSR coded in EDQM so need to look up in prefered source as per configuration
      -- HLP-7683 refactored:  User selects internal Pharm Form ID in CODELIST field, but EDQM value is linked as the parent of the internal code.
      -- HLP-7683 refactored:  Get parent Pharm Form where the Source is v_phf_coding_source_slc (EDQM).
        begin
            v_pharm_form_halo_code := nvl(
                mpd_lookups.get_pharm_form_parent_id(
                    p_halo_code        => v_pharm_form_halo_code,
                    p_halo_code_source => mpd_lookups.get_source_halo_code_by_slc(p_sender_local_code => v_phf_coding_source_slc)
                ),
                v_pharm_form_halo_code
            );
        exception
            when others then
                null;
        end;

        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'Fetched Drug Pharm Form parent v_Pharm_Form_HALO_CODE=' || v_pharm_form_halo_code);

      -- Append MPD Pharm Form
        if ( v_pharm_form_halo_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PF='
                          || upper(trim(v_pharm_form_halo_code));   -- HLP-7411: Fix sub code - should be PF!
        end if;

      -- Append WHOD Pharm Form
        if ( v_pharm_form_who_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PFWHO=PHFWHO'
                          || upper(trim(v_pharm_form_who_code));
        end if;

      -- Clean code
        v_sci_code := ltrim(
            rtrim(v_sci_code, ';'),
            ';'
        );
        log_debug('GET_SCI_CODE_FOR_ICSR_DRUG', 'END p_Drug_ID='
                                                || p_drug_id
                                                || ';  Result='
                                                || v_sci_code);
        return v_sci_code;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_CODE_FOR_ICSR_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_sci_code_for_icsr_drug;

   -- Build a Scientific Code only for a given Parent Past Drug (don't code)
    function get_sci_code_for_icsr_prpd_drug (
        p_drug_id in number
    ) return varchar2 is

        v_pharm_form_halo_code  varchar2(60 char);
        v_pharm_form_who_code   varchar2(60 char);
        v_dosage_strength       varchar2(4000 char);
        v_sci_code_subs         varchar2(4000 char);
        v_sci_code_str          varchar2(4000 char);
        v_sci_code              varchar2(4000 char);
        v_phf_coding_source_slc varchar2(100 char);
        v_count                 number;
        v_count_str             number;
    begin
        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'BEGIN p_Drug_ID=' || p_drug_id);

      -- ********************* Get Substances from reported Parent Past Drug Substances *********************

      -- Build the Scientific Code (use distinct - Substances could be duplicated)
        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Parent Past Drug...');
        begin
            select
                rtrim(
                    listagg(distinct 'AI=' || s.halo_code, ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_subs,
                count(1)   c  -- Ingredients
            into
                v_sci_code_subs,
                v_count
            from
                     gom_e2br3_d_10_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_10_8_r_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'No coded Substances found for building Scientific Code or not all substances coded!'
                );
                v_sci_code_subs := null;
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG',
                          'Error building Scientific Code for Parent Past Drug, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Parent Past Drug result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- No Substances?
        if nvl(v_sci_code_subs, 'AI=') in ( 'AI=', 'AI=;' )
           or ( nvl(v_count, 0) = 0 ) then
         -- No Substances:  Clean the codes
         -- N.B. We can continue to gather Strength + Pharm form for trial by reported Drug name (not Substance)
            v_sci_code_subs := null;
            v_sci_code := null;
        else
         -- Build Scientific Code, starting with Substances.
            v_sci_code := upper(trim(v_sci_code_subs));
        end if;

      -- ********************* Get Strength info from reported Substances *********************

      -- Many Substances with Strength info (value + UoM)
      -- Get Sci Code with reported Substance strengths for >=1 reported Substance.  Cant use Dosage text.
        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Many Substances with Strength info...');
        begin
            select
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
                    ';') as sci_code_str,   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_d_10_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_10_8_r_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.substance_strength_value, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.substance_strength_unit, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'No coded Substances found for building Scientific Code with Strength info!'
                );
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG',
                          'Error building Scientific Code with Strength info, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Many Substances with Strength info, result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- Many Substances without Strength info
      -- Get Sci Code with reported Substance strengths for >1 reported Substance.  Cant use Dosage text.
        if v_sci_code_str is null then
            log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Many Substances without Strength info...');
            begin
                select
                    count(1) c  -- Ingredients
                into v_count_str
                from
                         gom_e2br3_d_10_8_r_substance rs
                    join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                where
                    rs.gom_e2br3_d_10_8_r_id = p_drug_id
                having count(1) > 1   -- Drug has MORE THAN ONE child Substance
                       and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
            exception
                when no_data_found then
                    log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'No coded Substances found for building Scientific Code without Strength info!'
                    );
                when others then
                    log_error('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG',
                              'Error building Scientific Code without Strength info, exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

            log_info('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Many Substances without Strength info, result: ' || v_sci_code_subs
            );
        end if;

      -- Aggregate Strength from GOM_E2BR3_D_10_8_R_SUBSTANCE
        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text...'
        );
        begin
            select
                rtrim(
                    listagg(distinct 'ST=('
                                     || v_dosage_strength
                                     || ')', ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_str,  -- Get Strength, even as text   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_d_10_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_10_8_r_id = p_drug_id
            having count(1) = 1   -- Drug has only ONE child Substance
                   and sum(
                case
                    when v_dosage_strength is not null then
                        1
                    else
                        0
                end
            ) = count(1)  -- All (1) Substance records have a Strength value + UoM, or a Dosage Text   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'No coded Substances found for building Scientific Code without Strength info or Dosage Text!'
                );
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG',
                          'Error building Scientific Code without Strength info or Dosage Text, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text, result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- Append Strength
        if ( v_sci_code_str is not null ) then
            v_sci_code := v_sci_code
                          || ';'
                          || trim(v_sci_code_str);
        end if;

      -- ********************* Get Pharm Form info *********************

      --   MPD_ST_PHARM_FORM_ID      = MPD Coding result
      --   WHO_PHARM_FORM_ID         = WHO Coding result

      -- 1. Get Coded Pharm Form from Drug from GOM_E2BR3_D_10_8_R
        select
            d.mpd_st_pharm_form_id,
            d.who_pharm_form_id
        into
            v_pharm_form_halo_code,
            v_pharm_form_who_code
        from
            gom_e2br3_d_10_8_r d
            left join mpd_st_pharm_form  lk on d.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
        where
                d.id = p_drug_id
            and rownum = 1;

        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Fetched Drug Pharm Form v_Pharm_Form_HALO_CODE='
                                                     || v_pharm_form_halo_code
                                                     || ', v_Pharm_Form_WHO_CODE='
                                                     || v_pharm_form_who_code);

      -- No Dosage for Parent Past Drug

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- ICSR coded in EDQM so need to look up in prefered source as per configuration
      -- HLP-7683 refactored:  User selects internal Pharm Form ID in CODELIST field, but EDQM value is linked as the parent of the internal code.
      -- HLP-7683 refactored:  Get parent Pharm Form where the Source is v_phf_coding_source_slc (EDQM).
        begin
            v_pharm_form_halo_code := nvl(
                mpd_lookups.get_pharm_form_parent_id(
                    p_halo_code        => v_pharm_form_halo_code,
                    p_halo_code_source => mpd_lookups.get_source_halo_code_by_slc(p_sender_local_code => v_phf_coding_source_slc)
                ),
                v_pharm_form_halo_code
            );
        exception
            when others then
                null;
        end;

        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'Fetched Drug Pharm Form parent v_Pharm_Form_HALO_CODE=' || v_pharm_form_halo_code
        );

      -- Append MPD Pharm Form
        if ( v_pharm_form_halo_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PF='
                          || upper(trim(v_pharm_form_halo_code));   -- HLP-7411: Fix sub code - should be PF!
        end if;

      -- Append WHOD Pharm Form
        if ( v_pharm_form_who_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PFWHO=PHFWHO'
                          || upper(trim(v_pharm_form_who_code));
        end if;

      -- Clean code
        v_sci_code := ltrim(
            rtrim(v_sci_code, ';'),
            ';'
        );
        log_debug('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG', 'END p_Drug_ID=' || v_sci_code);
        return v_sci_code;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_CODE_FOR_ICSR_PRPD_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_sci_code_for_icsr_prpd_drug;

   -- Build a Scientific Code only for a given Patient Past Drug (don't code)
    function get_sci_code_for_icsr_ptpd_drug (
        p_drug_id in number
    ) return varchar2 is

        v_pharm_form_halo_code  varchar2(60 char);
        v_pharm_form_who_code   varchar2(60 char);
        v_dosage_strength       varchar2(4000 char);
        v_sci_code_subs         varchar2(4000 char);
        v_sci_code_str          varchar2(4000 char);
        v_sci_code              varchar2(4000 char);
        v_phf_coding_source_slc varchar2(4000 char);
        v_count                 number;
        v_count_str             number;
    begin
        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'BEGIN p_Drug_ID=' || p_drug_id);

      -- ********************* Get Substances from reported Patient Past Drug Substances *********************

      -- Build the Scientific Code (use distinct - Substances could be duplicated)
        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Patient Past Drug...');
        begin
            select
                rtrim(
                    listagg(distinct 'AI=' || s.halo_code, ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_subs,
                count(1)   c  -- Ingredients
            into
                v_sci_code_subs,
                v_count
            from
                     gom_e2br3_d_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_8_r_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'No coded Substances found for building Scientific Code or not all substances coded!'
                );
                v_sci_code_subs := null;
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG',
                          'Error building Scientific Code for Patient Past Drug, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Patient Past Drug result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- No Substances?
        if nvl(v_sci_code_subs, 'AI=') in ( 'AI=', 'AI=;' )
           or ( nvl(v_count, 0) = 0 ) then
         -- No Substances:  Clean the codes
         -- N.B. We can continue to gather Strength + Pharm form for trial by reported Drug name (not Substance)
            v_sci_code_subs := null;
            v_sci_code := null;
        else
         -- Build Scientific Code, starting with Substances.
            v_sci_code := upper(trim(v_sci_code_subs));
        end if;

      -- ********************* Get Strength info from reported Substances *********************

      -- Many Substances with Strength info (value + UoM)
      -- Get Sci Code with reported Substance strengths for >=1 reported Substance.  Cant use Dosage text.
        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Many Substances with Strength info...');
        begin
            select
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
                    ';') as sci_code_str,   -- We have Strength for all Substances   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_d_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_8_r_id = p_drug_id
            having count(1) >= 1   -- Drug has AT LEAST ONE child Substance
                   and sum(nvl2(rs.substance_strength_value, 1, 0)) = count(1)  -- All Substance records have a Strength value   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(rs.substance_strength_unit, 1, 0)) = count(1)  -- All Substance records have a Strength UoM   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'No coded Substances found for building Scientific Code with Strength info!'
                );
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG',
                          'Error building Scientific Code with Strength info, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Many Substances with Strength info, result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- Many Substances without Strength info
      -- Get Sci Code with reported Substance strengths for >1 reported Substance.  Cant use Dosage text.
        if v_sci_code_str is null then
            log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Many Substances without Strength info...');
            begin
                select
                    count(1) c  -- Ingredients
                into v_count_str
                from
                         gom_e2br3_d_8_r_substance rs
                    join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                where
                    rs.gom_e2br3_d_8_r_id = p_drug_id
                having count(1) > 1   -- Drug has MORE THAN ONE child Substance
                       and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
            exception
                when no_data_found then
                    log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'No coded Substances found for building Scientific Code without Strength info!'
                    );
                when others then
                    log_error('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG',
                              'Error building Scientific Code without Strength info, exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

            log_info('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Many Substances without Strength info, result: ' || v_sci_code_subs
            );
        end if;

      -- Aggregate Strength from GOM_E2BR3_D_8_R_SUBSTANCE
        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text...'
        );
        begin
            select
                rtrim(
                    listagg(distinct 'ST=('
                                     || v_dosage_strength
                                     || ')', ';') within group(
                    order by
                        s.halo_code
                    ),
                    ';') as sci_code_str,  -- Get Strength, even as text   -- HLP-7411: Use delimiter and format numeric part of strength
                count(1)   c  -- Ingredients
            into
                v_sci_code_str,
                v_count_str
            from
                     gom_e2br3_d_8_r_substance rs
                join map_icsr_substance_term m on rs.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                left join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
            where
                rs.gom_e2br3_d_8_r_id = p_drug_id
            having count(1) = 1   -- Drug has only ONE child Substance
                   and sum(
                case
                    when v_dosage_strength is not null then
                        1
                    else
                        0
                end
            ) = count(1)  -- All (1) Substance records have a Strength value + UoM, or a Dosage Text   -- HLP-7411: Needs to have both Strength value + UoM
                   and sum(nvl2(m.mpd_substance_id, 1, 0)) = count(1);  -- All Substance records are coded
        exception
            when no_data_found then
                log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'No coded Substances found for building Scientific Code without Strength info or Dosage Text!'
                );
            when others then
                log_error('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG',
                          'Error building Scientific Code without Strength info or Dosage Text, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_info('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Building Sci. Code. for Single Substances without Strength info or Dosage Text, result: '
                                                    || v_sci_code_subs
                                                    || ';'
                                                    || v_sci_code_str);

      -- Append Strength
        if ( v_sci_code_str is not null ) then
            v_sci_code := v_sci_code
                          || ';'
                          || trim(v_sci_code_str);
        end if;

      -- ********************* Get Pharm Form info *********************

      --   MPD_ST_PHARM_FORM_ID   = MPD Coding result
      --   WHO_PHARM_FORM_ID      = WHO Coding result

      -- Get Coded Pharm Form from Drug
        select
            d.mpd_st_pharm_form_id,
            d.who_pharm_form_id
        into
            v_pharm_form_halo_code,
            v_pharm_form_who_code
        from
            gom_e2br3_d_8_r   d
            left join mpd_st_pharm_form lk on d.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
        where
                d.id = p_drug_id
            and rownum = 1;

        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Fetched Drug Pharm Form v_Pharm_Form_HALO_CODE='
                                                     || v_pharm_form_halo_code
                                                     || ', v_Pharm_Form_WHO_CODE='
                                                     || v_pharm_form_who_code);

      -- No Dosage for Patient Past Drug

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- ICSR coded in EDQM so need to look up in prefered source as per configuration
      -- HLP-7683 refactored:  User selects internal Pharm Form ID in CODELIST field, but EDQM value is linked as the parent of the internal code.
      -- HLP-7683 refactored:  Get parent Pharm Form where the Source is v_phf_coding_source_slc (EDQM).
        begin
            v_pharm_form_halo_code := nvl(
                mpd_lookups.get_pharm_form_parent_id(
                    p_halo_code        => v_pharm_form_halo_code,
                    p_halo_code_source => mpd_lookups.get_source_halo_code_by_slc(p_sender_local_code => v_phf_coding_source_slc)
                ),
                v_pharm_form_halo_code
            );
        exception
            when others then
                null;
        end;

        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'Fetched Drug Pharm Form parent v_Pharm_Form_HALO_CODE=' || v_pharm_form_halo_code
        );

      -- Append MPD Pharm Form
        if ( v_pharm_form_halo_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PF='
                          || upper(trim(v_pharm_form_halo_code));   -- HLP-7411: Fix sub code - should be PF!
        end if;

      -- Append WHOD Pharm Form
        if ( v_pharm_form_who_code is not null ) then
            v_sci_code := v_sci_code
                          || ';PFWHO=PHFWHO'
                          || upper(trim(v_pharm_form_who_code));
        end if;

      -- Clean code
        v_sci_code := ltrim(
            rtrim(v_sci_code, ';'),
            ';'
        );
        log_debug('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG', 'END p_Drug_ID=' || v_sci_code);
        return v_sci_code;
    exception
        when others then
         -- Log Error
            log_error('GET_SCI_CODE_FOR_ICSR_PTPD_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_sci_code_for_icsr_ptpd_drug;

    function map_rep_term_coded (
        p_map_rep_term_id in number
    ) return boolean is
        v_count  number := 0;
        v_result boolean := false;
    begin
        log_debug('MAP_REP_TERM_CODED', 'BEGIN p_Map_Rep_Term_ID=' || p_map_rep_term_id);
        select
            count(1)
        into v_count
        from
            map_reported_term m
        where
                map_reported_term_id = p_map_rep_term_id
            and mpd_pi_id is not null;

        if v_count > 0 then
            v_result := true;
        end if;
        log_debug('MAP_REP_TERM_CODED', 'END p_Map_Rep_Term_ID=' || p_map_rep_term_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('MAP_REP_TERM_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end map_rep_term_coded;

    function map_rep_sub_term_coded (
        p_map_rep_sub_term_id in number
    ) return boolean is
        v_count  number := 0;
        v_result boolean := false;
    begin
        log_debug('MAP_REP_SUB_TERM_CODED', 'BEGIN p_Map_Rep_Sub_Term_ID=' || p_map_rep_sub_term_id);
        select
            count(1)
        into v_count
        from
            map_icsr_substance_term m
        where
                m.map_icsr_substance_term_id = p_map_rep_sub_term_id
            and m.mpd_substance_id is not null;

        if v_count > 0 then
            v_result := true;
        end if;
        log_debug('MAP_REP_SUB_TERM_CODED', 'END p_Map_Rep_Sub_Term_ID=' || p_map_rep_sub_term_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('MAP_REP_SUB_TERM_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end map_rep_sub_term_coded;

    function is_drug_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_DRUG_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded_to_pi
        into v_count
        from
                 gom_e2br3_g_k d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                              and pi.nullified_date is null
                              and ( nvl(pi.suppress_coding_flag, 0) = 0 )
        where
                d.id = p_id
            and pi.mpd_pi_id is not null;

        log_debug('IS_DRUG_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_DRUG_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_drug_coded;

    function is_drug_coded_to_whodd (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_DRUG_CODED_TO_WHODD', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_g_k d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
        where
                d.id = p_id
            and m.whodd_drug_code is not null;

        log_debug('IS_DRUG_CODED_TO_WHODD', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_DRUG_CODED_TO_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_drug_coded_to_whodd;

    function is_ptpd_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PTPD_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded_to_pi
        into v_count
        from
                 gom_e2br3_d_8_r d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                              and pi.nullified_date is null
                              and ( nvl(pi.suppress_coding_flag, 0) = 0 )
        where
                d.id = p_id
            and pi.mpd_pi_id is not null;

        log_debug('IS_PTPD_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PTPD_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_ptpd_coded;

    function is_ptpd_coded_to_whodd (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PTPD_CODED_TO_WHODD', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_d_8_r d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
        where
                d.id = p_id
            and m.whodd_drug_code is not null;

        log_debug('IS_PTPD_CODED_TO_WHODD', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PTPD_CODED_TO_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_ptpd_coded_to_whodd;

    function is_prpd_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PRPD_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded_to_pi
        into v_count
        from
                 gom_e2br3_d_10_8_r d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                              and pi.nullified_date is null
                              and ( nvl(pi.suppress_coding_flag, 0) = 0 )
        where
                d.id = p_id
            and pi.mpd_pi_id is not null;

        log_debug('IS_PRPD_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PRPD_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_prpd_coded;

    function is_prpd_coded_to_whodd (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PRPD_CODED_TO_WHODD', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_d_10_8_r d
            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
        where
                d.id = p_id
            and m.whodd_drug_code is not null;

        log_debug('IS_PRPD_CODED_TO_WHODD', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PRPD_CODED_TO_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_prpd_coded_to_whodd;

    function is_drug_sub_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_DRUG_SUB_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_g_k_2_3_r ds
            join map_icsr_substance_term m on ds.map_icsr_substance_term_id = m.map_icsr_substance_term_id
            join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                                    and s.nullified_date is null
                                    and ( nvl(s.suppress_coding_flag, 0) = 0 )
        where
                ds.id = p_id
            and s.mpd_substance_id is not null;

        log_debug('IS_DRUG_SUB_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_DRUG_SUB_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_drug_sub_coded;

    function is_ptpd_sub_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PTPD_SUB_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_d_8_r_substance ds
            join map_icsr_substance_term m on ds.map_icsr_substance_term_id = m.map_icsr_substance_term_id
            join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                                    and s.nullified_date is null
                                    and ( nvl(s.suppress_coding_flag, 0) = 0 )
        where
                ds.id = p_id
            and s.mpd_substance_id is not null;

        log_debug('IS_PTPD_SUB_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PTPD_SUB_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_ptpd_sub_coded;

    function is_prpd_sub_coded (
        p_id in number
    ) return boolean is
        v_count number;
    begin
        log_debug('IS_PRPD_SUB_CODED', 'BEGIN p_ID=' || p_id);
        select
            count(1) as is_coded
        into v_count
        from
                 gom_e2br3_d_10_8_r_substance ds
            join map_icsr_substance_term m on ds.map_icsr_substance_term_id = m.map_icsr_substance_term_id
            join mpd_substance           s on m.mpd_substance_id = s.mpd_substance_id
                                    and s.nullified_date is null
                                    and ( nvl(s.suppress_coding_flag, 0) = 0 )
        where
                ds.id = p_id
            and s.mpd_substance_id is not null;

        log_debug('IS_PRPD_SUB_CODED', 'END p_ID=' || p_id);
        return ( v_count > 0 );
    exception
        when others then
         -- Log Error
            log_error('IS_PRPD_SUB_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end is_prpd_sub_coded;

   -- PI Lookup for ICSRs
    function get_pi_by_name (
        p_product_name       in varchar2,
        p_coding_scope       in number,
        p_owner_org_id       in number,
        p_exclude_suppressed in number
    ) return number is

        v_term          varchar2(4000 char);
        v_override_name varchar2(4000 char);
        v_override_code varchar2(60 char);
        v_coding_scope  number;
        v_owner_org     number;
        v_suppress_max  number;
        v_result        mpd_pi.mpd_pi_id%type;
    begin
        log_debug('GET_PI_BY_NAME',
                  'BEGIN p_Product_Name='
                  || p_product_name
                  || ', p_Coding_Scope='
                  || to_char(p_coding_scope)
                  || ', p_Owner_Org_ID='
                  || to_char(p_owner_org_id)
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));

      -- Clean term.  Split into parts.
        v_term := clean_term(p_product_name);
        if v_term is not null then

         -- If Authorised/PM report, them limit Product types to Authorised.
         -- Otherwise, no restriction.  (Investigational reports see all).
         --v_report_type := CASE p_Report_Type WHEN MPD_LOOKUPS.k_TT_DEVELOPMENT_ID THEN MPD_LOOKUPS.k_TT_DEVELOPMENT_ID ELSE MPD_LOOKUPS.k_TT_STANDARD_ID END;
            v_coding_scope := nvl(p_coding_scope, mpd_lookups.k_tt_standard_id);
            v_owner_org := nvl(p_owner_org_id, mpd_pi_sp.k_default_owner_id);

         -- Return suppressed-coding matches?  (tweak to make SQL faster)
            v_suppress_max := 1 - nvl(p_exclude_suppressed, 0);

         -- Stage #1: Try with HALO_CODE "Wonderdrug (Specific MP: PRD1234)" --> PRD1234 = HALO_CODE
            v_override_code := get_specific_halo_code(v_term);
            if v_override_code is not null then
                log_debug('GET_PI_BY_NAME',
                          'Stage #1: Searching PI PRODUCT_NAME_VARIATION by v_override_code='
                          || v_override_code
                          || ', v_coding_scope='
                          || to_char(v_coding_scope)
                          || ', v_suppress_max='
                          || to_char(v_suppress_max));

                begin
                    select
                        src.mpd_pi_id
                    into v_result
                    from
                        (
                  -- Return matches in groups, sorted by order of preference.
                  -- Ideally there should only be 1 match in the group
                            select
                                nvl(pi.suppress_coding_flag, 0),
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),
                                pi.name_variation_type_id,
                                nvl(pi.hidden_flag, 0),
                                pi.mpd_pi_id
                            from
                                mpd_pi              pi
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                    pi.halo_code = v_override_code
                                and pi.nullified_date is null
                                and nvl(pi.suppress_coding_flag, 0) <= v_suppress_max
                                and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            order by
                                nvl(pi.suppress_coding_flag, 0),                                           -- Prefer Non-Suppressed
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Auth over Dev, but use custom scope
                                pi.name_variation_type_id desc,                                            -- Prefer Lowest NVT level which matches
                                pi.product_type_id,                                                        -- Prefer Medicine (generic, shared, because we dont know the reported Drug's type).  But no filter.
                                nvl(pi.hidden_flag, 0),                                                    -- Prefer Not Hidden
                                pi.mpd_pi_id                                                               -- Deterministic fix.  Take oldest to avoid continuous change in ETL.
                        ) src
                    where
                        rownum = 1;

                exception
                    when no_data_found then
                        null;
                    when others then
                        log_error('GET_PI_BY_NAME',
                                  'Error: Searching by override HALO_CODE='
                                  || v_override_code
                                  || ', and p_Exclude_Suppressed='
                                  || to_char(p_exclude_suppressed)
                                  || ', Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end if;  -- Looks like HALO_CODE found in string

         -- Stage #2: Try with full term as-is "Wonderdrug (Specific MP: PRD1234)" = PRODUCT_NAME_VARIATION, fall back to PRODUCT_NAME_VARIATION_DISPLAY
            if v_result is null then
                log_debug('GET_PI_BY_NAME',
                          'Stage #2: Searching PI PRODUCT_NAME_VARIATION by v_term='
                          || v_term
                          || ', v_coding_scope='
                          || to_char(v_coding_scope)
                          || ', v_suppress_max='
                          || to_char(v_suppress_max));

                begin
                    select
                        src.mpd_pi_id
                    into v_result
                    from
                        (
                  -- Return matches in groups, sorted by order of preference.
                  -- Ideally there should only be 1 match in the group
                  -- HLP-6225: (JK) Need to upper both sides because name can come in with strength already so that will be in upper case but PI is mixed so need upper on PI info for this case. When sending in other attempts with strength for v_term needs to be uppercase as upper needed on PI side. 
                  -- TODO: REVIEW mixed case
                            select
                                nvl(pi.suppress_coding_flag, 0),
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),
                                pi.name_variation_type_id,
                                nvl(pi.hidden_flag, 0),
                                min(pi.mpd_pi_id) mpd_pi_id,
                                count(1)
                            from
                                mpd_pi              pi
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                    nvl(pi.product_name_variation_display, pi.product_name_variation) = upper(v_term)   -- DKMA.  We know the term doesnt contain a code, because it would have matched above   -- HLP-6225  DL: But the search term could contain lower case.  This is needed.
                  --AND    NVL(PI.PRODUCT_TYPE_ID, 1) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) --removed this in HLP-11314
                                and pi.product_type_id <> 0
                                and pi.nullified_date is null
                                and nvl(pi.suppress_coding_flag, 0) <= v_suppress_max
                                and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            group by
                                nvl(pi.suppress_coding_flag, 0),
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),
                                pi.name_variation_type_id,
                                nvl(pi.hidden_flag, 0)
                            order by
                                count(1),                                                                  -- Prefer Groups containing only 1 match
                                nvl(pi.suppress_coding_flag, 0),                                           -- Prefer Non-Suppressed
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Auth over Dev, but use custom scope
                                pi.name_variation_type_id desc,                                            -- Prefer Lowest NVT level which matches
                                min(pi.product_type_id),                                                   -- Prefer Medicine (generic, shared, because we dont know the reported Drug's type).  But no filter.
                                nvl(pi.hidden_flag, 0),                                                    -- Prefer Not Hidden
                                min(pi.mpd_pi_id)                                                          -- Deterministic fix.  Take oldest to avoid continuous change in ETL.
                        ) src
                    where
                        rownum = 1;

                exception
                    when no_data_found then
                        null;
                    when others then
                        log_error('GET_PI_BY_NAME',
                                  'Error: Searching by Product Name Variation='
                                  || v_term
                                  || ', and p_Exclude_Suppressed='
                                  || to_char(p_exclude_suppressed)
                                  || ', Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end if;   -- No result

         -- Stage #3: Try name portion only from "Wonderdrug (Specific MP: PRD1234)" --> WONDERDRUG = PRODUCT_NAME_VARIATION_DISPLAY, fall back to PRODUCT_NAME_VARIATION
            if v_result is null then
                v_override_name := get_override_name(v_term);
                if v_override_name is not null then
                    log_debug('GET_PI_BY_NAME',
                              'Searching PI PRODUCT_NAME_VARIATION by v_term='
                              || v_term
                              || ', v_coding_scope='
                              || to_char(v_coding_scope)
                              || ', v_suppress_max='
                              || to_char(v_suppress_max));

                    begin
                        select
                            src.mpd_pi_id
                        into v_result
                        from
                            (
                     -- Return matches in groups, sorted by order of preference.
                     -- Ideally there should only be 1 match in the group
                                select
                                    nvl(pi.suppress_coding_flag, 0),
                                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),
                                    pi.name_variation_type_id,
                                    nvl(pi.hidden_flag, 0),
                                    min(pi.mpd_pi_id) mpd_pi_id,
                                    count(1)
                                from
                                    mpd_pi              pi
                                    left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                                where
                                        nvl(pi.product_name_variation_display, pi.product_name_variation) = upper(v_override_name)   -- DKMA.  We know the term doesnt contain a code, because it would have matched above   -- HLP-6225  DL: But the search term could contain lower case.  This is needed.
                     --AND    NVL(PI.PRODUCT_TYPE_ID, 1) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) --HLP-11314
                                    and pi.product_type_id <> 0
                                    and pi.nullified_date is null
                                    and nvl(pi.suppress_coding_flag, 0) <= v_suppress_max
                                    and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                                group by
                                    nvl(pi.suppress_coding_flag, 0),
                                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),
                                    pi.name_variation_type_id,
                                    nvl(pi.hidden_flag, 0)
                                order by
                                    count(1),                                                                  -- Prefer Groups containing only 1 match
                                    nvl(pi.suppress_coding_flag, 0),                                           -- Prefer Non-Suppressed
                                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Auth over Dev, but use custom scope
                                    pi.name_variation_type_id desc,                                            -- Prefer Lowest NVT level which matches
                                    min(pi.product_type_id),                                                   -- Prefer Medicine (generic, shared, because we dont know the reported Drug's type).  But no filter.
                                    nvl(pi.hidden_flag, 0),                                                    -- Prefer Not Hidden
                                    min(pi.mpd_pi_id)                                                          -- Deterministic fix.  Take oldest to avoid continuous change in ETL.
                            ) src
                        where
                            rownum = 1;

                    exception
                        when no_data_found then
                            null;
                        when others then
                            log_error('GET_PI_BY_NAME',
                                      'Error: Searching by Override Name='
                                      || v_override_name
                                      || ', and p_Exclude_Suppressed='
                                      || to_char(p_exclude_suppressed)
                                      || ', Exception: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

                end if;   -- Some string remains after stripping HALO_CODE
            end if;   -- No result
        end if;   -- Term is not empty

        log_debug('GET_PI_BY_NAME',
                  'END p_Product_Name='
                  || p_product_name
                  || ', p_Coding_Scope='
                  || to_char(p_coding_scope)
                  || ', p_Owner_Org_ID='
                  || to_char(p_owner_org_id)
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_pi_by_name;

   -- Wrapper without Report_Type
    function get_pi_by_name (
        p_product_name       in varchar2,
        p_exclude_suppressed in number
    ) return number is
    begin
        return get_pi_by_name(
            p_product_name       => p_product_name,
            p_coding_scope       => null,
            p_owner_org_id       => null,
            p_exclude_suppressed => p_exclude_suppressed
        );
    end get_pi_by_name;

   -- MP Lookup for ICSRs
    function get_mp_by_name (
        p_product_name        in varchar2,
        p_trademark_name_part in varchar2,
        p_invented_name_part  in varchar2,
        p_strength_part       in varchar2,
        p_pharm_form_part     in varchar2,
        p_scientific_name     in varchar2,
        p_coding_scope        in number,
        p_owner_org_id        in number,
        p_exclude_suppressed  in number
    ) return number is

        v_product_name        varchar2(4000 char);
        v_trademark_name_part varchar2(4000 char);
        v_invented_name_part  varchar2(4000 char);
        v_coding_scope        number;
        v_suppress_max        number;
        v_result              mpd_mp.mpd_mp_id%type;
    begin
        log_debug('GET_MP_BY_NAME',
                  'BEGIN p_Product_Name='
                  || p_product_name
                  || ', p_Trademark_Name_Part='
                  || p_trademark_name_part
                  || ', p_Invented_Name_Part='
                  || p_invented_name_part
                  || ', p_Strength_Part='
                  || p_strength_part
                  || ', p_Pharm_Form_Part='
                  || p_pharm_form_part
                  || ', p_Scientific_Name='
                  || p_scientific_name
                  || ', '
                  || 'p_Coding_Scope='
                  || to_char(p_coding_scope)
                  || ', p_Owner_Org_ID='
                  || to_char(p_owner_org_id)
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));

      -- HLP-7447: Name fields - clean and store
        v_product_name := clean_term(p_product_name);
        v_trademark_name_part := clean_term(p_trademark_name_part);
        v_invented_name_part := clean_term(p_invented_name_part);

      -- HLP-7447: Allow some crossover (DKMA use Invented name)
        v_product_name := coalesce(v_product_name, v_trademark_name_part, v_invented_name_part);
        v_trademark_name_part := coalesce(v_trademark_name_part, v_product_name, v_invented_name_part);
        v_invented_name_part := coalesce(v_invented_name_part, v_product_name, v_trademark_name_part);

      -- If Authorised/PM report, them limit Product types to Authorised.
      -- Otherwise, no restriction.  (Investigational reports see all).
      --v_report_type := CASE p_Report_Type WHEN 3 THEN 3 ELSE NULL END;
        v_coding_scope := nvl(p_coding_scope, mpd_lookups.k_tt_standard_id);

      -- Return suppressed-coding matches?  (tweak to make SQL faster)
        v_suppress_max := 1 - nvl(p_exclude_suppressed, 0);

         -- Find groups in order of preference, each of which have just one unique target MP
         -- We always code to the PI, so we need the PI code for the unique MP/PP
        select
            src.mpd_pi_id
        into v_result
        from
            (
                select
                    min(pi.mpd_pi_id)                                                   mpd_pi_id,
                    nvl(mp.suppress_coding_flag, 0)                                     suppress_coding_flag,
               --MIN(CASE MP.AUTH_TYPE_ID WHEN MPD_LOOKUPS.k_TT_DEVELOPMENT_ID THEN MPD_LOOKUPS.k_TT_DEVELOPMENT_ID ELSE MPD_LOOKUPS.k_TT_STANDARD_ID END)   AUTH_TYPE_ID,  -- MIN() is here to fix Oracle bug where NVL + Variable + COUNT(DISTINCT) don't play well together
               --MIN(NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID))               AUTH_TYPE_ID,  -- MIN() is here to fix Oracle bug where NVL + Variable + COUNT(DISTINCT) don't play well together
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) coding_scope_id,
               --NVL(MP.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID)         PRODUCT_TYPE_ID,   
                    pi.name_variation_type_id                                           name_variation_type_id,
                    nvl(mp.product_type_id, 1)                                          product_type_id,     -- k_PRODUCT_TYPE_MEDICINE_ID
                    nvl(pi.hidden_flag, 0)                                              hidden_flag
                from
                         mpd_mp mp
                    join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                     and ( mp.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                        and ( pi.nullified_date is null ) )
                    left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
            --WHERE  PI.NAME_VARIATION_TYPE_ID IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)
                where
                    pi.name_variation_type_id in ( 180, 190 )  -- (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)
                    and ( ( upper(gpm.master_title) = v_product_name )                    -- Match Product Name (G.k.2.2[.CN] if provided)  -- HLP-7446: Handle NULLs both sides
                          or ( upper(mp.trademark_name_part) = v_trademark_name_part )       -- Match new EU field Trademark Name if provided  -- HLP-7446: Handle NULLs both sides
                          or ( upper(mp.invented_name_part) = v_invented_name_part )         -- Match new EU field Invented Name if provided  -- HLP-7446: Handle NULLs both sides
                          or ( upper(mp.scientific_name_part) = upper(p_scientific_name) )   -- Match new EU field Scientific Name if provided   -- HLP-6175: Ignore Strength case for now (DKMA bad data)  -- HLP-7446: Handle NULLs both sides
                           )
                    and coalesce(
                        upper(mp.strength_part),
                        '-1'
                    ) = coalesce(
                        upper(p_strength_part),
                        upper(mp.strength_part),
                        '-1'
                    )       -- Match new EU field Strength part if provided   -- HLP-6175: Ignore Strength case for now (DKMA bad data)  -- HLP-7446: Handle NULLs both sides
                    and coalesce(
                        upper(mp.pharm_form_part),
                        '-1'
                    ) = coalesce(
                        upper(p_pharm_form_part),
                        upper(mp.pharm_form_part),
                        '-1'
                    )   -- Match new EU field Pharm Form part if provided  -- HLP-7446: Handle NULLs both sides
            --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- Cant be a Device
                    and nvl(pi.product_type_id, 1) not in ( 20 )   -- Cant be a Device
                    and nvl(pi.suppress_coding_flag, 0) <= v_suppress_max                                                           -- Exclude Suppressed according to parameter
                    and nvl(mp.suppress_coding_flag, 0) <= v_suppress_max                                                           -- Exclude Suppressed according to parameter
                    and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                group by
                    nvl(mp.suppress_coding_flag, 0),                                       -- Prefer Non-Suppressed
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),   -- Prefer Auth over Dev, but use custom scope
                    pi.name_variation_type_id,                                             -- Prefer Lowest NVT level which matches
                    nvl(mp.product_type_id, 1),                                            -- Prefer Medicine (generic, shared, because we dont know the reported Drug's type).  But no filter.
                    nvl(pi.hidden_flag, 0)                                                 -- Prefer Not Hidden
               --HAVING COUNT(DISTINCT PI.MPD_PI_ID) = 1   -- Only if the group has 1 distinct Substance
                having
                    count(1) = 1   -- Only if the group has 1 distinct Substance.  COUNT DISTINCT doesnt work
                order by
                    nvl(mp.suppress_coding_flag, 0),                                           -- Prefer Non-Suppressed
                    nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Auth over Dev, but use custom scope
                    pi.name_variation_type_id desc,                                            -- Prefer Lowest NVT level which matches
                    min(pi.product_type_id),                                                   -- Prefer Medicine (generic, shared, because we dont know the reported Drug's type).  But no filter.
                    nvl(pi.hidden_flag, 0),                                                    -- Prefer Not Hidden
                    min(pi.mpd_pi_id)                                                          -- Deterministic fix.  Take oldest to avoid continuous change in ETL.
            ) src
        where
            rownum = 1;   -- Top Group based on preference
        log_debug('GET_MP_BY_NAME',
                  'END p_Product_Name='
                  || p_product_name
                  || ', p_Trademark_Name_Part='
                  || p_trademark_name_part
                  || ', p_Invented_Name_Part='
                  || p_invented_name_part
                  || ', p_Strength_Part='
                  || p_strength_part
                  || ', p_Pharm_Form_Part='
                  || p_pharm_form_part
                  || ', p_Scientific_Name='
                  || p_scientific_name
                  || ', '
                  || 'p_Coding_Scope='
                  || to_char(p_coding_scope)
                  || ', p_Owner_Org_ID='
                  || to_char(p_owner_org_id)
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when too_many_rows then
            log_error('GET_MP_BY_NAME',
                      'Error: Too many rows searching by v_Product_Name='
                      || v_product_name
                      || ', v_Trademark_Name_Part='
                      || v_trademark_name_part
                      || ', and v_Invented_Name_Part='
                      || v_invented_name_part
                      || ', v_coding_scope='
                      || to_char(v_coding_scope)
                      || ', v_suppress_max='
                      || to_char(v_suppress_max)
                      || ', Exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
        when others then
         -- Log Error
            log_error('GET_MP_BY_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
            return null;
    end get_mp_by_name;

   -- Wrapper without Report_Type
    function get_mp_by_name (
        p_product_name        in varchar2,
        p_trademark_name_part in varchar2,
        p_invented_name_part  in varchar2,
        p_strength_part       in varchar2,
        p_pharm_form_part     in varchar2,
        p_scientific_name     in varchar2,
        p_exclude_suppressed  in number
    ) return number is
    begin
        return get_mp_by_name(
            p_product_name        => p_product_name,
            p_trademark_name_part => p_trademark_name_part,
            p_invented_name_part  => p_invented_name_part,
            p_strength_part       => p_strength_part,
            p_pharm_form_part     => p_pharm_form_part,
            p_scientific_name     => p_scientific_name,
            p_coding_scope        => null,
            p_owner_org_id        => null,
            p_exclude_suppressed  => p_exclude_suppressed
        );
    end get_mp_by_name;

   -- TODO: Consider Report Type and Owner as inputs
    function get_misspelling (
        p_name_non_standard in varchar2
    ) return varchar2 is
        v_term   varchar2(4000 char);
        v_result varchar2(4000 char);
    begin
        log_debug('GET_MISSPELLING', 'BEGIN p_Name_Non_Standard=' || p_name_non_standard);

      -- Clean term
        v_term := clean_term(p_name_non_standard);
      --LOG_DEBUG ('GET_MISSPELLING', 'BEGIN Cleaned v_term=' || v_term);
   
      -- Use PI Misspelling
        begin
            select
                upper(trim(m.standard_name)) standard_name
            into v_result
            from
                mpd_pi_misspelling m
            where
                    m.misspelling_name = v_term
                and m.nullified_date is null;

        exception
            when no_data_found then
                null;
            when too_many_rows then
                null;
            when others then
                log_error('GET_MISSPELLING',
                          'Error: Searching by v_term='
                          || v_term
                          || ', Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                null;
        end;

      -- Use Substance Misspelling?
        if
            ( v_result is null )
            and get_coding_preference(p_key => k_coding_icsr_drug_via_sub_misspelling)
        then
            begin
                select
                    upper(trim(m.standard_name)) standard_name
                into v_result
                from
                    mpd_substance_name_misspelling m
                where
                        m.misspelling_name = v_term
                    and m.nullified_date is null;

            exception
                when no_data_found then
                    null;
                when too_many_rows then
                    null;
                when others then
                    log_error('GET_MISSPELLING',
                              'Error: Searching by v_term='
                              || v_term
                              || ', Exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    null;
            end;
        end if;

        log_debug('GET_MISSPELLING', 'END p_Name_Non_Standard='
                                     || p_name_non_standard
                                     || ', Result='
                                     || v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
            return v_result;
    end get_misspelling;

   -- TODO: Consider Report Type and Owner as inputs
    function get_pi_by_misspelling (
        p_product_name_variation in varchar2,
        p_exclude_suppressed     in number
    ) return number is
        v_term   varchar2(4000 char);
        v_result number;
    begin
        log_debug('GET_PI_BY_MISSPELLING',
                  'BEGIN p_Product_Name_Variation='
                  || p_product_name_variation
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));
   
      -- Clean term
        v_term := clean_term(p_product_name_variation);

      -- Use PI Misspelling
        begin
            select
                src.mpd_pi_id
            into v_result
            from
                (
                    select
                        pi.mpd_pi_id
                    from
                             mpd_pi_misspelling m
                        join mpd_pi              pi on ( ( m.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation
                        ) )
                                            and ( pi.nullified_date is null ) )
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            m.misspelling_name = v_term
            --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) --HLP-11314
                        and m.nullified_date is null
                        and ( ( nvl(pi.suppress_coding_flag, 0) = 0 )
                              and ( p_exclude_suppressed = 1 ) )
                    order by
                        nvl(pi.suppress_coding_flag, 0),   -- Code to the lowest level which matches
                        nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Authorised.  Treat User (4) as Standard (3).
                        pi.name_variation_type_id desc,
                        nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                        m.mpd_pi_misspelling_id
                ) src
            where
                rownum = 1;

        exception
            when no_data_found then
                return null;
            when too_many_rows then
                log_error('GET_PI_BY_MISSPELLING',
                          'Error: Too many rows searching by p_Product_Name_Variation='
                          || p_product_name_variation
                          || ', Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                return null;
        end;

      -- Use Substance Misspelling?
        if
            ( v_result is null )
            and get_coding_preference(p_key => k_coding_icsr_drug_via_sub_misspelling)
        then
            begin
                select
                    src.mpd_pi_id
                into v_result
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_substance_name_misspelling mis
                            join mpd_pi              pi on ( ( mis.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation
                            ) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                mis.misspelling_name = v_term
                            and mis.nullified_date is null
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) --HLP-11314
                            and ( ( nvl(pi.suppress_coding_flag, 0) = 0 )
                                  and ( p_exclude_suppressed = 1 ) )
                        order by
                            nvl(pi.suppress_coding_flag, 0),   -- Code to the lowest level which matches
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Authorised.  Treat User (4) as Standard (3).
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            mis.mpd_substance_name_misspelling_id
                    ) src
                where
                    rownum = 1;

            exception
                when no_data_found then
                    return null;
                when too_many_rows then
                    log_error('GET_PI_BY_MISSPELLING',
                              'Error: Too many rows searching by p_Product_Name_Variation='
                              || p_product_name_variation
                              || ', Exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    return null;
            end;
        end if;

        log_debug('GET_PI_BY_MISSPELLING',
                  'END p_Product_Name_Variation='
                  || p_product_name_variation
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PI_BY_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
            return v_result;
    end get_pi_by_misspelling;

    function get_pi_by_halo_code (
        p_halo_code          in varchar2,
        p_exclude_suppressed in number
    ) return number is
        v_halo_code varchar2(60 char) := upper(trim(p_halo_code));
        v_result    number;
    begin
        log_debug('GET_PI_BY_HALO_CODE',
                  'BEGIN v_halo_code='
                  || v_halo_code
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed));
   
      -- Code can be PIX*, PRD* or PHP*
        select
            pi.mpd_pi_id
        into v_result
        from
            mpd_pi pi
        where
                pi.halo_code = v_halo_code
            and pi.nullified_date is null
            and ( ( nvl(pi.suppress_coding_flag, 0) = 0 )
                  and ( p_exclude_suppressed = 1 ) );

        log_debug('GET_PI_BY_HALO_CODE',
                  'END v_halo_code='
                  || v_halo_code
                  || ', p_Exclude_Suppressed='
                  || to_char(p_exclude_suppressed)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_PI_BY_HALO_CODE',
                      'Unhandled exception for HALO_CODE='
                      || p_halo_code
                      || ': '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
            return v_result;
    end get_pi_by_halo_code;

    function condense_whodd_code (
        p_whodd_drug_code in varchar2
    ) return varchar2
        deterministic
    is
    begin
        return regexp_replace(p_whodd_drug_code, '\s+', '');
    end condense_whodd_code;

    function expand_whodd_code (
        p_whodd_drug_code in varchar2
    ) return varchar2
        deterministic
    is
        v_whodd_drug_code varchar2(4000 char);
        v_result          varchar2(4000 char);
    begin
        log_debug('EXPAND_WHODD_CODE', 'BEGIN p_WHODD_Drug_Code=' || p_whodd_drug_code);

      -- 1st trim/normalize
        v_whodd_drug_code := condense_whodd_code(p_whodd_drug_code => p_whodd_drug_code);

      -- Desired format: 000496 02 001 0000000426 0000000001 example value
      --                 123456 78 901 2345678901 2345678901 position
      --                 123456 12 123 1234567890 1234567890 length
        case length(v_whodd_drug_code)
            when 6 then
                v_result := v_whodd_drug_code;
            when 6 + 2 then
                v_result := substr(v_whodd_drug_code, 1, 6)
                            || ' '
                            || substr(v_whodd_drug_code, 7, 2);
            when 6 + 2 + 3 then
                v_result := substr(v_whodd_drug_code, 1, 6)
                            || ' '
                            || substr(v_whodd_drug_code, 7, 2)
                            || ' '
                            || substr(v_whodd_drug_code, 9, 3);
            when 6 + 2 + 3 + 10 then
                v_result := substr(v_whodd_drug_code, 1, 6)
                            || ' '
                            || substr(v_whodd_drug_code, 7, 2)
                            || ' '
                            || substr(v_whodd_drug_code, 9, 3)
                            || ' '
                            || substr(v_whodd_drug_code, 12, 10);
            when 6 + 2 + 3 + 10 + 10 then
                v_result := substr(v_whodd_drug_code, 1, 6)
                            || ' '
                            || substr(v_whodd_drug_code, 7, 2)
                            || ' '
                            || substr(v_whodd_drug_code, 9, 3)
                            || ' '
                            || substr(v_whodd_drug_code, 12, 10)
                            || ' '
                            || substr(v_whodd_drug_code, 22, 10);
            else
                v_result := v_whodd_drug_code;
        end case;

        log_debug('EXPAND_WHODD_CODE', 'END p_WHODD_Drug_Code='
                                       || p_whodd_drug_code
                                       || ', Result='
                                       || v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('EXPAND_WHODD_CODE',
                      'Unhandled exception for p_WHODD_Drug_Code='
                      || p_whodd_drug_code
                      || ': '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end expand_whodd_code;

    function get_target_pi_from_map (
        p_map_reported_term_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_TARGET_PI_FROM_MAP', 'BEGIN p_Map_Reported_Term_ID=' || p_map_reported_term_id);
   
      -- Get PI ID
        select
            m.mpd_pi_id
        into v_result
        from
            map_reported_term m
        where
            m.map_reported_term_id = p_map_reported_term_id;

        log_debug('GET_TARGET_PI_FROM_MAP', 'END p_Map_Reported_Term_ID='
                                            || p_map_reported_term_id
                                            || ', Result='
                                            || v_result);
        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_TARGET_PI_FROM_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
            return v_result;
    end get_target_pi_from_map;

    function get_target_mp_from_map (
        p_map_reported_term_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_TARGET_MP_FROM_MAP', 'BEGIN p_Map_Reported_Term_ID=' || p_map_reported_term_id);
   
      -- Get PI ID
        select distinct
            mp.mpd_mp_id
        into v_result
        from
                 map_reported_term m
            join mpd_pi_link_mp x on m.mpd_pi_id = x.mpd_pi_id
            join mpd_mp         mp on x.mpd_mp_id = mp.mpd_mp_id
        where
            m.map_reported_term_id = p_map_reported_term_id;

        log_debug('GET_TARGET_MP_FROM_MAP', 'END p_Map_Reported_Term_ID='
                                            || p_map_reported_term_id
                                            || ', Result='
                                            || v_result);
        return v_result;
    exception
        when no_data_found then
            log_debug('GET_TARGET_MP_FROM_MAP', 'No PI/MP found for p_Map_Reported_Term_ID=' || p_map_reported_term_id);
            return null;
        when too_many_rows then
            log_debug('GET_TARGET_MP_FROM_MAP', 'Too many MPs found for p_Map_Reported_Term_ID='
                                                || p_map_reported_term_id
                                                || ' (Returning NULL to be safe)');
            return null;
        when others then
         -- Log Error
            log_error('GET_TARGET_MP_FROM_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_target_mp_from_map;

    function get_target_sub_from_map (
        p_map_reported_sub_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_TARGET_SUB_FROM_MAP', 'BEGIN p_Map_Reported_Sub_ID=' || p_map_reported_sub_id);
   
      -- Get Map ID
        select
            m.mpd_substance_id
        into v_result
        from
            map_icsr_substance_term m
        where
            m.map_icsr_substance_term_id = p_map_reported_sub_id;

        log_debug('GET_TARGET_SUB_FROM_MAP', 'END p_Map_Reported_Sub_ID='
                                             || p_map_reported_sub_id
                                             || ', Result='
                                             || v_result);
        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_TARGET_SUB_FROM_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise; -- Added for HLP-7546
    end get_target_sub_from_map;

   -- Shows target PI coded on P640 + P669 + P678 
    function get_target_pi_desc (
        p_map_reported_term_id in number
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_TARGET_PI_DESC',
                  'BEGIN p_Map_Reported_Term_ID=' || to_char(p_map_reported_term_id));
        if p_map_reported_term_id is not null then
            begin
                select /*+ ORDERED NO_CPU_COSTING */
                    case
                        when pi.product_name_variation = pi.product_name_variation_display then
                  -- Simple PI, probably a PIX - append the NVT
                            pi.halo_code
                            || ': '
                            || pi.product_name_variation_display
                            ||
                            case
                                when lk.lk_mpd_name_variation_type_name is not null then
                                        ' ('
                                        || lk.lk_mpd_name_variation_type_name
                                        || ')'
                            end
                        else
                  -- Special PI - already has a description
                            pi.halo_code
                            || ': '
                            || pi.product_name_variation
                    end as pnv
                into v_result
                from
                         map_reported_term m
                    join mpd_pi                        pi on m.mpd_pi_id = pi.mpd_pi_id
                                      and pi.nullified_date is null
                                      and ( nvl(pi.suppress_coding_flag, 0) = 0 )
                    left join vw_lk_mpd_name_variation_type lk on pi.name_variation_type_id = lk.lk_mpd_name_variation_type_id
                where
                    m.map_reported_term_id = p_map_reported_term_id;

            exception
                when no_data_found then
                    v_result := 'NOT CODED';
            end;

        end if;

        log_debug('GET_TARGET_PI_DESC',
                  'END p_Map_Reported_Term_ID='
                  || to_char(p_map_reported_term_id)
                  || ', Result='
                  || v_result);

        return nvl(v_result, 'NOT CODED');
    exception
        when others then
         -- Log Error
            log_error('GET_TARGET_PI_DESC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_target_pi_desc;

   -- Shows target WHODD coded on P640 + P669 + P678
    function get_target_whodd_desc (
        p_drug_code in varchar2,
        p_lang_code in varchar2
    ) return varchar2 is

        v_drug_code varchar2(4000 char) := upper(trim(p_drug_code));
        v_lang_code varchar2(4000 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(4000 char);
    begin
        log_debug('GET_TARGET_WHODD_DESC', 'BEGIN p_Drug_Code='
                                           || p_drug_code
                                           || ', p_Lang_Code='
                                           || p_lang_code);
        if v_drug_code is not null then

         -- Format Code (Drug Code must have spaces for VC match)
            v_drug_code := expand_whodd_code(v_drug_code);

         -- Desired format: 000496 02 001 0000000426 0000000001 example value
         --                 123456 78 901 2345678901 2345678901 position
         --                 123456 12 123 1234567890 1234567890 length

            begin
                case length(v_drug_code)
                    when 6 then
                  -- Level 1: Drug Record Num only
                  -- 000001 01 032 0000000001 0000000001
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                                w.drug_record_num = v_drug_code
                            and w.language_code = v_lang_code;

                    when 6 + 1 + 2 then
                  -- Level 2: Drug Record Num + Seq_Num1
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                                w.drug_code_l2 = v_drug_code
                            and w.language_code = v_lang_code;

                    when 6 + 1 + 2 + 1 + 3 then
                  -- Level 3: Drug Record Num + Seq_Num1 + Seq_Num2
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                                w.drug_code_l3 = v_drug_code
                            and w.language_code = v_lang_code;

                    when 6 + 1 + 2 + 1 + 3 + 1 + 10 then
                  -- Level 4: Drug Record Num + Seq_Num1 + Seq_Num2 + Seq_Num3
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                                w.drug_code_l4 = v_drug_code
                            and w.language_code = v_lang_code;

                    when 6 + 1 + 2 + 1 + 3 + 1 + 10 + 1 + 10 then
                  -- Level 5: Drug Record Num + Seq_Num1 + Seq_Num2 + Seq_Num3 + Seq_Num4
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                                w.drug_code_l5 = v_drug_code
                            and w.language_code = v_lang_code;

                    else
                  -- Unknown level
                        select
                            case
                                when count(1) > 0 then
                                    v_drug_code
                                    || ': '
                                    || min(trim(w.drug_name)) keep(dense_rank first order by w.seq_num1,
                                                                                             w.seq_num2,
                                                                                             w.seq_num3,
                                                                                             w.seq_num4,
            decode(w.generic, 'Y', 1, 0) desc,
            decode(w.language_code, v_lang_code, 1, 2))
                                    || ' ('
                                    || to_char(count(1))
                                    || ' MPs)'
                                else
                                    'NOT CODED'
                            end as coded_target
                        into v_result
                        from
                            whodd_c_med_prod w
                        where
                            w.drug_code_l5 like v_drug_code || '%'
                            and w.language_code = v_lang_code;

                end case;

            exception
                when no_data_found then
                    v_result := v_drug_code;
            end;

        end if;

        log_debug('GET_TARGET_WHODD_DESC', 'END p_Drug_Code='
                                           || p_drug_code
                                           || ', p_Lang_Code='
                                           || p_lang_code
                                           || ', Result='
                                           || v_result);

        return nvl(v_result, 'NOT CODED');
    exception
        when others then
         -- Log Error
            log_error('GET_TARGET_WHODD_DESC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_target_whodd_desc;

   -- Wrapper for new WHODD Coding via Map
    function get_target_whodd_desc_for_map (
        p_map_reported_term_id in number,
        p_lang_code            in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_TARGET_WHODD_DESC_FOR_MAP', 'BEGIN p_Map_Reported_Term_ID='
                                                   || p_map_reported_term_id
                                                   || ', p_Lang_Code='
                                                   || p_lang_code);
        select
            get_target_whodd_desc(
                p_drug_code => m.whodd_drug_code,
                p_lang_code => nvl(m.language_code, p_lang_code)
            )
        into v_result
        from
            map_reported_term m
        where
            m.map_reported_term_id = p_map_reported_term_id;

        log_debug('GET_TARGET_WHODD_DESC_FOR_MAP', 'END p_Map_Reported_Term_ID='
                                                   || p_map_reported_term_id
                                                   || ', p_Lang_Code='
                                                   || p_lang_code
                                                   || ', Result='
                                                   || v_result);

        return nvl(v_result, 'NOT CODED');
    exception
        when others then
         -- Log Error
            log_error('GET_TARGET_WHODD_DESC_FOR_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_target_whodd_desc_for_map;

   -- Shows target IDF coded on P640 + P669 + P678
    function get_target_idf_desc (
        p_idf_code  in varchar2,
        p_lang_code in varchar2
    ) return varchar2 is

        v_idf_code  varchar2(4000 char) := upper(trim(p_idf_code));
        v_lang_code varchar2(4000 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    varchar2(4000 char);
    begin
        log_debug('GET_TARGET_IDF_DESC', 'BEGIN p_IDF_Code='
                                         || p_idf_code
                                         || ', p_Lang_Code='
                                         || p_lang_code);
        if v_idf_code is not null then
            begin
                case v_lang_code
                    when k_lang_code_english then
                  -- Prefer English
                        select
                            v_idf_code
                            || ': '
                            || coalesce(d.drug_name_english, d.drug_name_kana, d.generic_name_kana, d.drug_name_kanji, d.generic_name_kanji
                            )
                        into v_result
                        from
                            idf_drug_combined d
                        where
                            d.drug_code = v_idf_code;

                    when k_lang_code_jp_kana then
                  -- Prefer Kana
                        select
                            v_idf_code
                            || ': '
                            || coalesce(d.drug_name_kana, d.generic_name_kana, d.drug_name_kanji, d.generic_name_kanji, d.drug_name_english
                            )
                        into v_result
                        from
                            idf_drug_combined d
                        where
                            d.drug_code = v_idf_code;

                    when k_lang_code_jp_kanji then
                  -- Prefer Kanji
                        select
                            v_idf_code
                            || ': '
                            || coalesce(d.drug_name_kanji, d.generic_name_kanji, d.drug_name_kana, d.generic_name_kana, d.drug_name_english
                            )
                        into v_result
                        from
                            idf_drug_combined d
                        where
                            d.drug_code = v_idf_code;

                end case;

            exception
                when no_data_found then
                    v_result := v_idf_code;
            end;

        end if;

        log_debug('GET_TARGET_IDF_DESC', 'END p_IDF_Code='
                                         || p_idf_code
                                         || ', p_Lang_Code='
                                         || p_lang_code
                                         || ', Result='
                                         || v_result);

        return nvl(v_result, 'NOT CODED');
    exception
        when others then
         -- Log Error
            log_error('GET_TARGET_IDF_DESC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_target_idf_desc;

    function get_icsr_report_type (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_report_type_txt varchar2(100 char);
        v_result          number;
        v_count           number := 0;
    begin
        log_debug('GET_ICSR_REPORT_TYPE', 'BEGIN p_Master_ID='
                                          || p_master_id
                                          || ', p_Revision='
                                          || p_revision);

      -- Get ICH ICSR Report Type
        log_debug('GET_ICSR_REPORT_TYPE', 'Fetching ICSR Report Type from ICSR...');
        begin
            select
                lk.lv_numval1,
                upper(trim(sr.c_1_3)) report_type
            into
                v_result,
                v_report_type_txt
            from
                gom_e2br3_c sr
                left join gom_lv      lk on ( ( halo_db_util.get_number(sr.c_1_3) = lk.lv_numval1 )
                                         and ( lk.lv_refid = 500 ) )
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

        exception
            when others then
                v_result := null;
        end;

      -- C.1.3 Report types:
      --   1		Spontaneous Report
      --   2		Report from study
      --   3		Other
      --   4		Not available to sender (unknown)
      --   5		Study/Other Studies
      --   6		Study/Clinical Trials
      --   7		Spontaneous
      --   8		Not Available
      --   9		Solicited
      --   10		Study/Individual Patient Use

      -- If Type could not be determined
        if v_result is null then

         -- Check there is a C record at all
            log_debug('GET_ICSR_REPORT_TYPE', 'Count C records from ICSR...');
            select
                count(1)
            into v_count
            from
                gom_e2br3_c sr
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

         -- Is there a C record for the report?
            if v_count > 0 then

            -- Values present in C.5.2, C.5.3, C.5.4 or Study records in C.5.1.r suggests its a Development case
            -- Inverted logic.  Count normal cases (avoids OR).
                log_debug('GET_ICSR_REPORT_TYPE', 'Checking for Investigational/Study values in ICSR...');
                select
                    case
                        when count(1) = 0 then
                            2
                        else
                            v_result
                    end
                into v_result
                from
                    gom_e2br3_c sr
                where
                        sr.master_id = p_master_id
                    and sr.revision = p_revision
                    and sr.c_5_2 is null
                    and sr.c_5_3 is null
                    and sr.c_5_4 is null
                    and not exists (
                        select
                            1
                        from
                            gom_e2br3_c_5_1_r study
                        where
                                study.master_id = sr.master_id
                            and study.revision = sr.revision
                    );

            end if;

         -- If code is not recognized, Change to Development if suggested by name text (in C.1.3)
            if
                ( v_result is null )
                and ( regexp_count(v_report_type_txt,
                                   nvl(
                                          global_config.get_value(
                                              p_parameter => 'Coding',
                                              p_key       => k_coding_icsr_drug_report_type_ct_terms
                                          ),
                                          'STUDY|CLINICAL|TRIAL|INVEST|DEVEL'
                                      )) > 0 )
            then
                log_debug('GET_ICSR_REPORT_TYPE', 'Report Type text (C.1.3) contains a keyword suggesting it is a Study...');
                v_result := 2;
            end if;

        end if;

        log_debug('GET_ICSR_REPORT_TYPE',
                  'END p_Master_ID='
                  || p_master_id
                  || ', p_Revision='
                  || p_revision
                  || ', Result='
                  || to_char(v_result));

      -- Result can still be NULL if indeterminate
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_REPORT_TYPE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_icsr_report_type;

    function get_coding_scope (
        p_report_type in number
    ) return number is
        v_report_type number := nvl(p_report_type, 4);    -- Use C.1.3 Report Type Unknown ("Not available to sender"), if not known!
        v_result      number := mpd_lookups.k_at_unknown_id;

      -- Coding Scope provisional result types (aligned with Term Type):
      --    1 = Investigational / Development (Private)
      --    3 = Authorised / Public
    begin
        log_debug('GET_CODING_SCOPE', 'BEGIN p_Report_Type=' || p_report_type);

      -- Look up the Coding Scope for this Report Type
        log_debug('GET_CODING_SCOPE',
                  'Looking up Coding Scope for Report Type '
                  || to_char(p_report_type)
                  || '...');
        select
            nvl(lk.lv_numval2, mpd_lookups.k_at_authorised_id) coding_scope
        into v_result
        from
            gom_lv lk
        where
                lk.lv_numval1 = v_report_type
            and lk.lv_refid = 500;

        return v_result;
        log_debug('GET_CODING_SCOPE',
                  'END p_Report_Type='
                  || p_report_type
                  || ', Result='
                  || to_char(v_result));

    exception
        when others then
         -- Log Error
            log_error('GET_CODING_SCOPE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return mpd_lookups.k_at_authorised_id;   -- Avoids problems with coding, in case of error
    end get_coding_scope;

    function get_icsr_date (
        p_master_id in number,
        p_revision  in number
    ) return timestamp is
        v_report_date timestamp;
    begin
        log_debug('GET_ICSR_DATE', 'BEGIN p_Master_ID='
                                   || p_master_id
                                   || ', p_Revision='
                                   || p_revision);

      -- Get the Reported Date of the ICSR
        select
            c_1_2
        into v_report_date
        from
            gom_e2br3_c sr
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision
            and c_1_2 is not null;

        log_debug('GET_ICSR_DATE',
                  'END p_Master_ID='
                  || p_master_id
                  || ', p_Revision='
                  || p_revision
                  || ', Result='
                  || to_char(v_report_date, 'RRRRMMDD HH24:MI:SS'));

        return v_report_date;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_DATE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_report_date;
    end get_icsr_date;

    function get_icsr_lang_code (
        p_master_id in number,
        p_revision  in number
    ) return varchar2 is
        v_lang_code varchar2(10 char);
    begin
        log_debug('GET_ICSR_LANG_CODE', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);

      -- Get the Reported Date of the ICSR
        log_debug('GET_ICSR_LANG_CODE', 'Fetching ICSR Report Date from ICSR...');
        select
            upper(trim(nvl(gpm.local_language_code, k_default_language))) as local_language_code
        into v_lang_code
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and gpm.revision = p_revision;

        log_debug('GET_ICSR_LANG_CODE', 'END p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', Result='
                                        || v_lang_code);

        return v_lang_code;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_LANG_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_lang_code;
    end get_icsr_lang_code;

    function get_iso3_country_code (
        p_country in varchar2
    ) return varchar2 is
        v_country varchar2(4000 char) := upper(trim(p_country));
    begin
        log_debug('GET_ISO3_COUNTRY_CODE', 'BEGIN p_Country=' || p_country);

      -- Try full Country name
        begin
            select
                min(lk.lv_charval3)
            into v_country
            from
                gom_lv lk
            where
                    lk.lv_refid = 1
                and upper(lk.lv_charval1) = v_country
                and lk.nullified_date is null
            having
                count(1) = 1;

        exception
            when others then
            -- Try Country ISO2 code
                select
                    min(lk.lv_charval3)
                into v_country
                from
                    gom_lv lk
                where
                        lk.lv_refid = 1
                    and upper(lk.lv_charval2) = v_country
                    and lk.nullified_date is null
                having
                    count(1) = 1;

        end;

        log_debug('GET_ISO3_COUNTRY_CODE', 'END p_Country='
                                           || p_country
                                           || ', Result='
                                           || v_country);

      -- Return result, or as provided
        return v_country;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_LANG_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_country;
    end get_iso3_country_code;

   -- EXTRACTIONS

    procedure extract_whodd_strength (
        p_superstring in varchar2,
        p_uom_id      out varchar2,
        p_value       out number,
        p_remainder   out varchar2
    ) is

        v_superstring varchar2(4000 char) := trim(p_superstring);
        v_remainder   varchar2(4000 char);
        v_uom_id      varchar2(4000 char);
        v_value       number;
    begin
        log_debug('EXTRACT_WHODD_STRENGTH', 'BEGIN Identifying WHO UoM from reported Strength ("'
                                            || p_superstring
                                            || '")...');

      -- This works:
      -- SELECT REGEXP_SUBSTR('paracetamol 500mg tablets', '(\s+|\d+)(mg)(\s+|$)', 1, 1, NULL, 2) AS CAPTURED_UNIT
      -- FROM DUAL;
        v_remainder := v_superstring;
        for c_uom in (
         -- Find the longest UoM contained in the Reported Strength
            select
                src.unit_text,
                src.unit_id
            from
                (
                    select
                        lk.whodd_c_version_id,
                        lk.unit_text,
                        lk.unit_id
                    from
                        whodd_c_unit lk
            --WHERE  REGEXP_LIKE (v_superstring, '(\s|\d)(' || LK.UNIT_TEXT || ')(\s|$)')   -- 2025-07-08 New version
                    where
                        regexp_like ( v_superstring,
                                      '(\s|\d)('
                                      || lk.unit_text
                                      || ')(\s|$)',
                                      'i' )   -- 2025-07-08 New version CASE INSENSITIVE
                    union
                    select
                        lk.whodd_c_version_id,
                        lk.unit_text,
                        lk.unit_id
                    from
                        whodd_c_unit_l lk
            --WHERE  REGEXP_LIKE (v_superstring, '(\s|\d)(' || LK.UNIT_TEXT || ')(\s|$)')   -- 2025-07-08 New version
                    where
                        regexp_like ( v_superstring,
                                      '(\s|\d)('
                                      || lk.unit_text
                                      || ')(\s|$)',
                                      'i' )   -- 2025-07-08 New version CASE INSENSITIVE
                    union
                    select
                        lk.whodd_c_version_id,
                        lk.unit_text,
                        lk.unit_id
                    from
                        whodd_c_unit_x lk
            --WHERE  REGEXP_LIKE (v_superstring, '(\s|\d)(' || LK.UNIT_TEXT || ')(\s|$)')   -- 2025-07-08 New version
                    where
                        regexp_like ( v_superstring,
                                      '(\s|\d)('
                                      || lk.unit_text
                                      || ')(\s|$)',
                                      'i' )   -- 2025-07-08 New version CASE INSENSITIVE
                ) src
            order by
                src.whodd_c_version_id desc,
                length(src.unit_text) desc
            fetch first row only
        ) loop
         -- Use 1st / top match only
            v_uom_id := c_uom.unit_id;
         --v_remainder := TRIM(REPLACE(v_superstring, c_UoM.UNIT_TEXT, ''));
            v_remainder := trim(regexp_replace(v_superstring, c_uom.unit_text, '', 1, 0,
                                               'i'));   -- CASE INSENSITIVE
            log_info('EXTRACT_WHODD_STRENGTH', 'Identifying WHO UoM from reported Strength ("'
                                               || p_superstring
                                               || '")... ...done!  UoM text found:  "'
                                               || c_uom.unit_text
                                               || '", UoM ID: "'
                                               || v_uom_id
                                               || '", remaining Strength part: '
                                               || v_remainder);

            exit;
        end loop;

        if v_uom_id is null then
            log_debug('EXTRACT_WHODD_STRENGTH', 'Identifying WHO UoM from reported Strength ("'
                                                || p_superstring
                                                || '")...   ...done!  No matching WHODD UoM found.');   -- Keep as Debug
        end if;

      -- Try to get strength value
        if
            ( v_uom_id is not null )
            and ( v_remainder is not null )
        then
            v_value := to_number ( regexp_substr(v_remainder, '\d+') );
            if v_value is not null then
                v_remainder := trim(regexp_replace(
                    replace(v_remainder,
                            to_char(v_value)),
                    '\s+',
                    ' '
                ));

                log_info('EXTRACT_WHODD_STRENGTH', 'Identifying Strength Value from reported name ("'
                                                   || p_superstring
                                                   || '")... ...done!  Strength value found:  "'
                                                   || v_value
                                                   || '", remaining name part: '
                                                   || v_remainder);

            else
                log_info('EXTRACT_WHODD_STRENGTH', 'Identifying Strength Value from reported name ("'
                                                   || p_superstring
                                                   || '")... ...done!  No value found');
            end if;

        end if;

      -- Return result
        p_uom_id := v_uom_id;
        p_remainder := v_remainder;
        p_value := v_value;
        log_debug('EXTRACT_WHODD_STRENGTH',
                  'END Identifying WHO UoM from reported Strength ("'
                  || p_superstring
                  || '"), Result p_UoM_ID='
                  || p_uom_id
                  || ', p_Remainder='
                  || p_remainder
                  || ', p_Value='
                  || to_char(p_value)
                  || '...');

    end extract_whodd_strength;

    procedure extract_whodd_phf (
        p_superstring      in varchar2,
        p_whodd_version_id in number,
        p_phf_id           out varchar2,
        p_remainder        out varchar2
    ) is

        v_superstring varchar2(4000 char) := trim(p_superstring);
        v_remainder   varchar2(4000 char);
        v_phf_id      varchar2(4000 char);
    begin
        log_debug('EXTRACT_WHODD_PHF',
                  'BEGIN Identifying WHO Pharm Form from reported Pharm Form text ("'
                  || p_superstring
                  || '"), p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...');

        v_remainder := v_superstring;
        for c_phf in (
         -- Find the longest Pharm Form contained in the Reported Drug Name, in any language
            select
                pf.form_text,
                pf.pharma_form_id
            from
                whodd_c_pharm_form pf
         --WHERE  v_superstring LIKE '%' || UPPER(PF.FORM_TEXT) || '%'
            where
                regexp_like ( v_superstring,
                              '(^|\W|'
                              || k_non_word_chars
                              || ')('
                              || upper(pf.form_text)
                              || ')(\W|$|['
                              || k_non_word_chars
                              || '])',
                              'i' )   -- BUGFIX: Match whole word only
                and pf.whodd_c_version_id = p_whodd_version_id
            order by
                length(pf.form_text) desc
            fetch first row only   -- Get longest matching substring
        ) loop
         -- Use 1st / top match only
            v_phf_id := c_phf.pharma_form_id;
            v_remainder := trim(regexp_replace(v_superstring, c_phf.form_text, '', 1, 0,
                                               'i'));   -- Case insensitive removal
            log_info('EXTRACT_WHODD_PHF', 'WHO Drug Direct Stage 2.6: Identifying Pharm Form from reported Drug Name  ("'
                                          || p_superstring
                                          || '")... ...done!  Pharm Form text found:  "'
                                          || c_phf.form_text
                                          || '", remaining Drug Name part: '
                                          || v_remainder);

            exit;
        end loop;

        if v_phf_id is null then
            log_debug('EXTRACT_WHODD_PHF', 'Identifying WHO Pharm Form from reported Pharm Form text ("'
                                           || p_superstring
                                           || '")...   ...done!  No matching WHODD Pharm Form found.');   -- Keep as Debug
        end if;

      -- Return result
        p_phf_id := v_phf_id;
        p_remainder := nvl(v_remainder, p_superstring);
        log_debug('EXTRACT_WHODD_PHF',
                  'END Identifying WHO Pharm Form from reported Pharm Form text ("'
                  || p_superstring
                  || '"), p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '", Result p_Remainder='
                  || p_remainder
                  || ', p_PhF_ID='
                  || to_char(p_phf_id)
                  || '...');

    end extract_whodd_phf;

   -- LOOKUPS

    function lookup_whodd_uom (
        p_uom_str          in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is
        v_str    varchar2(4000 char) := trim(p_uom_str);
        v_uom_id varchar2(4000 char);
    begin
        log_debug('LOOKUP_WHODD_UOM', 'BEGIN Identifying WHO UoM ID from reported UoM string ("'
                                      || p_uom_str
                                      || '")...');
        begin
            select
                src.unit_id
            into v_uom_id
            from
                (
                    select
                        lk.unit_id,
                        lk.unit_text
                    from
                        whodd_c_unit lk
            --WHERE  v_str LIKE '%' || LK.UNIT_TEXT || '%'
                    where
                        regexp_like ( v_str,
                                      '(^|\W|'
                                      || k_non_word_chars
                                      || ')('
                                      || lk.unit_text
                                      || ')(\W|$|['
                                      || k_non_word_chars
                                      || '])',
                                      'i' )   -- BUGFIX: Match whole word only.
                        and lk.whodd_c_version_id = p_whodd_version_id
                    union all
                    select
                        lk.unit_id,
                        lk.unit_text
                    from
                        whodd_c_unit_l lk
            --WHERE  v_str LIKE '%' || LK.UNIT_TEXT || '%'
                    where
                        regexp_like ( v_str,
                                      '(^|\W|'
                                      || k_non_word_chars
                                      || ')('
                                      || lk.unit_text
                                      || ')(\W|$|['
                                      || k_non_word_chars
                                      || '])',
                                      'i' )   -- BUGFIX: Match whole word only
                        and lk.whodd_c_version_id = p_whodd_version_id
                    union all
                    select
                        lk.unit_id,
                        lk.unit_text
                    from
                        whodd_c_unit_x lk
            --WHERE  v_str LIKE '%' || LK.UNIT_TEXT || '%'
                    where
                        regexp_like ( v_str,
                                      '(^|\W|'
                                      || k_non_word_chars
                                      || ')('
                                      || lk.unit_text
                                      || ')(\W|$|['
                                      || k_non_word_chars
                                      || '])',
                                      'i' )   -- BUGFIX: Match whole word only
                        and lk.whodd_c_version_id = p_whodd_version_id
                ) src
            order by
                length(src.unit_text) desc
            fetch first row only;   -- Get longest matching substring
        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_UOM',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('LOOKUP_WHODD_UOM', 'END Identifying WHO UoM ID from reported UoM string ("'
                                      || p_uom_str
                                      || '")...   ...done!   Result: '
                                      || v_uom_id);   -- Keep as Debug

      -- Return result
        return v_uom_id;
    end lookup_whodd_uom;

    function lookup_whodd_uom_text (
        p_uom_id           in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is
        v_uom_id   varchar2(4000 char) := trim(p_uom_id);
        v_uom_name varchar2(4000 char);
    begin
        log_debug('LOOKUP_WHODD_UOM_TEXT', 'BEGIN Identifying WHO PhF ID from reported PhF string ("'
                                           || p_uom_id
                                           || '")...'); 
      -- Get UNIT_TEXT
        begin
            select
                u.unit_text
            into v_uom_name
            from
                whodd_c_unit u
            where
                    u.unit_id = v_uom_id
                and u.whodd_c_version_id = p_whodd_version_id
            order by
                decode(u.language_code, k_default_language, 1, 2),
                u.language_code
            fetch first row only;   -- Prefer English
        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_UOM_TEXT',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_info('LOOKUP_WHODD_UOM_TEXT',
                 'END Identifying WHO PhF ID from reported PhF string ("'
                 || p_uom_id
                 || '")...   ...done!  Result code: '
                 || to_char(v_uom_name));

        return v_uom_name;
    end lookup_whodd_uom_text;

    function lookup_whodd_phf_id (
        p_phf_name         in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is
        v_phf_name varchar2(4000 char) := trim(p_phf_name);
        v_phf_id   varchar2(4000 char);
    begin
        log_debug('LOOKUP_WHODD_PHF_ID',
                  'BEGIN Identifying WHO PhF ID from reported PhF string ("'
                  || p_phf_name
                  || '"), p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...'); 
      -- Code Pharm Form, by Term ID (G_K_4_R_9_1) = FORM_TEXT
        begin
            select
                min(pf.pharma_form_id) as pharma_form_id
            into v_phf_id
            from
                whodd_c_pharm_form pf
            where
                    upper(pf.form_text) = v_phf_name
                and pf.whodd_c_version_id = p_whodd_version_id
            having
                count(distinct pf.pharma_form_id) = 1;

        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_PHF_ID',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_debug('LOOKUP_WHODD_PHF_ID',
                  'END Identifying WHO PhF ID from reported PhF string ("'
                  || p_phf_name
                  || '"), p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...   ...done!  Result code: '
                  || to_char(v_phf_id));

        return v_phf_id;
    end lookup_whodd_phf_id;

    function lookup_whodd_phf_name (
        p_phf_id           in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is
        v_phf_id   varchar2(4000 char) := trim(p_phf_id);
        v_phf_name varchar2(4000 char);
    begin
        log_debug('LOOKUP_WHODD_PHF_NAME',
                  'BEGIN Identifying WHO PhF ID from reported PhF string ("'
                  || p_phf_id
                  || '"), p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...'); 
      -- Code Pharm Form, by Term ID (G_K_4_R_9_1) = FORM_TEXT
        begin
            select
                pf.form_text
            into v_phf_name
            from
                whodd_c_pharm_form pf
            where
                    pf.pharma_form_id = v_phf_id
                and pf.whodd_c_version_id = p_whodd_version_id
            order by
                decode(pf.language_code, k_default_language, 1, 2),
                pf.language_code
            fetch first row only;   -- Prefer English
        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_PHF_NAME',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

        log_info('LOOKUP_WHODD_PHF_NAME',
                 'END Identifying WHO PhF ID from reported PhF string ("'
                 || p_phf_id
                 || '"), p_WHODD_Version_ID="'
                 || to_char(p_whodd_version_id)
                 || '"...   ...done!  Result code: '
                 || to_char(v_phf_name));

        return v_phf_name;
    end lookup_whodd_phf_name;

   -- Try to get a single KR code from a WHODD code
    function lookup_kr_from_whodd (
        p_whodd_drug_code  in varchar2,
        p_mah_text         in varchar2,
        p_str_text         in varchar2,
        p_pharm_form_text  in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is

        v_whodd_code  varchar2(500 char) := upper(trim(p_whodd_drug_code));
        v_mah         varchar2(500 char) := upper(trim(p_mah_text));
        v_strength    varchar2(500 char) := upper(trim(p_str_text));
        v_pharm_form  varchar2(500 char) := upper(trim(p_pharm_form_text));
        v_link_kr_ver number;
        v_unq_only    number;
        v_result      varchar2(500 char);
    begin
        log_debug('LOOKUP_KR_FROM_WHODD',
                  'BEGIN Looking up Korean code for p_WHODD_Drug_Code="'
                  || p_whodd_drug_code
                  || '", p_MAH_Text="'
                  || p_mah_text
                  || '", p_Str_Text="'
                  || p_str_text
                  || '", p_Pharm_Form_Text="'
                  || p_pharm_form_text
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...');

        v_link_kr_ver := halo.whodd_load.convert_c3_ver_id_to_linkkorea_ver_id(p_version_id => p_whodd_version_id);

      -- Get L3 code (DRG + SN1 + SN2 = 11 chars)
        v_whodd_code := condense_whodd_code(v_whodd_code);
        if v_whodd_code is not null then

         -- Get preference - Should we only code if code is unique?
            v_unq_only :=
                case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                    when true then
                        1
                    else
                        null
                end;

         -- 1st try with Code + MAH + Strength + Pharm Form
            select
                min(kr.kr_std_prod_code) keep(dense_rank first order by decode(mp.language_code, k_default_language, 1, 2))
            into v_result
            from
                     whodd_c_link_korea_mpid kr
                join whodd_c_med_prod mp on kr.med_prod_id = mp.med_prod_id
            where
                mp.drug_code_search like v_whodd_code || '%'
                and upper(kr.marketing_auth_holder) = nvl(v_mah,
                                                          upper(kr.marketing_auth_holder))
                and kr.strength_text = nvl(v_strength, kr.strength_text)
                and kr.pharm_form = nvl(v_pharm_form, kr.pharm_form)
                and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                and mp.whodd_c_version_id = p_whodd_version_id
            having
                count(1) = nvl(v_unq_only,
                               count(1));

         -- 2nd try with Code + Strength + Pharm Form
            if v_result is null then
                select
                    min(kr.kr_std_prod_code) keep(dense_rank first order by decode(mp.language_code, k_default_language, 1, 2))
                into v_result
                from
                         whodd_c_link_korea_mpid kr
                    join whodd_c_med_prod mp on kr.med_prod_id = mp.med_prod_id
                where
                    mp.drug_code_search like v_whodd_code || '%'
                    and kr.strength_text = nvl(v_strength, kr.strength_text)
                    and kr.pharm_form = nvl(v_pharm_form, kr.pharm_form)
                    and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                    and mp.whodd_c_version_id = p_whodd_version_id
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            end if;

         -- 3rd try with Code + Strength
            if v_result is null then
                select
                    min(kr.kr_std_prod_code) keep(dense_rank first order by decode(mp.language_code, k_default_language, 1, 2))
                into v_result
                from
                         whodd_c_link_korea_mpid kr
                    join whodd_c_med_prod mp on kr.med_prod_id = mp.med_prod_id
                where
                    mp.drug_code_search like v_whodd_code || '%'
                    and kr.strength_text = nvl(v_strength, kr.strength_text)
                    and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                    and mp.whodd_c_version_id = p_whodd_version_id
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            end if;

         -- 4th try with Code only
            if v_result is null then
                select
                    min(kr.kr_std_prod_code) keep(dense_rank first order by decode(mp.language_code, k_default_language, 1, 2))
                into v_result
                from
                         whodd_c_link_korea_mpid kr
                    join whodd_c_med_prod mp on kr.med_prod_id = mp.med_prod_id
                where
                    mp.drug_code_search like v_whodd_code || '%'
                    and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                    and mp.whodd_c_version_id = p_whodd_version_id
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            end if;

        end if;

        log_debug('LOOKUP_KR_FROM_WHODD',
                  'END Looking up Korean code for p_WHODD_Drug_Code="'
                  || p_whodd_drug_code
                  || '", p_MAH_Text="'
                  || p_mah_text
                  || '", p_Str_Text="'
                  || p_str_text
                  || '", p_Pharm_Form_Text="'
                  || p_pharm_form_text
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...   ...Result KR MPID='
                  || v_result);

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_KR_FROM_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end lookup_kr_from_whodd;

   -- Try to get a WHODD code from an IDF Code
    function lookup_whodd_from_idf (
        p_idf_code         in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is

        v_idf_code   varchar2(50 char) := upper(trim(p_idf_code));
        v_crt_jp_ver number;
        v_result     varchar2(500 char);
    begin
        log_debug('LOOKUP_WHODD_FROM_IDF', 'BEGIN Looking WHODD code for p_IDF_Code="'
                                           || p_idf_code
                                           || '"...');
        v_crt_jp_ver := halo.whodd_load.convert_c3_ver_id_to_crt_jp_ver_id(p_version_id => p_whodd_version_id);
        if v_idf_code is not null then

         -- Try from CRT JP
            select
                min(m.id_1) keep(dense_rank first order by length(m.id_1) desc,                   -- Prefer longest code (most specific WHODD record)
                    decode(m.language_code, k_default_language, 1, 2))   -- Prefer from English, but it doesnt matter
            into v_result
            from
                whodd_crt_jp_id_mapping m
            where
                    m.id_2 = v_idf_code
                and m.whodd_crt_jp_version_id = v_crt_jp_ver;

         -- Try from IDF Mapping
            if v_result is null then
                select
                    min(m.who_dde_hd) keep(dense_rank first order by length(m.who_dde_hd) desc)   -- Prefer longest code (most specific WHODD record)
                into v_result
                from
                    idf_id_mapping m
                where
                    m.idfcode = v_idf_code;

            end if;

         -- Try from WHODD_C_FULL 
            if v_result is null then
                select
                    min(f.drug_code_lowest) keep(dense_rank first order by length(f.drug_code_lowest) desc,       -- Prefer longest code (most specific WHODD record)
                        length(f.idf_codes),                   -- Prefer closest match (fewest associated IDF codes / shorter list)
                        decode(f.language_code, k_default_language, 1, 2))   -- Prefer from English, but it doesnt matter
                into v_result
                from
                    whodd_c_full f
                where
                        contains(f.idf_codes, v_idf_code) > 0
                    and f.whodd_c_version_id = p_whodd_version_id;

            end if;

        end if;

        log_debug('LOOKUP_WHODD_FROM_IDF', 'END Looking WHODD code for p_IDF_Code="'
                                           || p_idf_code
                                           || '"...   ...Result WHODD Code='
                                           || v_result);
        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('LOOKUP_WHODD_FROM_IDF',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end lookup_whodd_from_idf;

   -- Try to get a single IDF code from a WHODD code
   -- This conversion is NOT as good as a dedicated IDF Direct Coding (Prefer to use LOOKUP_IDF_COMBINED).
    function lookup_idf_from_whodd (
        p_whodd_drug_code   in varchar2,
        p_crt_jp_version_id in number
    ) return varchar2 is

        v_whodd_code   varchar2(500 char) := upper(trim(p_whodd_drug_code));
        v_drug_code_l3 varchar2(500 char);
        v_unq_only     number;
        v_result       varchar2(500 char);
    begin
        log_debug('LOOKUP_IDF_FROM_WHODD',
                  'BEGIN p_WHODD_Drug_Code="'
                  || p_whodd_drug_code
                  || '", p_CRT_JP_Version_ID="'
                  || to_char(p_crt_jp_version_id)
                  || '"...');

      -- Get L3 code (DRG + SN1 + SN2 = 11 chars)
        v_drug_code_l3 := condense_whodd_code(v_whodd_code);
        v_drug_code_l3 := substr(v_drug_code_l3, 1, 11);

      -- Get preference - Should we only code if code is unique?
        v_unq_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_idf_jp_only_unq)
                when true then
                    1
                else
                    null
            end;

      -- Only bother if we have a WHODD Code to start from
        if v_whodd_code is not null then

         -- We need a unique single record result
            if v_unq_only = 1 then

            -- 1st Try from CRT JP
                select
                    min(m.id_2) keep(dense_rank first order by decode(m.language_code, k_default_language, 1, 2))   -- Prefer from English, but it doesnt matter
                into v_result
                from
                    whodd_crt_jp_id_mapping m
                where
                    m.id_1 like v_drug_code_l3 || '%'
                    and m.whodd_crt_jp_version_id = p_crt_jp_version_id
                    and length(m.id_2) = (
               -- Get the longest length [with only 1 member code]
                        select
                            min(ml2.len) keep(dense_rank first order by length(ml2.len) desc)
                        from
                            (
                  -- Get all lengths which have only 1 member code
                                select
                                    length(ml.id_2) len
                                from
                                    whodd_crt_jp_id_mapping ml
                                where
                                    ml.id_1 like v_drug_code_l3 || '%'
                                    and ml.whodd_crt_jp_version_id = p_crt_jp_version_id
                                group by
                                    length(ml.id_2)
                                having
                                    count(1) = 1
                            ) ml2
                    );

            -- 2nd Try from IDF Mapping
                if v_result is null then
                    select
                        min(m.idfcode)
                    into v_result
                    from
                        idf_id_mapping m
                    where
                        m.dddrcode like v_drug_code_l3 || '%'
                        and length(m.idfcode) = (
                  -- Get the longest length [with only 1 member code]
                            select
                                min(ml2.len) keep(dense_rank first order by length(ml2.len) desc)
                            from
                                (
                     -- Get all lengths which have only 1 member code
                                    select
                                        length(ml.idfcode) len
                                    from
                                        idf_id_mapping ml
                                    where
                                        ml.dddrcode like v_drug_code_l3 || '%'
                                    group by
                                        length(ml.idfcode)
                                    having
                                        count(1) = 1
                                ) ml2
                        );

                end if;

         -- Single unique record not needed
            else

            -- 1st Try from CRT JP
                select
                    min(m.id_2) keep(dense_rank first order by length(m.id_2),
                        decode(m.language_code, k_default_language, 1, 2))   -- Prefer shorter code, from English, but it doesnt matter
                into v_result
                from
                    whodd_crt_jp_id_mapping m
                where
                    m.id_1 like v_drug_code_l3 || '%'
                    and m.whodd_crt_jp_version_id = p_crt_jp_version_id;

            -- 2nd Try from IDF Mapping
                if v_result is null then
                    select
                        min(m.idfcode) keep(dense_rank first order by length(m.idfcode))   -- Prefer shorter code
                    into v_result
                    from
                        idf_id_mapping m
                    where
                        m.dddrcode like v_drug_code_l3 || '%';

                end if;

            end if;

         -- Unlike above, we cant use WHODD_C_FULL, because 1 record has a list of many IDF Codes
        end if;

        log_debug('LOOKUP_IDF_FROM_WHODD',
                  'END p_WHODD_Drug_Code="'
                  || p_whodd_drug_code
                  || '", p_CRT_JP_Version_ID="'
                  || to_char(p_crt_jp_version_id)
                  || '"...   ...Result='
                  || v_result);

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('LOOKUP_IDF_FROM_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end lookup_idf_from_whodd;

   -- Lookup Drug Name with optional Drug Code, Country, MAH, Admin Route, Strength + Pharm Form
    procedure lookup_whodd_mp_pp_ing (
        p_drug_name           in varchar2,
        p_drug_code           in varchar2,
        p_country             in varchar2,
        p_mah                 in varchar2,
        p_admin_route         in varchar2,
        p_strength_text       in varchar2,
        p_pharm_form          in varchar2,
        p_whodd_version_id    in number,
        p_result_drug_code    out varchar2,
        p_result_link_kr_mpid out varchar2,
        p_result_idf_jp_code  out varchar2
    ) is

      -- Preferences
        v_unq_kr_only            number := 0;
        v_unq_jp_only            number := 0;

      -- Parameters
        v_drug_name              varchar2(4000 char) := upper(trim(p_drug_name));
        v_drug_code              varchar2(4000 char) := upper(trim(p_drug_code));
        v_code_level             number :=
            case length(v_drug_code)
                when 6  then
                    1
                when 9  then
                    2
                when 13 then
                    3
                when 24 then
                    4
                when 35 then
                    5
                else
                    0
            end;
        v_country                varchar2(4000 char) := upper(trim(p_country));
        v_mah                    varchar2(4000 char) := upper(trim(p_mah));
        v_admin_route            varchar2(4000 char) := upper(trim(p_admin_route));
        v_strength_text          varchar2(4000 char) := trim(p_strength_text);
        v_pharm_form             varchar2(4000 char) := upper(trim(p_pharm_form));
        v_link_kr_ver            number;
        v_crt_jp_ver             number;

      -- Results
        v_result_drug_record_num varchar2(4000 char);
        v_result_drug_code_l2    varchar2(4000 char);
        v_result_drug_code_l3    varchar2(4000 char);
        v_result_drug_code_l4    varchar2(4000 char);
        v_result_drug_code_l5    varchar2(4000 char);
        v_result_link_kr_mpid    varchar2(4000 char);
        v_result_idf_jp_code     varchar2(4000 char);
        v_count                  number;
    begin
        log_debug('LOOKUP_WHODD_MP_PP_ING',
                  'BEGIN Identifying WHODD MP record for Drug Name="'
                  || p_drug_name
                  || '", Drug Code="'
                  || p_drug_code
                  || '", Country="'
                  || p_country
                  || '", MAH="'
                  || p_mah
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...');

      -- Get preferences
        v_unq_kr_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                when true then
                    1
                else
                    0
            end;

        v_unq_jp_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_idf_jp_only_unq)
                when true then
                    1
                else
                    0
            end;

        v_link_kr_ver := halo.whodd_load.convert_c3_ver_id_to_linkkorea_ver_id(p_version_id => p_whodd_version_id);
        v_crt_jp_ver := halo.whodd_load.convert_c3_ver_id_to_crt_jp_ver_id(p_version_id => p_whodd_version_id);

      -- Code Levels:
      --   DRN = 6
      --   L2 = 9
      --   L3 = 13
      --   L4 = 24
      --   L5 = 35

        begin

         -- Query all WHO native tables by joining them together
            select /*+ ORDERED NO_STATEMENT_QUEUING NO_CPU_COSTING */
                case
                    when min(mp.med_prod_id) = max(mp.med_prod_id) then
                        min(mp.med_prod_id)
                end as med_prod_id,                        -- Take PK (MED_PROD_ID) if distinct
                case
                    when min(mp.drug_code_l2) = max(mp.drug_code_l2) then
                        min(mp.drug_code_l2)
                end as drug_code_l2,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l3) = max(mp.drug_code_l3) then
                        min(mp.drug_code_l3)
                end as drug_code_l3,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l4) = max(mp.drug_code_l4) then
                        min(mp.drug_code_l4)
                end as drug_code_l4,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l5) = max(mp.drug_code_l5) then
                        min(mp.drug_code_l5)
                end as drug_code_l5,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case v_unq_kr_only
                    when 1 then
                      -- Unique only
                            case
                                when min(kr.kr_std_prod_code) = max(kr.kr_std_prod_code) then
                                    min(kr.kr_std_prod_code)
                            end
                    else
                      -- Take any
                        min(kr.kr_std_prod_code)
                end as kr_std_prod_code,                                                                                                -- Take KR MPID (KR_STD_PROD_CODE) if distinct; unless config permits non-distinct.
                case v_unq_jp_only
                    when 1 then
                      -- Unique only
                            case
                                when min(jp.id_1) = max(jp.id_1) then
                                    min(jp.id_1)
                            end
                    else
                      -- Take any
                        min(jp.id_1)
                end as idf_jp_code,                                                                                                     -- Take IDF JP Code via WHODD CRT JP (ID_1) if distinct; unless config permits non-distinct.
                count(1)
            into
                v_result_drug_record_num,
                v_result_drug_code_l2,
                v_result_drug_code_l3,
                v_result_drug_code_l4,
                v_result_drug_code_l5,
                v_result_link_kr_mpid,
                v_result_idf_jp_code,
                v_count
            from
                     whodd_c_med_prod mp
                join whodd_c_pharma_prod     pp on mp.med_prod_id = pp.med_prod_id
                                               and mp.whodd_c_version_id = pp.whodd_c_version_id
                join whodd_c_ingredient      i on pp.pharma_prod_id = i.pharm_prod_id
                                             and pp.whodd_c_version_id = i.whodd_c_version_id
                join whodd_c_pharm_form      pf on pp.pharma_form_id = pf.pharma_form_id
                                              and pp.whodd_c_version_id = pf.whodd_c_version_id
                join whodd_c_strength        st on mp.strength_id = st.strength_id
                                            and mp.whodd_c_version_id = st.whodd_c_version_id
                join whodd_c_unit            u on i.unit_id = u.unit_id
                                       and i.whodd_c_version_id = u.whodd_c_version_id
                left join whodd_c_link_korea_mpid kr on mp.med_prod_id = kr.med_prod_id
                left join whodd_crt_jp_id_mapping jp on mp.med_prod_id = jp.id_2
            where
                    mp.drug_record_num = case v_code_level
                        when 1 then
                            nvl(v_drug_code, mp.drug_record_num)
                        else
                            mp.drug_record_num
                                         end
                and mp.drug_code_l2 = case v_code_level
                    when 2 then
                        nvl(v_drug_code, mp.drug_code_l2)
                    else
                        mp.drug_code_l2
                                      end
                and mp.drug_code_l3 = case v_code_level
                    when 3 then
                        nvl(v_drug_code, mp.drug_code_l3)
                    else
                        mp.drug_code_l3
                                      end
                and mp.drug_code_l4 = case v_code_level
                    when 4 then
                        nvl(v_drug_code, mp.drug_code_l4)
                    else
                        mp.drug_code_l4
                                      end
                and mp.drug_code_l5 = case v_code_level
                    when 5 then
                        nvl(v_drug_code, mp.drug_code_l5)
                    else
                        mp.drug_code_l5
                                      end
                and mp.drug_name = nvl(v_drug_name, mp.drug_name)
                and coalesce(mp.country, v_country, '<NULL>') = coalesce(v_country, mp.country, '<NULL>')
                and coalesce(mp.marketing_auth_holder, v_mah, '<NULL>') = coalesce(v_mah, mp.marketing_auth_holder, '<NULL>')
                and coalesce(pp.route_of_admin, v_admin_route, '<NULL>') = coalesce(v_admin_route, pp.route_of_admin, '<NULL>')
                and i.quantity_1
                    || ' '
                    || u.unit_text = nvl(v_strength_text, i.quantity_1
                                                          || ' '
                                                          || u.unit_text)
                and pf.form_text = nvl(v_pharm_form, pf.form_text)
                and mp.whodd_c_version_id = p_whodd_version_id
                and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                and jp.whodd_crt_jp_version_id = v_crt_jp_ver;

        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_MP_PP_ING',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Return parameters
        p_result_drug_code := coalesce(v_result_drug_code_l5, v_result_drug_code_l4, v_result_drug_code_l3, v_result_drug_code_l2, v_result_drug_record_num
        );
        p_result_link_kr_mpid := v_result_link_kr_mpid;
        p_result_idf_jp_code := v_result_idf_jp_code;
        log_debug('LOOKUP_WHODD_MP_PP_ING',
                  'END Identifying WHODD MP record for Drug Name="'
                  || p_drug_name
                  || '", Drug Code="'
                  || p_drug_code
                  || '", Country="'
                  || p_country
                  || '", MAH="'
                  || p_mah
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || ', p_Result_Drug_Code="'
                  || p_result_drug_code
                  || '", p_Result_Link_KR_MPID="'
                  || p_result_link_kr_mpid
                  || '", p_Result_IDF_JP_Code="'
                  || p_result_idf_jp_code
                  || '",'
                  || 'p_Result_Drug_Code="'
                  || p_result_drug_code
                  || '", p_Result_Link_KR_MPID="'
                  || p_result_link_kr_mpid
                  || '", p_Result_IDF_JP_Code="'
                  || p_result_idf_jp_code
                  || '"');

    end lookup_whodd_mp_pp_ing;

   -- Check reported Drug Name against Ingredients (useful for Substance/Generic reported as Drug)
   -- Country, MAH, Admin Route, Pharm Form if provided must match also
    procedure lookup_whodd_mp_pp_ing2 (
        p_sci_prd_name        in varchar2,
        p_country             in varchar2,
        p_mah                 in varchar2,
        p_admin_route         in varchar2,
        p_pharm_form          in varchar2,
        p_whodd_version_id    in number,
        p_result_drug_code    out varchar2,
        p_result_med_prod_id  out varchar2,
        p_result_link_kr_mpid out varchar2,
        p_result_idf_jp_code  out varchar2
    ) is

      -- Preferences
        v_unq_kr_only            number := 0;
        v_unq_jp_only            number := 0;

      -- Parameters
        v_sci_prd_name           varchar2(4000 char) := upper(trim(p_sci_prd_name));
        v_country                varchar2(4000 char) := upper(trim(p_country));
        v_mah                    varchar2(4000 char) := upper(trim(p_mah));
        v_admin_route            varchar2(4000 char) := upper(trim(p_admin_route));
        v_pharm_form             varchar2(4000 char) := upper(trim(p_pharm_form));
        v_link_kr_ver            number;
        v_crt_jp_ver             number;

      -- Results
        v_result_drug_record_num varchar2(4000 char);
        v_result_drug_code_l2    varchar2(4000 char);
        v_result_drug_code_l3    varchar2(4000 char);
        v_result_drug_code_l4    varchar2(4000 char);
        v_result_drug_code_l5    varchar2(4000 char);
        v_result_med_prod_id     varchar2(4000 char);
        v_result_link_kr_mpid    varchar2(4000 char);
        v_result_idf_jp_code     varchar2(4000 char);
        v_count                  number;
    begin
        log_debug('LOOKUP_WHODD_MP_PP_ING2', 'BEGIN p_Sci_Prd_Name="'
                                             || p_sci_prd_name
                                             || '", p_Country="'
                                             || p_country
                                             || '", p_MAH="'
                                             || p_mah
                                             || '", p_Admin_Route="'
                                             || p_admin_route
                                             || '", p_Pharm_Form="'
                                             || p_pharm_form
                                             || '", p_WHODD_Version_ID="'
                                             || p_whodd_version_id
                                             || '"...');

      -- Get preferences
        v_unq_kr_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                when true then
                    1
                else
                    0
            end;

        v_unq_jp_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_idf_jp_only_unq)
                when true then
                    1
                else
                    0
            end;

        v_link_kr_ver := halo.whodd_load.convert_c3_ver_id_to_linkkorea_ver_id(p_version_id => p_whodd_version_id);
        v_crt_jp_ver := halo.whodd_load.convert_c3_ver_id_to_crt_jp_ver_id(p_version_id => p_whodd_version_id);
        begin
            select /*+ ORDERED NO_STATEMENT_QUEUING NO_CPU_COSTING */
                case
                    when min(mp.drug_record_num) = max(mp.drug_record_num) then
                        min(mp.drug_record_num)
                end as drug_code_l1,           -- Take DRUG_RECORD_NUM if distinct
                case
                    when min(mp.drug_code_l2) = max(mp.drug_code_l2) then
                        min(mp.drug_code_l2)
                end as drug_code_l2,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l3) = max(mp.drug_code_l3) then
                        min(mp.drug_code_l3)
                end as drug_code_l3,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l4) = max(mp.drug_code_l4) then
                        min(mp.drug_code_l4)
                end as drug_code_l4,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.drug_code_l5) = max(mp.drug_code_l5) then
                        min(mp.drug_code_l5)
                end as drug_code_l5,                    -- Take Drug code (DRUG_CODE_L3) if distinct
                case
                    when min(mp.med_prod_id) = max(mp.med_prod_id) then
                        min(mp.med_prod_id)
                end as med_prod_id,                        -- Take PK (MED_PROD_ID) if distinct
                case v_unq_kr_only
                    when 1 then
                      -- Unique only
                            case
                                when min(kr.kr_std_prod_code) = max(kr.kr_std_prod_code) then
                                    min(kr.kr_std_prod_code)
                            end
                    else
                      -- Take any
                        min(kr.kr_std_prod_code)
                end as kr_std_prod_code,                                                                                                -- Take KR MPID (KR_STD_PROD_CODE) if distinct; unless config permits non-distinct.
                case v_unq_jp_only
                    when 1 then
                      -- Unique only
                            case
                                when min(jp.id_1) = max(jp.id_1) then
                                    min(jp.id_1)
                            end
                    else
                      -- Take any
                        min(jp.id_1)
                end as idf_jp_code,                                                                                                     -- Take IDF JP Code via WHODD CRT JP (ID_1) if distinct; unless config permits non-distinct.
                count(1)
            into
                v_result_drug_record_num,
                v_result_drug_code_l2,
                v_result_drug_code_l3,
                v_result_drug_code_l4,
                v_result_drug_code_l5,
                v_result_med_prod_id,
                v_result_link_kr_mpid,
                v_result_idf_jp_code,
                v_count
            from
                     whodd_c_med_prod mp
                join whodd_c_pharma_prod     pp on mp.med_prod_id = pp.med_prod_id
                                               and mp.whodd_c_version_id = pp.whodd_c_version_id
                join whodd_c_pharm_form      pf on pp.pharma_form_id = pf.pharma_form_id
                                              and pp.whodd_c_version_id = pf.whodd_c_version_id
                left join whodd_c_link_korea_mpid kr on mp.med_prod_id = kr.med_prod_id
                left join whodd_crt_jp_id_mapping jp on mp.med_prod_id = jp.id_2
            where
                    pp.ings = nvl(v_sci_prd_name, mp.drug_name)
                and coalesce(mp.country, v_country, '<NULL>') = coalesce(v_country, mp.country, '<NULL>')
                and coalesce(mp.marketing_auth_holder, v_mah, '<NULL>') = coalesce(v_mah, mp.marketing_auth_holder, '<NULL>')
                and coalesce(pp.route_of_admin, v_admin_route, '<NULL>') = coalesce(v_admin_route, pp.route_of_admin, '<NULL>')
                and pf.form_text = nvl(v_pharm_form, pf.form_text)
                and mp.whodd_c_version_id = p_whodd_version_id
                and kr.whodd_c_link_korea_version_id = v_link_kr_ver
                and jp.whodd_crt_jp_version_id = v_crt_jp_ver;

        exception
            when no_data_found then
                null;
            when others then
                log_warn('LOOKUP_WHODD_MP_PP_ING2',
                         'Exception: '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace());
        end;

      -- Return parameters
        p_result_drug_code := coalesce(v_result_drug_code_l5, v_result_drug_code_l4, v_result_drug_code_l3, v_result_drug_code_l2, v_result_drug_record_num
        );
        p_result_med_prod_id := v_result_med_prod_id;
        p_result_link_kr_mpid := v_result_link_kr_mpid;
        p_result_idf_jp_code := v_result_idf_jp_code;
        log_debug('LOOKUP_WHODD_MP_PP_ING2', 'END p_Sci_Prd_Name="'
                                             || p_sci_prd_name
                                             || '", p_Country="'
                                             || p_country
                                             || '", p_MAH="'
                                             || p_mah
                                             || '", p_Admin_Route="'
                                             || p_admin_route
                                             || '", p_Pharm_Form="'
                                             || p_pharm_form
                                             || '" '
                                             || 'p_Result_Drug_Code="'
                                             || p_result_drug_code
                                             || '", p_Result_Med_Prod_ID="'
                                             || p_result_med_prod_id
                                             || '", p_Result_Link_KR_MPID="'
                                             || p_result_link_kr_mpid
                                             || '", p_Result_IDF_JP_Code="'
                                             || p_result_idf_jp_code
                                             || '"');

    end lookup_whodd_mp_pp_ing2;

   -- Experiment for UI - not used for anything yet
   --FUNCTION LOOKUP_WHODD_C_FULL_SQL RETURN VARCHAR2 IS
    function lookup_whodd_c_full_sql (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    ) return clob is

      -- Parameters
        v_drug_name     varchar2(4000 char) := upper(trim(p_drug_name));
        v_drug_code     varchar2(4000 char) := upper(trim(p_drug_code));
        v_country       varchar2(4000 char) := upper(trim(p_country));
        v_mah           varchar2(4000 char) := upper(trim(p_mah));
        v_admin_route   varchar2(4000 char) := upper(trim(p_admin_route));
        v_strength_text varchar2(4000 char) := trim(p_strength_text);
        v_pharm_form    varchar2(4000 char) := upper(trim(p_pharm_form));

      --v_SQL              VARCHAR2(4000 CHAR);
        v_sql           clob;
    begin
      -- Generate SQL only
        log_debug('LOOKUP_WHODD_C_FULL_SQL',
                  'BEGIN Generating SQL to query WHODD_C_FULL for p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Code="'
                  || p_drug_code
                  || '", p_Country="'
                  || p_country
                  || '", p_MAH="'
                  || p_mah
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"...');
      --LOG_DEBUG ('LOOKUP_WHODD_C_FULL_SQL', 'Generating SQL to query WHODD_C_FULL...');
        v_sql := '';
        v_sql := v_sql
                 || 'SELECT /*+ ORDERED NO_STATEMENT_QUEUING NO_CPU_COSTING */                                                         '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || '       CASE WHEN MIN(F.DRUG_RECORD_NUM) = MAX(F.DRUG_RECORD_NUM) THEN MIN(F.DRUG_RECORD_NUM) END AS DRUG_CODE_L1, '
                 || chr(13)
                 || chr(10);  -- Take Drug code (DRUG_RECORD_NUM) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.DRUG_CODE_L2) = MAX(F.DRUG_CODE_L2) THEN MIN(F.DRUG_CODE_L2) END AS DRUG_CODE_L2,          '
                 || chr(13)
                 || chr(10);  -- Take Drug code (DRUG_CODE_L2) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.DRUG_CODE_L3) = MAX(F.DRUG_CODE_L3) THEN MIN(F.DRUG_CODE_L3) END AS DRUG_CODE_L3,          '
                 || chr(13)
                 || chr(10);  -- Take Drug code (DRUG_CODE_L3) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.DRUG_CODE_L4) = MAX(F.DRUG_CODE_L4) THEN MIN(F.DRUG_CODE_L4) END AS DRUG_CODE_L4,          '
                 || chr(13)
                 || chr(10);  -- Take Drug code (DRUG_CODE_L4) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.DRUG_CODE_L5) = MAX(F.DRUG_CODE_L5) THEN MIN(F.DRUG_CODE_L5) END AS DRUG_CODE_L5,          '
                 || chr(13)
                 || chr(10);  -- Take Drug code (DRUG_CODE_L5) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.MAH) = MAX(F.MAH) THEN MIN(F.MAH) END AS MAH,                                              '
                 || chr(13)
                 || chr(10);  -- Take MAH if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.KR_MPID) = MAX(F.KR_MPID) THEN MIN(F.KR_MPID) END AS KR_STD_PROD_CODE,                     '
                 || chr(13)
                 || chr(10);  -- Take KR MPID (KR_STD_PROD_CODE) if distinct
        v_sql := v_sql
                 || '       CASE WHEN MIN(F.IDF_CODES) = MAX(F.IDF_CODES) THEN MIN(F.IDF_CODES) END AS IDF_JP_CODE,                    '
                 || chr(13)
                 || chr(10);  -- Take IDF JP Code via WHODD CRT JP (ID_1) if distinct
        v_sql := v_sql
                 || '       SUM(F.COUNT_PRODUCTS) AS COUNT_PRODUCTS,                                                                   '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || '       COUNT(1) AS COUNT_RECS                                                                                     '
                 || chr(13)
                 || chr(10);
      --v_SQL := v_SQL || '       *                                                                                                                                                                         ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_RECORD_NUM) if distinct
      --v_SQL := v_SQL || '       RANK() OVER (ORDER BY LENGTH(F.DRUG_NAME), HALODB.HALO_DB_UTIL.COMPARE_STRINGS_GET_SIMILARITY (F.DRUG_NAME, :v_Drug_Name)) AS MATCH_RANK,                                 ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_RECORD_NUM) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_RECORD_NUM) = MAX(F.DRUG_RECORD_NUM) THEN MIN(F.DRUG_RECORD_NUM) END AS DRUG_CODE_L1,                                                                ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_RECORD_NUM) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_CODE_L2) = MAX(F.DRUG_CODE_L2) THEN MIN(F.DRUG_CODE_L2) END AS DRUG_CODE_L2,                                                                         ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_CODE_L2) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_CODE_L3) = MAX(F.DRUG_CODE_L3) THEN MIN(F.DRUG_CODE_L3) END AS DRUG_CODE_L3,                                                                         ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_CODE_L3) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_CODE_L4) = MAX(F.DRUG_CODE_L4) THEN MIN(F.DRUG_CODE_L4) END AS DRUG_CODE_L4,                                                                         ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_CODE_L4) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_CODE_L5) = MAX(F.DRUG_CODE_L5) THEN MIN(F.DRUG_CODE_L5) END AS DRUG_CODE_L5,                                                                         ' || CHR(13) || CHR(10);  -- Take Drug code (DRUG_CODE_L5) if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.MED_ID) = MAX(F.MED_ID) THEN MIN(F.MED_ID) END AS MED_ID,                                                                                                 ' || CHR(13) || CHR(10);  -- Take MED_ID if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_RECORD_NUM) = MAX(F.DRUG_RECORD_NUM) THEN MIN(F.DRUG_RECORD_NUM) END AS DRUG_RECORD_NUM,                                                             ' || CHR(13) || CHR(10);  -- Take DRUG_RECORD_NUM if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.SEQ_NUM1) = MAX(F.SEQ_NUM1) THEN MIN(F.SEQ_NUM1) END AS SEQ_NUM1,                                                                                         ' || CHR(13) || CHR(10);  -- Take SEQ_NUM1 if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.SEQ_NUM2) = MAX(F.SEQ_NUM2) THEN MIN(F.SEQ_NUM2) END AS SEQ_NUM2,                                                                                         ' || CHR(13) || CHR(10);  -- Take SEQ_NUM2 if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.SEQ_NUM3) = MAX(F.SEQ_NUM3) THEN MIN(F.SEQ_NUM3) END AS SEQ_NUM3,                                                                                         ' || CHR(13) || CHR(10);  -- Take SEQ_NUM3 if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.SEQ_NUM4) = MAX(F.SEQ_NUM4) THEN MIN(F.SEQ_NUM4) END AS SEQ_NUM4,                                                                                         ' || CHR(13) || CHR(10);  -- Take SEQ_NUM4 if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.GENERIC) = MAX(F.GENERIC) THEN MIN(F.GENERIC) END AS GENERIC,                                                                                             ' || CHR(13) || CHR(10);  -- Take GENERIC if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.DRUG_NAME) = MAX(F.DRUG_NAME) THEN MIN(F.DRUG_NAME) END AS DRUG_NAME,                                                                                     ' || CHR(13) || CHR(10);  -- Take DRUG_NAME if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.PREFERRED_NAME) = MAX(F.PREFERRED_NAME) THEN MIN(F.PREFERRED_NAME) END AS PREFERRED_NAME,                                                                 ' || CHR(13) || CHR(10);  -- Take PREFERRED_NAME if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.PHARM_FORM) = MAX(F.PHARM_FORM) THEN MIN(F.PHARM_FORM) END AS PHARM_FORM,                                                                                 ' || CHR(13) || CHR(10);  -- Take PHARM_FORM if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.ADMIN_ROUTES) = MAX(F.ADMIN_ROUTES) THEN MIN(F.ADMIN_ROUTES) END AS ADMIN_ROUTES,                                                                         ' || CHR(13) || CHR(10);  -- Take ADMIN_ROUTES if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.NAME_SPECIFIER) = MAX(F.NAME_SPECIFIER) THEN MIN(F.NAME_SPECIFIER) END AS NAME_SPECIFIER,                                                                 ' || CHR(13) || CHR(10);  -- Take NAME_SPECIFIER if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.MARKETING_AUTH_NUM) = MAX(F.MARKETING_AUTH_NUM) THEN MIN(F.MARKETING_AUTH_NUM) END AS MARKETING_AUTH_NUM,                                                 ' || CHR(13) || CHR(10);  -- Take MARKETING_AUTH_NUM if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.MARKETING_AUTH_DATE) = MAX(F.MARKETING_AUTH_DATE) THEN MIN(F.MARKETING_AUTH_DATE) END AS MARKETING_AUTH_DATE,                                             ' || CHR(13) || CHR(10);  -- Take MARKETING_AUTH_DATE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.MARKETING_AUTH_WITHDRAWAL_DATE) = MAX(F.MARKETING_AUTH_WITHDRAWAL_DATE) THEN MIN(F.MARKETING_AUTH_WITHDRAWAL_DATE) END AS MARKETING_AUTH_WITHDRAWAL_DATE, ' || CHR(13) || CHR(10);  -- Take MARKETING_AUTH_WITHDRAWAL_DATE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.COUNTRIES) = MAX(F.COUNTRIES) THEN MIN(F.COUNTRIES) END AS COUNTRIES,                                                                                     ' || CHR(13) || CHR(10);  -- Take COUNTRIES if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.COUNTRY_TOKENS) = MAX(F.COUNTRY_TOKENS) THEN MIN(F.COUNTRY_TOKENS) END AS COUNTRY_TOKENS,                                                                 ' || CHR(13) || CHR(10);  -- Take COUNTRY_TOKENS if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.COMPANY) = MAX(F.COMPANY) THEN MIN(F.COMPANY) END AS COMPANY,                                                                                             ' || CHR(13) || CHR(10);  -- Take COMPANY if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.MAH) = MAX(F.MAH) THEN MIN(F.MAH) END AS MAH,                                                                                                             ' || CHR(13) || CHR(10);  -- Take MAH if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.REFERENCE_CODE) = MAX(F.REFERENCE_CODE) THEN MIN(F.REFERENCE_CODE) END AS REFERENCE_CODE,                                                                 ' || CHR(13) || CHR(10);  -- Take REFERENCE_CODE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.SOURCE_COUNTRY) = MAX(F.SOURCE_COUNTRY) THEN MIN(F.SOURCE_COUNTRY) END AS SOURCE_COUNTRY,                                                                 ' || CHR(13) || CHR(10);  -- Take SOURCE_COUNTRY if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.REFERENCE_YEAR) = MAX(F.REFERENCE_YEAR) THEN MIN(F.REFERENCE_YEAR) END AS REFERENCE_YEAR,                                                                 ' || CHR(13) || CHR(10);  -- Take REFERENCE_YEAR if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.PRODUCT_TYPE) = MAX(F.PRODUCT_TYPE) THEN MIN(F.PRODUCT_TYPE) END AS PRODUCT_TYPE,                                                                         ' || CHR(13) || CHR(10);  -- Take PRODUCT_TYPE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.PRODUCT_GROUP) = MAX(F.PRODUCT_GROUP) THEN MIN(F.PRODUCT_GROUP) END AS PRODUCT_GROUP,                                                                     ' || CHR(13) || CHR(10);  -- Take PRODUCT_GROUP if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.CREATE_DATE) = MAX(F.CREATE_DATE) THEN MIN(F.CREATE_DATE) END AS CREATE_DATE,                                                                             ' || CHR(13) || CHR(10);  -- Take CREATE_DATE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.DATE_CHANGED) = MAX(F.DATE_CHANGED) THEN MIN(F.DATE_CHANGED) END AS DATE_CHANGED,                                                                         ' || CHR(13) || CHR(10);  -- Take DATE_CHANGED if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.LANGUAGE_CODE) = MAX(F.LANGUAGE_CODE) THEN MIN(F.LANGUAGE_CODE) END AS LANGUAGE_CODE,                                                                     ' || CHR(13) || CHR(10);  -- Take LANGUAGE_CODE if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.INGREDIENT_NAMES) = MAX(F.INGREDIENT_NAMES) THEN MIN(F.INGREDIENT_NAMES) END AS INGREDIENT_NAMES,                                                         ' || CHR(13) || CHR(10);  -- Take INGREDIENT_NAMES if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.INGREDIENT_TOKENS) = MAX(F.INGREDIENT_TOKENS) THEN MIN(F.INGREDIENT_TOKENS) END AS INGREDIENT_TOKENS,                                                     ' || CHR(13) || CHR(10);  -- Take INGREDIENT_TOKENS if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.COUNT_ING) = MAX(F.COUNT_ING) THEN MIN(F.COUNT_ING) END AS COUNT_ING,                                                                                     ' || CHR(13) || CHR(10);  -- Take COUNT_ING if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.COUNT_PRODUCTS) = MAX(F.COUNT_PRODUCTS) THEN MIN(F.COUNT_PRODUCTS) END AS COUNT_PRODUCTS,                                                                 ' || CHR(13) || CHR(10);  -- Take COUNT_PRODUCTS if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.KR_MPID) = MAX(F.KR_MPID) THEN MIN(F.KR_MPID) END AS KR_STD_PROD_CODE,                                                                                    ' || CHR(13) || CHR(10);  -- Take KR MPID (KR_STD_PROD_CODE) if distinct
--      v_SQL := v_SQL || '       CASE WHEN MIN(F.IDF_CODES) = MAX(F.IDF_CODES) THEN MIN(F.IDF_CODES) END AS IDF_CODES,                                                                                     ' || CHR(13) || CHR(10);  -- Take IDF_CODES if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.KR_SUBSTANCE_CODE) = MAX(F.KR_SUBSTANCE_CODE) THEN MIN(F.KR_SUBSTANCE_CODE) END AS KR_SUBSTANCE_CODE,                                                     ' || CHR(13) || CHR(10);  -- Take KR_SUBSTANCE_CODE if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.ATC_NAMES) = MAX(F.ATC_NAMES) THEN MIN(F.ATC_NAMES) END AS ATC_NAMES,                                                                                     ' || CHR(13) || CHR(10);  -- Take ATC_NAMES if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.STRENGTH_TEXT) = MAX(F.STRENGTH_TEXT) THEN MIN(F.STRENGTH_TEXT) END AS STRENGTH_TEXT,                                                                     ' || CHR(13) || CHR(10);  -- Take STRENGTH_TEXT if distinct
      --v_SQL := v_SQL || '       CASE WHEN MIN(F.LAST_MODIFIED_DATE) = MAX(F.LAST_MODIFIED_DATE) THEN MIN(F.LAST_MODIFIED_DATE) END AS LAST_MODIFIED_DATE,                                                 ' || CHR(13) || CHR(10);  -- Take LAST_MODIFIED_DATE if distinct
      --v_SQL := v_SQL || '       SUM(F.COUNT_PRODUCTS) AS COUNT_PRODUCTS,                                                                                                                                  ' || CHR(13) || CHR(10);
      --v_SQL := v_SQL || '       COUNT(1) AS COUNT_RECS                                                                                                                                                    ' || CHR(13) || CHR(10);
        v_sql := v_sql
                 || 'FROM   WHODD_C_FULL F                                                                                                                                                            '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || 'WHERE  (1=1)                                                                                                                                                                     '
                 || chr(13)
                 || chr(10);

        if v_drug_name is not null then
         --v_SQL := v_SQL || 'AND    (CONTAINS(F.DRUG_NAME, :v_Drug_Name) > 0)                        ' || CHR(13) || CHR(10);
            v_sql := v_sql
                     || 'AND    (F.DRUG_NAME = :v_Drug_Name)                       '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Drug_Name IS NULL)                                '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_country is not null then
            v_sql := v_sql
                     || 'AND    (CONTAINS(F.COUNTRY_TOKENS, :v_Country) > 0)                                                      '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Country IS NULL)                               '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_mah is not null then
            v_sql := v_sql
                     || 'AND    (CONTAINS(F.MAH, :v_MAH) > 0)                                                              '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_MAH IS NULL)                           '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_admin_route is not null then
            v_sql := v_sql
                     || 'AND    (CONTAINS(F.ADMIN_ROUTES, :v_Admin_Route) > 0)          '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Admin_Route IS NULL)                             '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_strength_text is not null then
            v_sql := v_sql
                     || 'AND    (CONTAINS(F.STRENGTH_TEXT, :v_Strength_Text) > 0)                                                '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Strength_Text IS NULL)                              '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_pharm_form is not null then
            v_sql := v_sql
                     || 'AND    (CONTAINS(F.PHARM_FORM, :v_Pharm_Form) > 0)                                                      '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Pharm_Form IS NULL)                              '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if v_drug_code is not null then
            v_sql := v_sql
                     || 'AND    (F.DRUG_CODE_L5 LIKE :v_Drug_Code || ''%'')                '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:v_Drug_Code IS NULL)                             '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;

        if p_whodd_version_id is not null then
            v_sql := v_sql
                     || 'AND    (F.WHODD_VERSION_ID = :p_WHODD_Version_ID)                  '
                     || chr(13)
                     || chr(10);
        else
            v_sql := v_sql
                     || 'AND    (:p_WHODD_Version_ID IS NULL)                               '
                     || chr(13)
                     || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
        end if;
      --v_SQL := v_SQL || 'HAVING COUNT(1) > 0';   -- Go to NO_DATA_FOUND

        log_debug('LOOKUP_WHODD_C_FULL_SQL',
                  'END Generating SQL to query WHODD_C_FULL for p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Code="'
                  || p_drug_code
                  || '", p_Country="'
                  || p_country
                  || '", p_MAH="'
                  || p_mah
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"');

        return v_sql;
    end lookup_whodd_c_full_sql;

   -- Common WHODD direct coding lookup function.  Use WHODD_C_FULL because it is smaller and convenient for searching across all coding fields
   -- After identifying target a Drug Code prefix from WHODD_C_FULL, we can use it to jump into WHODD_C_MED_PROD for a specific MP.
   -- This procedure also has everything we need for IDF / KR coding simultaneously, so we dont need a separate coding procedure for them.
    procedure lookup_whodd_c_full (
        p_drug_name           in varchar2,
        p_drug_code           in varchar2,
        p_country             in varchar2,
        p_mah                 in varchar2,
        p_admin_route         in varchar2,
        p_strength_text       in varchar2,
        p_pharm_form          in varchar2,
        p_whodd_version_id    in number,
        p_result_med_prod_id  out varchar2,
        p_result_drug_code    out varchar2,
        p_result_link_kr_mpid out varchar2,
        p_result_idf_jp_code  out varchar2
    ) is
      -- Parameters
        v_drug_name               varchar2(4000 char) := trim(p_drug_name);   -- Dont upper - may contain a UoM!
        v_drug_name_prev          varchar2(4000 char);
        v_drug_code               varchar2(4000 char) := upper(trim(p_drug_code));
        v_country                 varchar2(4000 char) := upper(trim(p_country));
        v_mah                     varchar2(4000 char) := upper(trim(p_mah));
        v_admin_route             varchar2(4000 char) := upper(trim(p_admin_route));
        v_strength_text           varchar2(4000 char) := trim(p_strength_text);
        v_strength_uom_id         varchar2(4000 char);
        v_strength_value          number;
        v_pharm_form              varchar2(4000 char) := upper(trim(p_pharm_form));
        v_pharm_form_tokens       varchar2(4000 char);
        v_pharm_form_id           number;
        v_whodd_version_id        number := p_whodd_version_id;
        v_dummy                   varchar2(4000 char);
        v_dummy_number            number;
        v_crt_jp_ver_id           number;
        v_sql                     varchar2(4000 char);

      -- Results
        v_result_med_prod_id      varchar2(4000 char);
        v_result_drug_code_lowest varchar2(4000 char);
        v_result_drug_code_l1     varchar2(4000 char);
        v_result_drug_code_l2     varchar2(4000 char);
        v_result_drug_code_l3     varchar2(4000 char);
        v_result_drug_code_l4     varchar2(4000 char);
        v_result_drug_code_l5     varchar2(4000 char);
        v_result_drug_code_l1_g   varchar2(4000 char);
        v_result_drug_code_l2_g   varchar2(4000 char);
        v_result_drug_code_l3_g   varchar2(4000 char);
        v_result_drug_code_l4_g   varchar2(4000 char);
        v_result_drug_code_l5_g   varchar2(4000 char);
        v_result_mah              varchar2(4000 char);
        v_result_link_kr_mpid     varchar2(4000 char);
        v_result_idf_jp_code      varchar2(4000 char);
        v_rowcount                number;
        v_count_recs              number;
        v_count_mps               number;
    begin
        log_debug('LOOKUP_WHODD_C_FULL',
                  'BEGIN Generating SQL to query WHODD_C_FULL for p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Code="'
                  || p_drug_code
                  || '", p_Country="'
                  || p_country
                  || '", p_MAH="'
                  || halo_db_util.trim_elipsis(p_mah, 100)
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '"');

        v_crt_jp_ver_id := halo.whodd_load.convert_c3_ver_id_to_crt_jp_ver_id(p_version_id => p_whodd_version_id);

      -- Initial copy
        v_drug_name_prev := v_drug_name;

      -- Multiple attempts, by extracting Pharm Form and/or Strength
        for v_try in 1..10 loop
         
         -- Try extracting different bits
            case v_try

            -- Iteration #1:  Try with specified Drug Name and specified Pharm Form, as separate parameters (as they are expected)
                when 1 then

               -- If no Pharm Form specified, then skip this try
                    if v_pharm_form is null then
                        continue;
                    end if;

               -- Look for and extract the Pharm Form text
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt to extract Pharm Form from Pharm Form="'
                              || v_pharm_form
                              || '"...');

                    extract_whodd_phf(
                        p_superstring      => v_pharm_form,
                        p_whodd_version_id => p_whodd_version_id,
                        p_phf_id           => v_pharm_form_id,
                        p_remainder        => v_dummy
                    );

                    if v_pharm_form_id is not null then
                  -- Get the matching part of the Pharm Form removed (a valid Pharm Form name)
                  -- this replaces what was reported, but only if the extraction yielded a valid match
                        v_pharm_form := lookup_whodd_phf_name(
                            p_phf_id           => v_pharm_form_id,
                            p_whodd_version_id => p_whodd_version_id
                        );
                    end if;

               -- If nothing was extracted dont bother with coding below
                    if v_pharm_form is null then
                        continue;
                    else
                        log_debug('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Attempt with parameters as-is.  Drug_Name="'
                                  || v_drug_name
                                  || '", and extracted Pharm Form="'
                                  || v_pharm_form
                                  || '" and reported Strength="'
                                  || v_strength_text
                                  || '"...');
                    end if;

            -- Iteration #2:  Try to split Drug Name into Drug Name and Pharm Form (in case combined in one string)
                when 2 then

               -- Try to extract Pharm Form from Drug Name
                    if v_pharm_form_id is not null then
                  -- Previous Pharm Form was valid - extract/remove from Drug Name but keep original Pharm Form
                        extract_whodd_phf(
                            p_superstring      => v_drug_name,
                            p_whodd_version_id => p_whodd_version_id,
                            p_phf_id           => v_dummy_number,
                            p_remainder        => v_drug_name
                        );
                    else
                  -- Extract any Pharm Form from the Drug name and use it
                        log_debug('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Attempt to extract Pharm Form from Drug Name="'
                                  || v_drug_name
                                  || '"...');

                        extract_whodd_phf(
                            p_superstring      => v_drug_name,
                            p_whodd_version_id => p_whodd_version_id,
                            p_phf_id           => v_pharm_form_id,
                            p_remainder        => v_drug_name
                        );

                        if v_pharm_form_id is not null then
                     -- Get the name for the Pharm Form removed
                            v_pharm_form := lookup_whodd_phf_name(
                                p_phf_id           => v_pharm_form_id,
                                p_whodd_version_id => p_whodd_version_id
                            );
                        end if;

                    end if;

               -- If nothing was extracted dont bother with coding below
                    if v_pharm_form is null then
                        continue;
                    else
                        log_debug('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Attempt with Drug_Name="'
                                  || v_drug_name
                                  || '", and extracted Pharm Form="'
                                  || v_pharm_form
                                  || '" and reported Strength="'
                                  || v_strength_text
                                  || '"...');
                    end if;

            -- Iteration #3:  Try with specified strength
                when 3 then

               -- If no Strength specified, then skip this try
                    if v_strength_text is null then
                        continue;
                    end if;

               -- Try to extract Strength from reported Strength - reformat
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt to extract Strength from Strength Text="'
                              || v_strength_text
                              || '"...');

                    extract_whodd_strength(
                        p_superstring => v_strength_text,
                        p_uom_id      => v_strength_uom_id,
                        p_value       => v_strength_value,
                        p_remainder   => v_dummy
                    );

                    v_strength_text := to_char(v_strength_value)
                                       || ' '
                                       || lookup_whodd_uom_text(
                        p_uom_id           => v_strength_uom_id,
                        p_whodd_version_id => p_whodd_version_id
                    );

               -- If nothing was extracted dont bother with coding below
                    if ( v_strength_uom_id is null )
                    or ( v_strength_value is null ) then
                        continue;
                    else
                        log_debug('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Attempt with Drug Name="'
                                  || v_drug_name
                                  || '", and Pharm Form="'
                                  || v_pharm_form
                                  || '" and reported Strength="'
                                  || v_strength_text
                                  || '"...');
                    end if;

            -- Iteration #4:  Try to split Drug Name into Drug Name and Strength (and Pharm Form if we already have it) (in case combined in one string)
                when 4 then

               -- Try to extract Strength from Drug Name, if not specified separately
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt to extract Strength from Drug_Name="'
                              || v_drug_name
                              || '"...');

                    extract_whodd_strength(
                        p_superstring => v_drug_name,
                        p_uom_id      => v_strength_uom_id,
                        p_value       => v_strength_value,
                        p_remainder   => v_drug_name
                    );

                    v_strength_text := to_char(v_strength_value)
                                       || ' '
                                       || lookup_whodd_uom_text(
                        p_uom_id           => v_strength_uom_id,
                        p_whodd_version_id => p_whodd_version_id
                    );

               -- If nothing was extracted dont bother with coding below
                    if ( v_strength_uom_id is null )
                    or ( v_strength_value is null ) then
                        continue;
                    else
                        log_debug('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Attempt with Drug_Name="'
                                  || v_drug_name
                                  || '", and Pharm Form="'
                                  || v_pharm_form
                                  || '" and extracted Strength="'
                                  || v_strength_text
                                  || '"...');
                    end if;

            -- Iteration #5:  Drop the MAH
                when 5 then

               -- If no MAH specified, then skip this try
                    if v_mah is null then
                        continue;
                    end if;

               -- Drop MAH
                    v_mah := null;
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt dropping MAH.  Try with Drug_Name="'
                              || v_drug_name
                              || '", and Pharm Form="'
                              || v_pharm_form
                              || '" and extracted Strength="'
                              || v_strength_text
                              || '"...');

            -- Iteration #6:  Drop the Country
                when 6 then

               -- If no Country specified, then skip this try
                    if v_country is null then
                        continue;
                    end if;

               -- Drop Country
                    v_country := null;
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt dropping Country.  Try with Drug_Name="'
                              || v_drug_name
                              || '", and Pharm Form="'
                              || v_pharm_form
                              || '" and extracted Strength="'
                              || v_strength_text
                              || '"...');

            -- Iteration #7:  Drop the Admin Route
                when 7 then

               -- If no Admin Route specified, then skip this try
                    if v_admin_route is null then
                        continue;
                    end if;

               -- Drop Country
                    v_admin_route := null;
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt dropping Admin Route.  Try with Drug_Name="'
                              || v_drug_name
                              || '", and Pharm Form="'
                              || v_pharm_form
                              || '" and extracted Strength="'
                              || v_strength_text
                              || '"...');

            -- Iteration #8:  Drop the Strength
                when 8 then

               -- If no Strength specified, then skip this try
                    if v_strength_text is null then
                        continue;
                    end if;

               -- Drop Strength
                    v_strength_text := null;
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt dropping Strength.  Try with Drug_Name="'
                              || v_drug_name
                              || '", and Pharm Form="'
                              || v_pharm_form
                              || '"...');

            -- Iteration #9:  Drop the Pharm Form
                when 9 then

               -- If no Pharm Form specified, then skip this try
                    if v_pharm_form_id is null then
                        continue;
                    end if;

               -- Drop Pharm Form
                    v_pharm_form_id := null;
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Attempt dropping Pharm Form.  Try with Drug_Name="'
                              || v_drug_name
                              || '"...');

            -- Iteration #10:  Default iteration for Name only lookup
                when 10 then
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Default iteration with Name only.  Try with Drug_Name="'
                              || v_drug_name
                              || '"...');
            end case;

         -- If we're left with a blank Drug Name, quit trying
            if v_drug_name is null then
                log_warn('LOOKUP_WHODD_C_FULL',
                         'Try #'
                         || to_char(v_try)
                         || '/10: Drug Name remainder empty, quitting WHODD search.');
                exit;
            end if;

         -- Stage 1: Fast lookup on WHODD_C_FULL, using MIN to get distinct DRUG_CODEs
            log_debug('LOOKUP_WHODD_C_FULL',
                      'Try #'
                      || to_char(v_try)
                      || '/10: Query #1/3: Looking up WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                      || v_drug_name
                      || '", v_Admin_Route="'
                      || v_admin_route
                      || '", v_Strength_Text="'
                      || v_strength_text
                      || '", v_Pharm_Form="'
                      || v_pharm_form
                      || '", Pharm Form Tokens="'
                      || 'PF'
                      || to_char(v_pharm_form_id)
                      || '", v_Drug_Code="'
                      || v_drug_code
                      || '", v_Country="'
                      || v_country
                      || '", p_WHODD_Version_ID='
                      || to_char(p_whodd_version_id)
                      || '", v_MAH="'
                      || halo_db_util.trim_elipsis(v_mah, 100)
                      || '...');

            begin
            -- Always fetch exactly 1 record, with the 5 Drug Codes levels providing the level of uniqueness.
            -- If it's an aggregate of 1 underlying record in WHODD_C_FULL; then great, we will have unique values for all fields.
            -- If many records matched from WHODD_C_FULL; we fetch the fields which are common to all.
            -- If no matches, don't return NULL columns - better to return 0 rows and throw an exception.
                v_sql := '';
                v_sql := v_sql
                         || 'SELECT '
                         || chr(13)
                         || chr(10);   --/*+ ORDERED NO_STATEMENT_QUEUING NO_CPU_COSTING */                                                         ' || CHR(13) || CHR(10);
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.DRUG_RECORD_NUM) = MAX(F.DRUG_RECORD_NUM) THEN MIN(F.DRUG_RECORD_NUM) END AS DRUG_CODE_L1, '
                         || chr(13)
                         || chr(10);  -- Take Drug code (DRUG_RECORD_NUM) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.DRUG_CODE_L2) = MAX(F.DRUG_CODE_L2) THEN MIN(F.DRUG_CODE_L2) END AS DRUG_CODE_L2,          '
                         || chr(13)
                         || chr(10);  -- Take Drug code (DRUG_CODE_L2) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.DRUG_CODE_L3) = MAX(F.DRUG_CODE_L3) THEN MIN(F.DRUG_CODE_L3) END AS DRUG_CODE_L3,          '
                         || chr(13)
                         || chr(10);  -- Take Drug code (DRUG_CODE_L3) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.DRUG_CODE_L4) = MAX(F.DRUG_CODE_L4) THEN MIN(F.DRUG_CODE_L4) END AS DRUG_CODE_L4,          '
                         || chr(13)
                         || chr(10);  -- Take Drug code (DRUG_CODE_L4) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.DRUG_CODE_L5) = MAX(F.DRUG_CODE_L5) THEN MIN(F.DRUG_CODE_L5) END AS DRUG_CODE_L5,          '
                         || chr(13)
                         || chr(10);  -- Take Drug code (DRUG_CODE_L5) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.MAH) = MAX(F.MAH) THEN MIN(F.MAH) END AS MAH,                                              '
                         || chr(13)
                         || chr(10);  -- Take MAH if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.KR_MPID) = MAX(F.KR_MPID) THEN MIN(F.KR_MPID) END AS KR_STD_PROD_CODE,                     '
                         || chr(13)
                         || chr(10);  -- Take KR MPID (KR_STD_PROD_CODE) if distinct
                v_sql := v_sql
                         || '       CASE WHEN MIN(F.IDF_CODES) = MAX(F.IDF_CODES) THEN MIN(F.IDF_CODES) END AS IDF_JP_CODE,                    '
                         || chr(13)
                         || chr(10);  -- Take IDF JP Code via WHODD CRT JP (ID_1) if distinct
                v_sql := v_sql
                         || '       SUM(F.COUNT_PRODUCTS) AS COUNT_PRODUCTS,                                                                   '
                         || chr(13)
                         || chr(10);

                v_sql := v_sql
                         || '       COUNT(1) AS COUNT_RECS                                                                                     '
                         || chr(13)
                         || chr(10);

                v_sql := v_sql
                         || 'FROM   WHODD_C_FULL F                                                                                             '
                         || chr(13)
                         || chr(10);

                v_sql := v_sql
                         || 'WHERE  (1=1)                                                                                                      '
                         || chr(13)
                         || chr(10);

                if v_drug_name is not null then
                    v_sql := v_sql
                             || 'AND    (F.DRUG_NAME = :v_Drug_Name)                        '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Drug_Name IS NULL)                                '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_country is not null then
               -- Multiple Countries - use Contains
                    v_sql := v_sql
                             || 'AND    (CONTAINS(F.COUNTRY_TOKENS, :v_Country) > 0)                                                      '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Country IS NULL)                               '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_mah is not null then
               -- Multiple MAHs - use Contains
                    v_sql := v_sql
                             || 'AND    (CONTAINS(F.MAH, :v_MAH) > 0)                                                              '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_MAH IS NULL)                           '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_admin_route is not null then
               -- Multiple Admin Routes - use Contains
                    v_sql := v_sql
                             || 'AND    (CONTAINS(F.ADMIN_ROUTES, :v_Admin_Route) > 0)          '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Admin_Route IS NULL)                             '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_strength_text is not null then
               -- Multiple Strengths - use Contains
                    v_sql := v_sql
                             || 'AND    (CONTAINS(F.STRENGTH_TEXT, :v_Strength_Text) > 0)                                                '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Strength_Text IS NULL)                              '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_pharm_form_id is not null then
               -- Multiple Pharm Forms - use Contains and tokens
                    v_sql := v_sql
                             || 'AND    (CONTAINS(F.PHARM_FORM_TOKENS, :v_Pharm_Form_Tokens) > 0)                                                      '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Pharm_Form_Tokens IS NULL)                              '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_drug_code is not null then
                    v_sql := v_sql
                             || 'AND    (F.DRUG_CODE_LOWEST LIKE :v_Drug_Code || ''%'')                '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_Drug_Code IS NULL)                             '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                if v_whodd_version_id is not null then
                    v_sql := v_sql
                             || 'AND    (TO_CHAR(F.WHODD_C_VERSION_ID) = TO_CHAR(:v_WHODD_Version_ID))                  '
                             || chr(13)
                             || chr(10);
                else
                    v_sql := v_sql
                             || 'AND    (:v_WHODD_Version_ID IS NULL)                               '
                             || chr(13)
                             || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                end if;

                v_sql := v_sql || 'HAVING COUNT(1) > 0';   -- Go to NO_DATA_FOUND
                v_pharm_form_tokens :=
                    case
                        when v_pharm_form_id is not null then
                            'PF' || to_char(v_pharm_form_id)
                    end;

                log_debug('LOOKUP_WHODD_C_FULL',
                          'Try #'
                          || to_char(v_try)
                          || '/10: Query #1/3: Trace SQL='
                          || chr(13)
                          || chr(10)
                          || v_sql
                          || ' using parameters: '
                          || chr(13)
                          || chr(10)
                          || 'v_Drug_Name='
                          || v_drug_name
                          || ', v_Country='
                          || v_country
                          || ', v_Admin_Route='
                          || v_admin_route
                          || ', v_Strength_Text='
                          || v_strength_text
                          || ', v_Pharm_Form_Tokens='
                          || v_pharm_form_tokens
                          || ', v_Drug_Code='
                          || v_drug_code
                          || ', p_WHODD_Version_ID='
                          || to_char(p_whodd_version_id)
                          || ', v_MAH='
                          || halo_db_util.trim_elipsis(v_mah, 100));

                execute immediate v_sql
                into
                    v_result_drug_code_l1,
                    v_result_drug_code_l2,
                    v_result_drug_code_l3,
                    v_result_drug_code_l4,
                    v_result_drug_code_l5,
                 --v_Result_Drug_Code_L1_G, v_Result_Drug_Code_L2_G, v_Result_Drug_Code_L3_G, v_Result_Drug_Code_L4_G, v_Result_Drug_Code_L5_G,
                    v_result_mah,
                    v_result_link_kr_mpid,
                    v_result_idf_jp_code,
                    v_count_mps,
                    v_count_recs
                    using upper(v_drug_name), v_country, v_mah, v_admin_route, v_strength_text, v_pharm_form_tokens, v_drug_code, v_whodd_version_id
                    ;

                v_rowcount := sql%rowcount;

            -- Get lowest level possible Drug Code for Non-Generics.  If nothing, then take for Generics.
                v_result_drug_code_lowest := coalesce(v_result_drug_code_l5, v_result_drug_code_l4, v_result_drug_code_l3, v_result_drug_code_l2
                , v_result_drug_code_l1);

            -- Log Result (this one is important for debugging)
                log_info('LOOKUP_WHODD_C_FULL',
                         'Try #'
                         || to_char(v_try)
                         || '/10: Query #1/3: Looking up WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                         || v_drug_name
                         || '", v_Admin_Route="'
                         || v_admin_route
                         || '", v_Strength_Text="'
                         || v_strength_text
                         || '", v_Pharm_Form="'
                         || v_pharm_form
                         || '", Pharm Form Tokens="'
                         || 'PF'
                         || to_char(v_pharm_form_id)
                         || '", v_Drug_Code="'
                         || v_drug_code
                         || '", v_Country="'
                         || v_country
                         || '", v_MAH="'
                         || halo_db_util.trim_elipsis(v_mah, 100)
                         || '"...   '
                         || '...'
                         || to_char(v_rowcount)
                         || ' row(s) returned, an aggregation of '
                         || to_char(v_count_recs)
                         || ' records, representing '
                         || to_char(v_count_mps)
                         || ' specific MP(s).  '
                         || 'Resulting lowest Drug Code: '
                         || v_result_drug_code_lowest
                         || ', Resulting MAH: '
                         || halo_db_util.trim_elipsis(v_result_mah, 100)
                         || ', Resulting KR MPID: '
                         || v_result_link_kr_mpid
                         || ', Resulting IDF JP Drug Code: '
                         || v_result_idf_jp_code);

            exception
                when no_data_found then
                    log_info('LOOKUP_WHODD_C_FULL',
                             'Try #'
                             || to_char(v_try)
                             || '/10: Query #1/3: Looking up WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                             || v_drug_name
                             || '", v_Admin_Route="'
                             || v_admin_route
                             || '", v_Strength_Text="'
                             || v_strength_text
                             || '", v_Pharm_Form="'
                             || v_pharm_form
                             || '", Pharm Form Tokens="'
                             || 'PF'
                             || to_char(v_pharm_form_id)
                             || '", v_Drug_Code="'
                             || v_drug_code
                             || '", v_Country="'
                             || v_country
                             || '", v_MAH="'
                             || halo_db_util.trim_elipsis(v_mah, 100)
                             || '"...   ...No data found!');

                    v_count_mps := null;
                    v_count_recs := null;
                when others then
                    log_error('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Query #1/3: Exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Stage 2: Fast lookup on WHODD_C_FULL, using MIN to get distinct DRUG_CODEs
            if v_result_drug_code_lowest is null then
                log_debug('LOOKUP_WHODD_C_FULL',
                          'Try #'
                          || to_char(v_try)
                          || '/10: Query #2/3: Looking up preferred WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                          || v_drug_name
                          || '", v_Admin_Route="'
                          || v_admin_route
                          || '", v_Strength_Text="'
                          || v_strength_text
                          || '", v_Pharm_Form="'
                          || v_pharm_form
                          || '", Pharm Form Tokens="'
                          || 'PF'
                          || to_char(v_pharm_form_id)
                          || '", v_Drug_Code="'
                          || v_drug_code
                          || '", v_Country="'
                          || v_country
                          || '", v_MAH="'
                          || halo_db_util.trim_elipsis(v_mah, 100)
                          || '"...');

                begin
               -- We're here because Stage 1 probably returned multiple DRUG_RECORD_NUMs and therefore we couldn't get any code.  This happens for generics, e.g. Penicillin.
               -- Now instead we'll try to get the 1st/preferred record where Generic takes precedence over non, and take the 1st Seq Num 1, Seq Num 2, Seq Num 3, Seq Num 4 etc.
                    v_sql := '';
                    v_sql := v_sql
                             || 'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING */ '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_L1,                          '
                             || chr(13)
                             || chr(10);  -- Take Drug code (DRUG_RECORD_NUM) if available
                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_L2,                          '
                             || chr(13)
                             || chr(10);  -- Take Drug code (DRUG_CODE_L2) if available
                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_L3,                          '
                             || chr(13)
                             || chr(10);  -- Take Drug code (DRUG_CODE_L3) if available
                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_L4,                          '
                             || chr(13)
                             || chr(10);  -- Take Drug code (DRUG_CODE_L4) if available
                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_L5,                          '
                             || chr(13)
                             || chr(10);  -- Take Drug code (DRUG_CODE_L5) if available
                    v_sql := v_sql
                             || '       SRC.DRUG_CODE_LOWEST,                      '
                             || chr(13)
                             || chr(10);  -- Take DRUG_CODE_L5 if distinct, otherwise DRUG_CODE_L4, otherwise DRUG_CODE_L3, otherwise DRUG_CODE_L2, otherwise DRUG_RECORD_NUM.
                    v_sql := v_sql
                             || '       SRC.MAH,                                   '
                             || chr(13)
                             || chr(10);  -- Take MAH if available
                    v_sql := v_sql
                             || '       SRC.KR_STD_PROD_CODE,                      '
                             || chr(13)
                             || chr(10);  -- Take KR MPID (KR_STD_PROD_CODE) if available
                    v_sql := v_sql
                             || '       SRC.IDF_JP_CODE,                           '
                             || chr(13)
                             || chr(10);  -- Take IDF JP Code via WHODD CRT JP (ID_1) if available
                    v_sql := v_sql
                             || '       SRC.COUNT_PRODUCTS AS COUNT_PRODUCTS       '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || 'FROM                                                               '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '(                                                                  '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '   SELECT /*+ ORDERED NO_STATEMENT_QUEUING NO_CPU_COSTING */       '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_RECORD_NUM    AS DRUG_CODE_L1,                    '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_CODE_L2       AS DRUG_CODE_L2,                    '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_CODE_L3       AS DRUG_CODE_L3,                    '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_CODE_L4       AS DRUG_CODE_L4,                    '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_CODE_L5       AS DRUG_CODE_L5,                    '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.DRUG_CODE_LOWEST   AS DRUG_CODE_LOWEST,                '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.MAH                AS MAH,                             '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.KR_MPID            AS KR_STD_PROD_CODE,                '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.IDF_CODES          AS IDF_JP_CODE,                     '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '          F.COUNT_PRODUCTS     AS COUNT_PRODUCTS,                  '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql || '          ROW_NUMBER() OVER (ORDER BY ';
                    v_sql := v_sql || 'DECODE(F.GENERIC, ''Y'', 1, 0) DESC, ';                                     -- Prefer Generic over non-Generic
                    v_sql := v_sql || 'CASE WHEN F.SEQ_NUM1 = ''*'' THEN NULL ELSE F.SEQ_NUM1 END NULLS LAST, ';   -- Prefer base over Variant
                    v_sql := v_sql || 'CASE WHEN F.SEQ_NUM2 = ''*'' THEN NULL ELSE F.SEQ_NUM2 END NULLS LAST, ';   -- Prefer preferred name
                    v_sql := v_sql || 'CASE WHEN F.SEQ_NUM3 = ''*'' THEN NULL ELSE F.SEQ_NUM3 END NULLS LAST, ';   -- Prefer default Pharm Form (probably none)
                    v_sql := v_sql || 'CASE WHEN F.SEQ_NUM4 = ''*'' THEN NULL ELSE F.SEQ_NUM4 END NULLS LAST';     -- Prefer default Strength (probably none)
                    v_sql := v_sql
                             || ') AS RN '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '   FROM   WHODD_C_FULL F                                           '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql
                             || '   WHERE  (1=1)                                                    '
                             || chr(13)
                             || chr(10);

                    if v_drug_name is not null then
                        v_sql := v_sql
                                 || '   AND    (F.DRUG_NAME = :v_Drug_Name)                        '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Drug_Name IS NULL)                                '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_country is not null then
                  -- Multiple Countries - use Contains
                        v_sql := v_sql
                                 || '   AND    (CONTAINS(F.COUNTRY_TOKENS, :v_Country) > 0)                                                      '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Country IS NULL)                               '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_mah is not null then
                  -- Multiple MAHs - use Contains
                        v_sql := v_sql
                                 || '   AND    (CONTAINS(F.MAH, :v_MAH) > 0)                                                              '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_MAH IS NULL)                           '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_admin_route is not null then
                  -- Multiple Admin Routes - use Contains
                        v_sql := v_sql
                                 || '   AND    (CONTAINS(F.ADMIN_ROUTES, :v_Admin_Route) > 0)          '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Admin_Route IS NULL)                             '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_strength_text is not null then
                  -- Multiple Strengths - use Contains
                        v_sql := v_sql
                                 || '   AND    (CONTAINS(F.STRENGTH_TEXT, :v_Strength_Text) > 0)                                                '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Strength_Text IS NULL)                              '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_pharm_form_id is not null then
                  -- Multiple Pharm Forms - use Contains and tokens
                        v_sql := v_sql
                                 || '   AND    (CONTAINS(F.PHARM_FORM_TOKENS, :v_Pharm_Form_Tokens) > 0)                                                      '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Pharm_Form_Tokens IS NULL)                              '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if v_drug_code is not null then
                        v_sql := v_sql
                                 || '   AND    (F.DRUG_CODE_LOWEST LIKE :v_Drug_Code || ''%'')                '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || '   AND    (:v_Drug_Code IS NULL)                             '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    if p_whodd_version_id is not null then
                        v_sql := v_sql
                                 || 'AND    (F.WHODD_C_VERSION_ID = :v_WHODD_Version_ID)                  '
                                 || chr(13)
                                 || chr(10);
                    else
                        v_sql := v_sql
                                 || 'AND    (:v_WHODD_Version_ID IS NULL)                               '
                                 || chr(13)
                                 || chr(10);   -- Dummy condition to avoid error "bind variable does not exist"
                    end if;

                    v_sql := v_sql
                             || ') SRC '
                             || chr(13)
                             || chr(10);

                    v_sql := v_sql || 'WHERE SRC.RN = 1';
                    v_pharm_form_tokens :=
                        case
                            when v_pharm_form_id is not null then
                                'PF' || to_char(v_pharm_form_id)
                        end;

                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Query #2/3: Trace SQL='
                              || v_sql
                              || ' using parameters: '
                              || 'v_Drug_Name='
                              || v_drug_name
                              || ', v_Country='
                              || v_country
                              || ', v_MAH='
                              || halo_db_util.trim_elipsis(v_mah, 100)
                              || ', v_Admin_Route='
                              || v_admin_route
                              || ', v_Strength_Text='
                              || v_strength_text
                              || ', v_Pharm_Form_Tokens='
                              || v_pharm_form_tokens
                              || ', v_Drug_Code='
                              || v_drug_code
                              || ', p_WHODD_Version_ID='
                              || p_whodd_version_id);

                    execute immediate v_sql
                    into
                        v_result_drug_code_l1,
                        v_result_drug_code_l2,
                        v_result_drug_code_l3,
                        v_result_drug_code_l4,
                        v_result_drug_code_l5,
                        v_result_drug_code_lowest,
                        v_result_mah,
                        v_result_link_kr_mpid,
                        v_result_idf_jp_code,
                        v_count_mps
                        using upper(v_drug_name), v_country, v_mah, v_admin_route, v_strength_text, v_pharm_form_tokens, v_drug_code,
                        v_whodd_version_id;

                    v_rowcount := sql%rowcount;
                    v_count_recs := 1;

               -- Log Result (this one is important for debugging)
                    log_info('LOOKUP_WHODD_C_FULL',
                             'Try #'
                             || to_char(v_try)
                             || '/10: Query #2/3: Looking up preferred WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                             || v_drug_name
                             || '", v_Admin_Route="'
                             || v_admin_route
                             || '", v_Strength_Text="'
                             || v_strength_text
                             || '", v_Pharm_Form="'
                             || v_pharm_form
                             || '", Pharm Form Tokens="'
                             || v_pharm_form_tokens
                             || '", v_Drug_Code="'
                             || v_drug_code
                             || '", v_Country="'
                             || v_country
                             || '", v_MAH="'
                             || halo_db_util.trim_elipsis(v_mah, 100)
                             || '"...   '
                             || 'Result returned representing '
                             || to_char(v_count_mps)
                             || ' specific MP(s).  '
                             || 'Resulting lowest Drug Code: '
                             || v_result_drug_code_lowest
                             || ', MAH: '
                             || halo_db_util.trim_elipsis(v_result_mah, 100)
                             || ', KR MPID: '
                             || v_result_link_kr_mpid
                             || ', IDF JP Drug Code: '
                             || v_result_idf_jp_code);

                exception
                    when no_data_found then
                        log_info('LOOKUP_WHODD_C_FULL',
                                 'Try #'
                                 || to_char(v_try)
                                 || '/10: Query #2/3: Looking up preferred WHODD MP record in WHODD_C_FULL for v_Drug_Name="'
                                 || v_drug_name
                                 || '", v_Admin_Route="'
                                 || v_admin_route
                                 || '", v_Strength_Text="'
                                 || v_strength_text
                                 || '", v_Pharm_Form="'
                                 || v_pharm_form
                                 || '", Pharm Form Tokens="'
                                 || v_pharm_form_tokens
                                 || '", v_Drug_Code="'
                                 || v_drug_code
                                 || '", v_Country="'
                                 || v_country
                                 || '", v_MAH="'
                                 || halo_db_util.trim_elipsis(v_mah, 100)
                                 || '"...   ...No data found!');

                        v_count_mps := null;
                        v_count_recs := null;
                    when others then
                        log_error('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Query #2/3: Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end if;

         -- Final Stage:  Lookup specific MP directly from WHODD_C_MED_PROD, based on the code we got quickly from WHODD_C_FULL
            if ( v_result_drug_code_lowest is not null ) then
                begin
                    log_debug('LOOKUP_WHODD_C_FULL',
                              'Try #'
                              || to_char(v_try)
                              || '/10: Query #3/3: Looking up WHODD MP record in WHODD_C_MED_PROD for lowest Drug Code="'
                              || v_result_drug_code_lowest
                              || '", Strength Text="'
                              || v_strength_text
                              || '", Pharm Form ID="'
                              || to_char(v_pharm_form_id)
                              || '", MAH="'
                              || halo_db_util.trim_elipsis(v_mah, 100)
                              || '"...');

                    select /*+ INDEX(MP,IDX_WHODD_C_MED_PROD_DRUG_CODE_L5_VER_E) NO_STATEMENT_QUEUING NO_CPU_COSTING */
                        case
                            when min(mp.drug_record_num) = max(mp.drug_record_num) then
                                min(mp.drug_record_num)
                        end                            as drug_code_l1,
                        case
                            when min(mp.drug_code_l2) = max(mp.drug_code_l2) then
                                min(mp.drug_code_l2)
                        end                            as drug_code_l2,
                        case
                            when min(mp.drug_code_l3) = max(mp.drug_code_l3) then
                                min(mp.drug_code_l3)
                        end                            as drug_code_l3,
                        case
                            when min(mp.drug_code_l4) = max(mp.drug_code_l4) then
                                min(mp.drug_code_l4)
                        end                            as drug_code_l4,
                        case
                            when min(mp.drug_code_l5) = max(mp.drug_code_l5) then
                                min(mp.drug_code_l5)
                        end                            as drug_code_l5,
                        case
                            when min(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_record_num
                                end
                            ) = max(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_record_num
                                end
                            ) then
                                min(
                                    case
                                        when mp.generic = 'Y' then
                                            mp.drug_record_num
                                    end
                                )
                        end                            as drug_code_l1_g,
                        case
                            when min(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l2
                                end
                            ) = max(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l2
                                end
                            ) then
                                min(
                                    case
                                        when mp.generic = 'Y' then
                                            mp.drug_code_l2
                                    end
                                )
                        end                            as drug_code_l2_g,
                        case
                            when min(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l3
                                end
                            ) = max(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l3
                                end
                            ) then
                                min(
                                    case
                                        when mp.generic = 'Y' then
                                            mp.drug_code_l3
                                    end
                                )
                        end                            as drug_code_l3_g,
                        case
                            when min(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l4
                                end
                            ) = max(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l4
                                end
                            ) then
                                min(
                                    case
                                        when mp.generic = 'Y' then
                                            mp.drug_code_l4
                                    end
                                )
                        end                            as drug_code_l4_g,
                        case
                            when min(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l5
                                end
                            ) = max(
                                case
                                    when mp.generic = 'Y' then
                                        mp.drug_code_l5
                                end
                            ) then
                                min(
                                    case
                                        when mp.generic = 'Y' then
                                            mp.drug_code_l5
                                    end
                                )
                        end                            as drug_code_l5_g,
                        case
                            when min(mp.med_prod_id) = max(mp.med_prod_id) then
                                min(mp.med_prod_id)
                        end                            as med_prod_id,   -- Get MED_PROD_ID if distinct
                        count(distinct mp.med_prod_id) as count_mp,
                        count(1)
                    into
                        v_result_drug_code_l1,
                        v_result_drug_code_l2,
                        v_result_drug_code_l3,
                        v_result_drug_code_l4,
                        v_result_drug_code_l5,
                        v_result_drug_code_l1_g,
                        v_result_drug_code_l2_g,
                        v_result_drug_code_l3_g,
                        v_result_drug_code_l4_g,
                        v_result_drug_code_l5_g,
                        v_result_med_prod_id,
                        v_count_mps,
                        v_count_recs
                    from
                        whodd_c_med_prod mp
                    where
                        mp.drug_code_l5 like nvl(v_result_drug_code_lowest, '000000')
                                             || '%'   -- Can only be L3 at best, from earlier query on WHODD_C_FULL
                        and mp.pharma_form_id = nvl(v_pharm_form_id, mp.pharma_form_id)
                        and mp.str_only like '%'
                                             || v_strength_text
                                             || '%'   -- TODO: Needs Domain index
               --AND    MP.MARKETING_AUTH_HOLDER = NVL(v_MAH, MP.MARKETING_AUTH_HOLDER);   -- Do we need MAH to make it distinct?  It's a code in WHODD_C_MED_PROD.
                        and mp.whodd_c_version_id = p_whodd_version_id
                    having
                        count(1) > 0;   -- Go to NO_DATA_FOUND
                    v_rowcount := sql%rowcount;
                    log_info('LOOKUP_WHODD_C_FULL',
                             'Try #'
                             || to_char(v_try)
                             || '/10: Query #3/3: Looking up WHODD MP record in WHODD_C_MED_PROD for lowest Drug Code="'
                             || v_result_drug_code_lowest
                             || '", Strength Text="'
                             || v_strength_text
                             || '", Pharm Form ID="'
                             || to_char(v_pharm_form_id)
                             || '", MAH="'
                             || halo_db_util.trim_elipsis(v_mah, 100)
                             || '"...   ...'
                             || to_char(v_rowcount)
                             || ' row(s) returned, representing '
                             || to_char(v_count_mps)
                             || ' specific MP(s).');

               -- Get lowest level possible Drug Code for Non-Generics.  If nothing, then take for Generics.
                    v_result_drug_code_lowest := coalesce(v_result_drug_code_l5, v_result_drug_code_l4, v_result_drug_code_l3, v_result_drug_code_l2
                    , v_result_drug_code_l1,
                                                          v_result_drug_code_l5_g, v_result_drug_code_l4_g, v_result_drug_code_l3_g, v_result_drug_code_l2_g
                                                          , v_result_drug_code_l1_g);

                exception
                    when no_data_found then
                        log_info('LOOKUP_WHODD_C_FULL',
                                 'Try #'
                                 || to_char(v_try)
                                 || '/10: Query #3/3: Looking up WHODD MP record in WHODD_C_MED_PROD for lowest Drug Code="'
                                 || v_result_drug_code_lowest
                                 || '", Strength Text="'
                                 || v_strength_text
                                 || '", Pharm Form ID="'
                                 || to_char(v_pharm_form_id)
                                 || '", MAH="'
                                 || halo_db_util.trim_elipsis(v_mah, 100)
                                 || '"...   ...No data found!');

                        v_result_med_prod_id := null;
                    when others then
                        log_error('LOOKUP_WHODD_C_FULL',
                                  'Try #'
                                  || to_char(v_try)
                                  || '/10: Query #3/3: Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            -- **************** LINK KR --> KR MED PROD ****************

            -- Convert WHODD Code to WHODD KR Code
                if v_result_link_kr_mpid is null then
                    v_result_link_kr_mpid := lookup_kr_from_whodd(
                        p_whodd_drug_code  => v_result_drug_code_lowest,
                        p_mah_text         => v_mah,
                        p_str_text         => v_strength_text,
                        p_pharm_form_text  => v_pharm_form,
                        p_whodd_version_id => p_whodd_version_id
                    );

                end if;

            -- **************** CRT JP --> IDF JP ****************

            -- Convert WHODD Code to IDF JP Code (caller should not overwrite dedicated IDF JP Coding if already successful)
                if
                    ( v_result_idf_jp_code is null )
                    and ( v_result_drug_code_lowest is not null )
                then
                    v_result_idf_jp_code := lookup_idf_from_whodd(
                        p_whodd_drug_code   => v_result_drug_code_lowest,
                        p_crt_jp_version_id => v_crt_jp_ver_id
                    );
                end if;

            end if;

         -- Log result
            if v_result_drug_code_lowest is not null then
            -- Coded
                if v_result_med_prod_id is not null then
               -- Coded to single specific MP
                    log_info('LOOKUP_WHODD_C_FULL',
                             'Try #'
                             || to_char(v_try)
                             || '/10: Successfully coded to specific single WHODD MP.  Record for p_Drug_Name="'
                             || p_drug_name
                             || '", p_Admin_Route="'
                             || p_admin_route
                             || '", p_Strength_Text="'
                             || p_strength_text
                             || '", Pharm Form ID="'
                             || to_char(v_pharm_form_id)
                             || '", p_Pharm_Form="'
                             || p_pharm_form
                             || '", p_Drug_Code="'
                             || p_drug_code
                             || '", p_Country="'
                             || p_country
                             || '", p_MAH="'
                             || p_mah
                             || '"...   ...done!  Matched Med Prod ID = "'
                             || v_result_med_prod_id
                             || '"');
                else
               -- Coded to some level in MP
                    log_info('LOOKUP_WHODD_C_FULL',
                             'Try #'
                             || to_char(v_try)
                             || '/10: Successfully coded to '
                             || to_char(v_count_recs)
                             || ' target WHODD MP(s).  Record for p_Drug_Name="'
                             || p_drug_name
                             || '", p_Admin_Route="'
                             || p_admin_route
                             || '", p_Strength_Text="'
                             || p_strength_text
                             || '", Pharm Form ID="'
                             || to_char(v_pharm_form_id)
                             || '", p_Pharm_Form="'
                             || p_pharm_form
                             || '", p_Drug_Code="'
                             || p_drug_code
                             || '", p_Country="'
                             || p_country
                             || '", p_MAH="'
                             || p_mah
                             || '"...   ...done!  Matched Drug Code = "'
                             || v_result_drug_code_lowest
                             || '"');
                end if;

                exit;
            else
            -- Not coded
                log_debug('LOOKUP_WHODD_C_FULL',
                          'Try #'
                          || to_char(v_try)
                          || '/10: Not coded to WHODD MP.  Record for p_Drug_Name="'
                          || p_drug_name
                          || '", p_Admin_Route="'
                          || p_admin_route
                          || '", p_Strength_Text="'
                          || p_strength_text
                          || '", Pharm Form ID="'
                          || to_char(v_pharm_form_id)
                          || '", p_Pharm_Form="'
                          || p_pharm_form
                          || '", p_Drug_Code="'
                          || p_drug_code
                          || '", p_Country="'
                          || p_country
                          || '", p_MAH="'
                          || p_mah
                          || '"...   ...done!   No matches.');
            end if;

         -- Remember last used name
            v_drug_name_prev := v_drug_name;
        end loop;   -- Try again with some extracting

      -- Return parameters
        p_result_med_prod_id := v_result_med_prod_id;
        p_result_drug_code := v_result_drug_code_lowest;
        p_result_link_kr_mpid := v_result_link_kr_mpid;
        p_result_idf_jp_code := v_result_idf_jp_code;
        log_debug('LOOKUP_WHODD_C_FULL',
                  'END Generating SQL to query WHODD_C_FULL for p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Code="'
                  || p_drug_code
                  || '", p_Country="'
                  || p_country
                  || '", p_MAH="'
                  || p_mah
                  || '", p_Admin_Route="'
                  || p_admin_route
                  || '", p_Strength_Text="'
                  || p_strength_text
                  || '", p_Pharm_Form="'
                  || p_pharm_form
                  || '", p_WHODD_Version_ID="'
                  || to_char(p_whodd_version_id)
                  || '", '
                  || 'p_Result_Med_Prod_ID="'
                  || p_result_med_prod_id
                  || '", p_Result_Drug_Code="'
                  || p_result_drug_code
                  || '", p_Result_Link_KR_MPID="'
                  || p_result_link_kr_mpid
                  || '", p_Result_IDF_JP_Code="'
                  || p_result_idf_jp_code
                  || '"');

    end lookup_whodd_c_full;

    procedure lookup_whodd_mp_pp_ing_test (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    ) is
      -- Results
        v_result_drug_code    varchar2(4000 char);
        v_result_med_prod_id  varchar2(4000 char);
        v_result_link_kr_mpid varchar2(4000 char);
        v_result_idf_jp_code  varchar2(4000 char);
    begin
      --LOOKUP_WHODD_MP_PP_ING (p_Drug_Name, p_Drug_Code, p_Country, p_MAH, p_Admin_Route, p_Strength_Text, p_Pharm_Form,
      --                        v_Result_Drug_Code, v_Result_Link_KR_MPID, v_Result_IDF_JP_Code);

        lookup_whodd_mp_pp_ing2(p_drug_name, p_country, p_mah, p_admin_route, p_pharm_form,
                                p_whodd_version_id, v_result_drug_code, v_result_med_prod_id, v_result_link_kr_mpid, v_result_idf_jp_code
                                );

        dbms_output.put_line('v_Result_Drug_Code="'
                             || v_result_drug_code
                             || '", v_Result_Med_Prod_ID="'
                             || v_result_med_prod_id
                             || '", p_Result_Link_KR_MPID="'
                             || v_result_link_kr_mpid
                             || '", p_Result_IDF_JP_Code="'
                             || v_result_idf_jp_code || '"');

    end lookup_whodd_mp_pp_ing_test;

    procedure lookup_whodd_c_full_test (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    ) is
      -- Results
        v_result_drug_code    varchar2(4000 char);
        v_result_med_prod_id  varchar2(4000 char);
        v_result_link_kr_mpid varchar2(4000 char);
        v_result_idf_jp_code  varchar2(4000 char);
    begin
        lookup_whodd_c_full(p_drug_name, p_drug_code, p_country, p_mah, p_admin_route,
                            p_strength_text, p_pharm_form, p_whodd_version_id, v_result_med_prod_id, v_result_drug_code,
                            v_result_link_kr_mpid, v_result_idf_jp_code);

        dbms_output.put_line('v_Result_Med_Prod_ID="'
                             || v_result_med_prod_id
                             || '", v_Result_Drug_Code="'
                             || v_result_drug_code
                             || '", p_Result_Link_KR_MPID="'
                             || v_result_link_kr_mpid
                             || '", p_Result_IDF_JP_Code="'
                             || v_result_idf_jp_code || '"');

    end lookup_whodd_c_full_test;

   -- *************************************************** UTILITY CODE ***************************************************

--   FUNCTION GET_TOP_SUGGESTION_SUBSTANCE_SIMHASH (p_Term IN VARCHAR2) RETURN VARCHAR2 IS
--
--      k_threshold      NUMBER := k_Auto_Suggestion_Threshold;
--      v_Term_SimHash   NUMBER;
--      v_Term           VARCHAR2(4000 CHAR) := CLEAN_TERM(p_Term);
--      v_Suggestion     VARCHAR2(4000 CHAR) := NULL;
--
--      -- For reference only - do not uncomment
--      --   TYPE TYP_SUGGESTION IS RECORD
--      --   (
--      --      TERM      VARCHAR2(4000 CHAR),
--      --      SIMHASH   NUMBER
--      --   );
--      --
--      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
--
--   BEGIN
--      LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE_SIMHASH', 'BEGIN p_Term=' || p_Term);
--
--      -- First check for an exact match
--      BEGIN
--         SELECT TARGET_NAME
--         INTO   v_Suggestion
--         FROM
--         (
--            SELECT SN.SUBSTANCE_NAME AS TARGET_NAME
--            FROM   MPD_SUBSTANCE_NAME SN
--            JOIN   MPD_SUBSTANCE S ON SN.MPD_SUBSTANCE_ID = S.MPD_SUBSTANCE_ID
--            WHERE  S.REPLACED_DATE IS NULL
--            AND    S.NULLIFIED_DATE IS NULL
--            AND    UPPER(SN.SUBSTANCE_NAME) = v_Term
--            AND    NVL(S.SUPPRESS_CODING_FLAG, 0) = 0
--            ORDER BY SN.SUBSTANCE_NAME_TYPE_ID, S.NAME_VARIATION_TYPE_ID
--         )
--         WHERE ROWNUM = 1;
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;
--
--      -- Didn't exist as an exact match!
--      IF v_Suggestion IS NULL THEN
--
--         -- Hash the term to search for
--         v_Term_SimHash := HASH_UTIL.SIMHASH (p_Term => v_Term, p_k => 2);
--
--         -- Get the best match within the fast matches
--         SELECT SUGG.TARGET_NAME
--         INTO v_Suggestion
--         FROM
--         (
--            -- Query substance names using in-memory TABLE
--            SELECT SN.SUBSTANCE_NAME AS TARGET_NAME,
--                   UTL_MATCH.EDIT_DISTANCE(v_Term, SN.SUBSTANCE_NAME) EDIT_DIST
--            FROM   MPD_SUBSTANCE_NAME SN
--            JOIN   MPD_SUBSTANCE S ON SN.MPD_SUBSTANCE_ID = S.MPD_SUBSTANCE_ID
--            WHERE  SN.SIMHASH IS NOT NULL
--            AND    S.REPLACED_DATE IS NULL
--            AND    S.NULLIFIED_DATE IS NULL
--            AND    SN.SUBSTANCE_NAME IS NOT NULL
--            AND    NVL(S.SUPPRESS_CODING_FLAG, 0) = 0
--            AND    HASH_UTIL.HASH_SIMILARITY (SN.SIMHASH, v_Term_SimHash) <= 4
--            AND    LENGTH(SN.SUBSTANCE_NAME) BETWEEN FLOOR(k_threshold * LENGTH(v_Term)) AND CEIL(LENGTH(v_Term) / k_threshold)   -- Reduce set by length
--            ORDER BY EDIT_DIST
--         ) SUGG
--         WHERE SUGG.EDIT_DIST >= k_threshold
--         AND   ROWNUM = 1;
--
--      END IF;
--
--      RETURN v_Suggestion;
--
--      LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE_SIMHASH', 'END');
--
--   EXCEPTION
--      WHEN NO_DATA_FOUND THEN
--         RETURN NULL;
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_TOP_SUGGESTION_SUBSTANCE_SIMHASH', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--   END GET_TOP_SUGGESTION_SUBSTANCE_SIMHASH;
--
--   FUNCTION GET_TOP_SUGGESTION_SUBSTANCE (p_Term IN VARCHAR2) RETURN VARCHAR2 IS
--
--      k_threshold      NUMBER := k_Auto_Suggestion_Threshold;
--      v_Term           VARCHAR2(4000 CHAR) := CLEAN_TERM(p_Term);
--      v_Suggestion     VARCHAR2(4000 CHAR) := NULL;
--
--      -- For reference only - do not uncomment
--      --   TYPE TYP_SUGGESTION IS RECORD
--      --   (
--      --      TERM      VARCHAR2(4000 CHAR),
--      --      SIMHASH   NUMBER
--      --   );
--      --
--      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
--
--   BEGIN
--      LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'BEGIN p_Term=' || p_Term);
--
--      -- First check for an exact match
--      BEGIN
--         SELECT TARGET_NAME
--         INTO   v_Suggestion
--         FROM
--         (
--            SELECT SN.SUBSTANCE_NAME AS TARGET_NAME
--            FROM   MPD_SUBSTANCE_NAME SN
--            JOIN   MPD_SUBSTANCE S ON SN.MPD_SUBSTANCE_ID = S.MPD_SUBSTANCE_ID
--            WHERE  S.REPLACED_DATE IS NULL
--            AND    S.NULLIFIED_DATE IS NULL
--            AND    UPPER(SN.SUBSTANCE_NAME) = v_Term
--            AND    NVL(S.SUPPRESS_CODING_FLAG, 0) = 0
--            ORDER BY SN.SUBSTANCE_NAME_TYPE_ID, S.NAME_VARIATION_TYPE_ID
--         )
--         WHERE ROWNUM = 1;
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;
--
--      -- Didn't exist as an exact match!
--      IF v_Suggestion IS NULL THEN
--
--         -- Fuzzy match doesn't like funny characters!  Clean the term.
--         v_Term := CLEAN_STRIP_TERM(v_Term);
--
--         -- Get the best match within the fast matches
--         LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'Searching for best fuzzy match for p_Term=' || p_Term);
--         BEGIN
--            SELECT SUGG2.TARGET_NAME
--            INTO v_Suggestion
--            FROM
--            (
--               SELECT SUGG1.TARGET_NAME
--               FROM
--               (
--                  -- Query substance names using in-memory TABLE
--                  SELECT SN.SUBSTANCE_NAME AS TARGET_NAME,
--                         UTL_MATCH.EDIT_DISTANCE(v_Term, SN.SUBSTANCE_NAME) EDIT_DIST
--                  FROM   MPD_SUBSTANCE_NAME SN
--                  JOIN   MPD_SUBSTANCE S ON SN.MPD_SUBSTANCE_ID = S.MPD_SUBSTANCE_ID
--                  WHERE  S.REPLACED_DATE IS NULL
--                  AND    S.NULLIFIED_DATE IS NULL
--                  AND    SN.SUBSTANCE_NAME IS NOT NULL
--                  AND    NVL(S.SUPPRESS_CODING_FLAG, 0) = 0
--                  AND    CONTAINS(SN.SUBSTANCE_NAME, 'definescore(fuzzy({' || v_Term || '}, 1, 9, weight),relevance)', 1) > 0
--                  AND    LENGTH(SN.SUBSTANCE_NAME) BETWEEN FLOOR(k_threshold * LENGTH(v_Term)) AND CEIL(LENGTH(v_Term) / k_threshold)   -- Reduce set by length
--               ) SUGG1
--               WHERE SUGG1.EDIT_DIST >= k_threshold
--               ORDER BY EDIT_DIST, LENGTH(SUGG1.TARGET_NAME), SUGG1.TARGET_NAME
--            ) SUGG2
--            WHERE ROWNUM = 1;
--           LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'Best fuzzy match for p_Term=' || p_Term || ' found: ' || v_Suggestion);
--         EXCEPTION
--            WHEN NO_DATA_FOUND THEN
--               LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'No fuzzy match for p_Term=' || p_Term);
--            WHEN TOO_MANY_ROWS THEN
--               LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'Multiple fuzzy matches for p_Term=' || p_Term || ' (shouldn''t happen because of preference clause)');
--            WHEN OTHERS THEN
--               LOG_ERROR ('GET_TOP_SUGGESTION_SUBSTANCE', 'Unexpected error searching for fuzzy match for p_Term=' || p_Term || ': ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--         END;
--
--      END IF;
--
--      -- Returning a hyphen indicates we have looked for a Suggestion
--      RETURN NVL(v_Suggestion, '-');
--
--      LOG_DEBUG ('GET_TOP_SUGGESTION_SUBSTANCE', 'END');
--
--   EXCEPTION
--      WHEN NO_DATA_FOUND THEN
--         RETURN '-';
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_TOP_SUGGESTION_SUBSTANCE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--   END GET_TOP_SUGGESTION_SUBSTANCE;

    function get_top_suggestion_substance (
        p_term in varchar2
    ) return varchar2 is

      --k_threshold      NUMBER := k_Auto_Suggestion_Threshold;

      -- Session/Report fields
        v_report_org_id             number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 

      -- Inputs
        v_term                      varchar2(4000 char) := clean_term(p_term);

      -- Outputs
        v_top_suggestion_pix        number;
        v_top_suggestion_halo_code  varchar2(60 char);
        v_top_suggestion            varchar2(4000 char);
        v_top_suggestion_confidence number;
    begin
        log_debug('GET_TOP_SUGGESTION_SUBSTANCE', 'BEGIN p_Term=' || p_term);

      -- Skip if term is blank
        if v_term is not null then

         -- Delegate to advanced PI/SP searcher
            mpd_pi_sp.get_top_suggestion_sub_fuzzy(
                p_comparison_term      => v_term,
                p_search_term          => v_term,
                p_delimiter            => null,
                p_coding_scope_type    => 3,
                p_user_org_id          => v_report_org_id,
                p_out_mpd_substance_id => v_top_suggestion_pix,
                p_out_halo_code        => v_top_suggestion_halo_code,
                p_out_sub_pref_name    => v_top_suggestion,
                p_out_confidence       => v_top_suggestion_confidence
            );

        end if;

        log_debug('GET_TOP_SUGGESTION_SUBSTANCE', 'END p_Term='
                                                  || p_term
                                                  || ', Result:  v_Top_Suggestion_PIX="'
                                                  || v_top_suggestion_pix
                                                  || '", v_Top_Suggestion_HALO_CODE="'
                                                  || v_top_suggestion_halo_code
                                                  || '", v_Top_Suggestion="'
                                                  || v_top_suggestion
                                                  || '", v_Top_Suggestion_Confidence="'
                                                  || v_top_suggestion_confidence
                                                  || '"');

      -- Returning a hyphen indicates we have looked for a Suggestion
        return v_top_suggestion;
    exception
        when others then
         -- Log Error
            log_error('GET_TOP_SUGGESTION_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_top_suggestion_substance;

--   FUNCTION GET_TOP_SUGGESTION_DRUG_SIMHASH (p_Term IN VARCHAR2) RETURN VARCHAR2 IS
--
--      k_threshold      NUMBER := k_Auto_Suggestion_Threshold;
--      v_Term_SimHash   NUMBER;
--      v_Term           VARCHAR2(4000 CHAR) := CLEAN_TERM(p_Term);
--      v_Suggestion     VARCHAR2(4000 CHAR) := NULL;
--
--      -- For reference only - do not uncomment
--      --   TYPE TYP_SUGGESTION IS RECORD
--      --   (
--      --      TERM      VARCHAR2(4000 CHAR),
--      --      SIMHASH   NUMBER
--      --   );
--      --
--      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
--
--   BEGIN
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG_SIMHASH', 'BEGIN p_Term=' || p_Term);
--
--      -- First check for an exact match
--      BEGIN
--         SELECT TARGET_NAME
--         INTO   v_Suggestion
--         FROM
--         (
--            SELECT PI.PRODUCT_NAME_VARIATION_DISPLAY AS TARGET_NAME
--            FROM   MPD_PI PI
--            WHERE  PI.PRODUCT_TYPE_ID < 20
--            AND    PI.NULLIFIED_DATE IS NULL
--            AND    PI.PRODUCT_NAME_VARIATION_DISPLAY = v_Term
--            AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--            ORDER BY PI.NAME_VARIATION_TYPE_ID
--         )
--         WHERE ROWNUM = 1;
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;
--
--      -- Didn't exist as an exact match!
--      IF v_Suggestion IS NULL THEN
--
--         -- Hash the term to search for
--         v_Term_SimHash := HASH_UTIL.SIMHASH (p_Term => v_Term, p_k => 2);
--
--         -- Get the best match within the fast matches
--         SELECT SUGG.TARGET_NAME
--         INTO v_Suggestion
--         FROM
--         (
--            -- Query substance names using in-memory TABLE
--            SELECT PI.PRODUCT_NAME_VARIATION_DISPLAY AS TARGET_NAME,
--                   UTL_MATCH.EDIT_DISTANCE(v_Term, PI.PRODUCT_NAME_VARIATION_DISPLAY) EDIT_DIST
--            FROM   MPD_PI PI
--            WHERE  PI.SIMHASH IS NOT NULL
--            AND    PI.PRODUCT_TYPE_ID < 20
--            AND    PI.NULLIFIED_DATE IS NULL
--            AND    PI.PRODUCT_NAME_VARIATION_DISPLAY IS NOT NULL
--            AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--            AND    HASH_UTIL.HASH_SIMILARITY (PI.SIMHASH, v_Term_SimHash) <= 4
--            AND    LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) BETWEEN FLOOR(k_threshold * LENGTH(v_Term)) AND CEIL(LENGTH(v_Term) / k_threshold)   -- Reduce set by length
--            ORDER BY EDIT_DIST
--         ) SUGG
--         WHERE SUGG.EDIT_DIST >= k_threshold
--         AND   ROWNUM = 1;
--  
--      END IF;
--
--      RETURN v_Suggestion;
--
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG_SIMHASH', 'END');
--
--   EXCEPTION
--      WHEN NO_DATA_FOUND THEN
--         RETURN NULL;
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_TOP_SUGGESTION_DRUG_SIMHASH', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--   END GET_TOP_SUGGESTION_DRUG_SIMHASH;
--
--   FUNCTION GET_TOP_SUGGESTION_DRUG (p_Term IN VARCHAR2) RETURN VARCHAR2 IS
--
--      k_threshold      NUMBER := k_Auto_Suggestion_Threshold;
--      v_Term           VARCHAR2(4000 CHAR) := CLEAN_TERM(p_Term);
--      v_Suggestion     VARCHAR2(4000 CHAR) := NULL;
--
--      -- For reference only - do not uncomment
--      --   TYPE TYP_SUGGESTION IS RECORD
--      --   (
--      --      TERM      VARCHAR2(4000 CHAR),
--      --      SIMHASH   NUMBER
--      --   );
--      --
--      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
--
--   BEGIN
--      --LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'BEGIN p_Term=' || p_Term);
--
--      -- First check for an exact match
--      --LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Checking if there is an exact match for p_Term=' || p_Term);
--      BEGIN
--         SELECT SRC.TARGET_NAME
--         INTO   v_Suggestion
--         FROM
--         (
--            SELECT PI.PRODUCT_NAME_VARIATION_DISPLAY AS TARGET_NAME
--            FROM   MPD_PI PI
--            WHERE  PI.PRODUCT_TYPE_ID < 20
--            AND    PI.NULLIFIED_DATE IS NULL
--            AND    PI.PRODUCT_NAME_VARIATION_DISPLAY = v_Term
--            AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--            ORDER BY PI.NAME_VARIATION_TYPE_ID, LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY), PI.PRODUCT_NAME_VARIATION_DISPLAY
--         ) SRC
--         WHERE ROWNUM = 1;
--         LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Found exact match for p_Term=' || p_Term);
--      EXCEPTION
--         WHEN NO_DATA_FOUND THEN
--            LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'No exact match for p_Term=' || p_Term);
--         WHEN TOO_MANY_ROWS THEN
--            LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Multiple exact matches for p_Term=' || p_Term || ' (shouldn''t happen because of preference clause)');
--         WHEN OTHERS THEN
--            LOG_ERROR ('GET_TOP_SUGGESTION_DRUG', 'Unexpected error searching for exact match for p_Term=' || p_Term || ': ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--      END;
--
--      -- Didn't exist as an exact match!
--      IF v_Suggestion IS NULL THEN
--
--         -- Fuzzy match doesn't like funny characters!  Clean the term.
--         v_Term := CLEAN_STRIP_TERM(v_Term);
--
--         -- Get the best match within the fast matches
--         --LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Searching for best fuzzy match for p_Term=' || p_Term);
--         BEGIN
--            SELECT SUGG2.TARGET_NAME
--            INTO v_Suggestion
--            FROM
--            (
--               SELECT SUGG1.TARGET_NAME 
--               FROM
--               (
--                  -- Query Product Index with Context Index
--                  SELECT PI.PRODUCT_NAME_VARIATION_DISPLAY AS TARGET_NAME,
--                         PI.NAME_VARIATION_TYPE_ID,
--                         PI.PRODUCT_TYPE_ID,
--                         UTL_MATCH.EDIT_DISTANCE(v_Term, PI.PRODUCT_NAME_VARIATION_DISPLAY) EDIT_DIST
--                  FROM   MPD_PI PI
--                  WHERE  CONTAINS(PI.PRODUCT_NAME_VARIATION, 'definescore(fuzzy({' || v_Term || '}, 1, 9, weight),relevance)', 1) > 0
--                  --AND    LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) BETWEEN FLOOR(k_threshold * LENGTH(v_Term)) AND CEIL(LENGTH(v_Term) / k_threshold)   -- Reduce set by length  -- Doesn't help because exec plan uses Context Index
--                  AND    PI.PRODUCT_TYPE_ID < 20
--                  AND    PI.NULLIFIED_DATE IS NULL
--                  AND    PI.PRODUCT_NAME_VARIATION_DISPLAY IS NOT NULL
--                  AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0    
--               ) SUGG1
--               WHERE SUGG1.EDIT_DIST >= k_threshold
--               ORDER BY SUGG1.EDIT_DIST, LENGTH(SUGG1.TARGET_NAME), SUGG1.NAME_VARIATION_TYPE_ID, SUGG1.PRODUCT_TYPE_ID, SUGG1.TARGET_NAME   -- Multiple good matches (PI partitioned by Product Type and NVT)
--            ) SUGG2
--            WHERE ROWNUM = 1;
--           LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Best fuzzy match for p_Term=' || p_Term || ' found: ' || v_Suggestion);
--         EXCEPTION
--            WHEN NO_DATA_FOUND THEN
--               LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'No fuzzy match for p_Term=' || p_Term);
--            WHEN TOO_MANY_ROWS THEN
--               LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'Multiple fuzzy matches for p_Term=' || p_Term || ' (shouldn''t happen because of preference clause)');
--            WHEN OTHERS THEN
--               IF SQLCODE = -20000 THEN
--                  -- Index(es) not established properly
--                  LOG_ERROR ('GET_TOP_SUGGESTION_DRUG', 'PI Index missing... triggering recreation!');
--                  MPD_PI_SP_BULK.DO_IDX_MPD_PI;
--               ELSE
--                  LOG_ERROR ('GET_TOP_SUGGESTION_DRUG', 'Unexpected error searching for fuzzy match for p_Term=' || p_Term || ': ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--               END IF;
--         END;
--
--      END IF;
--
--      -- Returning a hyphen indicates we have looked for a Suggestion
--      RETURN NVL(v_Suggestion, '-');
--
--      --LOG_DEBUG ('GET_TOP_SUGGESTION_DRUG', 'END');
--
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_TOP_SUGGESTION_DRUG', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--   END GET_TOP_SUGGESTION_DRUG;

    function get_top_suggestion_drug (
        p_term      in varchar2,
        p_delimiter in varchar2
    ) return varchar2 is

      --k_threshold      NUMBER := k_Auto_Suggestion_Threshold;

      -- Session/Report fields
        v_report_org_id             number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 

      -- Inputs
        v_term                      varchar2(4000 char) := clean_term(p_term);

      -- Outputs
        v_top_suggestion_pix        number;
        v_top_suggestion_halo_code  varchar2(60 char);
        v_top_suggestion            varchar2(4000 char);
        v_top_suggestion_confidence number;
    begin
        log_debug('GET_TOP_SUGGESTION_DRUG', 'BEGIN p_Term='
                                             || p_term
                                             || ', p_Delimiter='
                                             || p_delimiter);

      -- Skip if term is blank
        if v_term is not null then

         -- Delegate to advanced PI/SP searcher
            mpd_pi_sp.get_top_suggestion_fuzzy(
                p_comparison_term   => v_term,
                p_search_term       => v_term,
                p_delimiter         => p_delimiter,
                p_product_type_grp  => null,
                p_coding_scope_type => 3,
                p_user_org_id       => v_report_org_id,
                p_out_mpd_pi_id     => v_top_suggestion_pix,
                p_out_halo_code     => v_top_suggestion_halo_code,
                p_out_pnv           => v_top_suggestion,
                p_out_confidence    => v_top_suggestion_confidence
            );

        end if;

        log_debug('GET_TOP_SUGGESTION_DRUG', 'END p_Term='
                                             || p_term
                                             || ', p_Delimiter='
                                             || p_delimiter
                                             || ', Result='
                                             || v_top_suggestion);

      -- Returning a hyphen indicates we have looked for a Suggestion
        return v_top_suggestion;
    exception
        when others then
         -- Log Error
            log_error('GET_TOP_SUGGESTION_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_top_suggestion_drug;

   -- Wrapper without delimiter
    function get_top_suggestion_drug (
        p_term in varchar2
    ) return varchar2 is
    begin
        return get_top_suggestion_drug(
            p_term      => p_term,
            p_delimiter => null
        );
    end get_top_suggestion_drug;

   -- Called asynchronously only (by MPD Event Queue)
    procedure add_top_suggestion_to_drug_map (
        p_map_reported_term_id in number,
        p_term                 in varchar2
    ) is
    begin
        update map_reported_term tgt
        set
            tgt.top_suggestion = get_top_suggestion_drug(p_term => p_term)
        where
            map_reported_term_id = p_map_reported_term_id;

        commit;
    exception
        when others then
         -- Log Error
            log_error('ADD_TOP_SUGGESTION_TO_DRUG_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end add_top_suggestion_to_drug_map;

   -- *************************************************** MAIN CODE ***************************************************

   --p_MPID_CODE,
   --p_MPID_Code_Override,
   --p_PhPID_CODE,
   --p_PhPID_Code_Override,
   --p_DRUG_NAME,
   --p_Drug_Name_Override,
   --p_Drug_Name_Local,
   --p_Invented_Name,
   --p_Scientific_Name,
   --p_Trademark_Name,
   --p_Strength_Name,
   --p_Pharm_Form_Name,
   --p_AUTH_NUM,
   --p_AUTH_COUNTRY,
   --p_COMPANY,
   --p_SCI_CODE,
   --p_Migration_Coded_Term,
   --p_Migration_Coded_Level,
   --p_Migration_Coded_Code,
   --p_Blinded_Reported_Flag

   --FUNCTION GENERATE_DRG_MAP (p_PhPID_CODE IN VARCHAR2, p_MPID_CODE IN VARCHAR2, p_DRUG_NAME IN VARCHAR2, p_AUTH_NUM IN VARCHAR2, p_AUTH_COUNTRY IN VARCHAR2, p_COMPANY IN VARCHAR2, p_SCI_CODE IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Origin IN VARCHAR2) RETURN NUMBER IS
   --FUNCTION GENERATE_DRG_MAP (p_Reported_PhPID_CODE IN VARCHAR2, p_Reported_MPID_CODE IN VARCHAR2, p_Reported_DRUG_NAME IN VARCHAR2, p_Reported_AUTH_NUM IN VARCHAR2, p_Reported_AUTH_COUNTRY IN VARCHAR2, p_COMPANY IN VARCHAR2, p_SCI_CODE IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Mig_Coded_Code IN VARCHAR2, p_Origin IN VARCHAR2, p_First_Reported IN DATE) RETURN NUMBER IS
    function generate_drg_map (
        p_mpid_code           in varchar2,
        p_phpid_code          in varchar2,
        p_drug_name           in varchar2,
        p_drug_name_local     in varchar2,
        p_invented_name       in varchar2,
        p_scientific_name     in varchar2,
        p_trademark_name      in varchar2,
        p_strength_name       in varchar2,
        p_pharm_form_name     in varchar2,
        p_auth_num            in varchar2,
        p_auth_country        in varchar2,
        p_company             in varchar2,
        p_sci_code            in varchar2,
        p_mig_coded_level     in varchar2,
        p_mig_coded_code      in varchar2,
        p_first_reported_date in date,
        p_report_prd_type     in number,
        p_coding_scope        in number,
        p_origin              in varchar2,
        p_whodd_version       in varchar2,
        p_language_code       in varchar2
    ) return number is

        v_mpid_code            map_reported_term.reported_mpid%type := upper(trim(p_mpid_code));
        v_phpid_code           map_reported_term.reported_phpid%type := upper(trim(p_phpid_code));
        v_drug_name            map_reported_term.reported_drug_name%type := upper(trim(p_drug_name));
        v_drug_name_local      map_reported_term.reported_drug_name_cn%type := upper(trim(p_drug_name_local));    -- HLP-4458: New EU extension field
        v_invented_name        map_reported_term.invented_name%type := upper(trim(p_invented_name));              -- HLP-4458: New EU extension field
        v_scientific_name      map_reported_term.scientific_name%type := trim(p_scientific_name);                 -- HLP-4458: New EU extension field   -- HLP-6175: Strength is case sensitive
        v_trademark_name       map_reported_term.trademark_name%type := upper(trim(p_trademark_name));            -- HLP-4458: New EU extension field
        v_strength_name        map_reported_term.strength_name%type := trim(p_strength_name);                     -- HLP-4458: New EU extension field   -- HLP-6175: Strength is case sensitive
        v_pharm_form_name      map_reported_term.pharm_form_name%type := upper(trim(p_pharm_form_name));          -- HLP-4458: New EU extension field
        v_auth_num             map_reported_term.reported_auth_num%type := upper(trim(p_auth_num));
        v_auth_country         map_reported_term.reported_auth_country%type := upper(trim(p_auth_country));
        v_company              map_reported_term.reported_company%type := upper(trim(p_company));
        v_sci_code             map_reported_term.scientific_code%type := trim(p_sci_code);                        -- HLP-6175: Strength is case sensitive
        v_mig_coded_level      map_reported_term.mig_coded_level%type := upper(trim(p_mig_coded_level));
        v_mig_coded_code       map_reported_term.mig_coded_code%type := upper(trim(p_mig_coded_code));
        v_report_prd_type      map_reported_term.reported_prd_type_id%type := nvl(p_report_prd_type, mpd_lookups.k_product_type_medicine_id
        );
        v_coding_scope         map_reported_term.term_type_id%type := nvl(p_coding_scope, mpd_lookups.k_tt_standard_id);
        v_origin               map_reported_term.origin%type := upper(trim(p_origin));
        v_whodd_version        map_reported_term.whodd_version%type := upper(trim(p_whodd_version));
        v_language_code        map_reported_term.language_code%type := upper(trim(p_language_code));
        v_map_reported_term_id map_reported_term.map_reported_term_id%type;
        v_top_suggestion       map_reported_term.top_suggestion%type;
        v_inputs               varchar2(4000 char);
    begin
      -- Generate inputs string (for logging - not the same as INPUT_KEY)
        v_inputs := 'p_MPID_CODE='
                    || p_mpid_code
                    || ', '
                    || ', p_PhPID_CODE='
                    || p_phpid_code
                    || ', '
                    || ', p_Drug_Name='
                    || p_drug_name
                    || ', '
                    || ', p_Drug_Name_Local='
                    || p_drug_name_local
                    || ', '         -- HLP-4458: New EU extension field
                    || ', p_Invented_Name='
                    || p_invented_name
                    || ', '       -- HLP-4458: New EU extension field
                    || ', p_Scientific_Name='
                    || p_scientific_name
                    || ', '   -- HLP-4458: New EU extension field
                    || ', p_Trademark_Name='
                    || p_trademark_name
                    || ', '     -- HLP-4458: New EU extension field
                    || ', p_Strength_Name='
                    || p_strength_name
                    || ', '       -- HLP-4458: New EU extension field
                    || ', p_Pharm_Form_Name='
                    || p_pharm_form_name
                    || ', '   -- HLP-4458: New EU extension field
                    || ', p_Auth_Num='
                    || p_auth_num
                    || ', '
                    || ', p_Auth_Country='
                    || p_auth_country
                    || ', '
                    || ', p_Company='
                    || p_company
                    || ', '
                    || ', p_Sci_Code='
                    || p_sci_code
                    || ', '
                    || ', p_Mig_Coded_Level='
                    || p_mig_coded_level
                    || ', '
                    || ', p_Mig_Coded_Code='
                    || p_mig_coded_code
                    || ', '
                    || ', p_First_Reported_Date='
                    || to_char(p_first_reported_date, 'rrrr/mm/dd hh24:mi:ss')
                    || ', '
                    || ', p_Report_Prd_Type='
                    || p_report_prd_type
                    || ', '
                    || ', p_Coding_Scope='
                    || p_coding_scope
                    || ', '
                    || ', p_Origin='
                    || p_origin
                    || ', '
                    || ', p_WHODD_Version='
                    || v_whodd_version
                    || ', '
                    || ', p_Language_Code='
                    || v_language_code;

        log_debug('GENERATE_DRG_MAP', 'BEGIN Inputs: ' || v_inputs);

      -- Check if exists in recoding input Map table
        begin
            select
                m.map_reported_term_id
            into v_map_reported_term_id
            from
                map_reported_term m
            where
                    nvl(m.reported_drug_name, '<NULL>') = nvl(v_drug_name, '<NULL>')   -- Can be Drug name verbatim (G.k.2.2), Drug name override, or Migrated Term Coded
                and nvl(m.reported_drug_name_cn, '<NULL>') = nvl(v_drug_name_local, '<NULL>')   -- HLP-4458: New EU extension field
                and nvl(m.reported_mpid, '<NULL>') = nvl(v_mpid_code, '<NULL>')
                and nvl(m.reported_phpid, '<NULL>') = nvl(v_phpid_code, '<NULL>')
                and nvl(m.invented_name, '<NULL>') = nvl(v_invented_name, '<NULL>')          -- HLP-4458: New EU extension field
                and nvl(m.scientific_name, '<NULL>') = nvl(v_scientific_name, '<NULL>')      -- HLP-4458: New EU extension field
                and nvl(m.trademark_name, '<NULL>') = nvl(v_trademark_name, '<NULL>')        -- HLP-4458: New EU extension field
                and nvl(m.strength_name, '<NULL>') = nvl(v_strength_name, '<NULL>')          -- HLP-4458: New EU extension field
                and nvl(m.pharm_form_name, '<NULL>') = nvl(v_pharm_form_name, '<NULL>')      -- HLP-4458: New EU extension field
                and nvl(m.reported_auth_num, '<NULL>') = nvl(v_auth_num, '<NULL>')
                and nvl(m.reported_auth_country, '<NULL>') = nvl(v_auth_country, '<NULL>')
                and nvl(m.reported_company, '<NULL>') = nvl(v_company, '<NULL>')
                and nvl(m.scientific_code, '<NULL>') = nvl(v_sci_code, '<NULL>')
                and nvl(m.mig_coded_level, '<NULL>') = nvl(v_mig_coded_level, '<NULL>')   -- A Non-null value in Mig Coded Level, means this map is specifically for Migrated Coding
                and nvl(m.mig_coded_code, '<NULL>') = nvl(v_mig_coded_code, '<NULL>')   -- A Non-null value in Mig Coded Level, means this map is specifically for Migrated Coding
                and nvl(m.reported_prd_type_id, mpd_lookups.k_product_type_medicine_id) = v_report_prd_type
                and nvl(m.term_type_id, mpd_lookups.k_tt_standard_id) = v_coding_scope
                and nvl(m.origin, '<NULL>') = nvl(v_origin, '<NULL>')
         --AND    NVL(M.WHODD_MED_PROD_ID, '<NULL>') = NVL(v_WHODD_Med_Prod_ID, '<NULL>')
         --AND    NVL(M.WHODD_DRUG_CODE, '<NULL>') = NVL(v_WHODD_Drug_Code, '<NULL>')
         --AND    NVL(M.WHODD_STAGE_CODED, '<NULL>') = NVL(v_WHODD_Stage_Coded, '<NULL>')
                and nvl(m.whodd_version, '<NULL>') = nvl(v_whodd_version, '<NULL>')
                and nvl(m.language_code, '<NULL>') = nvl(v_language_code, '<NULL>')
                and rownum = 1;   -- Should NEVER be needed otherwise there's a problem, but better than crashing.
        exception
            when no_data_found then
                log_debug('GENERATE_DRG_MAP', 'No existing Drug Map record found for input combination: ' || v_inputs);
        end;

      -- If it doesn't exist, create the Map record
        if v_map_reported_term_id is not null then
         -- Update existing map
            log_debug('GENERATE_DRG_MAP', 'Found existing Drug Map record found (MAP_REPORTED_TERM_ID='
                                          || v_map_reported_term_id
                                          || ') for input combination: '
                                          || v_inputs);
            update map_reported_term tgt
            set
                tgt.first_reported = halo_db_util.least_timestamp_ignore_null(tgt.first_reported, p_first_reported_date),
                tgt.count_instances = tgt.count_instances + 1,
                tgt.count_icsrs = tgt.count_icsrs + 1,
                tgt.modified_date = current_timestamp
            where
                tgt.map_reported_term_id = v_map_reported_term_id;

        else
         -- Insert new map

         -- Get Top Suggestion now (synchronously)
            if k_use_queue_for_top_suggestion then
                v_top_suggestion := null;
            else
                v_top_suggestion := get_top_suggestion_drug(nvl(v_drug_name, v_drug_name_local));
            end if;

         -- Insert Map record
         -- with or without the Top Suggestion
            log_debug('GENERATE_DRG_MAP', 'Creating Drug Map record for combination: ' || v_inputs);
            v_map_reported_term_id := seq_map_reported_term_pk.nextval;
            insert into map_reported_term tgt (
                tgt.map_reported_term_id,
                tgt.reported_mpid,
                tgt.reported_phpid,
                tgt.reported_drug_name,
                tgt.reported_drug_name_cn,
                tgt.invented_name,
                tgt.scientific_name,
                tgt.trademark_name,
                tgt.strength_name,
                tgt.pharm_form_name,   -- HLP-4458: New EU extension fields
                tgt.reported_auth_num,
                tgt.reported_auth_country,
                tgt.reported_company,
                tgt.scientific_code,
                tgt.mig_coded_level,
                tgt.mig_coded_code,
                tgt.reported_prd_type_id,
                tgt.term_type_id,
                tgt.origin, --TGT.WHODD_DRUG_CODE, TGT.WHODD_MED_PROD_ID, TGT.WHODD_STAGE_CODED, TGT.WHODD_VERSION,
                tgt.language_code,
                tgt.count_instances,
                tgt.count_icsrs,
                tgt.first_reported,
                tgt.created_date,
                tgt.top_suggestion
            ) values ( v_map_reported_term_id,
                       v_mpid_code,
                       v_phpid_code,
                       v_drug_name,
                       v_drug_name_local,
                       v_invented_name,
                       v_scientific_name,
                       v_trademark_name,
                       v_strength_name,
                       v_pharm_form_name,   -- HLP-4458: New EU extension fields   
                       v_auth_num,
                       v_auth_country,
                       v_company,
                       v_sci_code,
                       v_mig_coded_level,
                       v_mig_coded_code,
                       v_report_prd_type,
                       v_coding_scope,
                       v_origin, --v_WHODD_Drug_Code, v_WHODD_Med_Prod_ID, v_WHODD_Stage_Coded, v_WHODD_Version,
                       v_language_code,
                       1,
                       1,
                       p_first_reported_date,
                       current_timestamp,
                       v_top_suggestion );

         -- Add Top Suggestion later
            if k_use_queue_for_top_suggestion then

            -- Add to queue for background processing
            -- This speeds up ICSR coding.  We can work out the Top Suggestion later without blocking the session.
            -- (The Top Suggestion lookup takes about 5s in Dev.)
                event_management.add_to_queue(
                    p_sql            => 'ICSR_CODING.ADD_TOP_SUGGESTION_TO_DRUG_MAP
               (
                  p_Map_Reported_Term_ID => '
                             || v_map_reported_term_id
                             || ',
                  p_Term => '''
                             || nvl(v_drug_name, v_drug_name_local)
                             || '''
               )',
                    p_mpd_message_id => null
                );
            end if;

        end if;

        log_debug('GENERATE_DRG_MAP', 'END Inputs: '
                                      || v_inputs
                                      || ', Result: '
                                      || v_map_reported_term_id);
        return v_map_reported_term_id;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DRG_MAP',
                      'Unexpected error, inputs: '
                      || v_inputs
                      || ', exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_drg_map;

   -- Overload wrapper for PRPD + PTPD which dont have as many fields as DRUG
    function generate_pxpd_drg_map (
        p_mpid_code           in varchar2,
        p_phpid_code          in varchar2,
        p_drug_name           in varchar2,
        p_drug_name_local     in varchar2,
        p_mig_coded_level     in varchar2,
        p_mig_coded_code      in varchar2,
        p_first_reported_date in date,
        p_report_prd_type     in number,
        p_coding_scope        in number,
        p_origin              in varchar2,
        p_whodd_version       in varchar2,
        p_language_code       in varchar2
    ) return number is
    begin
      -- Reuse GENERATE_DRG_MAP for now
        return generate_drg_map(
            p_mpid_code           => p_mpid_code,
            p_phpid_code          => p_phpid_code,
            p_drug_name           => p_drug_name,
            p_drug_name_local     => p_drug_name_local,
            p_invented_name       => null,
            p_scientific_name     => null,
            p_trademark_name      => null,
            p_strength_name       => null,
            p_pharm_form_name     => null,
            p_auth_num            => null,
            p_auth_country        => null,
            p_company             => null,
            p_sci_code            => null,
            p_mig_coded_level     => p_mig_coded_level,
            p_mig_coded_code      => p_mig_coded_code,
            p_first_reported_date => p_first_reported_date,
            p_report_prd_type     => p_report_prd_type,
            p_coding_scope        => p_coding_scope,
            p_origin              => p_origin,
            p_whodd_version       => p_whodd_version,
            p_language_code       => p_language_code
        );
    end generate_pxpd_drg_map;

   -- *** SUBSTANCE CODING ***

    function generate_sub_map (
        p_reported_subid          in varchar2,
        p_reported_substance_name in varchar2,
        p_mig_coded_level         in varchar2,
        p_mig_coded_code          in varchar2,
        p_origin                  in varchar2,
        p_first_reported_date     in date
    ) return number is

        v_inputs                     varchar2(4000 char);
        v_map_icsr_substance_term_id map_icsr_substance_term.map_icsr_substance_term_id%type;
        v_top_suggestion             map_icsr_substance_term.top_suggestion%type;
    begin
      -- Generate inputs string (for logging - not the same as INPUT_KEY)
        v_inputs := 'p_REPORTED_SUBID='
                    || p_reported_subid
                    || ', p_REPORTED_SUBSTANCE_NAME='
                    || p_reported_substance_name
                    || ', p_Mig_Coded_Level='
                    || p_mig_coded_level
                    || ', p_Mig_Coded_Code='
                    || p_mig_coded_code
                    || ', p_Origin='
                    || p_origin
                    || ', p_First_Reported_Date='
                    || to_char(p_first_reported_date, 'rrrr/mm/dd hh24:mi:ss');

        log_debug('GENERATE_SUB_MAP', 'BEGIN Inputs: ' || v_inputs);

      -- Check if exists in input Map table
        begin
            select
                m.map_icsr_substance_term_id
            into v_map_icsr_substance_term_id
            from
                map_icsr_substance_term m
            where
                    nvl(m.reported_subid, '<NULL>') = nvl(
                        upper(trim(p_reported_subid)),
                        '<NULL>'
                    )
                and nvl(m.reported_substance_name, '<NULL>') = nvl(
                    upper(trim(p_reported_substance_name)),
                    '<NULL>'
                )
                and nvl(m.mig_coded_level, '<NULL>') = nvl(
                    upper(trim(p_mig_coded_level)),
                    '<NULL>'
                )
                and nvl(m.mig_coded_code, '<NULL>') = nvl(
                    upper(trim(p_mig_coded_code)),
                    '<NULL>'
                )
                and nvl(m.origin, '<NULL>') = nvl(
                    upper(trim(p_origin)),
                    '<NULL>'
                );

        exception
            when no_data_found then
                log_debug('GENERATE_SUB_MAP', 'No existing Substance Map record found for input combination: ' || v_inputs);
        end;
      
      -- If it doesn't exist, create the Map record
        if v_map_icsr_substance_term_id is not null then
         -- Update existing map
            log_debug('GENERATE_SUB_MAP', 'Found existing Substance Map record found (MAP_REPORTED_TERM_ID='
                                          || v_map_icsr_substance_term_id
                                          || ') for input combination: '
                                          || v_inputs);
            update map_icsr_substance_term tgt
            set
                tgt.count_instances = tgt.count_instances + 1,
                tgt.count_icsrs = tgt.count_icsrs + 1,
                tgt.first_reported = halo_db_util.least_timestamp_ignore_null(tgt.first_reported, p_first_reported_date)
            where
                tgt.map_icsr_substance_term_id = v_map_icsr_substance_term_id;

        else
         -- Insert new map
            v_top_suggestion := get_top_suggestion_substance(p_reported_substance_name);
            log_debug('GENERATE_SUB_MAP', 'Creating Substance Map record for combination: ' || v_inputs);
            v_map_icsr_substance_term_id := seq_map_icsr_substance_term_pk.nextval;
            insert into map_icsr_substance_term tgt (
                tgt.map_icsr_substance_term_id,
                tgt.reported_subid,
                tgt.reported_substance_name,
                tgt.count_instances,
                tgt.count_icsrs,
                tgt.first_reported,
                tgt.mig_coded_level,
                tgt.mig_coded_code,
                tgt.origin,
                tgt.created_date
            ) values ( v_map_icsr_substance_term_id,
                       upper(trim(p_reported_subid)),
                       upper(trim(p_reported_substance_name)),
                       1,
                       1,
                       p_first_reported_date,
                       upper(trim(p_mig_coded_level)),
                       upper(trim(p_mig_coded_code)),
                       upper(trim(p_origin)),
                       current_timestamp );

        end if;

        log_debug('GENERATE_SUB_MAP', 'END Inputs: '
                                      || v_inputs
                                      || ', Result: v_MAP_ICSR_SUBSTANCE_TERM_ID="'
                                      || v_map_icsr_substance_term_id
                                      || '"');

        return v_map_icsr_substance_term_id;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_SUB_MAP',
                      'Unexpected error, inputs: '
                      || v_map_icsr_substance_term_id
                      || ', exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_sub_map;
   
   -- Also called by TBR in App GUI
    procedure code_map_icsr_substance (
        p_map_icsr_substance_id in number
    ) is
   
      -- Session/Report fields
        v_report_org_id             number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 
        v_report_user_id            varchar2(200 char) := sys_context('APEX$SESSION', 'APP_USER');       --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User ID

      -- Input Terms
        v_substance_name            map_icsr_substance_term.reported_substance_name%type;
        v_subid_code                map_icsr_substance_term.reported_subid%type;
        v_mig_coded_level           map_icsr_substance_term.mig_coded_level%type;
        v_mig_coded_code            map_icsr_substance_term.mig_coded_code%type;

      -- Fuzzy searching
        v_top_suggestion_sub_id     number;
        v_top_suggestion            varchar2(4000 char);
        v_top_suggestion_halo_code  varchar2(60 char);
        v_top_suggestion_confidence number;

      -- Output fields
        v_coded_stage               number := null;
        v_result_sub_id             number := null;
        v_result_sub_halo_code      varchar2(60 char);
        v_result_sub_name           varchar2(4000 char);
    begin
        log_debug('CODE_MAP_ICSR_SUBSTANCE',
                  'BEGIN p_Map_ICSR_Substance_ID=' || to_char(p_map_icsr_substance_id));
        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get the Substance input terms
        select
            m.reported_substance_name,
            m.reported_subid,
            m.mig_coded_level,
            m.mig_coded_code
        into
            v_substance_name,
            v_subid_code,
            v_mig_coded_level,
            v_mig_coded_code
        from
            map_icsr_substance_term m
        where
            m.map_icsr_substance_term_id = p_map_icsr_substance_id;
   
      -- ****************************** STAGE 0:  Manual coding to specific PI ******************************

 

      -- ======================================================== MIGRATED CODING ========================================================

      -- Migrated values arrive in the map parametes in the order of precedence:  1. Override  2. Migrated  3. Verbatim.

      -- ======================================================== NORMAL CODING ========================================================

      -- Stage 1.11: If a HALO_CODE is specified (in G.k.2.3.r.2b), link to the specific Substance.  Go to stage 4.
        if
            ( v_subid_code is not null )
            and ( v_result_sub_id is null )
        then
            log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage 1.11: Looking for Substance with HALO_CODE v_SUBID_CODE=' || v_subid_code
            );
            begin
                select
                    s.mpd_substance_id
                into v_result_sub_id
                from
                    mpd_substance s
                where
                        s.halo_code = v_subid_code
                    and s.replaced_date is null
                    and s.nullified_date is null
                    and nvl(s.suppress_coding_flag, 0) = 0;

                v_coded_stage := 1.11;
            exception
                when others then
                    null;
            end;

        end if;            
   
      -- Stage 1.12: If a Substance ID is specified (in G.k.2.3.r.2b), link to the specific Substance by SUBID.  Go to stage 4.
        if
            ( v_subid_code is not null )
            and ( v_result_sub_id is null )
        then
            begin
                log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage 1.11: Looking for Substance with Public SUBID v_SUBID_CODE=' || v_subid_code
                );
                select
                    src.mpd_substance_id
                into v_result_sub_id
                from
                    (
                        select
                            min(s.mpd_substance_id) as mpd_substance_id
                        from
                                 mpd_substance_subid subid
                            join mpd_substance       s on subid.mpd_substance_id = s.mpd_substance_id
                            left join vw_lk_mpd_term_type lk on nvl(s.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                subid.public_subid = v_subid_code
                            and s.replaced_date is null
                            and s.nullified_date is null
                            and nvl(s.suppress_coding_flag, 0) = 0
                        group by
                            nvl(s.suppress_coding_flag, 0),                                        -- Group by rather than filter for Preference
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id),   -- Group by rather than filter for Preference
                            nvl(s.deprecated_flag, 0)                                              -- Group by rather than filter for Preference
                        having
                            count(distinct s.mpd_substance_id) = 1   -- Only one matching SUBID in the group
                        order by
                            nvl(s.suppress_coding_flag, 0),                                            -- Prefer Non-Suppressed
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,  -- Prefer Auth over Dev, but use custom scope
                            nvl(s.deprecated_flag, 0),                                                 -- Prefer Authorised, non-deprecated
                            nvl(s.name_variation_type_id, mpd_pi_sp.k_pi_nvt_spn_sub_id)          -- Prefer Substance over Variant
                    ) src
                where
                    rownum = 1;

                v_coded_stage := 1.12;
            exception
                when others then
                    null;
            end;
        end if;  

      -- Use code embedded in Substance Name
        if
            ( v_result_sub_id is null )
            and ( v_substance_name is not null )
        then
            v_subid_code := regexp_substr(v_substance_name, '\(SPECIFIC.*([A-Z][A-Z][A-Z]\d+)\)', 1, 1, null,
                                          1);
            if v_subid_code is null then
                v_subid_code := regexp_substr(v_substance_name, 'SUB\d+');
            end if;
            if v_subid_code is not null then
                log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage #0.1/10:  Trying to code directly to Manually specified ("'
                                                     || v_substance_name
                                                     || '") HALO_CODE='
                                                     || v_subid_code);
                begin
               -- Check for Halo Code directly
               -- Need to join on MPD_SUBSTANCE to verify current and not suppressed
                    select
                        s.mpd_substance_id
                    into v_result_sub_id
                    from
                        mpd_substance s
                    where
                            s.halo_code = v_subid_code
                        and s.replaced_date is null
                        and s.nullified_date is null
                        and nvl(s.suppress_coding_flag, 0) = 0;

                    v_coded_stage := 0.1;
                exception
                    when others then
                  -- If there are multiple matches, ignore the PhPID and revert to normal coding steps below.
                        null;
                end;

            end if;

        end if;

      -- Stage 3.2: Match the reported Substance name (G.k.2.3.r.1) to the Substance Preferred Name.  Go to stage 4.
        if
            ( v_substance_name is not null )
            and ( v_result_sub_id is null )
        then
            v_result_sub_id := get_substance_by_pref_name(v_substance_name,
                                                          p_exclude_suppressed => 1);
            log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage 1.2: Looking for Substance with Preferred name v_SUBSTANCE_NAME=' || v_substance_name
            );
            if v_result_sub_id is not null then
                v_coded_stage := 3.2;
            end if;
        end if;

      -- Stage 3.3: Match the reported Substance name (G.k.2.3.r.1) to one of the official Sub? Names, Alises or Translations.  Go to stage 4.
        if
            ( v_substance_name is not null )
            and ( v_result_sub_id is null )
        then
            v_result_sub_id := get_substance_by_non_pref_name(v_substance_name,
                                                              p_exclude_suppressed => 1);
            log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage 1.3: Looking for Substance with Non-Preferred name v_SUBSTANCE_NAME=' || v_substance_name
            );
            if v_result_sub_id is not null then
                v_coded_stage := 3.3;
            end if;
        end if;
      
      -- Stage 3.4: Match the reported Substance name (G.k.2.3.r.1) to a Misspelling.  Go to stage 4.
        if
            ( v_substance_name is not null )
            and ( v_result_sub_id is null )
        then
            v_result_sub_id := get_substance_by_misspelling(
                p_substance_name_variation => v_substance_name,
                p_exclude_suppressed       => 1
            );   -- This tries Substance, then Drug Misspelling (both)
            log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage 1.4: Looking for Substance with Misspelling v_SUBSTANCE_NAME=' || v_substance_name
            );
            if v_result_sub_id is not null then
                v_coded_stage := 3.4;
            end if;
        end if;

      -- Fuzzy coding (last resort!)
        if
            ( v_result_sub_id is null )
            and k_fuzzy_search
        then
            begin
                log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage #4/4:  Trying Fuzzy match for term=' || v_substance_name);
                v_top_suggestion_sub_id := null;
                v_top_suggestion := null;
                v_top_suggestion_confidence := null;
                v_top_suggestion_halo_code := null;
                mpd_pi_sp.get_top_suggestion_fuzzy(
                    p_comparison_term   => v_substance_name,
                    p_search_term       => v_substance_name,
                    p_delimiter         => null,
                    p_product_type_grp  => null,
                    p_coding_scope_type => null,  -- TODO:  Not known.  Report Type needs adding in to MAP_ICSR_SUBSTANCE_TERM 
                    p_user_org_id       => v_report_org_id,
                    p_out_mpd_pi_id     => v_top_suggestion_sub_id,
                    p_out_halo_code     => v_top_suggestion_halo_code,
                    p_out_pnv           => v_top_suggestion,
                    p_out_confidence    => v_top_suggestion_confidence
                );

                if
                    ( v_top_suggestion is not null )
                    and ( v_top_suggestion_confidence >= k_fuzzy_min_confidence )
                then
               -- Good match found
                    v_coded_stage := 4;
                    v_result_sub_id := v_top_suggestion_sub_id;
                    v_result_sub_halo_code := v_top_suggestion_halo_code;
                    v_result_sub_name := v_top_suggestion;
                    log_debug('CODE_MAP_ICSR_SUBSTANCE',
                              'Substance Stage #4/4:  Found fuzzy match:'
                              || v_top_suggestion
                              || ' for: '
                              || v_substance_name
                              || ' (Target HALO_CODE='
                              || v_top_suggestion_halo_code
                              || ', Confidence='
                              || to_char(v_top_suggestion_confidence * 100, '0.9')
                              || '%)');

                    if
                        k_fuzzy_create_misspellings
                        and ( v_top_suggestion_confidence >= k_fuzzy_misspelling_confidence )
                    then
                        log_info('CODE_MAP_ICSR_SUBSTANCE', 'Substance Stage #4/4:  Creating Misspelling for fuzzy match:'
                                                            || v_substance_name
                                                            || ' pointing to: '
                                                            || v_top_suggestion);
                        product_management.create_sub_misspelling(
                            p_term        => v_substance_name,
                            p_target_term => v_top_suggestion,
                            p_org_id      => v_report_org_id,
                            p_user        => v_report_user_id
                        );
                  -- Risk of recursive loop here
                    end if;

                else
               -- Poor match
                    v_top_suggestion := '-';
                end if;

            exception
                when others then
                    null;
            end;
        end if;

      -- Write result in Map table (even if unrecoded, as it may revert so from being earlier coded)
        if v_result_sub_id is not null then
            log_debug('CODE_MAP_ICSR_SUBSTANCE',
                      'Substance coding:  CODED SUCCESSFULLY!  Writing result of coding, Stage='
                      || to_char(v_coded_stage)
                      || ', v_result_Sub_ID='
                      || v_result_sub_id);
         -- Remove Top Suggestion if coded
            v_top_suggestion := null;
        else
            log_debug('CODE_MAP_ICSR_SUBSTANCE', 'Substance coding:  COULD NOT BE CODED!  Writing result of coding; Term "'
                                                 || v_substance_name
                                                 || '" wasnt found in the end.');
        end if;

      -- Update final result
        update map_icsr_substance_term tgt
        set
            tgt.mpd_substance_id = v_result_sub_id,
            tgt.stage_coded = v_coded_stage,
            tgt.top_suggestion = v_top_suggestion,
            tgt.modified_date = current_timestamp
        where
            tgt.map_icsr_substance_term_id = p_map_icsr_substance_id;

        log_debug('CODE_MAP_ICSR_SUBSTANCE',
                  'END p_Map_ICSR_Substance_ID=' || to_char(p_map_icsr_substance_id));
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_ICSR_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_icsr_substance;

    procedure fast_code_sub_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    ) is

        v_term   varchar2(4000 char) := halo_db_util.clean_str_u(p_misspelling);
        v_recode number := halo_db_util.boolean_to_number(p_recode_coded);
        v_count  number := 0;
    begin
        log_debug('FAST_CODE_SUB_BY_MISSPELLING', 'BEGIN Fast Coding by Misspelling...');

      -- Quick update Uncoded Drugs in Maps
        update map_icsr_substance_term tgt
        set
            ( tgt.mpd_substance_id,
              tgt.stage_coded ) = (
            -- Consolidated lookup function
                select
                    get_substance_by_misspelling(
                        p_substance_name_variation => v_term,
                        p_exclude_suppressed       => 1
                    )   as mpd_substance_id,
                    3.4 as stage_coded
                from
                    dual
            )
        where
                nvl(tgt.reported_substance_name, '-') = v_term
            and ( ( v_recode = 0 )
                  and ( tgt.mpd_substance_id is null ) )
            or ( v_recode = 1 );

        v_count := sql%rowcount;
        log_debug('FAST_CODE_SUB_BY_MISSPELLING', 'END Fast Coding by Misspelling...   '
                                                  || v_count
                                                  || ' uncoded maps updated!');
    exception
        when others then
         -- Log Error
            log_error('FAST_CODE_SUB_BY_MISSPELLING',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end fast_code_sub_by_misspelling;

   -- Drug Substance

   -- Single ICSR Drug Substance KR link
   -- This has nothing to do with the new WHODD coding 
    procedure code_icsr_kr_drug_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    ) is
        v_whodd_version   varchar2(100 char);
        v_link_kr_version varchar2(100 char);
        v_whodd_ver_id    number;
        v_link_kr_ver_id  number;
    begin
        log_debug('CODE_ICSR_KR_DRUG_SUB', 'BEGIN p_Master_ID="'
                                           || p_master_id
                                           || '", p_Revision="'
                                           || p_revision
                                           || '", p_Drug_ID="'
                                           || p_drug_id
                                           || '", p_Substance_ID="'
                                           || p_substance_id
                                           || '"');

      -- What versions shall we use?  This is not part of the new WHODD coding.
      -- This is a conversion from normal coding to KR MPID, so just use the dictionary version as per config!
        v_whodd_version := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG'
        );
        v_whodd_ver_id := halo.whodd_load.get_version_id(
            p_short_name    => v_whodd_version,
            p_language_code => null
        );

        v_link_kr_version := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA'
        );
        v_link_kr_ver_id := halo.whodd_load.get_version_id(
            p_short_name    => v_link_kr_version,
            p_language_code => null
        );

      -- Substance coding (based on direct lookup in WhoDrug tables)
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.g_k_2_3_r_1_kr_1a = v_link_kr_version,
            tgt.g_k_2_3_r_1_kr_1b = (
                select
                    cas.kr_substance_code
                from
                         whodd_c_substance sun
                    join whodd_c_link_korea_cas cas on sun.cas_number = cas.cas_num
                where
                        upper(sun.substance_name) = upper(tgt.g_k_2_3_r_1)
                    and sun.whodd_c_version_id = v_whodd_ver_id
                    and cas.whodd_c_link_korea_version_id = v_link_kr_ver_id
            )
        where
                tgt.id = p_substance_id
            and tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.product_id = p_drug_id
            and exists (
                select
                    1
                from
                         whodd_c_substance sun
                    join whodd_c_link_korea_cas cas on sun.cas_number = cas.cas_num
                where
                        upper(sun.substance_name) = upper(g_k_2_3_r_1)
                    and sun.whodd_c_version_id = v_whodd_ver_id
                    and cas.whodd_c_link_korea_version_id = v_link_kr_ver_id
            );

        log_debug('CODE_ICSR_KR_DRUG_SUB', 'END p_Master_ID="'
                                           || p_master_id
                                           || '", p_Revision="'
                                           || p_revision
                                           || '", p_Drug_ID="'
                                           || p_drug_id
                                           || '", p_Substance_ID="'
                                           || p_substance_id
                                           || '"');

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

   -- Code a specified ICSR Drug Substance
    procedure code_icsr_drug_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number,
        p_report_date  in date
    ) is
      
      -- Inputs for Substance
        v_subid_code                   gom_e2br3_g_k_2_3_r.g_k_2_3_r_2b%type;
        v_substance_name               gom_e2br3_g_k_2_3_r.g_k_2_3_r_1%type;
        v_sub_name_override            gom_e2br3_g_k_2_3_r.g_k_2_3_r_1%type;
        v_mig_coded_term               gom_e2br3_g_k_2_3_r.migration_substance_term%type;
        v_mig_coded_level              gom_e2br3_g_k_2_3_r.migration_substance_type%type;
        v_mig_coded_code               gom_e2br3_g_k_2_3_r.migration_substance_code%type;

      -- Outputs for Substance
        v_map_icsr_substance_term_id   number;
        v_target_sub_id                number;
        v_substance_preferred_name     varchar2(4000 char);

      -- Config
        k_set_child_substance_name_or  constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_sub_name_or);
        k_set_child_substance_subid_or constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_subid_or);
    begin
        log_debug('CODE_ICSR_DRUG_SUB',
                  'BEGIN p_Master_ID='
                  || p_master_id
                  || ', p_Revision='
                  || p_revision
                  || ', p_Drug_ID='
                  || p_drug_id
                  || ', p_Substance_ID='
                  || p_substance_id
                  || ', p_Report_Date='
                  || to_char(p_report_date, 'RRRR-MM-DD HH24:MI:SS'));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get input fields for coding the Substance
        log_debug('CODE_ICSR_DRUG_SUB', 'Fetching fields for map from case...');
        select
            upper(trim(coalesce(subid_target_override, g_k_2_3_r_2b))),
            upper(trim(g_k_2_3_r_1)),
            upper(trim(substance_name_override)),
            upper(trim(migration_substance_term)),
            upper(trim(migration_substance_type)),
            upper(trim(migration_substance_code))
        into
            v_subid_code,
            v_substance_name,
            v_sub_name_override,
            v_mig_coded_term,
            v_mig_coded_level,
            v_mig_coded_code
        from
            gom_e2br3_g_k_2_3_r s
        where
            s.id = p_substance_id;

      -- Get or create Map Substance
        log_debug('CODE_ICSR_DRUG_SUB', 'Creating coding map...');
      --FUNCTION GENERATE_SUB_MAP (p_REPORTED_SUBID IN VARCHAR2, p_REPORTED_SUBSTANCE_NAME IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Origin IN VARCHAR2, p_FIRST_REPORTED IN DATE) RETURN NUMBER;
        v_map_icsr_substance_term_id := generate_sub_map(
            p_reported_subid          => v_subid_code,
            p_reported_substance_name => coalesce(v_sub_name_override, v_mig_coded_term, v_substance_name),
            p_mig_coded_level         => v_mig_coded_level,
            p_mig_coded_code          => v_mig_coded_code,
            p_origin                  => k_origin_drug_substance,
            p_first_reported_date     => p_report_date
        );

      -- Update the ICSR, and point it to this Map record
        log_debug('CODE_ICSR_DRUG_SUB',
                  'Updating GOM_E2BR3_G_K_2_3_R with coded Map ID ('
                  || to_char(v_map_icsr_substance_term_id)
                  || ')...');
        update gom_e2br3_g_k_2_3_r s
        set
            s.map_icsr_substance_term_id = v_map_icsr_substance_term_id
        where
            s.id = p_substance_id;

      -- Code Map Drug, if the Map is new
        if not map_rep_sub_term_coded(p_map_rep_sub_term_id => v_map_icsr_substance_term_id) then
            log_debug('CODE_ICSR_DRUG_SUB',
                      'Trying to recode Map ID ('
                      || to_char(v_map_icsr_substance_term_id)
                      || ')...');
            code_map_icsr_substance(p_map_icsr_substance_id => v_map_icsr_substance_term_id);
        end if;      

      -- Did it code?  Get the result of coding the term
        v_target_sub_id := get_target_sub_from_map(p_map_reported_sub_id => v_map_icsr_substance_term_id);
        if ( v_target_sub_id is not null ) then

         -- Should we do Substance Name Lock-In expected by Martin?   (Purely to show it in the GUI!)
            if
                k_set_child_substance_name_or
                and ( v_sub_name_override is null )
            then

            -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE (so it can be shown in the GUI, duh...)
                v_substance_preferred_name := mpd_lookups.get_sub_name_by_id(v_target_sub_id);
                if v_substance_preferred_name is not null then

               -- Set the Substance Name Override to the resulting coded target Substance [Preferred] Name
               -- This is not the right thing to do, but easier than explaining how it should work and training people
               -- An adverse affect of doing this is the coding is 'locked in' and will never dynamically update to track changes in the Product Dictionary
                    log_debug('CODE_ICSR_DRUG_SUB',
                              'Lock-In: Updating ICSR Drug Substance with target Substance Name Override: '
                              || to_char(v_substance_preferred_name)
                              || '...');
                    update gom_e2br3_g_k_2_3_r s
                    set
                        s.substance_name_override = v_substance_preferred_name
                    where
                        s.id = p_substance_id;

                end if;

            end if;

         -- Should we do SUBID Lock-In expected by Martin, and needed for DKMA?
         -- It means coding will never dynamically update to track changes in the Product Dictionary
            if
                k_set_child_substance_subid_or
                and ( v_sub_name_override is null )
            then
         
            -- Update the ICSR, set the fixed SUBID (but which Source?)
                log_debug('CODE_ICSR_DRUG_SUB',
                          'Lock-In: Updating ICSR Drug Substance with HALO_CODE for target Substance ID: '
                          || to_char(v_target_sub_id)
                          || '...');
                update gom_e2br3_g_k_2_3_r s
                set
                    s.subid_target_override = mpd_lookups.get_sub_code(p_sub_id => v_target_sub_id)
                where
                    s.id = p_substance_id;

            end if;

        end if;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

      -- ************************************************ KOREA-LINK ************************************************

        if get_coding_preference(p_key => k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_DRUG_SUB', 'Calling CODE_ICSR_KR_DRUG_SUB...');
            code_icsr_kr_drug_sub(
                p_master_id    => p_master_id,
                p_revision     => p_revision,
                p_drug_id      => p_drug_id,
                p_substance_id => p_substance_id
            );

        else
            log_info('CODE_ICSR_DRUG_SUB',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_KR_DRUG_SUB for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision));
        end if;

        log_debug('CODE_ICSR_DRUG_SUB',
                  'END p_Master_ID='
                  || p_master_id
                  || ', p_Revision='
                  || p_revision
                  || ', p_Drug_ID='
                  || p_drug_id
                  || ', p_Substance_ID='
                  || p_substance_id
                  || ', p_Report_Date='
                  || to_char(p_report_date, 'RRRR-MM-DD HH24:MI:SS'));

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_drug_sub;

   -- WRAPPER: Code a specified ICSR Substance (look up report date)
    procedure code_icsr_drug_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    ) is

      -- Input for Report
        v_report_date map_reported_term.first_reported%type;
    begin

      -- Get the Reported Date of the ICSR
        log_debug('CODE_ICSR_DRUG_SUB', 'BEGIN Fetching Reported Date (C.1.2) for map from case p_Master_ID="'
                                        || p_master_id
                                        || '", p_Revision="'
                                        || p_revision
                                        || '", p_Drug_ID="'
                                        || p_drug_id
                                        || '", p_Substance_ID="'
                                        || p_substance_id
                                        || '"...');

        begin
            select
                c_1_2
            into v_report_date
            from
                gom_e2br3_c sr
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

        exception
            when others then
                null;
        end;

      -- Delegate
        code_icsr_drug_sub(
            p_master_id    => p_master_id,
            p_revision     => p_revision,
            p_drug_id      => p_drug_id,
            p_substance_id => p_substance_id,
            p_report_date  => v_report_date
        );

        log_debug('CODE_ICSR_DRUG_SUB', 'END Fetching Reported Date (C.1.2) for map from case p_Master_ID="'
                                        || p_master_id
                                        || '", p_Revision="'
                                        || p_revision
                                        || '", p_Drug_ID="'
                                        || p_drug_id
                                        || '", p_Substance_ID="'
                                        || p_substance_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_SUB',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_drug_sub;

   -- PTPD Substance

   -- Code a specified ICSR PTPD Substance
    procedure code_icsr_ptpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number,
        p_report_date  in date
    ) is
      
      -- Inputs for Substance
        v_subid_code                   gom_e2br3_d_8_r_substance.subid_target_override%type;
        v_substance_name               gom_e2br3_d_8_r_substance.substance_name%type;
        v_sub_name_override            gom_e2br3_d_8_r_substance.substance_name_override%type;
        v_mig_coded_term               gom_e2br3_d_8_r_substance.migration_substance_term%type;
        v_mig_coded_level              gom_e2br3_d_8_r_substance.migration_substance_type%type;
        v_mig_coded_code               gom_e2br3_d_8_r_substance.migration_substance_code%type;

      -- Outputs for Substance
        v_map_icsr_substance_term_id   number;
        v_target_sub_id                number;
        v_substance_preferred_name     varchar2(4000 char);

      -- Config
        k_set_child_substance_name_or  constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_sub_name_or);
        k_set_child_substance_subid_or constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_subid_or);
    begin
        log_debug('CODE_ICSR_PTPD_SUB', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get input fields for coding the Substance
        log_debug('CODE_ICSR_PTPD_SUB', 'Fetching fields for map from case...');
        select
            upper(trim(coalesce(subid_target_override, subid))),
            upper(trim(substance_name)),
            upper(trim(substance_name_override)),
            upper(trim(migration_substance_term)),
            upper(trim(migration_substance_type)),
            upper(trim(migration_substance_code))
        into
            v_subid_code,
            v_substance_name,
            v_sub_name_override,
            v_mig_coded_term,
            v_mig_coded_level,
            v_mig_coded_code
        from
            gom_e2br3_d_8_r_substance s
        where
            s.id = p_substance_id;

      -- Get or create Map Substance
        log_debug('CODE_ICSR_PTPD_SUB', 'Creating coding map...');
      --FUNCTION GENERATE_SUB_MAP (p_REPORTED_SUBID IN VARCHAR2, p_REPORTED_SUBSTANCE_NAME IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Origin IN VARCHAR2, p_FIRST_REPORTED IN DATE) RETURN NUMBER;
        v_map_icsr_substance_term_id := generate_sub_map(
            p_reported_subid          => v_subid_code,
            p_reported_substance_name => coalesce(v_sub_name_override, v_mig_coded_term, v_substance_name),
            p_mig_coded_level         => v_mig_coded_level,
            p_mig_coded_code          => v_mig_coded_code,
            p_origin                  => k_origin_drug_substance,
            p_first_reported_date     => p_report_date
        );

      -- Update the ICSR, and point it to this Map record
        log_debug('CODE_ICSR_PTPD_SUB',
                  'Updating GOM_E2BR3_D_8_R_SUBSTANCE with coded Map ID ('
                  || to_char(v_map_icsr_substance_term_id)
                  || ')...');
        update gom_e2br3_d_8_r_substance s
        set
            s.map_icsr_substance_term_id = v_map_icsr_substance_term_id
        where
            s.id = p_substance_id;

      -- Code Map Drug, if the Map is new
        if not map_rep_sub_term_coded(p_map_rep_sub_term_id => v_map_icsr_substance_term_id) then
            log_debug('CODE_ICSR_PTPD_SUB',
                      'Trying to recode Map ID ('
                      || to_char(v_map_icsr_substance_term_id)
                      || ')...');
            code_map_icsr_substance(p_map_icsr_substance_id => v_map_icsr_substance_term_id);
        end if;      

      -- Did it code?  Get the result of coding the term
        v_target_sub_id := get_target_sub_from_map(p_map_reported_sub_id => v_map_icsr_substance_term_id);
        if ( v_target_sub_id is not null ) then

         -- Should we do Substance Name Lock-In expected by Martin?   (Purely to show it in the GUI!)
            if
                k_set_child_substance_name_or
                and ( v_sub_name_override is null )
            then

            -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE (so it can be shown in the GUI, duh...)
                v_substance_preferred_name := mpd_lookups.get_sub_name_by_id(v_target_sub_id);
                if v_substance_preferred_name is not null then

               -- Set the Substance Name Override to the resulting coded target Substance [Preferred] Name
               -- This is not the right thing to do, but easier than explaining how it should work and training people
               -- An adverse affect of doing this is the coding is 'locked in' and will never dynamically update to track changes in the Product Dictionary
                    log_debug('CODE_ICSR_PTPD_SUB',
                              'Lock-In: Updating ICSR Patient Past Drug Substance with target Substance Name Override: '
                              || to_char(v_substance_preferred_name)
                              || '...');
                    update gom_e2br3_d_8_r_substance s
                    set
                        s.substance_name_override = v_substance_preferred_name
                    where
                        s.id = p_substance_id;

                end if;

            end if;

         -- Should we do SUBID Lock-In expected by Martin, and needed for DKMA?
         -- It means coding will never dynamically update to track changes in the Product Dictionary
            if
                k_set_child_substance_subid_or
                and ( v_sub_name_override is null )
            then
         
            -- Update the ICSR, set the fixed SUBID (but which Source?)
                log_debug('CODE_ICSR_PTPD_SUB',
                          'Lock-In: Updating ICSR Patient Past Drug Substance with HALO_CODE for target Substance ID: '
                          || to_char(v_target_sub_id)
                          || '...');
                update gom_e2br3_d_8_r_substance s
                set
                    s.subid_target_override = mpd_lookups.get_sub_code(p_sub_id => v_target_sub_id)
                where
                    s.id = p_substance_id;

            end if;

        end if;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

        log_debug('CODE_ICSR_PTPD_SUB', 'END p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PTPD_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_ptpd_sub;

   -- WRAPPER: Code a specified ICSR Substance (look up report date)
    procedure code_icsr_ptpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    ) is

      -- Input for Report
        v_report_date map_reported_term.first_reported%type;
    begin
        log_debug('CODE_ICSR_PTPD_SUB', 'BEGIN p_Master_ID="'
                                        || p_master_id
                                        || '", p_Revision="'
                                        || p_revision
                                        || '", p_Drug_ID="'
                                        || p_drug_id
                                        || '", p_Substance_ID="'
                                        || p_substance_id
                                        || '"');

      -- Get the Reported Date of the ICSR
        begin
            select
                c_1_2
            into v_report_date
            from
                gom_e2br3_c sr
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

        exception
            when others then
                null;
        end;

      -- Delegate
        code_icsr_ptpd_sub(
            p_master_id    => p_master_id,
            p_revision     => p_revision,
            p_drug_id      => p_drug_id,
            p_substance_id => p_substance_id,
            p_report_date  => v_report_date
        );

        log_debug('CODE_ICSR_PTPD_SUB', 'END p_Master_ID="'
                                        || p_master_id
                                        || '", p_Revision="'
                                        || p_revision
                                        || '", p_Drug_ID="'
                                        || p_drug_id
                                        || '", p_Substance_ID="'
                                        || p_substance_id
                                        || '"');

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PTPD_SUB',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_ptpd_sub;

   -- PRPD Substance

   -- Code a specified ICSR PRPD Substance
    procedure code_icsr_prpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number,
        p_report_date  in date
    ) is
      
      -- Inputs for Substance
        v_subid_code                   gom_e2br3_d_10_8_r_substance.subid_target_override%type;
        v_substance_name               gom_e2br3_d_10_8_r_substance.substance_name%type;
        v_sub_name_override            gom_e2br3_d_10_8_r_substance.substance_name_override%type;
        v_mig_coded_term               gom_e2br3_d_10_8_r_substance.migration_substance_term%type;
        v_mig_coded_level              gom_e2br3_d_10_8_r_substance.migration_substance_type%type;
        v_mig_coded_code               gom_e2br3_d_10_8_r_substance.migration_substance_code%type;

      -- Outputs for Substance
        v_map_icsr_substance_term_id   number;
        v_target_sub_id                number;
        v_substance_preferred_name     varchar2(4000 char);

      -- Config
        k_set_child_substance_name_or  constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_sub_name_or);
        k_set_child_substance_subid_or constant boolean := get_coding_preference(p_key => k_coding_icsr_drug_sub_set_subid_or);
    begin
        log_debug('CODE_ICSR_PRPD_SUB', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get input fields for coding the Substance
        log_debug('CODE_ICSR_PRPD_SUB', 'Fetching fields for map from case...');
        select
            upper(trim(coalesce(subid_target_override, subid))),
            upper(trim(substance_name)),
            upper(trim(substance_name_override)),
            upper(trim(migration_substance_term)),
            upper(trim(migration_substance_type)),
            upper(trim(migration_substance_code))
        into
            v_subid_code,
            v_substance_name,
            v_sub_name_override,
            v_mig_coded_term,
            v_mig_coded_level,
            v_mig_coded_code
        from
            gom_e2br3_d_10_8_r_substance s
        where
            s.id = p_substance_id;

      -- Get or create Map Substance
        log_debug('CODE_ICSR_PRPD_SUB', 'Creating coding map...');
      --FUNCTION GENERATE_SUB_MAP (p_REPORTED_SUBID IN VARCHAR2, p_REPORTED_SUBSTANCE_NAME IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Origin IN VARCHAR2, p_FIRST_REPORTED IN DATE) RETURN NUMBER;
        v_map_icsr_substance_term_id := generate_sub_map(
            p_reported_subid          => v_subid_code,
            p_reported_substance_name => coalesce(v_sub_name_override, v_mig_coded_term, v_substance_name),
            p_mig_coded_level         => v_mig_coded_level,
            p_mig_coded_code          => v_mig_coded_code,
            p_origin                  => k_origin_drug_substance,
            p_first_reported_date     => p_report_date
        );

      -- Update the ICSR, and point it to this Map record
        log_debug('CODE_ICSR_PRPD_SUB',
                  'Updating GOM_E2BR3_D_10_8_R_SUBSTANCE with coded Map ID ('
                  || to_char(v_map_icsr_substance_term_id)
                  || ')...');
        update gom_e2br3_d_10_8_r_substance s
        set
            s.map_icsr_substance_term_id = v_map_icsr_substance_term_id
        where
            s.id = p_substance_id;

      -- Code Map Drug, if the Map is new
        if not map_rep_sub_term_coded(p_map_rep_sub_term_id => v_map_icsr_substance_term_id) then
            log_debug('CODE_ICSR_PRPD_SUB',
                      'Trying to recode Map ID ('
                      || to_char(v_map_icsr_substance_term_id)
                      || ')...');
            code_map_icsr_substance(p_map_icsr_substance_id => v_map_icsr_substance_term_id);
        end if;      

      -- Did it code?  Get the result of coding the term
        v_target_sub_id := get_target_sub_from_map(p_map_reported_sub_id => v_map_icsr_substance_term_id);
        if ( v_target_sub_id is not null ) then

         -- Should we do Substance Name Lock-In expected by Martin?   (Purely to show it in the GUI!)
            if
                k_set_child_substance_name_or
                and ( v_sub_name_override is null )
            then

            -- Look up the name and copy it into SUBSTANCE_NAME_OVERRIDE (so it can be shown in the GUI, duh...)
                v_substance_preferred_name := mpd_lookups.get_sub_name_by_id(v_target_sub_id);
                if v_substance_preferred_name is not null then

               -- Set the Substance Name Override to the resulting coded target Substance [Preferred] Name
               -- This is not the right thing to do, but easier than explaining how it should work and training people
               -- An adverse affect of doing this is the coding is 'locked in' and will never dynamically update to track changes in the Product Dictionary
                    log_debug('CODE_ICSR_PRPD_SUB',
                              'Lock-In: Updating ICSR Parent Past Drug Substance with target Substance Name Override: '
                              || to_char(v_substance_preferred_name)
                              || '...');
                    update gom_e2br3_d_10_8_r_substance s
                    set
                        s.substance_name_override = v_substance_preferred_name
                    where
                        s.id = p_substance_id;

                end if;

            end if;

         -- Should we do SUBID Lock-In expected by Martin, and needed for DKMA?
         -- It means coding will never dynamically update to track changes in the Product Dictionary
            if
                k_set_child_substance_subid_or
                and ( v_sub_name_override is null )
            then
         
            -- Update the ICSR, set the fixed SUBID (but which Source?)
                log_debug('CODE_ICSR_PRPD_SUB',
                          'Lock-In: Updating ICSR Parent Past Drug Substance with HALO_CODE for target Substance ID: '
                          || to_char(v_target_sub_id)
                          || '...');
                update gom_e2br3_d_10_8_r_substance s
                set
                    s.subid_target_override = mpd_lookups.get_sub_code(p_sub_id => v_target_sub_id)
                where
                    s.id = p_substance_id;

            end if;

        end if;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

        log_debug('CODE_ICSR_PRPD_SUB', 'END p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PRPD_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_prpd_sub;

   -- WRAPPER: Code a specified ICSR Substance (look up report date)
    procedure code_icsr_prpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    ) is

      -- Input for Report
        v_report_date map_reported_term.first_reported%type;
    begin
        log_debug('CODE_ICSR_PRPD_SUB', 'BEGIN Fetching Reported Date (C.1.2) for map from case, p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

      -- Get the Reported Date of the ICSR
        begin
            select
                c_1_2
            into v_report_date
            from
                gom_e2br3_c sr
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

        exception
            when others then
                null;
        end;

      -- Delegate
        code_icsr_prpd_sub(
            p_master_id    => p_master_id,
            p_revision     => p_revision,
            p_drug_id      => p_drug_id,
            p_substance_id => p_substance_id,
            p_report_date  => v_report_date
        );

        log_debug('CODE_ICSR_PRPD_SUB', 'END Fetching Reported Date (C.1.2) for map from case, p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', p_Substance_ID='
                                        || p_substance_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PRPD_SUB',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_prpd_sub;

   -- *** DRUG CODING ***

    procedure lower_coding (
        p_map_reported_drug_id in number
    ) is
        v_count number;
    begin
        log_debug('LOWER_CODING', 'BEGIN Stage V: Lower the level of coding to a specific Medicinal Product if there is currently only 1 match, p_Map_Reported_Drug_ID="'
                                  || p_map_reported_drug_id
                                  || '"...');

      -- Lower the level of coding to a specific Medicinal Product if there is currently only 1 match
        merge into map_reported_term tgt
        using (
            select /*+ ORDERED */
                m.map_reported_term_id,
                max(pi2.mpd_pi_id) mpd_pi_id
            from
                     map_reported_term m
                join mpd_pi              pi on ( ( m.mpd_pi_id = pi.mpd_pi_id )
                                    and ( pi.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk_pi_tt on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk_pi_tt.lk_mpd_term_type_id
                join mpd_pi_link_mp      l on m.mpd_pi_id = l.mpd_pi_id
                join mpd_mp              mp on ( l.mpd_mp_id = mp.mpd_mp_id )
                join gom_process_master  gpm on ( ( mp.master_id = gpm.master_id )
                                                 and ( mp.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi              pi2 on ( ( mp.mpd_pi_id = pi2.mpd_pi_id )
                                     and ( pi2.nullified_date is null ) )
                left join vw_lk_mpd_term_type lk_pi2_tt on nvl(pi2.term_type_id, mpd_lookups.k_tt_unknown_id) = lk_pi2_tt.lk_mpd_term_type_id
            where
                    m.map_reported_term_id = p_map_reported_drug_id   -- Single
                and pi.name_variation_type_id < mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id  -- Not already coded to the specific Product level
                and pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id   -- Jump to Specific MP
         --AND    NVL(PI2.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                and nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id) = nvl(pi2.product_type_id, mpd_pi_sp.k_product_type_medicine_id
                )   -- Same Product Type
                and nvl(pi.owner_org_id, mpd_pi_sp.k_default_owner_id) = nvl(pi2.owner_org_id, mpd_pi_sp.k_default_owner_id)   -- Same Owner
                and nvl(lk_pi_tt.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) = nvl(lk_pi2_tt.lk_mpd_term_type_coding_scope
                , mpd_lookups.k_tt_standard_id)   -- Same Coding Scope (Term Type) 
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
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('LOWER_CODING', 'END Stage V: Lower the level of coding to a specific Medicinal Product if there is currently only 1 match, p_Map_Reported_Drug_ID="'
                                 || p_map_reported_drug_id
                                 || '"...   '
                                 || v_count
                                 || ' maps lowered!');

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

    function lower_coding_whodd (
        p_drug_code        in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is

        v_input_drug_code  varchar2(4000 char) := upper(trim(p_drug_code));
        v_result_drug_code varchar2(4000 char);
    begin
        log_debug('LOWER_CODING_WHODD', 'BEGIN Lower the level of coding in WHODD (for Code '
                                        || p_drug_code
                                        || ')...');

      -- Lower coding
        if v_input_drug_code is not null then
            begin
                select
                    src.drug_code_l5
                into v_result_drug_code
                from
                    (
               -- Get the 1st/Generic result per Moiety (DRUG_RECORD_NUM)
                        select
                            mp.*,
                            row_number()
                            over(partition by drug_record_num
                                 order by
                                     seq_num1,
                                     seq_num2,
                                     seq_num3,
                                     seq_num4,
                                     decode(generic, 'Y', 1, 0) desc
                            ) as rn
                        from
                            whodd_c_med_prod mp
                        where
                            mp.drug_code_l5 like v_input_drug_code || '%'
                            and mp.whodd_c_version_id = p_whodd_version_id
                    ) src
                where
                    src.rn = 1;

                if v_result_drug_code <> v_input_drug_code then
                    log_debug('LOWER_CODING_WHODD', 'Successfully lowered Drug Code ('
                                                    || p_drug_code
                                                    || ') to new Drug Code ('
                                                    || v_result_drug_code
                                                    || ').');

                end if;

            exception
                when no_data_found then
                    null;
                when too_many_rows then
                    null;
                when others then
                    log_error('LOWER_CODING_WHODD',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

        end if;

        log_info('LOWER_CODING_WHODD', 'Lower the level of coding in WHODD (for Code '
                                       || p_drug_code
                                       || ')...   ...done!');
        return nvl(v_result_drug_code, v_input_drug_code);
    exception
        when others then
         -- Log Error
            log_error('LOWER_CODING_WHODD',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end lower_coding_whodd;

   -- Also called by TBR in App GUI
    procedure code_map_reported_term (
        p_map_reported_drug_id in number
    ) is
      
      -- Configuration switches
        v_coding_icsr_drug_direct_using_eu_name_part_fields boolean;
        v_coding_icsr_drug_use_reported_name_cn             boolean;
        v_coding_icsr_drug_substitute_misspellings          boolean;
        v_coding_icsr_drug_via_misspelling_str_phf          boolean;
        v_coding_icsr_drug_via_misspelling_str              boolean;
        v_coding_icsr_drug_via_misspelling_phf              boolean;
        v_coding_icsr_drug_use_scientific_product           boolean;
        v_coding_icsr_drug_use_auth_num                     boolean;

      -- Session/Report fields
        v_report_org_id                                     number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 
        v_report_user_id                                    varchar2(200 char) := sys_context('APEX$SESSION', 'APP_USER');       --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User ID

      -- Input for Report
        v_first_reported_date                               map_reported_term.first_reported%type;
        v_report_type                                       number;
        v_coding_scope                                      number;

      -- Input (map table) fields for Product
        v_mpid_code                                         map_reported_term.reported_mpid%type;
        v_phpid_code                                        map_reported_term.reported_phpid%type;
        v_drug_name                                         map_reported_term.reported_drug_name%type;
        v_auth_num                                          map_reported_term.reported_auth_num%type;
        v_auth_country                                      map_reported_term.reported_auth_country%type;
        v_company                                           map_reported_term.reported_company%type;
        v_mig_coded_level                                   map_reported_term.mig_coded_level%type;
        v_mig_coded_code                                    map_reported_term.mig_coded_code%type;

      -- Inputs for Product - HLP-4458: New EU extension fields
        v_drug_name_local                                   map_reported_term.reported_drug_name_cn%type;
        v_invented_name                                     map_reported_term.invented_name%type;
        v_scientific_name                                   map_reported_term.scientific_name%type;
        v_trademark_name                                    map_reported_term.trademark_name%type;
        v_strength_name                                     map_reported_term.strength_name%type;
        v_pharm_form_name                                   map_reported_term.pharm_form_name%type;

      -- Flags/temporary - HLP-4222: Hybrid Misspellings for DKMA desperation
        v_drug_name_tmp                                     map_reported_term.reported_drug_name%type;
        v_drug_name_tmp_proper                              map_reported_term.reported_drug_name%type;

      -- Inputs for Product, resolved by Misspelling - HLP-4222: Hybrid Misspellings for DKMA desperation
        v_drug_name_proper                                  map_reported_term.reported_drug_name%type;
        v_drug_name_cn_proper                               map_reported_term.reported_drug_name_cn%type;
        v_invented_name_proper                              map_reported_term.invented_name%type;
        v_scientific_name_proper                            map_reported_term.scientific_name%type;
        v_trademark_name_proper                             map_reported_term.trademark_name%type;
        v_strength_name_proper                              map_reported_term.strength_name%type;
        v_pharm_form_name_proper                            map_reported_term.pharm_form_name%type;

      -- From Scientific Code
        v_sci_code                                          map_reported_term.scientific_code%type;
        v_sci_code_str                                      map_reported_term.scientific_code%type;
        v_sci_code_phf                                      map_reported_term.scientific_code%type;
        v_sci_code_phf_code_only                            map_reported_term.scientific_code%type;
        v_sci_code_ing                                      map_reported_term.scientific_code%type;
        v_str_part                                          varchar2(4000 char);
        v_phf_part                                          varchar2(4000 char);

      -- Fuzzy searching
        v_top_suggestion_pix                                number;
        v_top_suggestion_halo_code                          varchar2(60 char);
        v_top_suggestion                                    varchar2(4000 char);
        v_top_suggestion_confidence                         number;

      -- Result fields
        v_coded_stage                                       number := null;
        v_result_pix                                        number := null;
        v_result_halo_code                                  varchar2(60 char);
    begin
        log_debug('CODE_MAP_REPORTED_TERM', 'BEGIN p_Map_Reported_Drug_ID=' || p_map_reported_drug_id);
        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Load Config
        v_coding_icsr_drug_direct_using_eu_name_part_fields := get_coding_preference(p_key => k_coding_icsr_drug_direct_using_eu_name_part_fields
        );
        v_coding_icsr_drug_use_reported_name_cn := get_coding_preference(p_key => k_coding_icsr_drug_use_reported_name_cn);
        v_coding_icsr_drug_substitute_misspellings := get_coding_preference(p_key => k_coding_icsr_drug_substitute_misspellings);
        v_coding_icsr_drug_via_misspelling_str_phf := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_str_phf);
        v_coding_icsr_drug_via_misspelling_str := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_str);
        v_coding_icsr_drug_via_misspelling_phf := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_phf);
        v_coding_icsr_drug_use_scientific_product := get_coding_preference(p_key => k_coding_icsr_drug_use_scientific_product);
        v_coding_icsr_drug_use_auth_num := get_coding_preference(p_key => k_coding_icsr_drug_use_auth_num);

      -- Initial fetch

      -- Get the Drug input terms
        select
            m.reported_mpid,
            m.reported_phpid,
            m.reported_drug_name,
            m.reported_drug_name_cn,
            m.invented_name,
            m.scientific_name,
            m.trademark_name,
            m.strength_name,
            m.pharm_form_name,   -- HLP-4458: New EU extension fields
            m.reported_auth_num,
            m.reported_auth_country,
            m.reported_company,
            m.scientific_code,
            m.mig_coded_level,
            m.mig_coded_code,
            m.first_reported,
            nvl(m.reported_prd_type_id, mpd_lookups.k_at_authorised_id) reported_prd_type_id
        into
            v_mpid_code,
            v_phpid_code,
            v_drug_name,
            v_drug_name_local,
            v_invented_name,
            v_scientific_name,
            v_trademark_name,
            v_strength_name,
            v_pharm_form_name,   -- HLP-4458: New EU extension fields
            v_auth_num,
            v_auth_country,
            v_company,
            v_sci_code,
            v_mig_coded_level,
            v_mig_coded_code,
            v_first_reported_date,
            v_report_type
        from
            map_reported_term m
        where
            m.map_reported_term_id = p_map_reported_drug_id;

      -- Convert Report Type to Coding Scope
        v_coding_scope := get_coding_scope(p_report_type => v_report_type);

      -- Use Reported Name CN?
        if
            ( v_drug_name is not null )
            and ( v_drug_name_local is not null )
            and ( not v_coding_icsr_drug_use_reported_name_cn )
        then
            v_drug_name_local := null;
        end if;

      -- Decompose Scientific Code
        v_sci_code := rtrim(v_sci_code, ';')
                      || ';';                                  -- Ensure it ends in a ;
        v_sci_code_ing := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_ing),
            ';'
        );   -- Just the Ings  -- HLP-7411: Get the sub-code more accurately
        v_sci_code_str := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_str),
            ';'
        );   -- Just the Str   -- HLP-7411: Get the sub-code more accurately
        v_sci_code_phf := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_phf),
            ';'
        );   -- Just the PhF   -- HLP-7411: Get the sub-code more accurately
        v_sci_code_phf_code_only := rtrim(
            regexp_substr(v_sci_code_phf, k_re_sci_code_phf_code_only),
            ';'
        );   -- Just the PhF code
        if v_sci_code = ';' then
            v_sci_code := null;
        end if;
        begin
            v_str_part := rtrim(regexp_replace(
                regexp_replace(v_sci_code_str, '[STR=\(\)]', null),
                '[\|;]',
                ' '
            ));
        exception
            when others then
                null;
        end;   -- Get Strength descriptor from Scientific Product (our derived one, NOT the new extension field!)
        begin
            v_phf_part := mpd_lookups.get_phf_name_by_code(v_sci_code_phf_code_only);
        exception
            when others then
                null;
        end;   -- Get Pharm Form name from Scientific Product (our derived one, NOT the new extension field!)   -- HLP-7411: Get the sub-code more accurately

        log_debug('CODE_MAP_REPORTED_TERM', 'BEGIN p_Map_Reported_Drug_ID='
                                            || p_map_reported_drug_id
                                            || ', v_MPID_CODE='
                                            || v_mpid_code
                                            || ', v_PhPID_CODE='
                                            || v_phpid_code
                                            || ', v_Drug_Name='
                                            || v_drug_name
                                            || ', v_Drug_Name_Local='
                                            || v_drug_name_local
                                            || ', v_Invented_Name='
                                            || v_invented_name
                                            || ', v_Scientific_Name='
                                            || v_scientific_name
                                            || ', v_Trademark_Name='
                                            || v_trademark_name
                                            || ', v_Strength_Name='
                                            || v_strength_name
                                            || ', v_Pharm_Form_Name='
                                            || v_pharm_form_name
                                            || ', v_Auth_Num='
                                            || v_auth_num
                                            || ', v_Auth_Country='
                                            || v_auth_country
                                            || ', v_Company='
                                            || v_company
                                            || ', v_Sci_Code='
                                            || v_sci_code
                                            || ', v_Sci_Code_ING='
                                            || v_sci_code_ing
                                            || ', v_Sci_Code_STR='
                                            || v_sci_code_str
                                            || ', v_Sci_Code_PHF='
                                            || v_sci_code_phf
                                            || ', v_str_part='
                                            || v_str_part
                                            || ', v_phf_part='
                                            || v_phf_part
                                            || ', v_Mig_Coded_Level='
                                            || v_mig_coded_level
                                            || ', v_Mig_Coded_Code='
                                            || v_mig_coded_code
                                            || ', v_First_Reported_Date='
                                            || v_first_reported_date
                                            || ', v_Report_Type='
                                            || v_report_type);

      -- ****************************** STAGE 0:  Manual coding to specific PI ******************************
        if nvl(v_drug_name, v_drug_name_local) is not null then
            v_drug_name_tmp := regexp_substr(
                nvl(v_drug_name, v_drug_name_local),
                '\(SPECIFIC.*([A-Z][A-Z][A-Z]\d+)\)',
                1,
                1,
                null,
                1
            );

            if v_drug_name_tmp is not null then
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #0.1/10:  Trying to code directly to Manually specified ("'
                          || nvl(v_drug_name, v_drug_name_local)
                          || '") HALO_CODE='
                          || v_drug_name_tmp);

                begin
               -- Check for Halo Code directly
               -- Need to join on MP + PI to verify current and not suppressed
                    select /*+ ORDERED */
                        mpd_pi_id,
                        0.1 coded_stage
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        mpd_pi              pi
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            pi.halo_code = v_drug_name_tmp   -- Go directly to PI with the given HALO_CODE
                        and nvl(pi.suppress_coding_flag, 0) = 0
                        and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                        and pi.nullified_date is null;

                exception
                    when others then
                  -- If there are multiple matches, ignore the PhPID and revert to normal coding steps below.
                        null;
                end;

            end if;

        end if;

      -- ****************************** STAGE 1:  PhPID ******************************

      -- If an PhPID Code is in the case...
        if ( v_phpid_code is not null ) then

         -- Stage 1.1: If a PhPID is specified in G.k.2.1.2, link to specific PI record by HALO_CODE directly.  Stop.
            if ( v_result_pix is null ) then
                log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #1.1/10:  Trying to code directly to Halo Code v_PhPID_CODE=' || v_phpid_code
                );
                begin
               -- Check for Halo Code PP directly
               -- Need to join on MP + PI to verify current and not suppressed
                    select /*+ ORDERED */
                        mpd_pi_id,
                        1.1 coded_stage
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        mpd_pi              pi
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            pi.halo_code = v_phpid_code   -- Go directly to PI with the given HALO_CODE
                        and nvl(pi.suppress_coding_flag, 0) = 0
                        and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                        and pi.nullified_date is null;

                exception
                    when others then
                  -- If there are multiple matches, ignore the PhPID and revert to normal coding steps below.
                        null;
                end;

            end if;

         -- Stage 1.2: If a PhPID is specified in G.k.2.1.2, link to specific public PhPID record via HALO_CODE.  Stop.
            if
                ( v_result_pix is null )
                and not regexp_like(v_phpid_code, '(PRD|SIG|PGR|PHP|SUB|PIX)[0-9]+')
            then
                log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #1.2/10:  Trying to code directly to public PhPID v_PhPID_CODE=' || v_phpid_code
                );
                begin
               -- Check public PhPID codes
               -- Need to join on MP + PI to verify current and not suppressed
                    select
                        src.mpd_pi_id,
                        1.2 coded_stage
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select /*+ ORDERED */
                                pi.mpd_pi_id
                            from
                                     mpd_mp_pp_phpid phpid
                                join mpd_mp_pp           pp on phpid.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                join mpd_mp              mp on pp.mpd_mp_id = mp.mpd_mp_id
                                join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                    and ( mp.revision = gpm_mp.revision )
                                                                    and ( gpm_mp.current_revision = 1 )
                                                                    and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                                join mpd_pi              pi on ( ( pp.mpd_pi_id = pi.mpd_pi_id )
                                                    and ( pi.nullified_date is null ) )   -- Special case:  The Pharmaceutical Products exist in the PI with their PHP codes.  Jump straight from PP to PI using direct link.
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                    upper(phpid.public_phpid) = v_phpid_code   -- Go to PHPIDs with the given code
                  --AND    NVL(MP.AUTH_TYPE_ID, MPD_LOOKUPS.k_AT_AUTHORISED_ID) >= v_Report_Type
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                                and nvl(mp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                mp.mpd_mp_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;

            end if;

        end if;

      -- ****************************** STAGE 2:  MPID ******************************

      -- If an MPID Code is in the case...
        if ( v_mpid_code is not null ) then

         -- Stage 2.1: If a MPID is specified in G.k.2.1.1, link to specific PI record via HALO_CODE.  Stop.   
            if ( v_result_pix is null ) then
         
            -- Get The PP + MP this refers to
                log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #2.1/10:  Trying to code directly to Halo Code (not PRD*) v_MPID_CODE=' || v_mpid_code
                );
                begin
               -- Check for Halo Code MP directly
               -- Need to join on MP + PI to verify current and not suppressed
                    select /*+ ORDERED */
                        mpd_pi_id,
                        2.1 coded_stage
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        mpd_pi              pi
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            pi.halo_code = v_mpid_code   -- Go to PI with the given HALO_CODE
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                        and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                        and nvl(pi.suppress_coding_flag, 0) = 0
                        and pi.nullified_date is null;

                exception
                    when others then
                        null;
                end;

            end if;

         -- Stage 2.2: If a MPID is specified in G.k.2.1.1, link to specific PI record.  Stop.
            if
                ( v_result_pix is null )
                and ( v_mpid_code not like 'PRD%' )
                and ( v_mpid_code not like 'PIX%' )
                and ( v_mpid_code not like 'PHP%' )
            then
            -- Get The MP by a public MPID
                log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #2.2/10:  Trying to code directly to public MPID v_MPID_CODE=' || v_mpid_code
                );
                begin
               -- Check public MPID codes
               -- Need to join on MP + PI to verify current and not suppressed
                    select
                        src.mpd_pi_id,
                        2.2 coded_stage
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select /*+ ORDERED */
                                pi.mpd_pi_id
                            from
                                     mpd_mp_mpid mpid
                                join mpd_mp              mp on mpid.mpd_mp_id = mp.mpd_mp_id
                                join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                    and ( mp.revision = gpm_mp.revision )
                                                                    and ( gpm_mp.current_revision = 1 )
                                                                    and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                                join mpd_pi              pi on ( ( mp.mpd_pi_id = pi.mpd_pi_id )
                                                    and ( pi.nullified_date is null ) )   -- Special case:  The Medicinal Products exist in the PI with their PRD codes.  Jump straight from MP to PI using direct link.
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                    upper(mpid.public_mpid) = v_mpid_code   -- Go to MPIDs with the given code
                  --AND    NVL(MP.AUTH_TYPE_ID, MPD_LOOKUPS.k_AT_AUTHORISED_ID) >= v_Report_Type
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                                and nvl(mp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                mp.mpd_mp_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;

            end if;

        end if;

      
      -- ****************************** STAGE 3:  MIGRATED CODING ******************************

      -- Stage 3: CODING MIGRATION

      -- Stage 3.11: CODING MIGRATION BY CODE + LEVEL='S' (SUBSTANCE code) to MPD_SUBSTANCE.SENDER_LOCAL_CODE
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'S' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.11/10:  Migration Coding, trying to find Substance with matching v_Mig_Coded_Code='
                                                || v_mig_coded_code
                                                || ' at Substance level...');
            begin
                select
                    mpd_pi_id,
                    3.11
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_substance s
                            join mpd_pi              pi on ( ( s.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(s.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                            and pi.name_variation_type_id in ( mpd_pi_sp.k_pi_nvt_spn_sub_id, mpd_pi_sp.k_pi_nvt_spn_sub_var_id )   -- ProHalo constants
                            and s.nullified_date is null
                            and s.replaced_date is null
                            and nvl(s.term_type_id, mpd_lookups.k_tt_standard_id) >= v_report_type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(s.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            s.mpd_substance_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.12: CODING MIGRATION BY CODE + LEVEL='S' (SUBSTANCE code) to MPD_SUBSTANCE_NAME.SENDER_LOCAL_CODE
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'S' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.12/10:  Migration Coding, trying to find Substance with matching v_Mig_Coded_Code='
                                                || v_mig_coded_code
                                                || ' at Substance Name level...');
            begin
                select
                    mpd_pi_id,
                    3.12
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_substance_name sn
                            join mpd_substance       s on sn.mpd_substance_id = s.mpd_substance_id
                            join mpd_pi              pi on ( ( s.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(sn.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                            and pi.name_variation_type_id in ( mpd_pi_sp.k_pi_nvt_spn_sub_id, mpd_pi_sp.k_pi_nvt_spn_sub_var_id )   -- ProHalo constants
                            and s.nullified_date is null
                            and s.replaced_date is null
               --AND    NVL(S.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(s.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            s.mpd_substance_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.21: CODING MIGRATION BY CODE + LEVEL='P' (PRODUCT code) to MPD_MP.SENDER_LOCAL_CODE
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'P' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.21/10:  Migration Coding, trying to find Product with matching v_Mig_Coded_Code=' || v_mig_coded_code
            );
            begin
                select
                    mpd_pi_id,
                    3.2
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_mp mp
                            join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(mp.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                            and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
               --AND    NVL(MP.AUTH_TYPE_ID, MPD_PI_SP.k_AT_AUTHORISED_ID) >= v_Report_Type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_PI_SP.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(mp.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            mp.mpd_mp_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.22: CODING MIGRATION BY CODE + LEVEL='P' (PRODUCT code) to MPD_MP_NAME.SENDER_LOCAL_CODE
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'P' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.22/10:  Migration Coding, trying to find Product with matching v_Mig_Coded_Code=' || v_mig_coded_code
            );
            begin
                select
                    mpd_pi_id,
                    3.2
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_mp_name mpn
                            join mpd_mp              mp on mpn.mpd_mp_id = mp.mpd_mp_id
                            join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( mp.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(mpn.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                            and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
               --AND    NVL(MP.AUTH_TYPE_ID, MPD_PI_SP.k_AT_AUTHORISED_ID) >= v_Report_Type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_PI_SP.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(mp.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            mp.mpd_mp_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.3: CODING MIGRATION BY CODE + LEVEL='B' (MP GROUP / FAMILY / PBG code)
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'B' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.3/10:  Migration Coding, trying to find Product Group with matching v_Mig_Coded_Code=' || v_mig_coded_code
            );
            begin
                select
                    mpd_pi_id,
                    3.3
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_mp_group g
                            join gom_process_master  gpm_g on ( ( g.master_id = gpm_g.master_id )
                                                               and ( g.revision = gpm_g.revision )
                                                               and ( gpm_g.current_revision = 1 )
                                                               and ( nvl(gpm_g.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( g.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(g.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                            and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_grp_pgr_id   -- ProHalo constants
               --AND    NVL(PI.TERM_TYPE_ID, MPD_PI_SP.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(g.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            g.mpd_mp_group_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.4: CODING MIGRATION BY CODE + LEVEL='N' (SCI ING GROUP / NPCG code)
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'N' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.4/10:  Migration Coding, trying to find Sci. Ing. Group with matching v_Mig_Coded_Code=' || v_mig_coded_code
            );
            begin
                select
                    mpd_pi_id,
                    3.4
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                                 mpd_sci_ing_grp g
                            join gom_process_master  gpm_g on ( ( g.master_id = gpm_g.master_id )
                                                               and ( g.revision = gpm_g.revision )
                                                               and ( gpm_g.current_revision = 1 )
                                                               and ( nvl(gpm_g.master_deactivated, 0) = 0 ) )
                            join mpd_pi              pi on ( ( g.halo_code = pi.halo_code )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                regexp_substr(g.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                              1) = v_mig_coded_code   -- Ignore version suffix
               --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
               --AND    NVL(PI.TERM_TYPE_ID, MPD_PI_SP.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(g.suppress_coding_flag, 0) = 0
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            g.mpd_sci_ing_grp_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.5: CODING MIGRATION BY CODE + LEVEL='U' (UNSPECIFIC term code)
        if
            ( v_drug_name is not null )
            and ( v_result_pix is null )
            and ( v_mig_coded_level = 'U' )
            and ( v_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.5/10:  Migration Coding, trying to find Unspecific Term with matching v_Mig_Coded_Code=' || v_mig_coded_code
            );
            begin
                select
                    mpd_pi_id,
                    3.5
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select
                            pi.mpd_pi_id
                        from
                            mpd_pi              pi
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where  --NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) AND   -- HLP-11314
                            pi.nullified_date is null   -- HLP-11314
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and exists (
                                select
                                    1
                                from
                                    mpd_pi_inspecific_term i
                                where
                                        i.inspecific_term = pi.product_name_variation_display
                                    and i.nullified_date is null
                                    and nvl(i.suppress_coding_flag, 0) = 0
                                    and regexp_substr(i.sender_local_code, '^([[:alnum:]]+)(:|$)', 1, 1, 'i',
                                                      1) = v_mig_coded_code   -- Ignore version suffix
                            )
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            pi.mpd_pi_id
                    );

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 3.6: CODING MIGRATION BY NAME + LEVEL
        if
            ( v_result_pix is null )
            and ( v_drug_name is not null )
            and ( v_mig_coded_level is not null )
        then
         -- Level Present - try with Term + Level
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #3.6/10:  Migration Coding, trying to find PNV with matching term v_DRUG_NAME=' || v_drug_name
            );
            begin
                select
                    mpd_pi_id,
                    3.6
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
               -- Question: Should this have UPPER on PRODUCT_NAME_VARIATION_DISPLAY as v_DRUG_NAME comes from map_reported_term where this is uppercased? Other queries use NVL as well why not here? 
               -- DL: TODO: REVIEW
                        select
                            mpd_pi_id
                        from
                            mpd_pi              pi
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                pi.product_name_variation_display = v_drug_name   -- Migrated term
                            and decode(pi.name_variation_type_id, mpd_pi_sp.k_pi_nvt_unknown_id, 'U', mpd_pi_sp.k_pi_nvt_unspecific_id
                            , 'U',
                                       mpd_pi_sp.k_pi_nvt_sp_substance_group_id, 'S', mpd_pi_sp.k_pi_nvt_spn_sub_id, 'S', mpd_pi_sp.k_pi_nvt_spn_sub_syn_id
                                       ,
                                       'S', mpd_pi_sp.k_pi_nvt_spn_sub_var_id, 'S', mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id, 'S',
                                       mpd_pi_sp.k_pi_nvt_spn_sig_id, 'N',   -- NPCG
                                        mpd_pi_sp.k_pi_nvt_grp_pgr_id, 'B',  -- PBG
                                        mpd_pi_sp.k_pi_nvt_spn_usr_id,
                                       null, 'P'   --  Treat all other levels as 'Product'   -- ProHalo constants
                                       ) = v_mig_coded_level   -- Migrated level
                            and pi.nullified_date is null
               --AND NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                            and lk.lk_mpd_term_type_coding_scope >= v_coding_scope
                            and nvl(pi.suppress_coding_flag, 0) = 0
               --AND NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
                        order by
                            nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                            pi.name_variation_type_id desc,
                            nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                            length(pi.product_name_variation_display) desc,
                            pi.mpd_pi_id
                    ) src;

            exception
                when others then
                    null;
            end;

        end if;

      -- ****************************** MAIN CODING PASS 1/4 - DIRECT MP LOOKUP USING DRUG NAME + NEW EU FIELDS - HLP-4458: New EU extension fields ******************************
        if v_coding_icsr_drug_direct_using_eu_name_part_fields then

         -- ===================== Specific MP via Presentation Name + Strength + Pharm Form =====================

         -- ****************************** STAGE 4:  DIRECT MEDICINAL PRODUCT LOOKUP ******************************

         -- Stage 4.11: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_strength_name, v_str_part) is not null )
                and ( nvl(v_pharm_form_name, v_phf_part) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.11/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + Strength='
                          || nvl(v_strength_name, v_str_part)
                          || ' + PharmForm='
                          || nvl(v_pharm_form_name, v_phf_part));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),        -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,                 -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,                   -- HLP-4458: New EU extension field
                    p_strength_part       => nvl(v_strength_name, v_str_part),       -- HLP-4458: New EU extension field FIRST
                    p_pharm_form_part     => nvl(v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension field FIRST
                    p_scientific_name     => v_scientific_name,                    -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.11;
                end if;
            end if;

         -- Stage 4.12: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength and Pharm Form.  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_str_part, v_strength_name) is not null )
                and ( nvl(v_phf_part, v_pharm_form_name) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.12/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + Strength='
                          || nvl(v_str_part, v_strength_name)
                          || ' + PharmForm='
                          || nvl(v_phf_part, v_pharm_form_name));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),        -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,                 -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,                   -- HLP-4458: New EU extension field
                    p_strength_part       => nvl(v_str_part, v_strength_name),       -- HLP-4458: New EU extension field SECOND
                    p_pharm_form_part     => nvl(v_phf_part, v_pharm_form_name),   -- HLP-4458: New EU extension field SECOND
                    p_scientific_name     => v_scientific_name,                    -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.12;
                end if;
            end if;

         -- ===================== Specific MP via Presentation Name + Strength =====================

         -- Stage 4.21: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength. - N.B. (new dedicated EU fields for DKMA).  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_strength_name, v_str_part) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.21/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + Strength='
                          || nvl(v_strength_name, v_str_part));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),    -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,             -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,               -- HLP-4458: New EU extension field
                    p_strength_part       => nvl(v_strength_name, v_str_part),   -- HLP-4458: New EU extension field FIRST
                    p_pharm_form_part     => null,                             -- HLP-4458: New EU extension field FIRST
                    p_scientific_name     => v_scientific_name,                -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.21;
                end if;
            end if;

         -- Stage 4.22: If a Drug name is given in G.k.2.2, link it to the PI record via a with Strength.  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_str_part, v_strength_name) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.22/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + Strength='
                          || nvl(v_str_part, v_strength_name));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),    -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,             -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,               -- HLP-4458: New EU extension field
                    p_strength_part       => nvl(v_str_part, v_strength_name),   -- HLP-4458: New EU extension field SECOND
                    p_pharm_form_part     => null,                             -- HLP-4458: New EU extension field SECOND
                    p_scientific_name     => v_scientific_name,                -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.22;
                end if;
            end if;

         -- ===================== Specific MP via Presentation Name + Pharm Form =====================

         -- Stage 4.31: If a Drug name is given in G.k.2.2, link it to the PI record via a with Pharm Form. - N.B. (new dedicated EU fields for DKMA).  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_pharm_form_name, v_phf_part) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.31/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + PharmForm='
                          || nvl(v_pharm_form_name, v_phf_part));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),        -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,                 -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,                   -- HLP-4458: New EU extension field
                    p_strength_part       => null,                                   -- HLP-4458: New EU extension field FIRST
                    p_pharm_form_part     => nvl(v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension field FIRST
                    p_scientific_name     => v_scientific_name,                    -- HLP-4458: New EU extension field extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.31;
                end if;
            end if;

         -- Stage 4.32: If a Drug name is given in G.k.2.2, link it to the PI record via a with Pharm Form.  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
                and ( nvl(v_phf_part, v_pharm_form_name) is not null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.32/10:  Trying to code Drug by Name v_Drug_Name='
                          || nvl(v_drug_name, v_drug_name_local)
                          || ' + PharmForm='
                          || nvl(v_phf_part, v_pharm_form_name));

                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),        -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,                 -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,                   -- HLP-4458: New EU extension field
                    p_strength_part       => null,                                   -- HLP-4458: New EU extension field SECOND
                    p_pharm_form_part     => nvl(v_phf_part, v_pharm_form_name),   -- HLP-4458: New EU extension field SECOND
                    p_scientific_name     => v_scientific_name,                    -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.32;
                end if;
            end if;

         -- ===================== Specific MP via Presentation Name only =====================

         -- Stage 4.4: If a Drug name is given in G.k.2.2, link it to the PI record.  Stop.
            if
                ( nvl(v_drug_name, v_drug_name_local) is not null )
                and ( v_result_pix is null )
            then

            -- Get PI this refers to
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #4.4/10:  Trying to code Drug by Name v_Drug_Name=' || nvl(v_drug_name, v_drug_name_local));
                v_result_pix := get_mp_by_name(
                    p_product_name        => nvl(v_drug_name, v_drug_name_local),   -- HLP-4458: New EU extension field SECOND (CN)
                    p_trademark_name_part => v_trademark_name,            -- HLP-4458: New EU extension field
                    p_invented_name_part  => v_invented_name,              -- HLP-4458: New EU extension field
                    p_strength_part       => null,
                    p_pharm_form_part     => null,
                    p_scientific_name     => v_scientific_name,               -- HLP-4458: New EU extension field
               --p_Report_Type => v_Report_Type,
                    p_coding_scope        => v_coding_scope,
                    p_owner_org_id        => null,
                    p_exclude_suppressed  => 1
                );

                if v_result_pix is not null then
                    v_coded_stage := 4.4;
                end if;
            end if;

        end if;   -- MP Lookup using EU Extension fields

      -- ****************************** MAIN CODING PASS 2/4 - PI LOOKUP (using constructed Product Name Variation) ******************************

      -- ****************************** STAGE 5:  PRODUCT INDEX NAME VARIATION ******************************

      -- Iterate through each of the 2 existing + 2 new EU Drug Name fields (if enabled)
      -- If not using the new EU Drug Name fields, just iterate throough the existing 2 (Reported Drug + Reported Drug CN)
        for v_drug_name_iteration in 1..
            case v_coding_icsr_drug_direct_using_eu_name_part_fields
                when true then
                    4
                else
                    2
            end
        loop

         -- Select Drug Name to match for this iteration
            v_drug_name_tmp_proper := null;
            if v_coding_icsr_drug_direct_using_eu_name_part_fields then
            -- Use all 4 fields:  EU extension fields + Drug Name [CN] fields.
                v_drug_name_tmp :=
                    case v_drug_name_iteration
                        when 2 then
                            v_trademark_name   -- 2
                        when 3 then
                            v_invented_name    -- 3
                        when 4 then
                            v_drug_name_local     -- 4
                        else
                            v_drug_name               -- 1
                    end;

            else
            -- Use original Drug Name [CN] fields only
                v_drug_name_tmp :=
                    case v_drug_name_iteration
                        when 2 then
                            v_drug_name_local   -- 2
                        else
                            v_drug_name             -- 1
                    end;
            end if;

         -- If we have a Drug Name value to try
            if
                ( v_drug_name_tmp is not null )
                and ( v_result_pix is null )
            then
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #5:  Drug Name coding Iteration '
                          || to_char(v_drug_name_iteration)
                          || ', trying to code term: '
                          || v_drug_name_tmp);

            -- ===================== Name + Strength + Pharm Form =====================

            -- Stage 5.11: If a Drug name is given in G.k.2.2, link it to the PI record with Strength + Pharm Form - N.B. (new dedicated EU fields for DKMA).  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_strength_name, v_str_part) is not null )
                    and ( nvl(v_pharm_form_name, v_phf_part) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.11/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_strength_name, v_str_part)
                                          || ' '
                                          || nvl(v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension field FIRST
                  --p_Report_Type => v_Report_Type,
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.11;
                        exit;
                    end if;
                end if;
            
            -- Stage 5.12: If a Drug name is given in G.k.2.2, link it to the PI record with Strength + Pharm Form.  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_str_part, v_strength_name) is not null )
                    and ( nvl(v_phf_part, v_pharm_form_name) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.12/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_str_part, v_strength_name)
                                          || ' '
                                          || nvl(v_phf_part, v_pharm_form_name),   -- HLP-4458: New EU extension field SECOND
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.12;
                        exit;
                    end if;
                end if;

            -- ===================== Name + Strength =====================
            
            -- Stage 5.21: If a Drug name is given in G.k.2.2, link it to the PI record with Strength. - N.B. (new dedicated EU fields for DKMA).  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_strength_name, v_str_part) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.21/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_strength_name, v_str_part),   -- HLP-4458: New EU extension field FIRST
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.21;
                        exit;
                    end if;
                end if;

            -- Stage 5.22: If a Drug name is given in G.k.2.2, link it to the PI record with Strength.  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_str_part, v_strength_name) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.22/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_str_part, v_strength_name),   -- HLP-4458: New EU extension field SECOND
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.22;
                        exit;
                    end if;
                end if;

            -- ===================== Name + Pharm Form =====================

            -- Stage 5.31: If a Drug name is given in G.k.2.2, link it to the PI record with Pharm Form. - N.B. (new dedicated EU fields for DKMA).  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_pharm_form_name, v_phf_part) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.31/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension field FIRST
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.31;
                        exit;
                    end if;
                end if;

            -- Stage 5.32: If a Drug name is given in G.k.2.2, link it to the PI record with Pharm Form.  Stop.
                if
                    ( v_result_pix is null )
                    and ( nvl(v_phf_part, v_pharm_form_name) is not null )
                then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.32/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp
                                          || ' '
                                          || nvl(v_phf_part, v_pharm_form_name),   -- HLP-4458: New EU extension field SECOND
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.32;
                        exit;
                    end if;
                end if;

            -- ===================== Name only =====================

            -- Stage 5.4: If a Drug name is given in G.k.2.2, link it to the PI record (Name only).  Stop.
                if ( v_result_pix is null ) then

               -- Get PI this refers to
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #5.4/10:  Trying to code Drug by Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                    );
                    v_result_pix := get_pi_by_name(
                        p_product_name       => v_drug_name_tmp,
                        p_coding_scope       => v_coding_scope,
                        p_owner_org_id       => null,
                        p_exclude_suppressed => 1
                    );

                    if v_result_pix is not null then
                        v_coded_stage := 5.4;
                        exit;
                    end if;
                end if;

            end if;  -- The Drug Name field was NOT NULL
        end loop;  -- Trying for the 4 different Name fields

      -- ========================================== AGAIN WITH MISSPELLINGS (HLP-4222: Hybrid Misspellings for DKMA desperation) ==========================================
        if v_coding_icsr_drug_substitute_misspellings then

         -- ****************************** STAGE 6:  DIRECT MEDICINAL PRODUCT LOOKUP VIA MISSPELLING ******************************

         -- ****************************** MAIN CODING PASS 3/4 - DIRECT MP LOOKUP USING NEW EU FIELDS via Misspelling ******************************

         -- Only proceed if still uncoded
            if ( v_result_pix is null ) then

            -- Resolve via Misspelling from here onwards - get Propers...
                log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Drug Name coding via Misspelling, trying to code term: ' || v_drug_name
                );

            -- Resolve Drug Name (original field)
                if v_drug_name is not null then
                    v_drug_name_proper := get_misspelling(v_drug_name);
                    if v_drug_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Drug Name '
                                                            || v_drug_name
                                                            || ', is a misspelling of term: '
                                                            || v_drug_name_proper);
                    end if;

                else
                    v_drug_name_proper := null;
                end if;

            -- Resolve Drug Name CN - HLP-4458: New EU extension field
                if v_drug_name_local is not null then
                    v_drug_name_cn_proper := get_misspelling(v_drug_name_local);
                    if v_drug_name_cn_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Drug Name (CN) '
                                                            || v_drug_name_local
                                                            || ', is a misspelling of term: '
                                                            || v_drug_name_cn_proper);
                    end if;

                else
                    v_drug_name_cn_proper := null;
                end if;

            -- Resolve Trademark Name - HLP-4458: New EU extension field
                if v_trademark_name is not null then
                    v_trademark_name_proper := get_misspelling(v_trademark_name);
                    if v_trademark_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Trademark Name '
                                                            || v_trademark_name
                                                            || ', is a misspelling of term: '
                                                            || v_trademark_name_proper);
                    end if;

                else
                    v_trademark_name_proper := null;
                end if;

            -- Resolve Invented Name - HLP-4458: New EU extension field
                if v_invented_name is not null then
                    v_invented_name_proper := get_misspelling(v_invented_name);
                    if v_invented_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Invented Name '
                                                            || v_invented_name
                                                            || ', is a misspelling of term: '
                                                            || v_invented_name_proper);
                    end if;

                else
                    v_invented_name_proper := null;
                end if;

            -- Resolve Strength Part - HLP-4458: New EU extension field
                if v_strength_name is not null then
                    v_strength_name_proper := get_misspelling(v_strength_name);
                    if v_strength_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Strength Part '
                                                            || v_strength_name
                                                            || ', is a misspelling of term: '
                                                            || v_strength_name_proper);
                    end if;

                else
                    v_strength_name_proper := null;
                end if;

            -- Resolve Pharm Form Part - HLP-4458: New EU extension field
                if v_pharm_form_name is not null then
                    v_pharm_form_name_proper := get_misspelling(v_pharm_form_name);
                    if v_pharm_form_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Pharm Form Part '
                                                            || v_pharm_form_name
                                                            || ', is a misspelling of term: '
                                                            || v_pharm_form_name_proper);
                    end if;

                else
                    v_pharm_form_name_proper := null;
                end if;

            -- Resolve Scientific Part - HLP-4458: New EU extension field
                if v_scientific_name is not null then
                    v_scientific_name_proper := get_misspelling(v_scientific_name);
                    if v_scientific_name_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6: Scientific Part '
                                                            || v_scientific_name
                                                            || ', is a misspelling of term: '
                                                            || v_scientific_name_proper);
                    end if;

                else
                    v_scientific_name_proper := null;
                end if;

            -- Only proceed if something new came out of the Misspelling resolution (at least one Proper?)
                if not (
                    ( v_drug_name_proper is null )
                    and ( v_drug_name_cn_proper is null )
                    and ( v_trademark_name_proper is null )
                    and ( v_invented_name_proper is null )
                    and ( v_strength_name_proper is null )
                    and ( v_pharm_form_name_proper is null )
                    and ( v_scientific_name_proper is null )
                ) then

               -- ===================== Specific MP via Presentation Misspelling Name + Strength + Pharm Form =====================

               -- Stage 6.11: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength and Pharm Form. - N.B. (new dedicated EU fields first).  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_str_phf
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.11/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + Strength='
                                  || nvl(v_strength_name, v_str_part)
                                  || ' + PharmForm='
                                  || nvl(v_pharm_form_name, v_phf_part));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => nvl(
                                             nvl(v_strength_name_proper, v_strength_name),
                                             v_str_part
                                         ),                          -- HLP-4458: New EU extension field FIRST
                            p_pharm_form_part     => nvl(
                                             nvl(v_pharm_form_name_proper, v_pharm_form_name),
                                             v_phf_part
                                         ),                    -- HLP-4458: New EU extension field FIRST
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.11;
                        end if;
                    end if;

               -- Stage 6.12: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength and Pharm Form.  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_str_phf
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.12/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + Strength='
                                  || nvl(v_str_part, v_strength_name)
                                  || ' + PharmForm='
                                  || nvl(v_phf_part, v_pharm_form_name));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => nvl(v_str_part,
                                                   nvl(v_strength_name_proper, v_strength_name)),                          -- HLP-4458: New EU extension field SECOND
                            p_pharm_form_part     => nvl(v_phf_part,
                                                     nvl(v_pharm_form_name_proper, v_pharm_form_name)),                    -- HLP-4458: New EU extension field SECOND
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.12;
                        end if;
                    end if;

               -- ===================== Specific MP via Presentation Misspelling Name + Strength =====================

               -- Stage 6.21: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength. - N.B. (new dedicated EU fields first).  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_str
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.21/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + Strength='
                                  || nvl(v_strength_name, v_str_part));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => nvl(
                                             nvl(v_strength_name_proper, v_strength_name),
                                             v_str_part
                                         ),                          -- HLP-4458: New EU extension field FIRST
                            p_pharm_form_part     => null,
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.21;
                        end if;
                    end if;

               -- Stage 6.22: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength.  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_str
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.22/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + Strength='
                                  || nvl(v_str_part, v_strength_name));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => nvl(v_str_part,
                                                   nvl(v_strength_name_proper, v_strength_name)),                          -- HLP-4458: New EU extension field SECOND
                            p_pharm_form_part     => null,                                                                                 -- HLP-4458: New EU extension field SECOND
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.22;
                        end if;
                    end if;

               -- ===================== Specific MP via Presentation Misspelling Name + Pharm Form =====================

               -- Stage 6.31: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Pharm Form. - N.B. (new dedicated EU fields first).  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_phf
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.31/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + PharmForm='
                                  || nvl(v_pharm_form_name, v_phf_part));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => null,
                            p_pharm_form_part     => nvl(
                                             nvl(v_pharm_form_name_proper, v_pharm_form_name),
                                             v_phf_part
                                         ),                    -- HLP-4458: New EU extension field FIRST
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.31;
                        end if;
                    end if;

               -- Stage 6.32: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Pharm Form.  Stop.
                    if
                        v_coding_icsr_drug_via_misspelling_phf
                        and ( v_result_pix is null )
                    then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM',
                                  'Drug Stage #6.32/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp='
                                  || v_drug_name_tmp
                                  || ' + PharmForm='
                                  || nvl(v_phf_part, v_pharm_form_name));

                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => null,
                            p_pharm_form_part     => nvl(v_phf_part,
                                                     nvl(v_pharm_form_name_proper, v_pharm_form_name)),                    -- HLP-4458: New EU extension field SECOND
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.32;
                        end if;
                    end if;

               -- ===================== Specific MP via Presentation Misspelling Name only =====================

               -- Stage 6.4: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Pharm Form.  Stop.
                    if ( v_result_pix is null ) then

                  -- Get PI this refers to
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #6.4/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp=' || v_drug_name_tmp
                        );
                        v_result_pix := get_mp_by_name(
                            p_product_name        => nvl(
                                nvl(v_drug_name_proper, v_drug_name),
                                nvl(v_drug_name_cn_proper, v_drug_name_local)
                            ),   -- HLP-4458: New EU extension field SECOND (CN)
                            p_trademark_name_part => nvl(v_trademark_name_proper, v_trademark_name),                                   -- HLP-4458: New EU extension field
                            p_invented_name_part  => nvl(v_invented_name_proper, v_invented_name),                                      -- HLP-4458: New EU extension field
                            p_strength_part       => null,
                            p_pharm_form_part     => null,
                            p_scientific_name     => nvl(v_scientific_name_proper, v_scientific_name),                                     -- HLP-4458: New EU extension field
                            p_coding_scope        => v_report_type,
                            p_owner_org_id        => null,
                            p_exclude_suppressed  => 1
                        );

                        if v_result_pix is not null then
                            v_coded_stage := 6.4;
                        end if;
                    end if;

                end if;   -- Something new from Misspellings
            end if;   -- Already coded

         -- ****************************** MAIN CODING PASS 4/4 - PI LOOKUP (using constructed Product Name Variation via Misspelling) ******************************

         -- ****************************** STAGE 7:  PRODUCT INDEX NAME VARIATION VIA MISSPELLING ******************************

         -- Iterate through each of the 2 existing + 2 new EU Drug Name fields (if enabled)
         -- If not using the new EU Drug Name fields, just iterate throough the existing 2 (Reported Drug + Reported Drug CN)
            for v_drug_name_iteration in 1..
                case v_coding_icsr_drug_direct_using_eu_name_part_fields
                    when true then
                        4
                    else
                        2
                end
            loop

            -- Select Drug Name to match for this iteration
                v_drug_name_tmp_proper := null;
                if v_coding_icsr_drug_direct_using_eu_name_part_fields then
               -- Use all 4 fields:  EU extension fields + Drug Name [CN] fields.
                    v_drug_name_tmp :=
                        case v_drug_name_iteration
                            when 2 then
                                v_trademark_name   -- 2
                            when 3 then
                                v_invented_name    -- 3
                            when 4 then
                                v_drug_name_local     -- 4
                            else
                                v_drug_name               -- 1
                        end;

                else
               -- Use original Drug Name [CN] fields only
                    v_drug_name_tmp :=
                        case v_drug_name_iteration
                            when 2 then
                                v_drug_name_local   -- 2
                            else
                                v_drug_name             -- 1
                        end;
                end if;

            -- Only process if the name field is NOT NULL
                if
                    ( v_result_pix is null )
                    and ( v_drug_name_tmp is not null )
                then
                    log_debug('CODE_MAP_REPORTED_TERM',
                              'Drug Stage #7: Drug Name coding via Misspelling Iteration '
                              || to_char(v_drug_name_iteration)
                              || ', trying to code term: '
                              || v_drug_name_tmp);

               -- Resolve via Misspelling from here onwards
                    v_drug_name_tmp_proper := get_misspelling(v_drug_name_tmp);
                    if v_drug_name_tmp_proper is not null then
                        log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #7: Term '
                                                            || v_drug_name_tmp
                                                            || ', is a misspelling of term: '
                                                            || v_drug_name_tmp_proper);
                    end if;

               -- Only process if the name-is-misspelling-of (resolved name) field is NOT NULL
                    if ( v_drug_name_tmp_proper is not null ) then

                  -- ===================== Resolved Misspelling Name + Strength + Pharm Form =====================

                  -- Stage 7.11: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA).  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_str_phf
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.11/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + Strength='
                                      || coalesce(v_strength_name_proper, v_strength_name, v_str_part)
                                      || ' + PharmForm='
                                      || coalesce(v_pharm_form_name_proper, v_pharm_form_name, v_phf_part));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || coalesce(v_strength_name_proper, v_strength_name, v_str_part)
                                                           || ' '
                                                           || coalesce(v_pharm_form_name_proper, v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension fields FIRST
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.11;
                                exit;
                            end if;
                        end if;

                  -- Stage 7.12: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength and Pharm Form.  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_str_phf
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.12/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + Strength='
                                      || coalesce(v_str_part, v_strength_name_proper, v_strength_name)
                                      || ' + PharmForm='
                                      || coalesce(v_phf_part, v_pharm_form_name_proper, v_pharm_form_name));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || coalesce(v_str_part, v_strength_name_proper, v_strength_name)
                                                           || ' '
                                                           || coalesce(v_phf_part, v_pharm_form_name_proper, v_pharm_form_name),   -- HLP-4458: New EU extension fields SECOND
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.12;
                                exit;
                            end if;
                        end if;

                  -- ===================== Resolved Misspelling Name + Strength =====================

                  -- Stage 7.21: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength. - N.B. (new dedicated EU fields for DKMA).  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_str
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.21/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + Strength='
                                      || coalesce(v_strength_name_proper, v_strength_name, v_str_part));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || coalesce(v_strength_name_proper, v_strength_name, v_str_part),   -- HLP-4458: New EU extension fields FIRST
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.21;
                                exit;
                            end if;
                        end if;

                  -- Stage 7.22: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Strength.  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_str
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.22/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + Strength='
                                      || nvl(v_str_part, v_strength_name));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || nvl(v_str_part, v_strength_name),   -- HLP-4458: New EU extension fields SECOND
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.22;
                                exit;
                            end if;
                        end if;

                  -- ===================== Resolved Misspelling Name + Pharm Form =====================

                  -- Stage 7.31: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Pharm Form. - N.B. (new dedicated EU fields for DKMA).  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_phf
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.31/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + PharmForm='
                                      || nvl(v_pharm_form_name, v_phf_part));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || nvl(v_pharm_form_name, v_phf_part),   -- HLP-4458: New EU extension fields FIRST
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.31;
                                exit;
                            end if;
                        end if;

                  -- Stage 7.32: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling with Pharm Form.  Stop.
                        if
                            v_coding_icsr_drug_via_misspelling_phf
                            and ( v_result_pix is null )
                        then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM',
                                      'Drug Stage #7.32/10:  Trying to code Drug by Misspelling Name v_Drug_Name_Tmp_Proper='
                                      || v_drug_name_tmp_proper
                                      || ' + PharmForm='
                                      || nvl(v_phf_part, v_pharm_form_name));

                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper
                                                           || ' '
                                                           || nvl(v_phf_part, v_pharm_form_name),   -- HLP-4458: New EU extension fields SECOND
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.32;
                                exit;
                            end if;
                        end if;

                  -- ===================== Resolved Misspelling Name only =====================

                  -- Stage 7.4: If a Drug name is given in G.k.2.2, link it to the PI record via a Misspelling name only.  Stop.
                        if ( v_result_pix is null ) then

                     -- Get PI this refers to
                            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #7.4/10:  Trying to code Drug by Misspelling Name alone v_Drug_Name_Tmp_Proper=' || v_drug_name_tmp_proper
                            );
                            v_result_pix := get_pi_by_name(v_drug_name_tmp_proper,
                                                           p_coding_scope       => v_coding_scope,
                                                           p_owner_org_id       => null,
                                                           p_exclude_suppressed => 1);

                            if v_result_pix is not null then
                                v_coded_stage := 7.4;
                                exit;
                            end if;
                        end if;

                    end if;   -- Misspelling of Name is NOT NULL
                end if;   -- Name is NOT NULL
            end loop;  -- Trying for the 4 different Name fields
        end if;   -- Subsititute Misspellings

      -- ****************************** STAGE 8.1:  AUTHORIZATION NUMBER + COUNTRY TO SPECIFIC PRODUCT ******************************

        if v_coding_icsr_drug_use_auth_num then

         -- Stage 8.1: Match the reported Authorisation Number + Country combination to the Medicinal Product,
         -- and to the PI via the most specific Full Presentation Name (MPID record).  Stop.
            if
                ( v_auth_country is not null )
                and ( v_auth_num is not null )
                and ( v_result_pix is null )
            then

            -- Get PI this refers to
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #8.11/10:  Trying to code to specific Medicinal Product by Authorisation Country='
                                                        || v_auth_country
                                                        || ', and Number='
                                                        || v_auth_num);
                    select distinct
                        pi.mpd_pi_id,
                        8.11
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                             mpd_mp_license l
                        join gom_process_master                gpm_l on ( ( l.master_id = gpm_l.master_id )
                                                           and ( l.revision = gpm_l.revision )
                                                           and ( gpm_l.current_revision = 1 )
                                                           and ( nvl(gpm_l.master_deactivated, 0) = 0 ) )
                        join gom_process_master_linked_records x on ( l.master_id = x.linked_master_id )
                        join gom_process_master                gpm_mp on ( ( x.master_id = gpm_mp.master_id )
                                                            and ( x.revision = gpm_mp.revision )
                                                            and ( gpm_mp.current_revision = 1 )
                                                            and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        join mpd_mp                            mp on ( ( gpm_mp.master_id = mp.master_id )
                                            and ( gpm_mp.revision = mp.revision ) )
                        join mpd_pi                            pi on ( mp.halo_code = pi.halo_code )
                        left join vw_lk_mpd_term_type               lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            upper(l.auth_country_code) = v_auth_country
                        and upper(l.auth_num) = v_auth_num
                        and pi.nullified_date is null
                        and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
               --AND    NVL(MP.AUTH_TYPE_ID, MPD_LOOKUPS.k_AT_AUTHORISED_ID) >= v_Report_Type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                        and lk.lk_mpd_term_type_coding_scope >= v_report_type
                        and nvl(l.suppress_coding_flag, 0) = 0
                        and nvl(mp.suppress_coding_flag, 0) = 0
                        and nvl(pi.suppress_coding_flag, 0) = 0;

                exception
                    when others then
                  -- If it matches multiple products, then we can't code to a specific MP
                        null;
                end;
            end if;

         -- Stage 8.2: Match the reported Authorisation Number to the Medicinal Product,
         -- and to the PI via the most specific Full Presentation Name (MPID record).  Stop.
            if
                ( v_auth_country is null )
                and ( v_auth_num is not null )
                and ( v_result_pix is null )
            then

            -- Get PI this refers to
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #8.12/10:  Trying to code to specific Medicinal Product by Authorisation Number=' || v_auth_num
                    );
                    select distinct
                        pi.mpd_pi_id,
                        8.12
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                             mpd_mp_license l
                        join gom_process_master                gpm_l on ( ( l.master_id = gpm_l.master_id )
                                                           and ( l.revision = gpm_l.revision )
                                                           and ( gpm_l.current_revision = 1 )
                                                           and ( nvl(gpm_l.master_deactivated, 0) = 0 ) )
                        join gom_process_master_linked_records x on ( l.master_id = x.linked_master_id )
                        join gom_process_master                gpm_mp on ( ( x.master_id = gpm_mp.master_id )
                                                            and ( x.revision = gpm_mp.revision )
                                                            and ( gpm_mp.current_revision = 1 )
                                                            and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        join mpd_mp                            mp on ( ( gpm_mp.master_id = mp.master_id )
                                            and ( gpm_mp.revision = mp.revision ) )
                        join mpd_pi                            pi on ( mp.halo_code = pi.halo_code )
                        left join vw_lk_mpd_term_type               lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            upper(l.auth_num) = v_auth_num
                        and pi.nullified_date is null
                        and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_name_mp_mpid_id
               --AND    NVL(MP.AUTH_TYPE_ID, MPD_LOOKUPS.k_AT_AUTHORISED_ID) >= v_Report_Type
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                        and lk.lk_mpd_term_type_coding_scope >= v_report_type
                        and nvl(l.suppress_coding_flag, 0) = 0
                        and nvl(mp.suppress_coding_flag, 0) = 0
                        and nvl(pi.suppress_coding_flag, 0) = 0;

                exception
                    when others then
                  -- If it matches multiple products, then we can't code to a specific MP
                        null;
                end;

            end if;

         -- ****************************** STAGE 8.2:  AUTHORIZATION NUMBER + COUNTRY TO LICENSE ******************************

         -- Stage 8.2: Match the reported Authorisation Country + Number combination to the Medicinal Product
         -- Code to the LICENSE Authorisation Country + Number record in the PI.  Stop.
            if
                ( v_auth_country is not null )
                and ( v_auth_num is not null )
                and ( v_result_pix is null )
            then

            -- Get PI this refers to
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #8.21/10:  Trying to code to Authorisation Country='
                                                        || v_auth_country
                                                        || ', and Number='
                                                        || v_auth_num);
                    select
                        pi.mpd_pi_id,
                        8.21
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        mpd_pi              pi
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            pi.product_name_variation = 'LICENSE '
                                                        || v_auth_country
                                                        || ' '
                                                        || v_auth_num   -- Assuming PI License record is in this format LICENSE GB PL1234
                        and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_lic_auth_num_country_id
                        and pi.nullified_date is null
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                        and lk.lk_mpd_term_type_coding_scope >= v_report_type
                        and nvl(pi.suppress_coding_flag, 0) = 0;

                exception
                    when others then
                        null;
                end;
            end if;

         -- Stage 8.3: Match the reported Authorisation Number to the Medicinal Product
         -- Code to the LICENSE Authorisation Number record in the PI.  Stop.
            if
                ( v_auth_country is null )
                and ( v_auth_num is not null )
                and ( v_result_pix is null )
            then

            -- Get PI this refers to
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #8.22/10:  Trying to code to Authorisation Number=' || v_auth_num
                    );
                    select
                        pi.mpd_pi_id,
                        8.22
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        mpd_pi              pi
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            pi.product_name_variation = 'LICENSE ' || v_auth_num   -- Assuming PI License record is in this format LICENSE GB PL1234
                        and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_lic_auth_num_id
                        and pi.nullified_date is null
               --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                        and lk.lk_mpd_term_type_coding_scope >= v_report_type
                        and nvl(pi.suppress_coding_flag, 0) = 0;

                exception
                    when others then
                        null;
                end;
            end if;

        end if;

      -- ****************************** STAGE 9:  SCIENTIFIC PRODUCT ******************************

        if
            v_coding_icsr_drug_use_scientific_product
            and ( v_result_pix is null )
        then
            log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #9.1/10:  Trying to code Drug by Scientific Product v_Sci_Code='
                                                || v_sci_code
                                                || ', v_Sci_Code_Ing='
                                                || v_sci_code_ing
                                                || ', v_Sci_Code_Str='
                                                || v_sci_code_str
                                                || ', v_Sci_Code_PhF='
                                                || v_sci_code_phf);

         -- Stage 9.1: Match the built Scientific Product to a known Scientific Product.
         -- Find the most-specific corresponding Product Index record
         -- 1st try full Sci Code. (Ing + Str + PhF)
            if
                ( v_result_pix is null )
                and ( v_sci_code_ing is not null )
                and ( v_sci_code_str is not null )
                and ( v_sci_code_phf is not null )
            then

            -- Try full SP (Ing + Str + PhF)
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #9.1/10:  Trying to code Drug by Scientific Product (Ing + Str + PhF) Code='
                                                        || v_sci_code_ing
                                                        || v_sci_code_str
                                                        || v_sci_code_phf);
                    select
                        src.mpd_pi_id,
                        9.1
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select
                                pi.mpd_pi_id
                            from
                                     mpd_sp sp
                                join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                                join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                sp.nullified_date is null
                                and lnk.nullified_date is null
                                and pi.nullified_date is null
                                and sp.scientific_code = rtrim(v_sci_code_ing
                                                               || v_sci_code_str
                                                               || v_sci_code_phf, ';')   -- HLP-7555 - Added RTRM as SP doesn't end in ;
                  --AND    NVL(SP.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_report_type
                                and nvl(sp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                                and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7555: ensure we are not getting a more specific term than the matching SP is.
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                pi.mpd_pi_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;

            end if;

         -- Try Ing + Str
            if
                ( v_result_pix is null )
                and ( v_sci_code_str is not null )
            then
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #9.2/10:  Trying to code Drug by Scientific Product (Ing + Str) Code='
                                                        || v_sci_code_ing
                                                        || v_sci_code_str);
                    select
                        src.mpd_pi_id,
                        9.2
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select
                                pi.mpd_pi_id
                            from
                                     mpd_sp sp
                                join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                                join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                sp.nullified_date is null
                                and lnk.nullified_date is null
                                and pi.nullified_date is null
                                and sp.scientific_code = rtrim(v_sci_code_ing || v_sci_code_str, ';')   -- HLP-7555 - Added RTRM as SP doesn't end in ;
                  --AND    NVL(SP.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_report_type
                                and nvl(sp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                                and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7555: ensure we are not getting a more specific term than the matching SP is.
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                pi.mpd_pi_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;
            end if;

         -- Try Ing + PhF
            if
                ( v_result_pix is null )
                and ( v_sci_code_phf is not null )
            then
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #9.3/10:  Trying to code Drug by Scientific Product (Ings + PhF) Code='
                                                        || v_sci_code_ing
                                                        || v_sci_code_phf);
                    select
                        src.mpd_pi_id,
                        9.3
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select
                                pi.mpd_pi_id
                            from
                                     mpd_sp sp
                                join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                                join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                sp.nullified_date is null
                                and lnk.nullified_date is null
                                and pi.nullified_date is null
                                and sp.scientific_code = rtrim(v_sci_code_ing || v_sci_code_phf, ';')   -- HLP-7555 - Added RTRM as SP doesn't end in ;
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_report_type
                                and nvl(sp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                                and pi.name_variation_type_id <= sp.name_variation_type_id  -- HLP-7555: ensure we are not getting a more specific term than the matching SP is.
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                pi.mpd_pi_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;
            end if;

         -- Try Ing only
            if
                ( v_result_pix is null )
                and ( v_sci_code_ing is not null )
            then
                begin
                    log_debug('CODE_MAP_REPORTED_TERM', 'Drug Stage #9.4/10:  Trying to code Drug by Scientific Product (Ings) Code=' || v_sci_code_ing
                    );
                    select
                        src.mpd_pi_id,
                        9.4
                    into
                        v_result_pix,
                        v_coded_stage
                    from
                        (
                            select
                                pi.mpd_pi_id
                            from
                                     mpd_sp sp
                                join mpd_sp_link_pi      lnk on sp.mpd_sp_id = lnk.mpd_sp_id
                                join mpd_pi              pi on lnk.mpd_pi_id = pi.mpd_pi_id
                                left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                            where
                                sp.nullified_date is null
                                and lnk.nullified_date is null
                                and pi.nullified_date is null
                                and sp.scientific_code = rtrim(v_sci_code_ing, ';')   -- HLP-7555 - Added RTRM as SP doesn't end in ;
                  --AND    NVL(SP.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                  --AND    NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_STANDARD_ID) >= v_Report_Type
                                and lk.lk_mpd_term_type_coding_scope >= v_report_type
                                and nvl(sp.suppress_coding_flag, 0) = 0
                                and nvl(pi.suppress_coding_flag, 0) = 0
                                and pi.name_variation_type_id <= sp.name_variation_type_id   -- HLP-7555: ensure we are not getting a more specific term than the matching SP is.
                            order by
                                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                                pi.name_variation_type_id desc,
                                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                                length(pi.product_name_variation_display) desc,
                                pi.mpd_pi_id
                        ) src
                    where
                        rownum = 1;

                exception
                    when others then
                        null;
                end;
            end if;

        end if;  -- Use Scientific Product

      -- Fuzzy coding (last resort!)
        if
            ( v_result_pix is null )
            and k_fuzzy_search
        then
            begin
                log_debug('CODE_MAP_REPORTED_TERM',
                          'Drug Stage #9.5/10:  Trying Fuzzy match for term=' || nvl(v_drug_name, v_drug_name_local));

            -- Reset Top Suggestion
                v_top_suggestion_pix := null;
                v_top_suggestion := null;
                v_top_suggestion_confidence := null;
                v_top_suggestion_halo_code := null;

            -- Search for best match
                mpd_pi_sp.get_top_suggestion_fuzzy(
                    p_comparison_term   => nvl(v_drug_name, v_drug_name_local),
                    p_search_term       => nvl(v_drug_name, v_drug_name_local),
                    p_delimiter         => null,
                    p_product_type_grp  => null,
                    p_coding_scope_type => v_report_type,
                    p_user_org_id       => v_report_org_id,
                    p_out_mpd_pi_id     => v_top_suggestion_pix,
                    p_out_halo_code     => v_top_suggestion_halo_code,
                    p_out_pnv           => v_top_suggestion,
                    p_out_confidence    => v_top_suggestion_confidence
                );

                if
                    ( v_top_suggestion is not null )
                    and ( v_top_suggestion_confidence >= k_fuzzy_min_confidence )
                then
               -- Good match found
                    v_coded_stage := 9.5;
                    v_result_pix := v_top_suggestion_pix;
                    v_result_halo_code := v_top_suggestion_halo_code;
               --v_result           := v_Top_Suggestion;
                    log_debug('CODE_MAP_REPORTED_TERM',
                              'Drug Stage #9.5/10:  Found fuzzy match:'
                              || v_top_suggestion
                              || ' for: '
                              || nvl(v_drug_name, v_drug_name_local)
                              || ' (Target HALO_CODE='
                              || v_result_halo_code
                              || ', Confidence='
                              || to_char(v_top_suggestion_confidence * 100, '0.9')
                              || '%)');

                    if
                        k_fuzzy_create_misspellings
                        and ( v_top_suggestion_confidence >= k_fuzzy_misspelling_confidence )
                    then
                        log_info('CODE_MAP_REPORTED_TERM',
                                 'Drug Stage #9.5/10:  Creating Misspelling for fuzzy match:'
                                 || nvl(v_drug_name, v_drug_name_local)
                                 || ' pointing to: '
                                 || v_top_suggestion);

                        product_management.create_misspelling(
                            p_term        => nvl(v_drug_name, v_drug_name_local),
                            p_target_term => v_top_suggestion,
                            p_org_id      => v_report_org_id,
                            p_user        => v_report_user_id
                        );
                  -- Risk of recursive loop here
                    end if;

                else
               -- Poor Match
                    v_top_suggestion := '-';
                end if;

            exception
                when others then
                    null;
            end;
        end if;

      -- Write result in Map table (even if unrecoded, as it may revert so from being earlier coded)
        if v_result_pix is not null then
            log_debug('CODE_MAP_REPORTED_TERM',
                      'Drug Stage #10/10:  CODED SUCCESSFULLY!  Writing result of coding, Stage='
                      || to_char(v_coded_stage)
                      || ', v_result_PIX='
                      || v_result_pix);
         -- Remove Top Suggestion if coded
            v_top_suggestion := null;
        else
            log_debug('CODE_MAP_REPORTED_TERM',
                      'Drug Stage #10/10:  COULD NOT BE CODED!  Writing result of coding; Term "'
                      || nvl(v_drug_name, v_drug_name_local)
                      || '" wasnt found in the end.');
        end if;

      -- Update final result
        update map_reported_term tgt
        set
            tgt.mpd_pi_id = v_result_pix,
            tgt.stage_coded = v_coded_stage,
            tgt.top_suggestion = v_top_suggestion,
            tgt.modified_date = current_timestamp
        where
            tgt.map_reported_term_id = p_map_reported_drug_id;

        log_debug('CODE_MAP_REPORTED_TERM', 'END p_Map_Reported_Drug_ID=' || p_map_reported_drug_id);
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_REPORTED_TERM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_reported_term;

   -- Also called by TBR in App GUI
    procedure code_map_reported_term_whodd (
        p_map_reported_drug_id in number
    ) is
      
      -- Configuration switches
        v_coding_icsr_drug_direct_using_eu_name_part_fields boolean;
        v_coding_icsr_drug_use_reported_name_cn             boolean;
        v_coding_icsr_drug_substitute_misspellings          boolean;
        v_coding_icsr_drug_via_misspelling_str_phf          boolean;
        v_coding_icsr_drug_via_misspelling_str              boolean;
        v_coding_icsr_drug_via_misspelling_phf              boolean;
        v_coding_icsr_drug_use_scientific_product           boolean;
        v_coding_icsr_drug_use_auth_num                     boolean;

      -- Input for Report
        v_first_reported_date                               map_reported_term.first_reported%type;
        v_report_type                                       number;
        v_language_code                                     varchar2(10 char);

      -- Input (map table) fields for Product
        v_reported_mpid                                     map_reported_term.reported_mpid%type;
        v_reported_phpid                                    map_reported_term.reported_phpid%type;
        v_reported_drug_name                                map_reported_term.reported_drug_name%type;
        v_reported_auth_num                                 map_reported_term.reported_auth_num%type;
        v_reported_auth_country                             map_reported_term.reported_auth_country%type;
        v_reported_company                                  map_reported_term.reported_company%type;
        v_reported_mig_coded_level                          map_reported_term.mig_coded_level%type;
        v_reported_mig_coded_code                           map_reported_term.mig_coded_code%type;
        v_reported_drug_name_tmp                            varchar2(4000 char);

      -- Inputs for Product - HLP-4458: New EU extension fields
        v_reported_drug_name_local                          map_reported_term.reported_drug_name_cn%type;
        v_reported_invented_eu_name_part                    map_reported_term.invented_name%type;
        v_reported_scientific_eu_name_part                  map_reported_term.scientific_name%type;
        v_reported_trademark_eu_name_part                   map_reported_term.trademark_name%type;
        v_reported_strength_eu_name_part                    map_reported_term.strength_name%type;
        v_reported_pharm_form_eu_name_part                  map_reported_term.pharm_form_name%type;

      -- Flags/temporary - HLP-4222: Hybrid Misspellings for DKMA desperation
      --v_Drug_Name_Tmp           MAP_REPORTED_TERM.REPORTED_DRUG_NAME%TYPE;
      --v_Drug_Name_Tmp_Proper    MAP_REPORTED_TERM.REPORTED_DRUG_NAME%TYPE;

        v_lang_code_query                                   varchar2(4000 char);

      -- From Scientific Code
        v_sci_code                                          map_reported_term.scientific_code%type;
        v_sci_code_str                                      map_reported_term.scientific_code%type;
        v_sci_code_phf                                      map_reported_term.scientific_code%type;
        v_sci_code_phf_code_only                            map_reported_term.scientific_code%type;
        v_sci_code_ing                                      map_reported_term.scientific_code%type;
        v_phf_who_id                                        varchar2(4000 char);
        v_str_part                                          varchar2(4000 char);
        v_phf_part                                          varchar2(4000 char);

      -- WHODD Identifiers coded
        v_whodd_pharm_form_id                               varchar2(4000 char);
        v_whodd_pharm_form_name                             varchar2(4000 char);

      -- Result fields
        v_coded_stage                                       number := null;

      -- Results                                
        v_result_med_prod_id                                varchar2(4000 char);
        v_result_whodd_drug_code                            varchar2(4000 char);
        v_result_whodd_version                              varchar2(4000 char);
        v_result_whodd_version_id                           number;
        v_result_whodd_link_kr_mpid                         varchar2(4000 char);
        v_result_whodd_link_kr_ver                          varchar2(4000 char);
        v_result_idf_jp_code                                varchar2(4000 char);
    begin
        log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'BEGIN p_Map_Reported_Drug_ID=' || p_map_reported_drug_id);
        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Load Config
        v_coding_icsr_drug_direct_using_eu_name_part_fields := get_coding_preference(p_key => k_coding_icsr_drug_direct_using_eu_name_part_fields
        );
        v_coding_icsr_drug_use_reported_name_cn := get_coding_preference(p_key => k_coding_icsr_drug_use_reported_name_cn);
        v_coding_icsr_drug_substitute_misspellings := get_coding_preference(p_key => k_coding_icsr_drug_substitute_misspellings);
        v_coding_icsr_drug_via_misspelling_str_phf := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_str_phf);
        v_coding_icsr_drug_via_misspelling_str := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_str);
        v_coding_icsr_drug_via_misspelling_phf := get_coding_preference(p_key => k_coding_icsr_drug_via_misspelling_phf);
        v_coding_icsr_drug_use_scientific_product := get_coding_preference(p_key => k_coding_icsr_drug_use_scientific_product);
        v_coding_icsr_drug_use_auth_num := get_coding_preference(p_key => k_coding_icsr_drug_use_auth_num);

      -- Initial fetch

      -- Get the Drug input terms
        begin
            select
                m.reported_mpid,
                m.reported_phpid,
                m.reported_drug_name,
                m.reported_drug_name_cn,
                m.invented_name,
                m.scientific_name,
                m.trademark_name,
                m.strength_name,
                m.pharm_form_name,   -- HLP-4458: New EU extension fields
                m.reported_auth_num,
                m.reported_auth_country,
                m.reported_company,
                m.scientific_code,
                m.mig_coded_level,
                m.mig_coded_code,
                m.first_reported,
                nvl(m.reported_prd_type_id, mpd_lookups.k_at_authorised_id) reported_prd_type_id,
                m.language_code
            into
                v_reported_mpid,
                v_reported_phpid,
                v_reported_drug_name,
                v_reported_drug_name_local,
                v_reported_invented_eu_name_part,
                v_reported_scientific_eu_name_part,
                v_reported_trademark_eu_name_part,
                v_reported_strength_eu_name_part,
                v_reported_pharm_form_eu_name_part,   -- HLP-4458: New EU extension fields
                v_reported_auth_num,
                v_reported_auth_country,
                v_reported_company,
                v_sci_code,
                v_reported_mig_coded_level,
                v_reported_mig_coded_code,
                v_first_reported_date,
                v_report_type,
                v_language_code
            from
                map_reported_term m
            where
                m.map_reported_term_id = p_map_reported_drug_id;

        exception
            when no_data_found then
                log_error('CODE_MAP_REPORTED_TERM_WHODD', 'Map not found.  Check parameter p_Map_Reported_Drug_ID=' || p_map_reported_drug_id
                );
                raise;
            when others then
                raise;
        end;

      -- Get WHODD Version to use
        v_result_whodd_version := get_whodd_c_version;
        v_result_whodd_version_id := get_whodd_c_version_id(
            p_short_version => v_result_whodd_version,
            p_lang_code     => v_language_code
        );
        v_result_whodd_link_kr_ver := halo.whodd_load.convert_c3_ver_id_to_linkkorea_ver_id(p_version_id => v_result_whodd_version_id
        );

      -- Convert Report Type to Coding Scope
      --v_Coding_Scope := GET_CODING_SCOPE (p_Report_Type => v_Report_Type);

      -- Use Reported Name CN?
        if
            ( v_reported_drug_name is not null )
            and ( v_reported_drug_name_local is not null )
            and ( not v_coding_icsr_drug_use_reported_name_cn )
        then
            v_reported_drug_name_local := null;
        end if;

      -- Decompose Scientific Code
        v_sci_code := rtrim(v_sci_code, ';')
                      || ';';                                  -- Ensure it ends in a ;
        v_sci_code_ing := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_ing),
            ';'
        );   -- Just the Ings  -- HLP-7411: Get the sub-code more accurately
        v_sci_code_str := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_str),
            ';'
        );   -- Just the Str   -- HLP-7411: Get the sub-code more accurately
        v_sci_code_phf := rtrim(
            regexp_substr(v_sci_code, k_re_sci_code_who_phf),
            ';'
        );   -- Just the WHO PhF   -- HLP-7411: Get the sub-code more accurately
        v_sci_code_phf_code_only := upper(rtrim(
            regexp_substr(v_sci_code_phf, k_re_sci_code_who_phf_code_only),
            ';'
        ));   -- Just the WHO PhF code
        v_phf_who_id := trim(regexp_replace(v_sci_code_phf_code_only, 'PH?FWHO', ''));
        if v_sci_code = ';' then
            v_sci_code := null;
        end if;
        v_phf_part := lookup_whodd_phf_name(
            p_phf_id           => v_phf_who_id,
            p_whodd_version_id => v_result_whodd_version_id
        );
        log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'BEGIN p_Map_Reported_Drug_ID='
                                                  || p_map_reported_drug_id
                                                  || ', v_Reported_MPID='
                                                  || v_reported_mpid
                                                  || ', v_Reported_PhPID='
                                                  || v_reported_phpid
                                                  || ', v_Reported_Drug_Name='
                                                  || v_reported_drug_name
                                                  || ', v_Reported_Drug_Name_Local='
                                                  || v_reported_drug_name_local
                                                  || ', v_Reported_Invented_EU_Name_Part='
                                                  || v_reported_invented_eu_name_part
                                                  || ', v_Reported_Scientific_EU_Name_Part='
                                                  || v_reported_scientific_eu_name_part
                                                  || ', v_Reported_Trademark_EU_Name_Part='
                                                  || v_reported_trademark_eu_name_part
                                                  || ', v_Reported_Strength_EU_Name_Part='
                                                  || v_reported_strength_eu_name_part
                                                  || ', v_Reported_Pharm_Form_EU_Name_Part='
                                                  || v_reported_pharm_form_eu_name_part
                                                  || ', v_Reported_Auth_Num='
                                                  || v_reported_auth_num
                                                  || ', v_Reported_Auth_Country='
                                                  || v_reported_auth_country
                                                  || ', v_Reported_Company='
                                                  || v_reported_company
                                                  || ', v_Sci_Code='
                                                  || v_sci_code
                                                  || ', v_Sci_Code_ING='
                                                  || v_sci_code_ing
                                                  || ', v_Sci_Code_STR='
                                                  || v_sci_code_str
                                                  || ', v_Sci_Code_PHF='
                                                  || v_sci_code_phf
                                                  || ', v_Sci_Code_PHF_CODE_ONLY='
                                                  || v_sci_code_phf_code_only
                                                  || ', v_str_part='
                                                  || v_str_part
                                                  || ', v_phf_part='
                                                  || v_phf_part
                                                  || ', v_Reported_Mig_Coded_Level='
                                                  || v_reported_mig_coded_level
                                                  || ', v_Reported_Mig_Coded_Code='
                                                  || v_reported_mig_coded_code
                                                  || ', v_First_Reported_Date='
                                                  || v_first_reported_date
                                                  || ', v_Report_Type='
                                                  || v_report_type
                                                  || ', v_Language_Code='
                                                  || v_language_code);

      -- Lookup ISO3 Country Code from reported text or ISO2 Country Code
        v_reported_auth_country := get_iso3_country_code(v_reported_auth_country);

      -- **************** WHO CODING: REFERENTIALS/ATTRIBUTES ****************

      -- 1. Code Pharm Form specified by EU Name Part field
        if
            ( v_whodd_pharm_form_id is null )
            and ( v_reported_pharm_form_eu_name_part is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Pre-Stage 1.1: Coding reported EU Pharm Form Name Part (G.k.2.2.G_K_2_2_EU_5_FORM_NAME)...'
            );
         -- Code Pharm Form, by Term ID (G_K_4_R_9_1) = FORM_TEXT
            v_whodd_pharm_form_id := lookup_whodd_phf_id(
                p_phf_name         => v_reported_pharm_form_eu_name_part,
                p_whodd_version_id => v_result_whodd_version_id
            );
            log_info('CODE_MAP_REPORTED_TERM_WHODD',
                     'WHO Drug Direct Pre-Stage 1.1: Coding reported EU Pharm Form Name Part (G.k.2.2.G_K_2_2_EU_5_FORM_NAME)...   ...done!  Result code: ' || to_char
                     (v_whodd_pharm_form_id));
        end if;

      -- 2. Get Pharm From from Sci Code PHF part
        if
            ( v_whodd_pharm_form_id is null )
            and ( v_phf_part is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Pre-Stage 1.2: Decoding PHF from Sci Code...');
            v_whodd_pharm_form_id := lookup_whodd_phf_id(
                p_phf_name         => v_phf_part,
                p_whodd_version_id => v_result_whodd_version_id
            );
            log_info('CODE_MAP_REPORTED_TERM_WHODD',
                     'WHO Drug Direct Pre-Stage 1.2: Decoding PHF from Sci Code...   ...done!  Result code: ' || to_char(v_whodd_pharm_form_id
                     ));
        end if;

      -- 3. Try to look for all Pharm Form texts in the reported Drug Name
        if
            ( v_whodd_pharm_form_id is null )
            and get_coding_preference(p_key => k_coding_via_whodd_direct_match_phf_substr)
        then
            log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Pre-Stage 1.3: Identifying Pharm Form from reported Drug Name ("'
                                                      || v_reported_drug_name
                                                      || '")...');
            extract_whodd_phf(
                p_superstring      => v_reported_drug_name,
                p_whodd_version_id => v_result_whodd_version_id,
                p_phf_id           => v_whodd_pharm_form_id,
                p_remainder        => v_reported_drug_name
            );

            log_info('CODE_MAP_REPORTED_TERM_WHODD',
                     'WHO Drug Direct Pre-Stage 1.3: Identifying Pharm Form from reported Drug Name ("'
                     || v_reported_drug_name
                     || '")...   ...done!  Result code: '
                     || to_char(v_whodd_pharm_form_id));

        end if;

      -- If coded by any of the above steps, get the proper name (needed for text-based lookup later)
        if ( v_whodd_pharm_form_id is not null ) then
            v_whodd_pharm_form_name := lookup_whodd_phf_name(
                p_phf_id           => v_whodd_pharm_form_id,
                p_whodd_version_id => v_result_whodd_version_id
            );
        end if;

      -- ****************************** STAGE 1:  PhPID ******************************

      -- If an PhPID Code is in the case...
        if ( v_reported_phpid is not null ) then

         -- By PhPID (v_Reported_PhPID)

         -- Reported PhPID to L5 code (PhPID + Strength Value+UoM + Pharm Form)
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_phpid is not null )
                and ( v_str_part is not null )
                and ( v_whodd_pharm_form_name is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD_DRUG', 'WHO Drug Direct Stage 1.11: Coding Reported PhPID to WHODD Drug Code L5 (PhPID + Strength Value+UoM + Pharm Form)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_phpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => v_str_part,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 1.11: Coding Reported PhPID to WHODD Drug Code L5 (PhPID + Strength Value+UoM + Pharm Form)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported PhPID to L5 code (PhPID + Strength Text (EU Name Part) + Pharm Form)
         -- Use EU Name Part Strength text instead of reported strength value + UoM
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_phpid is not null )
                and ( v_reported_strength_eu_name_part is not null )
                and ( v_whodd_pharm_form_name is not null )
                and v_coding_icsr_drug_direct_using_eu_name_part_fields
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 1.12: Coding Reported PhPID to WHODD Drug Code L5 (PhPID + Strength + Pharm Form)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_phpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => v_reported_strength_eu_name_part,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 1.12: Coding Reported PhPID to WHODD Drug Code L5 (PhPID + Strength + Pharm Form)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported PhPID to L4 code (PhPID + Pharm Form)
         -- Drop Strength
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_phpid is not null )
                and ( v_whodd_pharm_form_name is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 1.2: Coding Reported PhPID to WHODD Drug Code L4 (PhPID + Pharm Form)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_phpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => null,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 1.2: Coding Reported PhPID to WHODD Drug Code L4 (PhPID + Pharm Form)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported PhPID to L3 code (PhPID)
         -- Drop Strength + Pharm Form
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_phpid is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 1.3: Coding Reported PhPID to WHODD Drug Code L3 (PhPID)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_phpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => null,
                    p_pharm_form          => null,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 1.3: Coding Reported PhPID to WHODD Drug Code L3 (PhPID)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

        end if;

      -- ****************************** STAGE 2:  MPID ******************************

      -- If an MPID Code is in the case...
        if ( v_reported_mpid is not null ) then

         -- Reported MPID to L5 code (MPID + Strength Value+UoM + Pharm Form)
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_mpid is not null )
                and ( v_str_part is not null )
                and ( v_whodd_pharm_form_name is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 2.11: Coding Reported MPID to WHODD Drug Code L5 (MPID + Strength Value+UoM + Pharm Form)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_mpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => v_str_part,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 2.11: Coding Reported MPID to WHODD Drug Code L5 (MPID + Strength Value+UoM + Pharm Form)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported MPID to L5 code (MPID + Strength Text (EU Name Part) + Pharm Form)
         -- Use EU Name Part Strength text instead of reported strength value + UoM
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_mpid is not null )
                and ( v_reported_strength_eu_name_part is not null )
                and ( v_whodd_pharm_form_name is not null )
                and v_coding_icsr_drug_direct_using_eu_name_part_fields
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 2.12: Coding Reported MPID to WHODD Drug Code L5 (MPID + Strength Text (EU Name Part) + Pharm Form)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_mpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => v_reported_strength_eu_name_part,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 2.12: Coding Reported MPID to WHODD Drug Code L5 (MPID + Strength Text (EU Name Part) + Pharm Form)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported MPID to L4 code (MPID + Pharm Form)
         -- Drop Strength
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_mpid is not null )
                and ( v_whodd_pharm_form_name is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 2.2: Coding Reported MPID to WHODD Drug Code L4 (MPID + Pharm Form )...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_mpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => null,
                    p_pharm_form          => v_whodd_pharm_form_name,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 2.2: Coding Reported MPID to WHODD Drug Code L4 (MPID + Pharm Form )...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

         -- Reported MPID to L3 code (MPID)
         -- Drop Strength + Pharm Form
            if
                ( v_result_whodd_drug_code is null )
                and ( v_reported_mpid is not null )
            then
                log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Stage 2.3: Coding Reported MPID to WHODD Drug Code L3 (MPID)...'
                );
                lookup_whodd_c_full(
                    p_drug_name           => null,
                    p_drug_code           => v_reported_mpid,
                    p_country             => v_reported_auth_country,
                    p_mah                 => v_reported_company,
                    p_admin_route         => null,
                    p_strength_text       => null,
                    p_pharm_form          => null,
                    p_whodd_version_id    => v_result_whodd_version_id,
                    p_result_med_prod_id  => v_result_med_prod_id,
                    p_result_drug_code    => v_result_whodd_drug_code,
                    p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                    p_result_idf_jp_code  => v_result_idf_jp_code
                );

                log_info('CODE_MAP_REPORTED_TERM_WHODD',
                         'WHO Drug Direct Stage 2.3: Coding Reported MPID to WHODD Drug Code L3 (MPID)...   ...Result Drug Code: ' || to_char
                         (v_result_whodd_drug_code));
            end if;

        end if;

      
      -- ****************************** STAGE 3:  MIGRATED CODING ******************************

      -- Stage 3: CODING MIGRATION

      -- Stage 3.11: CODING MIGRATION BY CODE + LEVEL='S' (SUBSTANCE code) to MPD_SUBSTANCE.SENDER_LOCAL_CODE
      -- Cannot code a Drug to a Substance without the PI  

      -- Stage 3.12: CODING MIGRATION BY CODE + LEVEL='S' (SUBSTANCE code) to MPD_SUBSTANCE_NAME.SENDER_LOCAL_CODE
      -- Cannot code a Drug to a Substance without the PI

      -- Stage 3.21: CODING MIGRATION BY CODE + LEVEL='P' (PRODUCT code) to Drug Code
        if
            ( v_result_whodd_drug_code is null )
            and ( v_reported_mig_coded_level = 'P' )
            and ( v_reported_mig_coded_code is not null )
        then
            log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #3.21/10:  Migration Coding, trying to find Product with matching v_Reported_Mig_Coded_Code=' || v_reported_mig_coded_code
            );
            lookup_whodd_c_full(
                p_drug_name           => null,
                p_drug_code           => v_reported_mig_coded_code,
                p_country             => null,
                p_mah                 => null,
                p_admin_route         => null,
                p_strength_text       => null,
                p_pharm_form          => null,
                p_whodd_version_id    => v_result_whodd_version_id,
                p_result_med_prod_id  => v_result_med_prod_id,
                p_result_drug_code    => v_result_whodd_drug_code,
                p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                p_result_idf_jp_code  => v_result_idf_jp_code
            );

        end if;

      -- Stage 3.3: CODING MIGRATION BY CODE + LEVEL='B' (MP GROUP / FAMILY / PBG code)
      -- Cannot code a Drug to a MP Group without the PI

      -- Stage 3.4: CODING MIGRATION BY CODE + LEVEL='N' (SCI ING GROUP / NPCG code)
      -- Cannot code a Drug to a Sci. Ing Group without the PI  

      -- Stage 3.5: CODING MIGRATION BY CODE + LEVEL='U' (UNSPECIFIC term code)
      -- Cannot code a Drug to a Substance without the PI  

      -- Stage 3.6: CODING MIGRATION BY NAME + LEVEL
      -- Does not make sense without the PI

      -- ****************************** MAIN CODING PASS 1/2 - LOOKUP USING DRUG NAME + NEW EU FIELDS - HLP-4458: New EU extension fields ******************************

      -- By NAME (v_Reported_Drug_Name (G.k.2.2))
      -- Use v_Reported_Drug_Name which has had PhF stripped

      -- Do with and without (HLP-4222: Hybrid Misspellings for DKMA desperation)
        for v_with_without_misspelling in 1..
            case v_coding_icsr_drug_substitute_misspellings
                when true then
                    2
                else
                    1
            end
        loop

         -- Iterate through each of the 2 existing + 2 new EU Drug Name fields (if enabled)
         -- If not using the new EU Drug Name fields, just iterate throough the existing 2 (Reported Drug + Reported Drug CN)
            for v_drug_name_iteration in 1..
                case v_coding_icsr_drug_direct_using_eu_name_part_fields
                    when true then
                        4
                    else
                        2
                end
            loop

            -- Select Drug Name to match for this iteration
                if v_coding_icsr_drug_direct_using_eu_name_part_fields then
               -- Use all 4 fields:  EU extension fields + Drug Name [CN] fields.
                    v_reported_drug_name_tmp :=
                        case v_drug_name_iteration
                            when 2 then
                                v_reported_trademark_eu_name_part   -- 2
                            when 3 then
                                v_reported_invented_eu_name_part    -- 3
                            when 4 then
                                v_reported_drug_name_local     -- 4
                            else
                                v_reported_drug_name               -- 1
                        end;
                else
               -- Use original Drug Name [CN] fields only
                    v_reported_drug_name_tmp :=
                        case v_drug_name_iteration
                            when 2 then
                                v_reported_drug_name_local   -- 2
                            else
                                v_reported_drug_name             -- 1
                        end;
                end if;

            -- Resolve Misspelling
                if v_with_without_misspelling = 2 then
                    v_reported_drug_name_tmp := get_misspelling(v_reported_drug_name_tmp);
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #5/10:  2nd pass using misspelling Reported Drug Name=' || v_reported_drug_name_tmp
                    );
                else
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4/10:  1st pass using misspelling Reported Drug Name=' || v_reported_drug_name_tmp
                    );
                end if;

            -- Which language for name lookup?
                v_lang_code_query :=
                    case v_drug_name_iteration
                        when 4 then
                            k_lang_code_chinese
                        else
                            k_default_language
                    end;

            -- 5. Try to look for all Pharm Form texts in the reported Drug Name (EU Name part)
                if ( v_whodd_pharm_form_id is null ) then
                    if get_coding_preference(p_key => k_coding_via_whodd_direct_match_phf_substr) then
                        log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'WHO Drug Direct Pre-Stage 1.1: Identifying Pharm Form from reported Drug Name ("'
                                                                  || v_reported_drug_name_tmp
                                                                  || '")...');
                        extract_whodd_phf(
                            p_superstring      => v_reported_drug_name_tmp,
                            p_whodd_version_id => v_result_whodd_version_id,
                            p_phf_id           => v_whodd_pharm_form_id,
                            p_remainder        => v_reported_drug_name_tmp
                        );

                        log_info('CODE_MAP_REPORTED_TERM_WHODD',
                                 'WHO Drug Direct Pre-Stage 1.1: Identifying Pharm Form from reported Drug Name ("'
                                 || v_reported_drug_name_tmp
                                 || '")...   ...done!  Result code: '
                                 || to_char(v_whodd_pharm_form_id));

                    end if;

               -- If coded by any of the above steps, get the proper name (needed for text-based lookup later)
                    if ( v_whodd_pharm_form_id is not null ) then
                        log_debug('CODE_MAP_REPORTED_TERM_WHODD',
                                  'WHO Drug Direct Pre-Stage 1.1: Looking-up Pharm Form name from code ("'
                                  || to_char(v_whodd_pharm_form_id)
                                  || '")...');
                        v_whodd_pharm_form_name := lookup_whodd_phf_name(
                            p_phf_id           => v_whodd_pharm_form_id,
                            p_whodd_version_id => v_result_whodd_version_id
                        );
                        log_info('CODE_MAP_REPORTED_TERM_WHODD',
                                 'WHO Drug Direct Pre-Stage 1.1: Looking-up Pharm Form name from code ("'
                                 || to_char(v_whodd_pharm_form_id)
                                 || '")...   ...done!  Result code: '
                                 || to_char(v_whodd_pharm_form_id));

                    end if;

                end if;

            -- ****************************** STAGE 4:  DIRECT MEDICINAL PRODUCT LOOKUP ******************************

            -- p_Product_Name => NVL(v_Reported_Drug_Name, v_Reported_Drug_Name_Local),    -- HLP-4458: New EU extension field SECOND (CN)
            -- p_Trademark_Name_Part => v_Reported_Trademark_Name,                         -- HLP-4458: New EU extension field
            -- p_Invented_Name_Part => v_Reported_Invented_Name,                           -- HLP-4458: New EU extension field
            -- p_Strength_Part => NVL(v_Reported_Strength_EU_Name_Part, v_str_part),       -- HLP-4458: New EU extension field FIRST
            -- p_Pharm_Form_Part => NVL(v_Reported_Pharm_Form_EU_Name_Part, v_phf_part),   -- HLP-4458: New EU extension field FIRST
            -- p_Scientific_Name => v_Reported_Scientific_EU_Name_Part,                    -- HLP-4458: New EU extension field

            -- ===================== Specific MP via Presentation Name + Strength + Pharm Form =====================

            -- Stage 4.11: If a Drug name is given in G.k.2.2, look up the Drug Name with Strength and Pharm Form. - N.B. (new dedicated EU fields for DKMA first).  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                    and ( v_reported_strength_eu_name_part is not null )
                    and ( v_whodd_pharm_form_name is not null )
                then

               -- Do WHODD Lookup using EU Strength Name Part
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.11/10:  Trying to code Drug by Name v_Reported_Drug_Name='
                                                              || v_reported_drug_name_tmp
                                                              || ' + Strength='
                                                              || v_reported_strength_eu_name_part
                                                              || ' + PharmForm='
                                                              || v_whodd_pharm_form_name);

                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => v_reported_strength_eu_name_part,
                        p_pharm_form          => v_whodd_pharm_form_name,
                        p_whodd_version_id    => v_result_whodd_version_id,
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.11;
                        exit;
                    end if;
                end if;

            -- Stage 4.12: If a Drug name is given in G.k.2.2, look up the Drug Name with Strength and Pharm Form.  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                    and ( v_str_part is not null )
                    and ( v_whodd_pharm_form_name is not null )
                then

               -- Do WHODD Lookup using Strength from Sci. Code
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.12/10:  Trying to code Drug by Name v_Reported_Drug_Name='
                                                              || v_reported_drug_name_tmp
                                                              || ' + Strength='
                                                              || v_str_part
                                                              || ' + PharmForm='
                                                              || v_whodd_pharm_form_name);

                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => v_str_part,
                        p_pharm_form          => v_whodd_pharm_form_name,
                        p_whodd_version_id    => v_result_whodd_version_id,
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.12;
                        exit;
                    end if;
                end if;

            -- ===================== Specific MP via Presentation Name + Strength =====================

            -- Stage 4.21: If a Drug name is given in G.k.2.2, link it to the WHODD Record via a with Strength. - N.B. (new dedicated EU fields for DKMA).  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                    and ( v_reported_strength_eu_name_part is not null )
                then

               -- Do WHODD Lookup
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.21/10:  Trying to code Drug by Name v_Reported_Drug_Name='
                                                              || v_reported_drug_name_tmp
                                                              || ' + Strength='
                                                              || v_reported_strength_eu_name_part);
                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => v_reported_strength_eu_name_part,
                        p_pharm_form          => null,
                        p_whodd_version_id    => v_result_whodd_version_id,
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.21;
                        exit;
                    end if;
                end if;

            -- Stage 4.22: If a Drug name is given in G.k.2.2, link it to the WHODD Record via a with Strength.  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                    and ( v_str_part is not null )
                then

               -- Do WHODD Lookup
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.22/10:  Trying to code Drug by Name v_Reported_Drug_Name='
                                                              || v_reported_drug_name_tmp
                                                              || ' + Strength='
                                                              || v_str_part);
                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => v_str_part,
                        p_pharm_form          => null,
                        p_whodd_version_id    => v_result_whodd_version_id,
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.22;
                        exit;
                    end if;
                end if;

            -- ===================== Specific MP via Presentation Name + Pharm Form =====================

            -- Stage 4.3: If a Drug name is given in G.k.2.2, link it to the WHODD Record via a with Pharm Form.  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                    and ( v_whodd_pharm_form_name is not null )
                then

               -- Do WHODD Lookup
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.3/10:  Trying to code Drug by Name v_Reported_Drug_Name='
                                                              || v_reported_drug_name_tmp
                                                              || ' + PharmForm='
                                                              || v_whodd_pharm_form_name);
                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => null,
                        p_pharm_form          => v_whodd_pharm_form_name,
                        p_whodd_version_id    => v_result_whodd_version_id,  --, p_Lang_Code => k_Lang_Code_English
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.32;
                        exit;
                    end if;
                end if;

            -- ===================== Specific MP via Presentation Name only =====================

            -- Stage 4.4: If a Drug name is given in G.k.2.2, link it to the WHODD Record.  Stop.
                if
                    ( v_reported_drug_name_tmp is not null )
                    and ( v_result_whodd_drug_code is null )
                then

               -- Do WHODD Lookup
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #4.4/10:  Trying to code Drug by Name v_Reported_Drug_Name=' || v_reported_drug_name_tmp
                    );
                    lookup_whodd_c_full(
                        p_drug_name           => v_reported_drug_name_tmp,
                        p_drug_code           => null,
                        p_country             => v_reported_auth_country,
                        p_mah                 => v_reported_company,
                        p_admin_route         => null,
                        p_strength_text       => null,
                        p_pharm_form          => null,
                        p_whodd_version_id    => v_result_whodd_version_id,
                        p_result_med_prod_id  => v_result_med_prod_id,
                        p_result_drug_code    => v_result_whodd_drug_code,
                        p_result_link_kr_mpid => v_result_whodd_link_kr_mpid,
                        p_result_idf_jp_code  => v_result_idf_jp_code
                    );

                    if v_result_whodd_drug_code is not null then
                        v_coded_stage := 4.4;
                        exit;
                    end if;
                end if;

            end loop;   -- MP Lookup using EU Extension fields
        end loop;   -- Do twice - 2nd time with Misspellings (if enabled).

      -- ****************************** STAGE 7.1:  AUTHORIZATION NUMBER + COUNTRY TO SPECIFIC PRODUCT ******************************

        if v_coding_icsr_drug_use_auth_num then

         -- Stage 7.1: Match the reported Authorisation Number + Country combination to the Medicinal Product,
         -- and to the WHODD via the most specific Full Presentation Name (MPID record).  Stop.
            if
                ( v_reported_auth_country is not null )
                and ( v_reported_auth_num is not null )
                and ( v_result_whodd_drug_code is null )
            then

            -- Lookup Auth Num + Country
                begin
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #7.1/10:  Trying to code to specific Medicinal Product by Authorisation Country='
                                                              || v_reported_auth_country
                                                              || ', and Number='
                                                              || v_reported_auth_num);
                    select distinct
                        mp.med_prod_id,
                        mp.drug_code_l5,
                        7.1
                    into
                        v_result_med_prod_id,
                        v_result_whodd_drug_code,
                        v_coded_stage
                    from
                        whodd_c_med_prod mp
                    where
                            mp.marketing_auth_num = v_reported_auth_num
                        and mp.country = v_reported_auth_country
                        and mp.whodd_c_version_id = v_result_whodd_version_id;

                exception
                    when others then
                  -- If it matches multiple products, then we can't code to a specific MP
                        null;
                end;
            end if;

         -- Stage 7.2: Match the reported Authorisation Number to the Medicinal Product,
         -- and to the WHODD via the most specific Full Presentation Name (MPID record).  Stop.
            if
                ( v_reported_auth_country is null )
                and ( v_reported_auth_num is not null )
                and ( v_result_whodd_drug_code is null )
            then

            -- Lookup Auth Num
                begin
                    log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'Drug Stage #7.2/10:  Trying to code to specific Medicinal Product by Authorisation Country='
                                                              || v_reported_auth_country
                                                              || ', and Number='
                                                              || v_reported_auth_num);
                    select distinct
                        mp.med_prod_id,
                        mp.drug_code_l5,
                        7.2
                    into
                        v_result_med_prod_id,
                        v_result_whodd_drug_code,
                        v_coded_stage
                    from
                        whodd_c_med_prod mp
                    where
                            mp.marketing_auth_num = v_reported_auth_num
                        and mp.whodd_c_version_id = v_result_whodd_version_id;

                exception
                    when others then
                  -- If it matches multiple products, then we can't code to a specific MP
                        null;
                end;

            end if;

        end if;

      -- Write result in Map table (even if unrecoded, as it may revert so from being earlier coded)
        if v_result_whodd_drug_code is not null then
            log_debug('CODE_MAP_REPORTED_TERM_WHODD',
                      'Drug CODED SUCCESSFULLY!  Writing result of coding, Stage='
                      || to_char(v_coded_stage)
                      || ', v_Result_WHODD_Drug_Code='
                      || v_result_whodd_drug_code);
        else
            log_debug('CODE_MAP_REPORTED_TERM_WHODD',
                      'Drug COULD NOT BE CODED!  Writing result of coding; Term "'
                      || nvl(v_reported_drug_name, v_reported_drug_name_local)
                      || '" wasnt found in the end.');
        end if;

      -- Update final result
        update map_reported_term tgt
        set
            tgt.whodd_med_prod_id = v_result_med_prod_id,
            tgt.whodd_drug_code = v_result_whodd_drug_code,
            tgt.whodd_stage_coded = v_coded_stage,
            tgt.whodd_version = v_result_whodd_version,
            tgt.whodd_link_kr_mpid = v_result_whodd_link_kr_mpid,
            tgt.whodd_link_kr_version = v_result_whodd_link_kr_ver,
            tgt.modified_date = current_timestamp
        where
            tgt.map_reported_term_id = p_map_reported_drug_id;

        log_debug('CODE_MAP_REPORTED_TERM_WHODD', 'END p_Map_Reported_Drug_ID=' || p_map_reported_drug_id);
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_REPORTED_TERM_WHODD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_reported_term_whodd;

    function fast_code_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    ) return number is

        v_term         varchar2(4000 char) := halo_db_util.clean_str_u(p_misspelling);
        v_recode       number := halo_db_util.boolean_to_number(p_recode_coded);
        v_count        number := 0;
        v_result_code  number;
        v_result_stage number;
    begin
        log_info('FAST_CODE_BY_MISSPELLING', 'BEGIN Fast Coding by Misspelling p_Misspelling="'
                                             || p_misspelling
                                             || '", p_Recode_Coded="'
                                             ||
            case
                when p_recode_coded = true then
                    'TRUE'
                else
                    'FALSE'
            end
                                             || '"...'); 

      -- Quick update Uncoded Drugs in Maps
      -- Updated to match new coding scope and grouping strategy, but this might still be unreliable.
        select
            min(pi.mpd_pi_id) keep(dense_rank first order by nvl(pi.suppress_coding_flag, 0),
                nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
                pi.name_variation_type_id desc,
                nvl(pi.product_type_id, mpd_pi_sp.k_product_type_medicine_id),
                m.mpd_pi_misspelling_id) as mpd_pi_id,
            6                            as stage_coded
        into
            v_result_code,
            v_result_stage
        from
                 mpd_pi_misspelling m
            join mpd_pi              pi on m.standard_name = pi.product_name_variation_display
            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
        where
                m.misspelling_name = v_term
      --AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)   -- HLP-11314
            and m.nullified_date is null
            and pi.nullified_date is null
            and nvl(pi.suppress_coding_flag, 0) = 0;

      -- Write result
        update map_reported_term tgt
        set
            tgt.mpd_pi_id = nvl(v_result_code, tgt.mpd_pi_id),
            tgt.stage_coded = nvl(v_result_stage, tgt.stage_coded),
            tgt.modified_date = current_timestamp
        where
                coalesce(tgt.reported_drug_name, tgt.reported_drug_name_cn, '-') = v_term
            and v_result_code is not null
            and ( ( v_recode = 0 )
                  and ( tgt.mpd_pi_id is null ) )
            or ( v_recode = 1 );

        v_count := sql%rowcount;
        log_info('FAST_CODE_BY_MISSPELLING', 'END Fast Coding by Misspelling p_Misspelling="'
                                             || p_misspelling
                                             || '", p_Recode_Coded="'
                                             ||
            case
                when p_recode_coded = true then
                    'TRUE'
                else
                    'FALSE'
            end
                                             || '"...   ...'
                                             || v_count
                                             || ' uncoded maps updated!');

      -- Also return result to caller
        return v_result_code;
    exception
        when others then
         -- Log Error
            log_error('FAST_CODE_BY_MISSPELLING',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end fast_code_by_misspelling;

   -- Uncode ICSRs/Maps which point to the specified Substance
    procedure uncode_substance (
        p_halo_code_substance in varchar2
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number;
    begin
        log_debug('UNCODE_SUBSTANCE', 'BEGIN Uncoding Maps for Substance '
                                      || p_halo_code_substance
                                      || '...');

      -- Uncode ICSR Substances
        update map_icsr_substance_term tgt
        set
            map_icsr_substance_term_id = null,
            stage_coded = - abs(stage_coded),
            modified_date = v_new_ts
        where
            exists (
                select
                    1
                from
                    mpd_substance s
                where
                        s.mpd_substance_id = tgt.mpd_substance_id
                    and s.halo_code = upper(p_halo_code_substance)
            );

        v_count := sql%rowcount;
        log_debug('UNCODE_SUBSTANCE', 'END Uncoding Maps for Substance '
                                      || p_halo_code_substance
                                      || '...   ...'
                                      || v_count
                                      || ' maps uncoded!');

    end uncode_substance;

   -- Uncode ICSRs/MIRs/Maps which point to the specified PI
    procedure uncode_pi (
        p_mpd_pi_id in number
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number;
    begin
        log_debug('UNCODE_PI',
                  'BEGIN Uncoding Maps for PI '
                  || to_char(p_mpd_pi_id)
                  || '...');

      -- Uncode Drugs
        update map_reported_term tgt
        set
            mpd_pi_id = null,
            stage_coded = - abs(stage_coded),
            modified_date = v_new_ts
        where
            tgt.mpd_pi_id = p_mpd_pi_id;

        log_debug('UNCODE_PI',
                  'END Uncoding Maps for PI '
                  || to_char(p_mpd_pi_id)
                  || '...   ...'
                  || v_count
                  || ' maps uncoded!');

    end uncode_pi;

   -- Single version
    procedure uncode_map_substance (
        p_map_id in number
    ) is
        v_count number;
    begin
        log_debug('UNCODE_MAP_SUBSTANCE',
                  'BEGIN Uncoding Maps for p_Map_ID='
                  || to_char(p_map_id)
                  || '...');

      -- Wait up to 30s for an update
        halo_db_util.set_lock_timeout(30);

      -- Disable triggers for speed
        halo_db_util.disable_tbl_triggers('MAP_ICSR_SUBSTANCE_TERM');

      -- Uncode ICSR Drug Substances
        log_debug('UNCODE_MAP_SUBSTANCE', 'Uncoding Map Substances...');
        update map_icsr_substance_term tgt
        set
            tgt.mpd_substance_id = null,
            tgt.stage_coded = null
        where
                tgt.map_icsr_substance_term_id = p_map_id
            and tgt.mpd_substance_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('UNCODE_MAP_SUBSTANCE',
                 'END Uncoding Map for p_Map_ID='
                 || to_char(p_map_id)
                 || '...  ...updated '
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

   -- Single version
    procedure uncode_map_drug (
        p_map_id in number
    ) is
        v_count number;
    begin
        log_debug('UNCODE_MAP_DRUG',
                  'BEGIN Uncoding Map for p_Map_ID='
                  || to_char(p_map_id)
                  || '...');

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
                tgt.map_reported_term_id = p_map_id
            and tgt.mpd_pi_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('UNCODE_MAP_DRUG',
                 'END Uncoding Map for p_Map_ID='
                 || to_char(p_map_id)
                 || '...  ...updated '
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

   -- Generic procedure for recoding potentially affected maps
   -- Identification of maps by Term name / Pending flag.
   -- Can also be used to recode already-coded terms.  Caution: use in conjunction with other filters.
   -- Main proc needs flags as NUMBER for SQL
    procedure recode_substance_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    ) is

        v_do_term    varchar2(4000 char) := upper(trim(p_do_term));
        v_do_pending number := nvl(p_do_pending, 0);
        v_do_uncoded number := nvl(p_do_uncoded, 0);
        v_do_coded   number := nvl(p_do_coded, 0);
        v_count      number;
    begin
        log_debug('RECODE_SUBSTANCE_MAPS',
                  'BEGIN p_Do_Term='
                  || p_do_term
                  || ', p_Do_Pending='
                  || to_char(p_do_pending)
                  || ', p_Do_Uncoded='
                  || to_char(p_do_uncoded)
                  || ', p_Do_Coded='
                  || to_char(p_do_coded));

      -- Make sure we have the index needed to find the terms quickly
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'RECODE_SUBSTANCE_MAPS', 'CREATE INDEX IDX_MAP_ICSR_SUBSTANCE_TERM_SUBSTANCE_NAME ON MAP_ICSR_SUBSTANCE_TERM (REPORTED_SUBSTANCE_NAME) LOGGING TABLESPACE USERS;'
        );

      -- Uncoded Substance Maps
        v_count := 0;
        log_debug('RECODE_SUBSTANCE_MAPS', 'Start Batch processing of uncoded Substance Map subset...');
        for c_map in (
            select
                m.map_icsr_substance_term_id
            from
                map_icsr_substance_term m
            where
                ( ( ( v_do_term is not null )
                    and ( m.reported_substance_name = v_do_term ) )   -- Do Specific Term
                  or ( ( v_do_pending = 1 )
                       and ( m.stage_coded < 0 ) )                              -- Do Pending?
                  or ( ( v_do_uncoded = 1 )
                       and ( m.mpd_substance_id is null ) )                     -- Do Uncoded?
                  or ( ( v_do_coded = 1 )
                       and ( m.mpd_substance_id is not null ) )                   -- Do Coded?
                        )
            order by
                    case
                        when nvl(m.stage_coded, 0) < 0 then
                            1
                        else
                            0
                    end
                desc,   -- Pending before non-Pending
                    nvl2(m.mpd_substance_id, 1, 0),                               -- Uncoded before coded
                    m.count_instances desc,                                       -- Do most Instances affected first
                    m.count_icsrs desc                                            -- Do most ICSRs affected first
        ) loop
            begin
            -- Recode this Substance Map!
                log_debug('RECODE_SUBSTANCE_MAPS',
                          'Recoding Substance Map #'
                          || v_count
                          || ', MAP_ICSR_SUBSTANCE_TERM_ID='
                          || to_char(c_map.map_icsr_substance_term_id)
                          || '...');

                code_map_icsr_substance(p_map_icsr_substance_id => c_map.map_icsr_substance_term_id);
                log_info('RECODE_SUBSTANCE_MAPS',
                         'Recoding Substance Map #'
                         || v_count
                         || ', MAP_ICSR_SUBSTANCE_TERM_ID='
                         || to_char(c_map.map_icsr_substance_term_id)
                         || '...   ...done!');

                commit;  -- Permitted here
                v_count := v_count + 1;
            exception
                when others then
                    log_error('RECODE_SUBSTANCE_MAPS',
                              'Unexpected exception whilst coding Substance Map ('
                              || to_char(c_map.map_icsr_substance_term_id)
                              || '): '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('RECODE_SUBSTANCE_MAPS',
                 'END p_Do_Term='
                 || p_do_term
                 || ', p_Do_Pending='
                 || to_char(p_do_pending)
                 || ', p_Do_Uncoded='
                 || to_char(p_do_uncoded)
                 || ', p_Do_Coded='
                 || to_char(p_do_coded)
                 || '.  Finished Batch processing of uncoded Substance Map subset!  '
                 || halo_db_util.format_number(v_count)
                 || ' maps processed!');

    end recode_substance_maps;

   -- Wrapper with BOOLEANs flags
    procedure recode_substance_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    ) is

        v_do_pending number :=
            case p_do_pending
                when true then
                    1
                else
                    0
            end;
        v_do_uncoded number :=
            case p_do_uncoded
                when true then
                    1
                else
                    0
            end;
        v_do_coded   number :=
            case p_do_coded
                when true then
                    1
                else
                    0
            end;
    begin
        recode_substance_maps(
            p_do_term    => p_do_term,
            p_do_pending => v_do_pending,
            p_do_uncoded => v_do_uncoded,
            p_do_coded   => v_do_coded
        );
    end recode_substance_maps;

   -- Wrapper (for backwards compatibility) CODE_BY_ICSR_SUBSTANCE_TERM
    procedure code_by_icsr_substance_term (
        p_term         in varchar2,
        p_recode_coded in boolean
    ) is
    begin
        recode_substance_maps(
            p_do_term    => p_term,
            p_do_pending => false,
            p_do_uncoded => false,
            p_do_coded   => p_recode_coded
        );
    end code_by_icsr_substance_term;

   -- Wrapper
    procedure code_by_icsr_substance_term (
        p_term in varchar2
    ) is
    begin
        code_by_icsr_substance_term(
            p_term         => p_term,
            p_recode_coded => false
        );
    end code_by_icsr_substance_term;

   -- Generic procedure for recoding potentially affected maps
   -- Identification of maps by Term name / Pending flag.
   -- Can also be used to recode already-coded terms.  Caution: use in conjunction with other filters.
   -- Main proc needs flags as NUMBER for SQL
    procedure recode_drug_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    ) is

        v_do_term    varchar2(4000 char) := upper(trim(p_do_term));
        v_do_pending number := nvl(p_do_pending, 0);
        v_do_uncoded number := nvl(p_do_uncoded, 0);
        v_do_coded   number := nvl(p_do_coded, 0);
        v_count      number;
    begin
        log_debug('RECODE_DRUG_MAPS',
                  'BEGIN p_Do_Term='
                  || p_do_term
                  || ', p_Do_Pending='
                  || to_char(p_do_pending)
                  || ', p_Do_Uncoded='
                  || to_char(p_do_uncoded)
                  || ', p_Do_Coded='
                  || to_char(p_do_coded));

      -- Make sure we have the index needed to find the terms quickly
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'RECODE_DRUG_MAPS', 'CREATE INDEX HALO.IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME_NVL_CN ON HALO.MAP_REPORTED_TERM (NVL(REPORTED_DRUG_NAME, REPORTED_DRUG_NAME_CN)) LOGGING TABLESPACE USERS;'
        );

      -- Uncoded Drug Maps
        v_count := 0;
        log_debug('RECODE_DRUG_MAPS', 'Start Batch processing of uncoded Drug Map subset...');
        for c_map in (
            select
                m.map_reported_term_id
            from
                map_reported_term m
            where
                ( ( ( v_do_term is not null )
                    and ( nvl(m.reported_drug_name, m.reported_drug_name_cn) = v_do_term ) )   -- Do Specific Term
                  or ( ( v_do_pending = 1 )
                       and ( m.stage_coded < 0 ) )       -- Do Pending?
                  or ( ( v_do_uncoded = 1 )
                       and ( m.mpd_pi_id is null ) )     -- Do Uncoded?
                  or ( ( v_do_coded = 1 )
                       and ( m.mpd_pi_id is not null ) )   -- Do Coded?
                        )
            order by
                    case
                        when nvl(m.stage_coded, 0) < 0 then
                            1
                        else
                            0
                    end
                desc,   -- Pending before non-Pending
                    nvl2(m.mpd_pi_id, 1, 0),                                      -- Uncoded before coded
                    m.count_instances desc,                                       -- Do most Instances affected first
                    m.count_icsrs desc                                            -- Do most ICSRs affected first
        ) loop
            begin
            -- Recode this Drug Map!
                log_debug('RECODE_DRUG_MAPS',
                          'Recoding Drug Map #'
                          || v_count
                          || ', MAP_REPORTED_TERM_ID='
                          || to_char(c_map.map_reported_term_id)
                          || '...');

                code_map_reported_term(p_map_reported_drug_id => c_map.map_reported_term_id);
                code_map_reported_term_whodd(p_map_reported_drug_id => c_map.map_reported_term_id);
                log_info('RECODE_DRUG_MAPS',
                         'Recoding Drug Map #'
                         || v_count
                         || ', MAP_REPORTED_TERM_ID='
                         || to_char(c_map.map_reported_term_id)
                         || '...   ...done!');

                commit;  -- Permitted here
                v_count := v_count + 1;
            exception
                when others then
                    log_error('RECODE_DRUG_MAPS',
                              'Unexpected exception whilst coding ICSR Drug Map ('
                              || to_char(c_map.map_reported_term_id)
                              || '): '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('RECODE_DRUG_MAPS',
                 'END p_Do_Term='
                 || p_do_term
                 || ', p_Do_Pending='
                 || to_char(p_do_pending)
                 || ', p_Do_Uncoded='
                 || to_char(p_do_uncoded)
                 || ', p_Do_Coded='
                 || to_char(p_do_coded)
                 || '.  Finished Batch processing of uncoded Drug Map subset!  '
                 || halo_db_util.format_number(v_count)
                 || ' maps processed!');

    end recode_drug_maps;

   -- Wrapper with BOOLEANs flags
    procedure recode_drug_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    ) is

        v_do_pending number :=
            case p_do_pending
                when true then
                    1
                else
                    0
            end;
        v_do_uncoded number :=
            case p_do_uncoded
                when true then
                    1
                else
                    0
            end;
        v_do_coded   number :=
            case p_do_coded
                when true then
                    1
                else
                    0
            end;
    begin
        recode_drug_maps(
            p_do_term    => p_do_term,
            p_do_pending => v_do_pending,
            p_do_uncoded => v_do_uncoded,
            p_do_coded   => v_do_coded
        );
    end recode_drug_maps;

   -- Wrapper (for backwards compatibility) to RECODE_DRUG_MAPS
    procedure code_by_reported_term (
        p_term         in varchar2,
        p_recode_coded in boolean
    ) is
    begin
        log_debug('CODE_BY_REPORTED_TERM',
                  'BEGIN p_Term='
                  || p_term
                  || ', p_Recode_Coded='
                  || halo_db_util.boolean_to_char(p_recode_coded));

        recode_drug_maps(
            p_do_term    => p_term,
            p_do_pending => false,
            p_do_uncoded => false,
            p_do_coded   => p_recode_coded
        );

        log_debug('CODE_BY_REPORTED_TERM',
                  'END p_Term='
                  || p_term
                  || ', p_Recode_Coded='
                  || halo_db_util.boolean_to_char(p_recode_coded));

    end code_by_reported_term;

   -- Wrapper (for backwards compatibility) CODE_BY_REPORTED_TERM
    procedure code_by_reported_term (
        p_term in varchar2
    ) is
    begin
        log_debug('CODE_BY_REPORTED_TERM', 'BEGIN p_Term=' || p_term);
        code_by_reported_term(
            p_term         => p_term,
            p_recode_coded => false
        );
        log_debug('CODE_BY_REPORTED_TERM', 'END p_Term=' || p_term);
    end code_by_reported_term;

   -- This was Peter's solution for Leo / clients who have the WHODD loaded into the MPD.  It gets the WHODD MPID from the MPD MPIDs. 
    procedure code_icsr_whodd_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

        v_result_whodd_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG'
        );
    begin
        log_debug('CODE_ICSR_WHODD_DRUG',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

        log_info('CODE_ICSR_WHODD_DRUG',
                 'WHODD Coding enabled.  Processing p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision)
                 || ', p_Drug_ID='
                 || p_drug_id);

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- ************************************************ DRUG (G.k.) ************************************************
      -- This procedure writes specific WhoDrug codes back to the dedicated / static WHODrug fields including Korea and Chinese codes. These values are used for outbound reporting only.
      -- This is Peter's initial version which picks the Max WHODD MPID

      -- Dedicated WHODD fields:
      -- WHODRUG_ID       = WHODRUG ID code
      -- WHODRUG_VERSION  = WHODRUG version
      
      /* Set WhoDD MPID and Version for non-concomittant products (uses the internal HALO product dictionary only) */
      /* HLP-1283: Limit the possible (from the map) mapped WhoDrugs to the WhoDrugs available in company dictionary license records */
        update gom_e2br3_g_k tgt
        set
            tgt.whodrug_id = (
                select
                    max(ml.whodrug_mpid) keep(dense_rank first order by e.e_i_9 asc nulls last)  -- Directly mapped WhoDrug ID from Copmpany internal license records
                from
                         gom_e2br3_g_k d
                    join map_reported_term                 m on d.map_reported_term_id = m.map_reported_term_id
                    join mpd_pi_link_mp                    l on m.mpd_pi_id = l.mpd_pi_id -- For WHODrug coding, only suspect products are found via the auto-map 
                    join mpd_mp                            mp on l.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master                mpm on mpm.master_id = mp.master_id
                                                   and mpm.revision = mp.revision
                                                   and nvl(master_deactivated, 0) = 0
                                                   and mpm.master_wf_id = k_company_product_wf_id
                    join gom_process_master_linked_records x on mpm.master_id = x.master_id
                                                                and mpm.revision = x.revision
                    join gom_process_master                lic on lic.master_id = x.linked_master_id
                                                   and lic.current_revision = 1
                                                   and nvl(lic.master_deactivated, 0) = 0
                                                   and lic.master_wf_id = k_company_license_wf_id -- License workflow 
                    join mpd_mp_license                    ml on ml.master_id = lic.master_id
                                              and ml.revision = lic.revision
                    left join gom_e2br3_e                       e on e.master_id = d.master_id
                                               and e.revision = d.revision
                                               and e.e_i_9 = ml.auth_country_code -- Only licenses matching the event country / countries, we sort by this to prioritize records with matching country - if nothing matches we just pick the first
                where
                        d.master_id = tgt.master_id --p_Master_ID
                    and d.revision = tgt.revision  --p_Revision
                    and d.id = tgt.id  --p_Drug_ID
            )
        where
                tgt.master_id = p_master_id
            and tgt.g_k_1 != 2 -- Suspects, interacting etc. - NOT concomittants
            and tgt.revision = p_revision
            and tgt.id = p_drug_id
            and tgt.whodrug_id is null;   -- DL: Dont overwrite new WHODD Coding

      -- Code substances based on direct lookup in WHODrug source tables
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.whodrug_version = v_result_whodd_version,
            tgt.whodrug_id = (
                select
                    sun.substance_id
                from
                    whodd_c_substance sun
                where
                        upper(sun.substance_name) = upper(tgt.g_k_2_3_r_1)
                    and sun.whodd_c_version_id = v_result_whodd_version
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id = p_drug_id
            and tgt.whodrug_id is null   -- DL: Dont overwrite new WHODD Coding
            and exists (
                select
                    1
                from
                    whodd_c_substance sun
                where
                        upper(sun.substance_name) = upper(g_k_2_3_r_1)
                    and sun.whodd_c_version_id = v_result_whodd_version
            );

      -- WhoDD coding - Concomittants (+ suspects not caught in the coding above)

      -------------------------------------------------------------------

      -- Set WhoDD MPID and Version for concomittant products (purely based on the WHODrug Dictionary - no usage of the internal product dictionary or license records)
        update gom_e2br3_g_k tgt
        set
            tgt.whodrug_id = nvl((
               -- First, try to find a direct WHODRUG code match via the override field
                select /*+ ORDERED */
                    mp.product_code
                from
                         mpd_mp mp
                    join gom_process_master mpm on mpm.master_id = mp.master_id
                                                   and mpm.revision = mp.revision
                                                   and mpm.current_revision = 1
                                                   and nvl(mpm.master_deactivated, 0) = 0
                    join mpd_st_source      src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                 and upper(src_mp.sender_local_code) = k_src_slc_who  -- WHODrug ID
                where
                    mp.sender_local_code = tgt.mpid_target_override
            ),
                                 nvl((
               -- Then, try to to find a WHODrug match via the mapped MP(s)
                                             select /*+ ORDERED */
                                                 mp.sender_local_code
                                             from
                                                      gom_e2br3_g_k d
                                                 join map_reported_term  m on d.map_reported_term_id = m.map_reported_term_id
                                                 join mpd_pi_link_mp     l on m.mpd_pi_id = l.mpd_pi_id
                                                 join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                                                 join mpd_st_source      src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                                              and upper(src_mp.sender_local_code) = k_src_slc_who             -- Products loaded from WhoDD
                                                 left join gom_process_master org on org.master_id = mp.mah_org_id
                                                                                     and org.current_revision = 1
                                             where
                                                     d.master_id = p_master_id
                                                 and d.revision = p_revision
                                                 and d.id = tgt.id
                                                 and(org.master_title = d.g_k_3_3 -- Product MAH matches the MAH in the ICSR drug record
                                                     or upper(org.master_title) = 'NOT SPECIFIED' -- Or, Product MAH is "Not specified"
                                                     )
                                                 and rownum = 1 -- If we have multiple hits, pick the first
                                         ),
                                     tgt.whodrug_id  -- Finally, default to original value if nothing is found
                                     ))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id = p_drug_id
            and tgt.whodrug_id is null   -- DL: Dont overwrite new WHODD Coding
            and ( nvl(tgt.g_k_1, 2) = 2
                  or tgt.whodrug_id is null ); -- CONCOMITTANTS or blanks only. In addition, all other types which are not already coded, are picked up by this logic (this would include whodrug coded suspect products)                    

      -- Align the version
        update gom_e2br3_g_k tgt
        set
            tgt.whodrug_version =
                case
                    when tgt.whodrug_id is not null then
                        v_result_whodd_version
                    else
                        null
                end
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id = p_drug_id
            and tgt.whodrug_id is null;   -- DL: Dont overwrite new WHODD Coding
        log_debug('CODE_ICSR_WHODD_DRUG',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_WHODD_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_whodd_drug;

   -- ****************************** HLP-9411: DIRECT WHODD CODING ******************************

    function get_whodd_unique_med_prod_id (
        p_drug_code        in varchar2,
        p_whodd_version_id in number
    ) return varchar2 is

        v_input_drug_code    varchar2(4000 char) := upper(trim(p_drug_code));
        v_result_med_prod_id varchar2(4000 char);
    begin
        log_debug('GET_WHODD_UNIQUE_MED_PROD_ID',
                  'BEGIN p_Drug_Code=' || to_char(p_drug_code));

      -- Get unique Med Prod ID
        if v_input_drug_code is null then
            begin
            -- Get the unique WHODD PK (MPD_PROD_ID) if there is one
                select distinct
                    mp.med_prod_id
                into v_result_med_prod_id
                from
                    whodd_c_med_prod mp
                where
                    mp.drug_code_l5 like v_input_drug_code || '%'
                    and mp.whodd_c_version_id = p_whodd_version_id;

                log_debug('GET_WHODD_UNIQUE_MED_PROD_ID', 'Found unique MED_PROD_ID ('
                                                          || v_result_med_prod_id
                                                          || ') for Drug Code ('
                                                          || p_drug_code
                                                          || ').');

            exception
                when no_data_found then
                    null;
                when too_many_rows then
                    null;
                when others then
                    raise;
            end;

        end if;

        log_debug('GET_WHODD_UNIQUE_MED_PROD_ID',
                  'END p_Drug_Code=' || to_char(p_drug_code));
        return v_result_med_prod_id;
    exception
        when others then
         -- Log Error
            log_error('GET_WHODD_UNIQUE_MED_PROD_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_whodd_unique_med_prod_id;

    procedure code_icsr_whodd_ptpd (
        p_master_id in number,
        p_revision  in number
    ) is

        v_whodd_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG'
        );
    begin
        log_debug('CODE_ICSR_WHODD_PTPD',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if get_coding_preference(p_key => k_coding_via_whodd) then
            log_info('CODE_ICSR_WHODD_PTPD',
                     'WHODD Coding enabled.  Processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision));

            halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

         -- ************************************************ PATIENT PAST DRUG (D.8.r.) ************************************************

         -- Dedicated WHODD fields:
         -- WHODRUG_ID       = WHODRUG ID code
         -- WHODRUG_VERSION  = WHODRUG version
         -- Set WhoDD MPID and Version
            update gom_e2br3_d_8_r tgt
            set
                tgt.whodrug_id = (
                    select /*+ ORDERED */
                        mpid.public_mpid
                    from
                             gom_e2br3_d_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who             -- Products loaded from WhoDD
                        join mpd_st_source     src_mpid on mpid.mpd_st_source_id = src_mpid.mpd_st_source_id
                                                       and upper(src_mpid.sender_local_code) = k_src_slc_who     -- Products loaded from WhoDD, specifically fetch the WhoDD MPID
                    where
                            d.master_id = p_master_id
                        and d.revision = p_revision
                        and d.id = tgt.id
                        and rownum = 1
                )
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.whodrug_id is null   -- DL: Dont overwrite new WHODD Coding
                and tgt.mpid_target_override is not null; -- We only overwrite WHODRUG fields if the override field is populated (either by manual selection or from an intergration)
            update gom_e2br3_d_8_r tgt
            set
                tgt.whodrug_version =
                    case
                        when tgt.whodrug_id is not null then
                            v_whodd_version
                        else
                            null
                    end
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        else
            log_info('CODE_ICSR_WHODD_PTPD',
                     'WHODD Coding DISABLED.  Not processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision));
        end if;

        log_debug('CODE_ICSR_WHODD_PTPD',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_WHODD_PTPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_whodd_ptpd;

    procedure code_icsr_whodd_prpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

        v_whodd_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG'
        );
    begin
        log_debug('CODE_ICSR_WHODD_PRPD',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID="'
                  || p_drug_id
                  || '"');

        if get_coding_preference(p_key => k_coding_via_whodd) then
            log_info('CODE_ICSR_WHODD_PRPD',
                     'WHODD Coding enabled.  Processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);

            halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked
         
         -- ************************************************ PARENT PAST DRUG (D.10.r.) ************************************************

         -- Dedicated WHODD fields:
         -- WHODRUG_ID       = WHODRUG ID code
         -- WHODRUG_VERSION  = WHODRUG version
         -- Set WhoDD MPID and Version
            update gom_e2br3_d_10_8_r tgt
            set
                tgt.whodrug_id = (
                    select /*+ ORDERED */
                     --MPID.PUBLIC_MPID   WHODD_MP_MPID
                        mp.sender_local_code -- WHODRUG ID
                    from
                             gom_e2br3_d_10_8_r d
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid       mpid on l.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source     src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                                                     and upper(src_mp.sender_local_code) = k_src_slc_who             -- Products loaded from WhoDD                    WHERE  D.MASTER_ID = p_Master_ID
                                                     and d.master_id = tgt.master_id
                                                     and d.revision = tgt.revision
                                                     and d.id = tgt.id
                )
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id
                and tgt.whodrug_id is null   -- DL: Dont overwrite new WHODD Coding
                and tgt.mpid_target_override is not null; -- We only overwrite WHODRUG fields if the override field is populated (either by manual selection or from an intergration)
            update gom_e2br3_d_10_8_r tgt
            set
                tgt.whodrug_version =
                    case
                        when tgt.whodrug_id is not null then
                            v_whodd_version
                        else
                            null
                    end
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id;

        else
            log_info('CODE_ICSR_WHODD_PRPD',
                     'WHODD Coding DISABLED.  Not processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

        log_info('CODE_ICSR_WHODD_PRPD',
                 'END p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision)
                 || ', p_Drug_ID="'
                 || p_drug_id
                 || '"');

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_WHODD_PRPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_whodd_prpd;

   -- Single ICSR Chinese Translation
    procedure code_icsr_zh_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is
      --v_ZH_MP_NAME   GOM_E2BR3_G_K.G_K_2_2_CN%TYPE;
    begin
        log_debug('CODE_ICSR_ZH_DRUG',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

        if get_coding_preference(p_key => k_coding_via_whodd_zh) then
            log_info('CODE_ICSR_ZH_DRUG',
                     'WHODD Coding enabled.  Processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);

         -- ************************************************ DRUG (G.k.) ************************************************

         -- Dedicated ZH fields:
         -- G_K_2_2_CN       = Chinese translation of G.k.2.2 (OUTPUT only, never input to coding)
         -- Set G.k.2.2.CN to Chinese name translation if we got a result
         -- G_K_2_2_CN is never an input to coding (unlike G.k.2.2).  It's an output, which may be edited by the user prior to submission to Chinese NCA.
            update gom_e2br3_g_k tgt
            set
                tgt.g_k_2_2_cn = nvl((
                    select /*+ ORDERED */
                        mpn.name_variation     -- Try to find a direct WHODRUG code match via the WHODRUG_ID field (set during processing of Drugs)
                    from
                             mpd_mp mp
                        join gom_process_master mpm on mpm.master_id = mp.master_id
                                                       and mpm.revision = mp.revision
                                                       and mpm.current_revision = 1
                                                       and nvl(mpm.master_deactivated, 0) = 0
                        join mpd_st_source      src_mp on mp.mpd_st_source_id = src_mp.mpd_st_source_id
                        join mpd_mp_name        mpn on mp.mpd_mp_id = mpn.mpd_mp_id
                                                and mpn.language_code = k_lang_code_chinese -- Get Chinese name AND UPPER(SRC_MP.SENDER_LOCAL_CODE) = k_SRC_SLC_WHO  -- WHODrug ID
                    where
                            mp.sender_local_code = tgt.whodrug_id -- This is set by the main Drug coding (CODE_ICSR_WHODD)
                        and rownum = 1
                ),
                                     tgt.g_k_2_2_cn) -- Default to original value if nothing is found
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id
                and tgt.whodrug_id is not null; -- We only overwrite if the WHODRUG_ID is populated fields if the override field is populated (either by manual selection or from an intergration)
        else
            log_info('CODE_ICSR_ZH_DRUG',
                     'WHODD Coding DISABLED.  Not processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

        log_debug('CODE_ICSR_ZH_DRUG',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_ZH_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_zh_drug;

    procedure code_icsr_zh_auth_numb (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is
      --Codes G_K_CN_4 for company products that have the authorization number added
    begin
        log_debug('CODE_ICSR_ZH_AUTH_NUMB',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

        if get_coding_preference(p_key => k_coding_auth_numb_zh) then
            log_info('CODE_ICSR_ZH_AUTH_NUMB',
                     'WHODD Coding enabled.  Processing p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);

         -- ************************************************ DRUG (G.k.) ************************************************
            update gom_e2br3_g_k tgt
            set
                tgt.g_k_cn_4 = nvl((
                    select
                        public_mpid
                    from
                             gom_e2br3_g_k g
                        join map_reported_term  m on g.map_reported_term_id = m.map_reported_term_id
                        join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                        join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
                                                 and pi.nullified_date is null
                        join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
                                          and l.nullified_date is null
                        join gom_process_master gpm on gpm.master_id = mp.master_id
                                                       and gpm.revision = mp.revision
                                                       and current_revision = 1
                        join mpd_mp_mpid        mpid on mpid.mpd_mp_id = mp.mpd_mp_id
                    where
                        mpid.mpd_st_source_id in(
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.source_name = 'China Approval number'
                        )
                        and gpm.current_revision = 1
                        and g.id = tgt.id
                        and pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_mp_mpid_id   -- only code if coded to specific MP level
                        and rownum = 1 -- should always be one value anyway
                ), tgt.g_k_cn_4) -- Default to original value if nothing is found
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id;

        end if;

        log_debug('CODE_ICSR_ZH_AUTH_NUMB',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_ZH_AUTH_NUMB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_zh_auth_numb; 
   
   -- Single ICSR Korean Coding fields
    procedure code_icsr_kr_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

        v_whodrug_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA'
        );
        v_unq_only        number := 0;
    begin
        log_debug('CODE_ICSR_KR_DRUG',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

      -- Get preferences
        v_unq_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                when true then
                    1
                else
                    0
            end;

      -- ************************************************ DRUG (G.k.) ************************************************

      -- Dedicated KR fields:
      -- G_K_2_1_KR_1B = WHODRUG ID code
      -- G_K_2_1_KR_1A = WHODRUG version
      
      -- Set the KR MPID for the WHODD Code
        merge into gom_e2br3_g_k tgt
        using (
            select /*+ ORDERED LEADING(D) */
                d.id,
                case v_unq_only
                    when 1 then
                     -- Unique only
                            case
                                when min(mpid.public_mpid) = max(mpid.public_mpid) then
                                    min(mpid.public_mpid)
                            end
                    else
                     -- Take any
                        min(mpid.public_mpid)      -- Try to find a direct WHODRUG code > Korea match via the WHODRUG_ID field (set during processing of Drugs)
                end as public_mpid
            from
                     gom_e2br3_g_k d
                join mpd_mp             mp on ( mp.sender_local_code = d.whodrug_id )   -- Use WHODRUG_ID to jump straight to WHODD MP
                join mpd_st_source      src_mp on ( mp.mpd_st_source_id = src_mp.mpd_st_source_id )
                                             and ( upper(src_mp.sender_local_code) = k_src_slc_who )   -- Get WHODD Products only
                join gom_process_master mpm on ( mpm.master_id = mp.master_id )
                                               and ( mpm.revision = mp.revision )
                                               and ( mpm.current_revision = 1 )
                                               and ( nvl(mpm.master_deactivated, 0) = 0 )   -- Only latest current Product version
                join mpd_mp_mpid        mpid on ( mp.mpd_mp_id = mpid.mpd_mp_id )   -- Get its MPIDs
                join mpd_st_source      src_mpid on ( mpid.mpd_st_source_id = src_mpid.mpd_st_source_id )
                                               and ( upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link ) -- Get MPID KR Link
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id
                and d.whodrug_id is not null
            group by
                d.id
            having
                min(mpid.public_mpid) is not null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_2_1_kr_1b = nvl(src.public_mpid, tgt.g_k_2_1_kr_1b),   -- Keep existing value if we dont have a new one
            tgt.g_k_2_1_kr_1a =
            case
                when nvl(src.public_mpid, tgt.g_k_2_1_kr_1b) is not null then
                    v_whodrug_version
                else
                    null
            end;   -- Set WhoDD Version
        log_debug('CODE_ICSR_KR_DRUG',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_KR_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_kr_drug;

   -- Single ICSR Korean Coding fields
    procedure code_icsr_kr_ptpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

        v_whodrug_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA'
        );
        v_unq_only        number := 0;
    begin
        log_debug('CODE_ICSR_KR_PTPD',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

      -- Get preferences
        v_unq_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                when true then
                    1
                else
                    0
            end;

      -- ************************************************ PATIENT PAST DRUG (D.8.r.) ************************************************

      -- Dedicated KR fields:
      -- D_8_R_1_KR_1B = WHODRUG ID code
      -- D_8_R_1_KR_1A = WHODRUG version
      
      -- Set the KR MPID for the WHODD Code
        merge into gom_e2br3_d_8_r tgt
        using (
            select /*+ ORDERED LEADING(D) */
                d.id,
                case v_unq_only
                    when 1 then
                     -- Unique only
                            case
                                when min(mpid.public_mpid) = max(mpid.public_mpid) then
                                    min(mpid.public_mpid)
                            end
                    else
                     -- Take any
                        min(mpid.public_mpid)      -- Try to find a direct WHODRUG code > Korea match via the WHODRUG_ID field (set during processing of Drugs)
                end as public_mpid
            from
                     gom_e2br3_d_8_r d
                join mpd_mp             mp on ( mp.sender_local_code = d.whodrug_id )   -- Use WHODRUG_ID to jump straight to WHODD MP
                join mpd_st_source      src_mp on ( mp.mpd_st_source_id = src_mp.mpd_st_source_id )
                                             and ( upper(src_mp.sender_local_code) = k_src_slc_who )   -- Get WHODD Products only
                join gom_process_master mpm on ( mpm.master_id = mp.master_id )
                                               and ( mpm.revision = mp.revision )
                                               and ( mpm.current_revision = 1 )
                                               and ( nvl(mpm.master_deactivated, 0) = 0 )   -- Only latest current Product version
                join mpd_mp_mpid        mpid on ( mp.mpd_mp_id = mpid.mpd_mp_id )   -- Get its MPIDs
                join mpd_st_source      src_mpid on ( mpid.mpd_st_source_id = src_mpid.mpd_st_source_id )
                                               and ( upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link ) -- Get MPID KR Link
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id
                and d.whodrug_id is not null
            group by
                d.id
            having
                min(mpid.public_mpid) is not null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.d_8_r_1_kr_1b = nvl(src.public_mpid, tgt.d_8_r_1_kr_1b),   -- Keep existing value if we dont have a new one
            tgt.d_8_r_1_kr_1a =
            case
                when nvl(src.public_mpid, tgt.d_8_r_1_kr_1b) is not null then
                    v_whodrug_version
                else
                    null
            end;   -- Set WhoDD Version
        log_info('CODE_ICSR_KR_PTPD',
                 'END p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision)
                 || ', p_Drug_ID='
                 || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_KR_PTPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_kr_ptpd;

   -- Single ICSR Korean Coding fields
    procedure code_icsr_kr_prpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

        v_whodrug_version varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Dictionaries',
            p_key       => 'WHODRUG KOREA'
        );
        v_unq_only        number := 0;
    begin
        log_debug('CODE_ICSR_KR_PRPD',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || p_drug_id);

      -- Get preferences
        v_unq_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_kr_link_only_unq)
                when true then
                    1
                else
                    0
            end;

      -- ************************************************ PARENT PAST DRUG (D.10.r.) ************************************************

      -- Dedicated KR fields:
      -- D_10_8_R_1_KR_1B = WHODRUG ID code
      -- D_10_8_R_1_KR_1A = WHODRUG version
      
      -- Set the KR MPID for the WHODD Code
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select /*+ ORDERED LEADING(D) */
                d.id,
                case v_unq_only
                    when 1 then
                     -- Unique only
                            case
                                when min(mpid.public_mpid) = max(mpid.public_mpid) then
                                    min(mpid.public_mpid)
                            end
                    else
                     -- Take any
                        min(mpid.public_mpid)      -- Try to find a direct WHODRUG code > Korea match via the WHODRUG_ID field (set during processing of Drugs)
                end as public_mpid
            from
                     gom_e2br3_d_10_8_r d
                join mpd_mp             mp on ( mp.sender_local_code = d.whodrug_id )   -- Use WHODRUG_ID to jump straight to WHODD MP
                join mpd_st_source      src_mp on ( mp.mpd_st_source_id = src_mp.mpd_st_source_id )
                                             and ( upper(src_mp.sender_local_code) = k_src_slc_who )   -- Get WHODD Products only
                join gom_process_master mpm on ( mpm.master_id = mp.master_id )
                                               and ( mpm.revision = mp.revision )
                                               and ( mpm.current_revision = 1 )
                                               and ( nvl(mpm.master_deactivated, 0) = 0 )   -- Only latest current Product version
                join mpd_mp_mpid        mpid on ( mp.mpd_mp_id = mpid.mpd_mp_id )   -- Get its MPIDs
                join mpd_st_source      src_mpid on ( mpid.mpd_st_source_id = src_mpid.mpd_st_source_id )
                                               and ( upper(src_mpid.sender_local_code) = k_src_slc_who_kr_link ) -- Get MPID KR Link
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id
                and d.whodrug_id is not null
            group by
                d.id
            having
                min(mpid.public_mpid) is not null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.d_10_8_r_1_kr_1b = nvl(src.public_mpid, tgt.d_10_8_r_1_kr_1b),   -- Keep existing value if we dont have a new one
            tgt.d_10_8_r_1_kr_1a =
            case
                when nvl(src.public_mpid, tgt.d_10_8_r_1_kr_1b) is not null then
                    v_whodrug_version
                else
                    null
            end;   -- Set WhoDD Version
        log_info('CODE_ICSR_KR_PRPD',
                 'END p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision)
                 || ', p_Drug_ID='
                 || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_KR_PRPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_kr_prpd;

    procedure code_icsr_drug (
        p_master_id       in number,
        p_revision        in number,
        p_drug_id         in number,
        p_report_date     in date,
        p_report_prd_type in number,
        p_coding_scope    in number,
        p_lang_code       in varchar2
    ) is
   
      -- Input for Report
      --v_Report_Date             MAP_REPORTED_TERM.FIRST_REPORTED%TYPE;      
        v_report_prd_type            number := nvl(p_report_prd_type, mpd_lookups.k_product_type_medicine_id);
        v_coding_scope               number := nvl(p_coding_scope, mpd_lookups.k_at_authorised_id);

      -- Inputs for Product
        v_phpid_code                 map_reported_term.reported_phpid%type;
        v_phpid_code_override        map_reported_term.reported_phpid%type;
        v_mpid_code                  map_reported_term.reported_mpid%type;
        v_mpid_code_override         map_reported_term.reported_mpid%type;
        v_drug_name                  map_reported_term.reported_drug_name%type;
        v_drug_name_override         map_reported_term.reported_drug_name%type;
        v_drug_name_local            map_reported_term.reported_drug_name_cn%type;
        v_invented_name              map_reported_term.invented_name%type;
        v_scientific_name            map_reported_term.scientific_name%type;
        v_trademark_name             map_reported_term.trademark_name%type;
        v_strength_name              map_reported_term.strength_name%type;
        v_pharm_form_name            map_reported_term.pharm_form_name%type;
        v_auth_num                   map_reported_term.reported_auth_num%type;
        v_auth_country               map_reported_term.reported_auth_country%type;
        v_company                    map_reported_term.reported_company%type;
        v_mig_coded_term             map_reported_term.reported_drug_name%type;
        v_mig_coded_level            map_reported_term.mig_coded_level%type;
        v_mig_coded_code             map_reported_term.mig_coded_code%type;
        v_blinded_reported_flag      gom_e2br3_g_k.g_k_2_5%type;
        v_whodd_version              map_reported_term.whodd_version%type;
        v_language_code              map_reported_term.language_code%type;

      -- Outputs for Product
        v_map_reported_term_id       number;
        v_target_pi_id               number;
        v_specific_target_mp         varchar2(60 char);
        v_sci_code                   map_reported_term.scientific_code%type;
        v_phf_coding_source_slc      varchar2(100 char);

      -- Flags/temporary
        v_intensive_monitoring_count number;
        v_changed_flag               boolean;
        v_rows_affected              number;
        v_whodd_version_en_id        number;

      -- Config
        k_blinded_terms_regexp       constant varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Coding',
            p_key       => k_coding_icsr_drug_blinded_terms
        );
    begin
        log_debug('CODE_ICSR_DRUG', 'BEGIN p_Master_ID='
                                    || p_master_id
                                    || ', p_Revision='
                                    || p_revision
                                    || ', p_Drug_ID="'
                                    || p_drug_id
                                    || '", p_Report_Date="'
                                    || p_report_date
                                    || '", p_Report_Prd_Type="'
                                    || p_report_prd_type
                                    || '", p_Coding_Scope="'
                                    || p_coding_scope
                                    || '", p_Lang_Code="'
                                    || p_lang_code
                                    || '"');

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- **************************************************** Code Dosage first to get Pharm Form coded + Strength ****************************************************
        code_icsr_drug_dosage(
            p_master_id    => p_master_id,
            p_revision     => p_revision,
            p_drug_id      => p_drug_id,
            p_coding_scope => v_coding_scope
        );

      -- **************************************************** CLEAN DRUG ****************************************************

        log_info('CODE_ICSR_DRUG', 'BEGIN DRUG_NAME_OVERRIDE='
                                   || v_drug_name_override
                                   || ', MPID_TARGET_OVERRIDE='
                                   || v_mpid_code_override
                                   || ', PHPID_TARGET_OVERRIDE='
                                   || v_phpid_code_override);

        log_debug('CODE_ICSR_DRUG', 'Move "Specific MP: PRDxxxx" HALO_CODE from DRUG_NAME_OVERRIDE fields to to MPID/PhPID fields...'
        );

      -- DRUG: Move "Specific MP: PRDxxxx" HALO_CODE into MPID field
        update gom_e2br3_g_k tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PRD|PGR|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
            and tgt.id = p_drug_id;

      -- DRUG: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE 
        update gom_e2br3_g_k tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PRD|PGR|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2)   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- DRUG: Strip "Specific PhP: PHPxxxx" from GOM_E2BR3_G_K.DRUG_NAME_OVERRIDE if PHPID_TARGET_OVERRIDE = HALO_CODE 
        update gom_e2br3_g_k tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.phpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)'
            , 1, 1, null,
                                                          2)   -- Where PHPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- Move PhPID to MPID
        update gom_e2br3_g_k tgt
        set
            tgt.phpid_target_override = null,
            tgt.mpid_target_override = tgt.phpid_target_override
        where
            regexp_like ( tgt.phpid_target_override,
                          '(PRD|PGR|LIC|UNS)[0-9]+' )
            and tgt.mpid_target_override is null
            and tgt.id = p_drug_id;

      -- Move MPID to PhPID
        update gom_e2br3_g_k tgt
        set
            tgt.phpid_target_override = tgt.mpid_target_override,
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          '(PHP|SUB|SIG|SCP)[0-9]+' )
            and tgt.phpid_target_override is null
            and tgt.id = p_drug_id;

      -- **** CODE DRUG LEVEL EU PHARM FORM to MPD ****

      --   G_K_2_2_EU_5_FORM_NAME = EU Pharm Form free text
      --   MPD_ST_PHARM_FORM_ID   = MPD Coding result

      -- Clear coded EU Pharm Form (MPD)
        log_debug('CODE_ICSR_DRUG', 'Clearing EU Pharm Form by Name (coded to MPD)...');
        update gom_e2br3_g_k tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.mpd_st_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG',
                 'Clearing EU Pharm Form by Name (coded to MPD)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- 1. Code Pharm Form by Name (EN) - G_K_2_2_EU_5_FORM_NAME (prefer EDQM match) 
        log_debug('CODE_ICSR_DRUG', 'Code Pharm Form by Name (G_K_2_2_EU_5_FORM_NAME) to MPD (prefer EDQM)...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                src2.id,
                src2.mpd_st_pharm_form_id
            from
                (
                    select
                        d.id,
                        pf.mpd_st_pharm_form_id,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k d
                        join mpd_st_pharm_form   pf on upper(d.g_k_2_2_eu_5_form_name) = upper(pf.pharm_form_name)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                                                     and upper(s.sender_local_code) = v_phf_coding_source_slc
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG',
                 'Code Pharm Form by Name (G_K_2_2_EU_5_FORM_NAME) to MPD (prefer EDQM)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** CODE DRUG LEVEL EU PHARM FORM to WHODD ****

      --   G_K_2_2_EU_5_FORM_NAME = EU Pharm Form free text
      --   WHO_PHARM_FORM_ID      = WHO Coding result

      -- Clear coded EU Pharm Form (WHO)
        log_debug('CODE_ICSR_DRUG', 'Clearing EU Pharm Form by Name (coded to WHO)...');
        update gom_e2br3_g_k tgt
        set
            tgt.who_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.who_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG',
                 'Clearing EU Pharm Form by Name (coded to WHO)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- Get WHODD Versions
        v_whodd_version := get_whodd_c_version;
        v_whodd_version_en_id := get_whodd_c_version_id(
            p_short_version => v_whodd_version,
            p_lang_code     => k_lang_code_english
        );

      -- 1. Code Pharm Form by Name (EN) - G_K_2_2_EU_5_FORM_NAME (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_DRUG', 'Code Pharm Form by Name (G_K_2_2_EU_5_FORM_NAME) to WHODD...');
        merge into gom_e2br3_g_k tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_g_k d
                join whodd_c_pharm_form pf on upper(d.g_k_2_2_eu_5_form_name) = upper(pf.form_text)
            where
                    d.id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_en_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG',
                 'Code Pharm Form by Name (G_K_2_2_EU_5_FORM_NAME) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **************************************************** RECODE DRUG VIA MAP ****************************************************

      -- Get input fields for coding the Drug - always upper trim
      -- TODO: Also need to know the type of report (Development/Authorised)
        log_debug('CODE_ICSR_DRUG', 'Fetching fields from ICSR Drug for Map...');
        select
            upper(trim(coalesce(d.mpid_target_override, d.g_k_2_1_1b)))                   reported_mpid,
            upper(trim(d.mpid_target_override))                                           mpid_override,           -- MPID Override only
            upper(trim(coalesce(d.phpid_target_override, d.g_k_2_1_2b)))                  reported_phpid,
            upper(trim(d.phpid_target_override))                                          phpid_override,          -- PHPID Override only
            upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.g_k_2_2))) reported_drug_name,
            upper(trim(coalesce(d.g_k_2_2_local, d.g_k_2_2_cn)))                          reported_drug_name_local,   -- HLP-4383: New DKMA extensions - supersede with local coding
            upper(trim(d.drug_name_override))                                             drug_name_override,      -- Drug Name Override only
            upper(trim(d.g_k_2_2_eu_1_invented_name))                                     invented_name,           -- HLP-4383: New DKMA extensions
            trim(d.g_k_2_2_eu_2_scientific_name)                                          scientific_name,         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.g_k_2_2_eu_3_trademark_name))                                    trademark_name,          -- HLP-4383: New DKMA extensions
            trim(d.g_k_2_2_eu_4_strength_name)                                            strength_name,           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.g_k_2_2_eu_5_form_name))                                         pharm_form_name,         -- HLP-4383: New DKMA extensions
            upper(trim(d.g_k_3_1))                                                        reported_auth_num,
            upper(trim(d.g_k_3_2))                                                        reported_auth_country,
            upper(trim(d.g_k_3_3))                                                        reported_company,
         --D.SCIENTIFIC_CODE                                                               SCIENTIFIC_CODE,         -- HLP-6175: Strength is case sensitive
            upper(trim(d.migration_drug_term))                                            migration_drug_term,     -- Migration Drug Term (what the Drug has already been coded to)
            upper(trim(d.migration_drug_type))                                            mig_coded_level,         -- Migration Drug Level (the level which the Drug has already been coded to)
            upper(trim(d.migration_drug_code))                                            mig_coded_code,          -- Migration Drug Code (the specific original target the Drug has already been coded to)
            upper(trim(g_k_2_5))                                                          reported_blinded_flag,   -- Blinded_Reported_Flag
         --p_Report_Date                                                                   REPORT_DATE,
            p_report_prd_type                                                             report_type,
            p_lang_code                                                                   language_code
        into
            v_mpid_code,                                                                    -- REPORTED_MPID
            v_mpid_code_override,                                                           -- MPID_OVERRIDE
            v_phpid_code,                                                                   -- REPORTED_PHPID
            v_phpid_code_override,                                                          -- PHPID_OVERRIDE
            v_drug_name,                                                                    -- REPORTED_DRUG_NAME
            v_drug_name_local,                                                              -- REPORTED_DRUG_NAME_LOCAL
            v_drug_name_override,                                                           -- DRUG_NAME_OVERRIDE
            v_invented_name,                                                                -- INVENTED_NAME  
            v_scientific_name,                                                              -- SCIENTIFIC_NAME    
            v_trademark_name,                                                               -- TRADEMARK_NAME
            v_strength_name,                                                                -- STRENGTH_NAME
            v_pharm_form_name,                                                              -- PHARM_FORM_NAME
            v_auth_num,                                                                     -- REPORTED_AUTH_NUM
            v_auth_country,                                                                 -- REPORTED_AUTH_COUNTRY
            v_company,                                                                      -- REPORTED_COMPANY
         --v_Sci_Code,                                                                     -- SCIENTIFIC_CODE   
            v_mig_coded_term,                                                               -- MIGRATION_DRUG_TERM 
            v_mig_coded_level,                                                              -- MIG_CODED_LEVEL
            v_mig_coded_code,                                                               -- MIG_CODED_CODE
            v_blinded_reported_flag,                                                        -- REPORTED_BLINDED_FLAG
         --v_Report_Date,                                                                  -- REPORT_DATE
            v_report_prd_type,                                                              -- REPORT_TYPE
            v_language_code                                                                 -- LANGUAGE_CODE
        from
            gom_e2br3_g_k d
        where
            d.id = p_drug_id;

      -- *** CROSS-POPULATE FIRST ***

      -- Make sure all of the child substances are coded, since they are needed to code the Drug using the Scientific Product!
      -- Loop through all Substances in the Drug
        log_debug('CODE_ICSR_DRUG', 'Processing child Substances for p_Master_ID='
                                    || p_master_id
                                    || ', p_Revision='
                                    || p_revision
                                    || ', p_Drug_ID='
                                    || p_drug_id);

        for c_sub in (
            select
                s.id as pk
            from
                gom_e2br3_g_k_2_3_r s
            where
                s.product_id = p_drug_id
        ) loop
         -- Code each Substance
            code_icsr_drug_sub(
                p_master_id    => p_master_id,
                p_revision     => p_revision,
                p_drug_id      => p_drug_id,
                p_substance_id => c_sub.pk
            );
        end loop;   -- Processing Substances

      -- Get the Sci Code for this Drug (represents the child Substances)
        log_debug('CODE_ICSR_DRUG', 'Generating Scientific Product from coded ICSR Substances for Drug Map...');
        v_sci_code := get_sci_code_for_icsr_drug(p_drug_id);

      -- Get or create the Drug Map
        log_debug('CODE_ICSR_DRUG', 'Generating ICSR Drug Map...');
        v_map_reported_term_id := generate_drg_map(
            p_mpid_code           => v_mpid_code,
            p_phpid_code          => v_phpid_code,
            p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
            p_drug_name_local     => v_drug_name_local,
            p_invented_name       => v_invented_name,
            p_scientific_name     => v_scientific_name,
            p_trademark_name      => v_trademark_name,
            p_strength_name       => v_strength_name,
            p_pharm_form_name     => v_pharm_form_name,
            p_auth_num            => v_auth_num,
            p_auth_country        => v_auth_country,
            p_company             => v_company,
            p_sci_code            => v_sci_code,
            p_mig_coded_level     => v_mig_coded_level,
            p_mig_coded_code      => v_mig_coded_code,
            p_first_reported_date => p_report_date,
            p_report_prd_type     => v_report_prd_type,
            p_coding_scope        => v_coding_scope,
            p_origin              => k_origin_drug,
            p_whodd_version       => v_whodd_version,
            p_language_code       => v_language_code
        );

        log_info('CODE_ICSR_DRUG', 'Generated ICSR Drug Map for p_Master_ID='
                                   || p_master_id
                                   || ', p_Revision='
                                   || p_revision
                                   || ', p_Drug_ID='
                                   || p_drug_id
                                   || ', v_Map_Reported_Term_ID='
                                   || v_map_reported_term_id);

      -- Update the ICSR Drug, and point it to this Drug Map record
      -- Also update the Scientific Code we just regenerated
        log_debug('CODE_ICSR_DRUG', 'Updating ICSR Drug with Map...');
        update gom_e2br3_g_k tgt
        set
            tgt.map_reported_term_id = v_map_reported_term_id,
            tgt.scientific_code = v_sci_code
        where
            tgt.id = p_drug_id;
      
      -- Code Map Drug, if the Map is new
        if k_always_recode_map
        or not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
            log_debug('CODE_ICSR_DRUG', 'Coding map for p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision
                                        || ', p_Drug_ID='
                                        || p_drug_id
                                        || ', v_Map_Reported_Term_ID='
                                        || v_map_reported_term_id);

            code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
            code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
        end if;

      -- ************************************************ LOWER CODING ************************************************

      -- Lower the coding
        if get_coding_preference(p_key => k_coding_icsr_drug_lower) then
            log_debug('CODE_ICSR_DRUG', 'Lowering coding of ICSR Drug Map...');
            lower_coding(p_map_reported_drug_id => v_map_reported_term_id);
        end if;

      -- ************************************************ BLINDED DERIVED FLAG ************************************************

      -- Check if Blinded was Reported.  (Does NOT depend on Coding)
      -- Peter says only set the Blinded Suggested flag if the R3 field doesn't tell us either way
        if mpd_lookups.get_boolean_id(v_blinded_reported_flag) is null then
         -- Set the Blinded Derived flag
            update gom_e2br3_g_k d
            set
                d.blinded_derived_flag =
                    case
                        when regexp_count(v_drug_name, k_blinded_terms_regexp) > 0 then
                            1
                        else
                            0
                    end
            where
                d.id = p_drug_id;

        end if;

      -- ************************************************ ADDITIONAL MONITORING FLAG ************************************************
      
      -- Check for Intensive Monitoring ("Black Triangle" for MHRA) and set TAG - depends on Drug Coding
        select
            count(1)
        into v_intensive_monitoring_count
        from
                 gom_e2br3_g_k d
            join map_reported_term  m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
            join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
            join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
        where
                d.id = p_drug_id
            and mp.additional_monitoring = k_intensive_mon_flag_true;

      -- Set Intensive Monitoring / Black Triangle flag on the ICSR Drug
        if v_intensive_monitoring_count is not null then
            update gom_e2br3_g_k d
            set
                d.black_triangle_flag =
                    case
                        when v_intensive_monitoring_count >= 1 then
                            1
                        else
                            0
                    end
            where
                d.id = p_drug_id;

        end if;

      -- ************************************************ CODING LOCK-IN ************************************************

      -- Get the result of coding the term
        log_debug('CODE_ICSR_DRUG', 'Getting the target PI of ICSR Drug Map...');
        v_target_pi_id := get_target_pi_from_map(v_map_reported_term_id);

      -- As agreed with Martin:  Lock in coding if the target is a single unique Medicinal Product
        log_debug('CODE_ICSR_DRUG', 'Getting the specific target unique MP of ICSR Drug Map...');
        v_specific_target_mp := get_specific_mp_halo_code_from_pi(v_target_pi_id,
                                                                  p_exclude_suppressed => 1);
        if v_specific_target_mp is not null then

         -- Track if anything changes
            v_changed_flag := false;

         -- Lock-in for Martin:  Lock in Drug Name Override if the target is one unique Medicinal Product
            if
                get_coding_preference(p_key => k_coding_icsr_drug_set_drug_name_or)
                and ( v_drug_name_override is null )
            then

            -- Get MP Drug Name
                v_drug_name_override := mpd_lookups.get_mp_name(p_halo_code_mp => v_specific_target_mp);

            -- Set the Drug Name Override to the resulting coded target Product Name Variation
            -- An adverse affect of doing this is the coding is 'locked in' and will never update to track changes in the Product Dictionary
                log_debug('CODE_ICSR_DRUG', 'Locking in Specific Drug Name Override for p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ', v_Drug_Name_Override='
                                            || v_drug_name_override);

                update gom_e2br3_g_k d
                set
                    d.drug_name_override = v_drug_name_override
                where
                    d.id = p_drug_id;

            -- For new map - new override value takes precedence as new input
            -- v_Drug_Name_Override is used for map - no need to set var here
                v_changed_flag := true;
            end if;

         -- Lock-in for Martin:  Lock in MPID Target Override if the target is one unique Medicinal Product
            if --GET_CODING_PREFERENCE (p_Key => k_CODING_ICSR_DRUG_SET_MPID_OR) AND   -- HLP-10097: We always want to set MPIDs. If we don't aggregate views will break
             ( v_mpid_code_override is null ) then

            -- Get the MPID (we already did before this block!)
                v_mpid_code_override := v_specific_target_mp;

            -- Set the MPID Target Override to the HALO_CODE of the unique MP
            -- An adverse affect of doing this is the coding is 'locked in' and will never update to track changes in the Product Dictionary
                log_debug('CODE_ICSR_DRUG', 'Locking in Specific MPID Target Override for p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ' to v_specific_target_MP='
                                            || v_specific_target_mp);

                update gom_e2br3_g_k d
                set
                    d.mpid_target_override = v_specific_target_mp
                where
                    d.id = p_drug_id;

            -- For new map - new override value takes precedence as new input
                v_mpid_code := v_specific_target_mp;
                v_changed_flag := true;
            end if;

         -- Lock-in for Martin:  Lock in PhPID Target Override if the target is one unique Medicinal Product
            if
                get_coding_preference(p_key => k_coding_icsr_drug_set_phpid_or)
                and ( v_phpid_code_override is null )
            then

            -- Get the PhPID from the MPID
                v_phpid_code_override := get_specific_php_halo_code_from_prd_halo_code(p_halo_code_mp => v_specific_target_mp);

            -- Set the PhPID Target Override to the HALO_CODE of the unique MP
            -- An adverse affect of doing this is the coding is 'locked in' and will never update to track changes in the Product Dictionary
                log_debug('CODE_ICSR_DRUG', 'Locking in Specific PHPID Target Override for p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ' to v_specific_target_PHP='
                                            || v_specific_target_mp);

                update gom_e2br3_g_k d
                set
                    d.phpid_target_override = v_phpid_code_override
                where
                    d.id = p_drug_id;

            -- For new map - new override value takes precedence as new input
                v_phpid_code := v_phpid_code_override;
                v_changed_flag := true;
            end if;

         -- The override fields we just set are supposed to be user INPUTS to coding.  So now that we've updated these fields, the ICSR Drug points to the wrong map! 
         -- Has the input to coding changed?
            if v_changed_flag then

            -- Ooo, the inputs to coding have changed!  Need to generate a new map.
            -- Get or create the Drug Map
                v_map_reported_term_id := generate_drg_map(
                    p_mpid_code           => v_mpid_code,
               --p_MPID_Code_Override      => v_MPID_Code_Override,
                    p_phpid_code          => v_phpid_code,
               --p_PhPID_Code_Override     => v_PhPID_Code_Override,
                    p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
                    p_drug_name_local     => v_drug_name_local,
               --p_Drug_Name_Override      => v_Drug_Name_Override,
                    p_invented_name       => v_invented_name,
                    p_scientific_name     => v_scientific_name,
                    p_trademark_name      => v_trademark_name,
                    p_strength_name       => v_strength_name,
                    p_pharm_form_name     => v_pharm_form_name,
                    p_auth_num            => v_auth_num,
                    p_auth_country        => v_auth_country,
                    p_company             => v_company,
                    p_sci_code            => v_sci_code,
               --p_Mig_Coded_Term          => v_Mig_Coded_Term,
                    p_mig_coded_level     => v_mig_coded_level,
                    p_mig_coded_code      => v_mig_coded_code,
               --p_Blinded_Reported_Flag   => v_Blinded_Reported_Flag,
                    p_first_reported_date => p_report_date,
                    p_report_prd_type     => v_report_prd_type,
                    p_coding_scope        => v_coding_scope,
                    p_origin              => k_origin_drug,
                    p_whodd_version       => v_whodd_version,
                    p_language_code       => v_language_code
                );

                log_debug('CODE_ICSR_DRUG', 'Fetched Drug Map for (specific MPID) p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ', v_Map_Reported_Term_ID='
                                            || v_map_reported_term_id);

            -- Ooo, we have a new Map, now the ICSR Drug needs updating again.
            -- Update the ICSR Drug, and point it to this Drug Map record
                log_debug('CODE_ICSR_DRUG', 'Updating ICSR Drug with Map...');
                update gom_e2br3_g_k d
                set
                    d.map_reported_term_id = v_map_reported_term_id
                where
                    d.id = p_drug_id;
            
            -- Ooo, there's a new map!  It needs coding.
            -- Code Map Drug, if the Map is new
                if k_always_recode_map
                or not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
                    log_debug('CODE_ICSR_DRUG', 'Coding map for (specific MPID) p_Master_ID='
                                                || p_master_id
                                                || ', p_Revision='
                                                || p_revision
                                                || ', p_Drug_ID='
                                                || p_drug_id
                                                || ', v_Map_Reported_Term_ID='
                                                || v_map_reported_term_id);

                    code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
                    code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
                end if;

            end if;

        end if;   -- Single specific MP

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

      -- ************************************************ IDF JP DIRECT CODING ************************************************
      
      -- IDF JP Direct coding by local name
      -- This should be BEFORE WHODD Direct coding, because its more precise
        if get_coding_preference(p_key => k_coding_idf_jp_direct) then
            log_info('CODE_ICSR_DRUG',
                     'Calling CODE_ICSR_IDF_JP_DIRECT_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_idf_jp_direct_drug(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_DRUG',
                     'Coding to IDF JP Direct DISABLED.  Not calling CODE_ICSR_IDF_JP_DIRECT_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ WHODD FIELDS ************************************************

      -- WHODD coding derived from PI coding
        if get_coding_preference(p_key => k_coding_via_whodd) then
            log_info('CODE_ICSR_DRUG',
                     'Calling CODE_ICSR_WHODD_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_whodd_drug(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_WHODD_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ KOREAN MPID FROM MPD ************************************************

      -- Korean MPID from MPD
        if get_coding_preference(p_key => k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_DRUG',
                     'Calling CODE_ICSR_KR_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_kr_drug(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_KR_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ CHINESE TRANSLATIONS ************************************************

      -- Chinese name(s) from MPD
        if get_coding_preference(p_key => k_coding_via_whodd_zh) then
            log_info('CODE_ICSR_DRUG',
                     'Calling CODE_ICSR_ZH_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_zh_drug(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_DRUG',
                     'WHODD ZH Coding DISABLED.  Not calling CODE_ICSR_ZH_DRUG for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ CHINESE AUTHORIZATION NUMBERS ************************************************

      -- Chinese Authorization numbers from MPD
        if get_coding_preference(p_key => k_coding_auth_numb_zh) then
            log_info('CODE_ICSR_DRUG',
                     'Calling CODE_ICSR_ZH_AUTH_NUMB for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_zh_auth_numb(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_DRUG',
                     'ZH Auth Number Coding DISABLED.  Not calling CODE_ICSR_ZH_AUTH_NUMB for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ DISSOLVE AGGREGATE-LEVEL CODING TO SUBSTANCES FOR DKMA ************************************************

      -- HLP-4175: Dissolve Products into Substances for DKMA.
        log_debug('CODE_ICSR_DRUG', 'Checking if we should augment substances, for specific target MP='
                                    || v_specific_target_mp
                                    || '...');
        if
            get_coding_preference(p_key => k_coding_icsr_drug_augment_substances)
            and ( (
                ( v_specific_target_mp is not null )
                and ( get_coding_preference(p_key => k_coding_icsr_drug_augment_substances_even_for_mp) )
            )
            or ( v_specific_target_mp is null ) )
        then

         -- HLP-6185: Delete reported Substances first BEGIN
            log_debug('CODE_ICSR_DRUG', 'Deleting ICSR Substances prior to augmenting substances from Drug, for specific target MP='
                                        || v_specific_target_mp
                                        || '...');
            if get_coding_preference(p_key => k_coding_icsr_drug_augment_substances_delete_first) then

            -- Augment the Substance table
                log_debug('CODE_ICSR_DRUG', 'Deleting Drug Substances not belonging to coded product prior to augmentation...');
                delete gom_e2br3_g_k_2_3_r tgt
                where
                        tgt.product_id = p_drug_id
                    and not exists (
               -- Substances belonging to the coded product
                        select
                            1
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term       m on d.map_reported_term_id = m.map_reported_term_id   -- Get the coded Drug
                            join mpd_pi                  pi on m.mpd_pi_id = pi.mpd_pi_id   -- AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment
                            join mpd_sp_link_pi          x on pi.mpd_pi_id = x.mpd_pi_id    -- Go to Scientific Product
                            join mpd_sp_ing              i on x.mpd_sp_id = i.mpd_sp_id     -- Get the Ingredients
                            join gom_e2br3_g_k_2_3_r     s on tgt.id = s.id
                            join map_icsr_substance_term sm on s.map_icsr_substance_term_id = sm.map_icsr_substance_term_id
                                                               and sm.mpd_substance_id = i.mpd_substance_id
                        where
                            d.id = tgt.product_id
                    )
                    and exists (
              -- Substance belongs to a coded product
                        select
                            2
                        from
                                 gom_e2br3_g_k d
                            join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                        where
                                d.id = tgt.product_id
                            and m.mpd_pi_id is not null
                    );

                v_rows_affected := sql%rowcount;
                log_info('CODE_ICSR_DRUG',
                         'Deleting Drug Substances not belonging to coded product prior to augmentation...  deleted '
                         || to_char(v_rows_affected)
                         || ' records!');
            end if;  -- HLP-6185: Delete reported Substances first END

         -- Augment the Substance table
            log_debug('CODE_ICSR_DRUG', 'Augmenting reported Drug Substances...');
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
               -- Should come from PI --> MPD_SP_LINK_PI --> MPD_SP --> MPD_SP_ING --> MPD_SUBSTANCE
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
                                              and pi.nullified_date is null   -- AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment   -- HLP-7144: Nullified_date check added.
                            join mpd_sp_link_pi    x on pi.mpd_pi_id = x.mpd_pi_id
                                                     and x.nullified_date is null   -- Go to Scientific Product   -- HLP-7144: Nullified_date check added.
                            join mpd_sp            sp on x.mpd_sp_id = sp.mpd_sp_id
                                              and sp.nullified_date is null  -- HLP-7144: Added MPD_SP for nullification check
                            join mpd_sp_ing        i on sp.mpd_sp_id = i.mpd_sp_id   -- Get the Ingredients
                            join mpd_substance     s on i.mpd_substance_id = s.mpd_substance_id   -- We need to get the HALO_CODE of the coded Substances
                            left join gom_lv            lk_uom on lk_uom.lv_refid = k_gom_lv_ref_id_uom
                                                       and lk_uom.lv_numval1 = i.low_amount_numer_unit_id   -- Get UoM which may be absent
                        where
                                d.id = p_drug_id
                            and nvl(i.ingredient_role_id, mpd_pi_sp.k_irt_active_id) = mpd_pi_sp.k_irt_active_id
                        group by
                            d.id,
                            d.master_id,
                            d.revision,
                            s.halo_code   -- One record per Drug and distinct Substance ingredient from the coded Drug
                        union
               -- Fallback via PI --> MPD_PI_LINK_MP --> MPD_MP --> MPD_MP_PP --> MPD_MP_PP_ING --> MPD_SUBSTANCE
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
                                              and pi.nullified_date is null   -- AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment   -- HLP-7144: Nullified_date check added.
                            join mpd_pi_link_mp    x on pi.mpd_pi_id = x.mpd_pi_id
                                                     and x.nullified_date is null   -- Go to Mediucinal Product   -- HLP-xxxx: 
                            join mpd_mp            mp on x.mpd_mp_id = mp.mpd_mp_id   -- Get the Medicinal Product
                            join mpd_mp_pp         pp on mp.mpd_mp_id = pp.mpd_mp_id
                            join mpd_mp_pp_ing     i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
                            join mpd_substance     s on i.mpd_substance_id = s.mpd_substance_id   -- We need to get the HALO_CODE of the coded Substances
                            left join gom_lv            lk_uom on lk_uom.lv_refid = k_gom_lv_ref_id_uom
                                                       and lk_uom.lv_numval1 = i.low_amount_numer_unit_id   -- Get UoM which may be absent
                        where
                                d.id = p_drug_id
                            and nvl(i.ingredient_role_id, mpd_pi_sp.k_irt_active_id) = mpd_pi_sp.k_irt_active_id
                        group by
                            d.id,
                            d.master_id,
                            d.revision,
                            s.halo_code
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
                            join mpd_pi                  pi on m.mpd_pi_id = pi.mpd_pi_id --AND PI.NAME_VARIATION_TYPE_ID NOT IN (MPD_PI_SP.k_PI_NVT_PR_NAME_MP_MPID_ID, MPD_PI_SP.k_PI_NVT_PR_NAME_MP_PP_PHPID_ID)   -- Drug is coded to something other than a specific MPID or PhPID   -- HLP-5665: Always augment
                            join gom_e2br3_g_k_2_3_r     rs on d.id = rs.product_id   -- Get all reported Substances
                            join map_icsr_substance_term ms on rs.map_icsr_substance_term_id = ms.map_icsr_substance_term_id   -- Only those which are coded
                            join mpd_substance           s on ms.mpd_substance_id = s.mpd_substance_id   -- We need to get the HALO_CODE of the coded Substances
                        where
                            d.id = p_drug_id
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
                     on ( dd.halo_code = os.halo_code )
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
                ( gom_e2br3_g_k_2_3_r_seq.nextval,
                  src.master_id,
                  src.revision,
                  src.drug_id,
                  src.substance_name,
                  src.halo_code,
                  src.strength_val,
                  src.strength_uom,
                  src.substance_name );

            v_rows_affected := sql%rowcount;
            log_info('CODE_ICSR_DRUG',
                     'Augmented reported Drug Substances...  merged '
                     || to_char(v_rows_affected)
                     || ' records!');

         -- Now if we altered any records, we have to code the Substances just added (its a crazy world)
            if v_rows_affected > 0 then
                log_debug('CODE_ICSR_DRUG', 'Processing child Substances for p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id);

                for c_sub in (
                    select
                        s.id as pk
                    from
                        gom_e2br3_g_k_2_3_r s
                    where
                        s.product_id = p_drug_id
                ) loop
               -- Code each Substance
                    code_icsr_drug_sub(
                        p_master_id    => p_master_id,
                        p_revision     => p_revision,
                        p_drug_id      => p_drug_id,
                        p_substance_id => c_sub.pk
                    );
                end loop;   -- Processing Substances
            end if;

        else
            log_debug('CODE_ICSR_DRUG', 'Not augmenting substances, for specific target MP=' || v_specific_target_mp);
        end if;

        log_info('CODE_ICSR_DRUG', 'END p_Master_ID='
                                   || p_master_id
                                   || ', p_Revision='
                                   || p_revision
                                   || ', p_Drug_ID="'
                                   || p_drug_id
                                   || '", p_Report_Date="'
                                   || p_report_date
                                   || '", p_Report_Prd_Type="'
                                   || p_report_prd_type
                                   || '", p_Coding_Scope="'
                                   || p_coding_scope
                                   || '", p_Lang_Code="'
                                   || p_lang_code
                                   || '"');

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_drug;

   -- Overload without Report Date or Type
    procedure code_icsr_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Input for Report
        v_report_date     timestamp;
        v_report_prd_type number := mpd_lookups.k_product_type_medicine_id;
        v_coding_scope    number;
        v_lang_code       varchar2(10 char);
    begin
        log_debug('CODE_ICSR_DRUG', 'BEGIN Wrapper, p_Master_ID="'
                                    || p_master_id
                                    || '", p_Revision="'
                                    || p_revision
                                    || '", p_Drug_ID="'
                                    || p_drug_id
                                    || '"');

      -- Get the Reported Date of the ICSR
        v_report_date := get_icsr_date(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Get the Coding Scope Type of the ICSR (Development vs. Authorised)
        v_coding_scope := get_coding_scope(p_report_type => get_icsr_report_type(
            p_master_id => p_master_id,
            p_revision  => p_revision
        ));

      -- Get the Language Code for the case
        v_lang_code := get_icsr_lang_code(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Call full CODE_ICSR_DRUG
        code_icsr_drug(
            p_master_id       => p_master_id,
            p_revision        => p_revision,
            p_drug_id         => p_drug_id,
            p_report_date     => v_report_date,
            p_report_prd_type => v_report_prd_type,
            p_coding_scope    => v_coding_scope,
            p_lang_code       => v_lang_code
        );

        log_debug('CODE_ICSR_DRUG', 'END Wrapper, p_Master_ID="'
                                    || p_master_id
                                    || '", p_Revision="'
                                    || p_revision
                                    || '", p_Drug_ID="'
                                    || p_drug_id
                                    || '"');

    end code_icsr_drug;

    procedure code_icsr_patient_drug (
        p_master_id       in number,
        p_revision        in number,
        p_drug_id         in number,
        p_report_date     in date,
        p_report_prd_type in number,
        p_coding_scope    in number,
        p_lang_code       in varchar2
    ) is
   
      -- Input for Report
        v_report_prd_type            number := nvl(p_report_prd_type, mpd_lookups.k_product_type_medicine_id);
        v_coding_scope               number := nvl(p_coding_scope, mpd_lookups.k_at_authorised_id);

      -- Inputs for Product
        v_phpid_code                 map_reported_term.reported_phpid%type;
        v_phpid_code_override        map_reported_term.reported_phpid%type;
        v_mpid_code                  map_reported_term.reported_mpid%type;
        v_mpid_code_override         map_reported_term.reported_mpid%type;
        v_drug_name                  map_reported_term.reported_drug_name%type;
        v_drug_name_override         map_reported_term.reported_drug_name%type;
        v_drug_name_local            map_reported_term.reported_drug_name_cn%type;
        v_invented_name              map_reported_term.invented_name%type;
        v_scientific_name            map_reported_term.scientific_name%type;
        v_trademark_name             map_reported_term.trademark_name%type;
        v_strength_name              map_reported_term.strength_name%type;
        v_pharm_form_name            map_reported_term.pharm_form_name%type;
        v_mig_coded_term             map_reported_term.reported_drug_name%type;
        v_mig_coded_level            map_reported_term.mig_coded_level%type;
        v_mig_coded_code             map_reported_term.mig_coded_code%type;
        v_blinded_reported_flag      gom_e2br3_g_k.g_k_2_5%type;   -- "Investigational Product Blinded?" does not exist in PRPD/PTPD
        v_whodd_version              map_reported_term.whodd_version%type;
        v_language_code              map_reported_term.language_code%type;

      -- Outputs for Product
        v_map_reported_term_id       number;
        v_target_pi_id               number;
        v_specific_target_mp         varchar2(60 char);
        v_sci_code                   map_reported_term.scientific_code%type;
        v_phf_coding_source_slc      varchar2(100 char);

      -- Flags/temporary
        v_intensive_monitoring_count number;
        v_rows_affected              number;
        v_whodd_version_en_id        number;

      -- Config
        k_blinded_terms_regexp       constant varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Coding',
            p_key       => k_coding_icsr_drug_blinded_terms
        );
    begin
        log_debug('CODE_ICSR_PATIENT_DRUG', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ', p_Report_Date='
                                            || p_report_date
                                            || ', p_Report_Prd_Type='
                                            || p_report_prd_type);

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- **************************************************** CLEAN PTPD ****************************************************
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Move "Specific MP: PRDxxxx" HALO_CODE from DRUG_NAME_OVERRIDE fields to to MPID/PhPID fields...'
        );

      -- PTPD: Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs   -- HLP-11314???
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
            and tgt.id = p_drug_id;

      -- PTPD: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE
        update gom_e2br3_d_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2)   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- DRUG: Strip "Specific PhP: PHPxxxx" from GOM_E2BR3_D_8_R.DRUG_NAME_OVERRIDE if PHPID_TARGET_OVERRIDE = HALO_CODE 
        update gom_e2br3_d_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.phpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)'
            , 1, 1, null,
                                                          2)   -- Where PHPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- Move PhPID to MPID
        update gom_e2br3_d_8_r tgt
        set
            tgt.phpid_target_override = null,
            tgt.mpid_target_override = tgt.phpid_target_override
        where
            regexp_like ( tgt.phpid_target_override,
                          '(PRD|PGR|LIC|UNS)[0-9]+' )
            and tgt.mpid_target_override is null
            and tgt.id = p_drug_id;

      -- Move MPID to PhPID
        update gom_e2br3_d_8_r tgt
        set
            tgt.phpid_target_override = tgt.mpid_target_override,
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          '(PHP|SUB|SIG|SCP)[0-9]+' )
            and tgt.phpid_target_override is null
            and tgt.id = p_drug_id;

      -- **** CODE DRUG LEVEL EU PHARM FORM to MPD ****

      --   D_8_R_1_EU_5_FORM_NAME = EU Pharm Form free text
      --   WHO_PHARM_FORM_ID      = WHO Coding result

      -- Clear coded EU Pharm Form (MPD)
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Clearing EU Pharm Form by Name (coded to MPD)...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.mpd_st_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PATIENT_DRUG',
                 'Clearing EU Pharm Form by Name (coded to MPD)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- 1. Code Pharm Form by Name (EN) - D_8_R_1_EU_5_FORM_NAME (prefer EDQM match)       
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Code Pharm Form by Name (D_8_R_1_EU_5_FORM_NAME) to MPD (prefer EDQM)...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                src2.id,
                src2.mpd_st_pharm_form_id
            from
                (
                    select
                        d.id,
                        pf.mpd_st_pharm_form_id,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_d_8_r d
                        join mpd_st_pharm_form   pf on upper(d.d_8_r_1_eu_5_form_name) = upper(pf.pharm_form_name)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                                                     and upper(s.sender_local_code) = v_phf_coding_source_slc
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                        and nvl(
                            upper(s.sender_local_code),
                            '0'
                        ) = upper(coalesce(v_phf_coding_source_slc, s.sender_local_code, '0'))   -- Use specified source only, or ignore the source
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PATIENT_DRUG',
                 'Code Pharm Form by Name (D_8_R_1_EU_5_FORM_NAME) to MPD (prefer EDQM)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** CODE DRUG LEVEL EU PHARM FORM to WHODD ****

      --   D_8_R_1_EU_5_FORM_NAME = EU Pharm Form free text
      --   WHO_PHARM_FORM_ID      = WHO Coding result

      -- Clear coded EU Pharm Form (WHO)
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Clearing EU Pharm Form by Name (coded to WHO)...');
        update gom_e2br3_d_8_r tgt
        set
            tgt.who_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.who_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PATIENT_DRUG',
                 'Clearing EU Pharm Form by Name (coded to WHO)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- Get WHODD Versions
        v_whodd_version := get_whodd_c_version;
        v_whodd_version_en_id := get_whodd_c_version_id(
            p_short_version => v_whodd_version,
            p_lang_code     => k_lang_code_english
        );

      -- 1. Code Pharm Form by Name (EN) - D_8_R_1_EU_5_FORM_NAME (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Code Pharm Form by Name (D_8_R_1_EU_5_FORM_NAME) to WHODD...');
        merge into gom_e2br3_d_8_r tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_d_8_r d
                join whodd_c_pharm_form pf on upper(d.d_8_r_1_eu_5_form_name) = upper(pf.form_text)
            where
                    d.id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_en_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PATIENT_DRUG',
                 'Code Pharm Form by Name (D_8_R_1_EU_5_FORM_NAME) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **************************************************** RECODE PATIENT PAST DRUG VIA MAP ****************************************************

      -- Get input fields for coding the Drug - always upper trim
      -- TODO: Also need to know the type of report (Development/Authorised)
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Fetching fields from ICSR Patient Past Drug for Map...');
        select
            upper(trim(coalesce(d.mpid_target_override, d.d_8_r_2b)))                     reported_mpid,
            upper(trim(d.mpid_target_override))                                           mpid_override,           -- MPID Override only
            upper(trim(coalesce(d.phpid_target_override, d.d_8_r_3b)))                    reported_phpid,
            upper(trim(d.phpid_target_override))                                          phpid_override,          -- PHPID Override only
            upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_8_r_1))) reported_drug_name,
            upper(trim(d.d_8_r_1_local))                                                  reported_drug_name_local,   -- HLP-4383: New DKMA extensions - supersede with local coding
            upper(trim(d.drug_name_override))                                             drug_name_override,      -- Drug Name Override only
            upper(trim(d.d_8_r_1_eu_1_invented_name))                                     invented_name,           -- HLP-4383: New DKMA extensions
            trim(d.d_8_r_1_eu_2_scientific_name)                                          scientific_name,         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.d_8_r_1_eu_3_trademark_name))                                    trademark_name,          -- HLP-4383: New DKMA extensions
            trim(d.d_8_r_1_eu_4_strength_name)                                            strength_name,           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.d_8_r_1_eu_5_form_name))                                         pharm_form_name,         -- HLP-4383: New DKMA extensions
         --D.SCIENTIFIC_CODE                                                               SCIENTIFIC_CODE,         -- HLP-6175: Strength is case sensitive
            upper(trim(d.migration_drug_term))                                            migration_drug_term,     -- Migration Drug Term (what the Drug has already been coded to)
            upper(trim(d.migration_drug_type))                                            mig_coded_level,         -- Migration Drug Level (the level which the Drug has already been coded to)
            upper(trim(d.migration_drug_code))                                            mig_coded_code,          -- Migration Drug Code (the specific original target the Drug has already been coded to)
            p_report_prd_type                                                             report_type,
            p_lang_code                                                                   language_code
        into
            v_mpid_code,                                                                    -- REPORTED_MPID
            v_mpid_code_override,                                                           -- MPID_OVERRIDE
            v_phpid_code,                                                                   -- REPORTED_PHPID
            v_phpid_code_override,                                                          -- PHPID_OVERRIDE
            v_drug_name,                                                                    -- REPORTED_DRUG_NAME
            v_drug_name_local,                                                              -- REPORTED_DRUG_NAME_LOCAL
            v_drug_name_override,                                                           -- DRUG_NAME_OVERRIDE
            v_invented_name,                                                                -- INVENTED_NAME  
            v_scientific_name,                                                              -- SCIENTIFIC_NAME    
            v_trademark_name,                                                               -- TRADEMARK_NAME
            v_strength_name,                                                                -- STRENGTH_NAME
            v_pharm_form_name,                                                              -- PHARM_FORM_NAME
         --v_Sci_Code,                                                                     -- SCIENTIFIC_CODE   
            v_mig_coded_term,                                                               -- MIGRATION_DRUG_TERM 
            v_mig_coded_level,                                                              -- MIG_CODED_LEVEL
            v_mig_coded_code,                                                               -- MIG_CODED_CODE
            v_report_prd_type,                                                              -- REPORT_TYPE
            v_language_code                                                                 -- LANGUAGE_CODE
        from
            gom_e2br3_d_8_r d
        where
            d.id = p_drug_id;

      -- Make sure all of the child substances are coded, since they are needed to code the Drug using the Scientific Product!
      -- Loop through all Substances in the Drug
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Processing child Substances for p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id);

        for c_sub in (
            select
                s.id as pk
            from
                gom_e2br3_d_8_r_substance s
            where
                s.gom_e2br3_d_8_r_id = p_drug_id
        ) loop
         -- Code each Substance
            code_icsr_ptpd_sub(
                p_master_id    => p_master_id,
                p_revision     => p_revision,
                p_drug_id      => p_drug_id,
                p_substance_id => c_sub.pk
            );
        end loop;   -- Processing Substances

      -- Get the Sci Code for this Drug (represents the child Substances)
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Generating Scientific Product from coded ICSR Substances for PTPD Map...');
        v_sci_code := get_sci_code_for_icsr_ptpd_drug(p_drug_id);

      -- Get or create the Drug Map
      -- TODO:  Add EU extension fields
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Generating ICSR Drug Map...');
        v_map_reported_term_id := generate_pxpd_drg_map(
            p_mpid_code           => v_mpid_code,
            p_phpid_code          => v_phpid_code,
            p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
            p_drug_name_local     => v_drug_name_local,
            p_mig_coded_level     => v_mig_coded_level,
            p_mig_coded_code      => v_mig_coded_code,
            p_first_reported_date => p_report_date,
            p_report_prd_type     => v_report_prd_type,
            p_coding_scope        => v_coding_scope,
            p_origin              => k_origin_patient_past_drug,
            p_whodd_version       => v_whodd_version,
            p_language_code       => v_language_code
        );

        log_info('CODE_ICSR_PATIENT_DRUG', 'Generated ICSR Drug Map for p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id
                                           || ', v_Map_Reported_Term_ID='
                                           || v_map_reported_term_id);

      -- Update the ICSR Drug, and point it to this Drug Map record
        update gom_e2br3_d_8_r d
        set
            d.map_reported_term_id = v_map_reported_term_id
        where
            d.id = p_drug_id;
      
      -- Code Map Drug, if the Map is new
        if not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
            log_debug('CODE_ICSR_PATIENT_DRUG', 'Coding map for p_Master_ID='
                                                || p_master_id
                                                || ', p_Revision='
                                                || p_revision
                                                || ', p_Drug_ID='
                                                || p_drug_id
                                                || ', v_Map_Reported_Term_ID='
                                                || v_map_reported_term_id);

            code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
            code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
        end if;      

      -- ************************************************ LOWER CODING ************************************************

      -- Lower the coding
        if get_coding_preference(p_key => k_coding_icsr_drug_lower) then
            lower_coding(p_map_reported_drug_id => v_map_reported_term_id);
        end if;

      -- ************************************************ CODING LOCK-IN ************************************************

      -- Get the result of coding the term
        log_debug('CODE_ICSR_PATIENT_DRUG', 'Getting the target PI of ICSR Drug Map...');
        v_target_pi_id := get_target_pi_from_map(v_map_reported_term_id);
      
      -- Lock-in for Martin
        if --GET_CODING_PREFERENCE (p_Key => k_CODING_ICSR_DRUG_SET_MPID_OR) AND   -- HLP-10097: We always want to set MPIDs. If we don't aggregate views will break
            ( v_target_pi_id is not null )
            and ( v_mpid_code is null )
        then

         -- As agreed with Martin:  Lock in coding if the target is one Medicinal Product
            log_debug('CODE_ICSR_PATIENT_DRUG', 'Getting the specific target unique MP of ICSR Drug Map...');
            v_specific_target_mp := get_specific_mp_halo_code_from_pi(v_target_pi_id,
                                                                      p_exclude_suppressed => 1);
            if v_specific_target_mp is not null then

            -- Set the Drug Name Override to the resulting coded target Product Name Variation
            -- An adverse affect of doing this is the coding is 'locked in' and will never update to track changes in the Product Dictionary
                log_debug('CODE_ICSR_PATIENT_DRUG', 'Locking in Specific MPID for p_Master_ID='
                                                    || p_master_id
                                                    || ', p_Revision='
                                                    || p_revision
                                                    || ', p_Drug_ID='
                                                    || p_drug_id
                                                    || ', v_specific_target_MP='
                                                    || v_specific_target_mp);

                update gom_e2br3_d_8_r d
                set
                    d.mpid_target_override = v_specific_target_mp
                where
                    d.id = p_drug_id;

                v_mpid_code := v_specific_target_mp;

            -- Get or create the Drug Map
            -- TODO:  Add EU extension fields
                v_map_reported_term_id := generate_pxpd_drg_map(
                    p_mpid_code           => v_mpid_code,
                    p_phpid_code          => v_phpid_code,
                    p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
                    p_drug_name_local     => v_drug_name_local,
                    p_mig_coded_level     => v_mig_coded_level,
                    p_mig_coded_code      => v_mig_coded_code,
                    p_first_reported_date => p_report_date,
                    p_report_prd_type     => v_report_prd_type,
                    p_coding_scope        => v_coding_scope,
                    p_origin              => k_origin_patient_past_drug,
                    p_whodd_version       => v_whodd_version,
                    p_language_code       => v_language_code
                );

                log_debug('CODE_ICSR_PATIENT_DRUG', 'Fetched Drug Map for (specific MPID) p_Master_ID='
                                                    || p_master_id
                                                    || ', p_Revision='
                                                    || p_revision
                                                    || ', p_Drug_ID='
                                                    || p_drug_id
                                                    || ', v_Map_Reported_Term_ID='
                                                    || v_map_reported_term_id);

            -- Update the ICSR Drug, and point it to this Drug Map record
                log_debug('CODE_ICSR_PATIENT_DRUG', 'Updating ICSR Patient Past Drug with Map...');
                update gom_e2br3_d_8_r d
                set
                    d.map_reported_term_id = v_map_reported_term_id,
                    d.scientific_code = null
                where
                    d.id = p_drug_id;
            
            -- Code Map Drug, if the Map is new
                if k_always_recode_map
                or not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
                    log_debug('CODE_ICSR_PATIENT_DRUG', 'Coding map for (specific MPID) p_Master_ID='
                                                        || p_master_id
                                                        || ', p_Revision='
                                                        || p_revision
                                                        || ', p_Drug_ID='
                                                        || p_drug_id
                                                        || ', v_Map_Reported_Term_ID='
                                                        || v_map_reported_term_id);

                    code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
                    code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
                end if;

            end if;

        end if;

      -- Check if Blinded was Reported
      -- Peter says only set the Blinded Suggested flag if the R3 field doesn't tell us either way
        if v_blinded_reported_flag is null then
         -- Set the Blinded Derived flag
            update gom_e2br3_d_8_r d
            set
                d.blinded_derived_flag =
                    case
                        when regexp_count(v_drug_name, k_blinded_terms_regexp) > 0 then
                            1
                        else
                            0
                    end
            where
                d.id = p_drug_id;

        end if;
      
      -- Check for Intensive Monitoring (Black Triangle for MHRA) and set TAG
        select
            count(1)
        into v_intensive_monitoring_count
        from
                 gom_e2br3_d_8_r d
            join map_reported_term  m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
            join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
            join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
        where
                d.id = p_drug_id
            and mp.additional_monitoring = k_intensive_mon_flag_true;

      -- Set Intensive Monitoring / Black Triangle flag on the Drug
        update gom_e2br3_d_8_r d
        set
            d.black_triangle_flag =
                case
                    when v_intensive_monitoring_count >= 1 then
                        1
                    else
                        0
                end
        where
            d.id = p_drug_id;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

      -- ************************************************ IDF JP DIRECT CODING ************************************************
        if get_coding_preference(p_key => k_coding_idf_jp_direct) then
            log_info('CODE_ICSR_PATIENT_DRUG',
                     'Calling CODE_ICSR_IDF_JP_DIRECT_PTPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_idf_jp_direct_ptpd(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_PATIENT_DRUG',
                     'Coding to IDF JP Direct DISABLED.  Not calling CODE_ICSR_IDF_JP_DIRECT_PTPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ WHODD FIELDS ************************************************

      -- WHODD coding derived from PI
        if get_coding_preference(p_key => k_coding_via_whodd) then
            log_info('CODE_ICSR_PATIENT_DRUG', 'Calling CODE_ICSR_WHODD_PTPD...');
            code_icsr_whodd_ptpd(p_master_id, p_revision);
        else
            log_info('CODE_ICSR_PATIENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_WHODD_PTPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ KOREAN MPID FROM MPD ************************************************

        if get_coding_preference(p_key => k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_PATIENT_DRUG', 'Calling CODE_ICSR_KR_PTPD...');
            code_icsr_kr_ptpd(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_PATIENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_KR_PTPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ CHINESE TRANSLATIONS ************************************************

        if get_coding_preference(p_key => k_coding_via_whodd_zh) then
            log_info('CODE_ICSR_PATIENT_DRUG', 'Calling CODE_ICSR_ZH_PTPD...');
         --CODE_ICSR_ZH_PTPD (p_Master_ID, p_Revision);   -- TODO but field equivalent to G.k.2.2 CN does not exist!
        else
            log_info('CODE_ICSR_PATIENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_ZH_PTPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

        log_debug('CODE_ICSR_PATIENT_DRUG', 'END p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id
                                            || ', p_Report_Date='
                                            || p_report_date
                                            || ', p_Report_Prd_Type='
                                            || p_report_prd_type);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PATIENT_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_patient_drug;

   -- Overload without Report Date or Type
    procedure code_icsr_patient_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Input for Report
        v_report_date     timestamp;
        v_report_prd_type number := mpd_lookups.k_product_type_medicine_id;
        v_coding_scope    number;
        v_lang_code       varchar2(10 char);
    begin
        log_debug('CODE_ICSR_PATIENT_DRUG', 'BEGIN Wrapper p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id);

      -- Get the Reported Date of the ICSR
        v_report_date := get_icsr_date(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Get the Coding Scope Type of the ICSR (Development vs. Authorised)
        v_coding_scope := get_coding_scope(p_report_type => get_icsr_report_type(
            p_master_id => p_master_id,
            p_revision  => p_revision
        ));

      -- Get the Language Code for the case
        v_lang_code := get_icsr_lang_code(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Call full CODE_ICSR_PATIENT_DRUG
        code_icsr_patient_drug(
            p_master_id       => p_master_id,
            p_revision        => p_revision,
            p_drug_id         => p_drug_id,
            p_report_date     => v_report_date,
            p_report_prd_type => v_report_prd_type,
            p_coding_scope    => v_coding_scope,
            p_lang_code       => v_lang_code
        );

        log_debug('CODE_ICSR_PATIENT_DRUG', 'END Wrapper p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision
                                            || ', p_Drug_ID='
                                            || p_drug_id);

    end code_icsr_patient_drug;

    procedure code_icsr_parent_drug (
        p_master_id       in number,
        p_revision        in number,
        p_drug_id         in number,
        p_report_date     in date,
        p_report_prd_type in number,
        p_coding_scope    in number,
        p_lang_code       in varchar2
    ) is

      -- Input for Report
        v_report_prd_type            number := nvl(p_report_prd_type, mpd_lookups.k_product_type_medicine_id);
        v_coding_scope               number := nvl(p_coding_scope, mpd_lookups.k_at_authorised_id);

      -- Inputs for Product
        v_phpid_code                 map_reported_term.reported_phpid%type;
        v_phpid_code_override        map_reported_term.reported_phpid%type;
        v_mpid_code                  map_reported_term.reported_mpid%type;
        v_mpid_code_override         map_reported_term.reported_mpid%type;
        v_drug_name                  map_reported_term.reported_drug_name%type;
        v_drug_name_override         map_reported_term.reported_drug_name%type;
        v_drug_name_local            map_reported_term.reported_drug_name_cn%type;
        v_invented_name              map_reported_term.invented_name%type;
        v_scientific_name            map_reported_term.scientific_name%type;
        v_trademark_name             map_reported_term.trademark_name%type;
        v_strength_name              map_reported_term.strength_name%type;
        v_pharm_form_name            map_reported_term.pharm_form_name%type;
        v_mig_coded_term             map_reported_term.reported_drug_name%type;
        v_mig_coded_level            map_reported_term.mig_coded_level%type;
        v_mig_coded_code             map_reported_term.mig_coded_code%type;
        v_blinded_reported_flag      gom_e2br3_g_k.g_k_2_5%type;   -- "Investigational Product Blinded?" does not exist in PRPD/PTPD
        v_whodd_version              map_reported_term.whodd_version%type;
        v_language_code              map_reported_term.language_code%type;

      -- Outputs for Product
        v_map_reported_term_id       number;
        v_target_pi_id               number;
        v_specific_target_mp         varchar2(60 char);
        v_sci_code                   map_reported_term.scientific_code%type;
        v_phf_coding_source_slc      varchar2(100 char);

      -- Flags/temporary
        v_intensive_monitoring_count number;
        v_rows_affected              number;
        v_whodd_version_en_id        number;

      -- Config
        k_blinded_terms_regexp       constant varchar2(4000 char) := global_config.get_value(
            p_parameter => 'Coding',
            p_key       => k_coding_icsr_drug_blinded_terms
        );
    begin
        log_debug('CODE_ICSR_PARENT_DRUG', 'BEGIN p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id
                                           || ', p_Report_Date='
                                           || p_report_date
                                           || ', p_Report_Prd_Type='
                                           || p_report_prd_type
                                           || ', p_Coding_Scope='
                                           || p_coding_scope);

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- **************************************************** CLEAN PRPD ****************************************************
        log_debug('CODE_ICSR_PARENT_DRUG', 'Move "Specific MP: PRDxxxx" HALO_CODE from DRUG_NAME_OVERRIDE fields to to MPID/PhPID fields...'
        );

      -- PRPD: Move "Specific MP: PRDxxxx" HALO_CODE from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE to MPID/PhPID field
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpid_target_override = nvl(tgt.mpid_target_override,
                                           regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
                                           , 1, 1, null,
                                                         2)),   -- Get any HALO_CODE except PHP
            tgt.phpid_target_override = nvl(
                regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)', 1, 1, null,
                              2),
                tgt.phpid_target_override
            )  -- Only get PHP HALO_CODEs   -- HLP-11314???
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )   -- If the Drug Name contains the "(Specific MP: PRD1234)" kind of string (workaround for PI selector)
            and tgt.id = p_drug_id;

      -- PRPD: Strip "Specific MP: PRDxxxx" from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE if MPID_TARGET_OVERRIDE = HALO_CODE
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.mpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+MP:\s+)((PRD|SUB|PGR|SIG|LIC|UNS)[0-9]+)(\)$)'
            , 1, 1, null,
                                                         2)   -- Where MPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- DRUG: Strip "Specific PhP: PHPxxxx" from GOM_E2BR3_D_10_8_R.DRUG_NAME_OVERRIDE if PHPID_TARGET_OVERRIDE = HALO_CODE 
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.drug_name_override = trim(regexp_replace(tgt.drug_name_override, '\s+\(Specific\s+.*\)$', ''))
        where
            regexp_like ( tgt.drug_name_override,
                          '\s+\(Specific\s+.*\)$' )
            and tgt.phpid_target_override = regexp_substr(tgt.drug_name_override, '(\(Specific\s+\w+:\s+)((PHP|SUB|SIG|SCP)[0-9]+)(\)$)'
            , 1, 1, null,
                                                          2)   -- Where PHPID_TARGET_OVERRIDE = HALO_CODE embedded in DRUG_NAME_OVERRIDE
            and tgt.id = p_drug_id;

      -- Move PhPID to MPID
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.phpid_target_override = null,
            tgt.mpid_target_override = tgt.phpid_target_override
        where
            regexp_like ( tgt.phpid_target_override,
                          '(PRD|PGR|LIC|UNS)[0-9]+' )
            and tgt.mpid_target_override is null
            and tgt.id = p_drug_id;

      -- Move MPID to PhPID
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.phpid_target_override = tgt.mpid_target_override,
            tgt.mpid_target_override = null
        where
            regexp_like ( tgt.mpid_target_override,
                          '(PHP|SUB|SIG|SCP)[0-9]+' )
            and tgt.phpid_target_override is null
            and tgt.id = p_drug_id;

      -- **** CODE DRUG LEVEL EU PHARM FORM to MPD ****

      --   D_10_8_R_1_EU_5_FORM_NAME = EU Pharm Form free text
      --   WHO_PHARM_FORM_ID         = WHO Coding result

      -- Clear coded EU Pharm Form (MPD + WHO)
        log_debug('CODE_ICSR_PARENT_DRUG', 'Clearing EU Pharm Form by Name (coded to MPD)...');
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.mpd_st_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PARENT_DRUG',
                 'Clearing EU Pharm Form by Name (coded to MPD)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- 1. Code Pharm Form by Name (EN) - D_10_8_R_1_EU_5_FORM_NAME (prefer EDQM match)        
        log_debug('CODE_ICSR_PARENT_DRUG', 'Code Pharm Form by Name (D_10_8_R_1_EU_5_FORM_NAME) to MPD (prefer EDQM)...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                src2.id,
                src2.mpd_st_pharm_form_id
            from
                (
                    select
                        d.id,
                        pf.mpd_st_pharm_form_id,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_d_10_8_r d
                        join mpd_st_pharm_form   pf on upper(d.d_10_8_r_1_eu_5_form_name) = upper(pf.pharm_form_name)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                                                     and upper(s.sender_local_code) = v_phf_coding_source_slc
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PARENT_DRUG',
                 'Code Pharm Form by Name (D_10_8_R_1_EU_5_FORM_NAME) to MPD (prefer EDQM)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** CODE DRUG LEVEL EU PHARM FORM to WHODD ****

      --   D_10_8_R_1_EU_5_FORM_NAME = EU Pharm Form free text
      --   WHO_PHARM_FORM_ID         = WHO Coding result

      -- Clear coded EU Pharm Form (MPD + WHO)
        log_debug('CODE_ICSR_PARENT_DRUG', 'Clearing EU Pharm Form by Name (coded to WHO)...');
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.who_pharm_form_id = null
        where
                tgt.id = p_drug_id
            and tgt.who_pharm_form_id is not null;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PARENT_DRUG',
                 'Clearing EU Pharm Form by Name (coded to WHO)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- Get WHODD Versions
        v_whodd_version := get_whodd_c_version;
        v_whodd_version_en_id := get_whodd_c_version_id(
            p_short_version => v_whodd_version,
            p_lang_code     => k_lang_code_english
        );

      -- Code Pharm Form by Name (EN) - D_10_8_R_1_EU_5_FORM_NAME (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_PARENT_DRUG', 'Code Pharm Form by Name (D_10_8_R_1_EU_5_FORM_NAME) to WHODD...');
        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_d_10_8_r d
                join whodd_c_pharm_form pf on upper(d.d_10_8_r_1_eu_5_form_name) = upper(pf.form_text)
            where
                    d.id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_en_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_PARENT_DRUG',
                 'Code Pharm Form by Name (D_10_8_R_1_EU_5_FORM_NAME) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **************************************************** RECODE PARENT PAST DRUG VIA MAP ****************************************************

      -- Get input fields for coding the Drug - always upper trim
      -- TODO: Also need to know the type of report (Development/Authorised)
        log_debug('CODE_ICSR_PARENT_DRUG', 'Fetching fields from ICSR Parent Past Drug for Map...');
        select
            upper(trim(coalesce(d.mpid_target_override, d.d_10_8_r_2b)))                     reported_mpid,
            upper(trim(d.mpid_target_override))                                              mpid_override,           -- MPID Override only
            upper(trim(coalesce(d.phpid_target_override, d.d_10_8_r_3b)))                    reported_phpid,
            upper(trim(d.phpid_target_override))                                             phpid_override,          -- PHPID Override only
            upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_10_8_r_1))) reported_drug_name,
            upper(trim(d.d_10_8_r_1_local))                                                  reported_drug_name_local,   -- HLP-4383: New DKMA extensions - supersede with local coding
            upper(trim(d.drug_name_override))                                                drug_name_override,      -- Drug Name Override only
            upper(trim(d.d_10_8_r_1_eu_1_invented_name))                                     invented_name,           -- HLP-4383: New DKMA extensions
            trim(d.d_10_8_r_1_eu_2_scientific_name)                                          scientific_name,         -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.d_10_8_r_1_eu_3_trademark_name))                                    trademark_name,          -- HLP-4383: New DKMA extensions
            trim(d.d_10_8_r_1_eu_4_strength_name)                                            strength_name,           -- HLP-4383: New DKMA extensions   -- HLP-6175: Strength is case sensitive
            upper(trim(d.d_10_8_r_1_eu_5_form_name))                                         pharm_form_name,         -- HLP-4383: New DKMA extensions
         --D.SCIENTIFIC_CODE                                                                  SCIENTIFIC_CODE,         -- HLP-6175: Strength is case sensitive
            upper(trim(d.migration_drug_term))                                               migration_drug_term,     -- Migration Drug Term (what the Drug has already been coded to)
            upper(trim(d.migration_drug_type))                                               mig_coded_level,         -- Migration Drug Level (the level which the Drug has already been coded to)
            upper(trim(d.migration_drug_code))                                               mig_coded_code,          -- Migration Drug Code (the specific original target the Drug has already been coded to)
            p_report_prd_type                                                                report_type,
            p_lang_code                                                                      language_code
        into
            v_mpid_code,                                                                    -- REPORTED_MPID
            v_mpid_code_override,                                                           -- MPID_OVERRIDE
            v_phpid_code,                                                                   -- REPORTED_PHPID
            v_phpid_code_override,                                                          -- PHPID_OVERRIDE
            v_drug_name,                                                                    -- REPORTED_DRUG_NAME
            v_drug_name_local,                                                              -- REPORTED_DRUG_NAME_LOCAL
            v_drug_name_override,                                                           -- DRUG_NAME_OVERRIDE
            v_invented_name,                                                                -- INVENTED_NAME  
            v_scientific_name,                                                              -- SCIENTIFIC_NAME    
            v_trademark_name,                                                               -- TRADEMARK_NAME
            v_strength_name,                                                                -- STRENGTH_NAME
            v_pharm_form_name,                                                              -- PHARM_FORM_NAME
         --v_Sci_Code,                                                                     -- SCIENTIFIC_CODE   
            v_mig_coded_term,                                                               -- MIGRATION_DRUG_TERM 
            v_mig_coded_level,                                                              -- MIG_CODED_LEVEL
            v_mig_coded_code,                                                               -- MIG_CODED_CODE
            v_report_prd_type,                                                              -- REPORT_TYPE
            v_language_code                                                                 -- LANGUAGE_CODE
        from
            gom_e2br3_d_10_8_r d
        where
            d.id = p_drug_id;

      -- Make sure all of the child substances are coded, since they are needed to code the Drug using the Scientific Product!
      -- Loop through all Substances in the Drug
        log_debug('CODE_ICSR_PARENT_DRUG', 'Processing child Substances for p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id);

        for c_sub in (
            select
                s.id as pk
            from
                gom_e2br3_d_10_8_r_substance s
            where
                s.gom_e2br3_d_10_8_r_id = p_drug_id
        ) loop
         -- Code each Substance
            code_icsr_prpd_sub(
                p_master_id    => p_master_id,
                p_revision     => p_revision,
                p_drug_id      => p_drug_id,
                p_substance_id => c_sub.pk
            );
        end loop;   -- Processing Substances

      -- Get the Sci Code for this Drug (represents the child Substances)
        log_debug('CODE_ICSR_PARENT_DRUG', 'Generating Scientific Product from coded ICSR Substances for PRPD Map...');
        v_sci_code := get_sci_code_for_icsr_prpd_drug(p_drug_id);

      -- Get or create the Drug Map
      -- TODO:  Add EU extension fields
        log_debug('CODE_ICSR_PARENT_DRUG', 'Generating ICSR Drug Map...');
        v_map_reported_term_id := generate_pxpd_drg_map(
            p_mpid_code           => v_mpid_code,
            p_phpid_code          => v_phpid_code,
            p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
            p_drug_name_local     => v_drug_name_local,
            p_mig_coded_level     => v_mig_coded_level,
            p_mig_coded_code      => v_mig_coded_code,
            p_first_reported_date => p_report_date,
            p_report_prd_type     => v_report_prd_type,
            p_coding_scope        => v_coding_scope,
            p_origin              => k_origin_parent_past_drug,
            p_whodd_version       => v_whodd_version,
            p_language_code       => v_language_code
        );

        log_info('CODE_ICSR_PARENT_DRUG', 'Generated ICSR Drug Map for p_Master_ID='
                                          || p_master_id
                                          || ', p_Revision='
                                          || p_revision
                                          || ', p_Drug_ID='
                                          || p_drug_id
                                          || ', v_Map_Reported_Term_ID='
                                          || v_map_reported_term_id);

      -- Update the ICSR Drug, and point it to this Drug Map record
        log_debug('CODE_ICSR_PARENT_DRUG', 'Updating ICSR Drug with Map...');
        update gom_e2br3_d_10_8_r d
        set
            d.map_reported_term_id = v_map_reported_term_id
        where
            d.id = p_drug_id;
      
      -- Code Map Drug, if the Map is new
        if not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
            log_debug('CODE_ICSR_PARENT_DRUG', 'Coding map for p_Master_ID='
                                               || p_master_id
                                               || ', p_Revision='
                                               || p_revision
                                               || ', p_Drug_ID='
                                               || p_drug_id
                                               || ', v_Map_Reported_Term_ID='
                                               || v_map_reported_term_id);

            code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
            code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
        end if;

      -- ************************************************ LOWER CODING ************************************************

      -- Lower the coding
        if get_coding_preference(p_key => k_coding_icsr_drug_lower) then
            lower_coding(p_map_reported_drug_id => v_map_reported_term_id);
        end if;

      -- ************************************************ CODING LOCK-IN ************************************************

      -- Get the result of coding the term
        log_debug('CODE_ICSR_PARENT_DRUG', 'Getting the target PI of ICSR Drug Map...');
        v_target_pi_id := get_target_pi_from_map(v_map_reported_term_id);
      
      -- Lock-in for Martin
        if --GET_CODING_PREFERENCE (p_Key => k_CODING_ICSR_DRUG_SET_MPID_OR) AND   -- HLP-10097: We always want to set MPIDs. If we don't aggregate views will break
            ( v_target_pi_id is not null )
            and ( v_mpid_code is null )
        then

         -- As agreed with Martin:  Lock in coding if the target is one Medicinal Product
            log_debug('CODE_ICSR_PARENT_DRUG', 'Getting the specific target unique MP of ICSR Drug Map...');
            v_specific_target_mp := get_specific_mp_halo_code_from_pi(v_target_pi_id,
                                                                      p_exclude_suppressed => 1);
            if v_specific_target_mp is not null then

            -- Set the Drug Name Override to the resulting coded target Product Name Variation
            -- An adverse affect of doing this is the coding is 'locked in' and will never update to track changes in the Product Dictionary
                log_debug('CODE_ICSR_PARENT_DRUG', 'Locking in Specific MPID for p_Master_ID='
                                                   || p_master_id
                                                   || ', p_Revision='
                                                   || p_revision
                                                   || ', p_Drug_ID='
                                                   || p_drug_id
                                                   || ', v_specific_target_MP='
                                                   || v_specific_target_mp);

                update gom_e2br3_d_10_8_r d
                set
                    d.mpid_target_override = v_specific_target_mp
                where
                    d.id = p_drug_id;

                v_mpid_code := v_specific_target_mp;

            -- Get or create the Drug Map
            -- TODO:  Add EU extension fields
                v_map_reported_term_id := generate_pxpd_drg_map(
                    p_mpid_code           => v_mpid_code,
                    p_phpid_code          => v_phpid_code,
                    p_drug_name           => coalesce(v_drug_name_override, v_mig_coded_term, v_drug_name),
                    p_drug_name_local     => v_drug_name_local,
                    p_mig_coded_level     => v_mig_coded_level,
                    p_mig_coded_code      => v_mig_coded_code,
                    p_first_reported_date => p_report_date,
                    p_report_prd_type     => v_report_prd_type,
                    p_coding_scope        => v_coding_scope,
                    p_origin              => k_origin_parent_past_drug,
                    p_whodd_version       => v_whodd_version,
                    p_language_code       => v_language_code
                );

                log_debug('CODE_ICSR_PARENT_DRUG', 'Fetched Parent Past Drug Map for (specific MPID) p_Master_ID='
                                                   || p_master_id
                                                   || ', p_Revision='
                                                   || p_revision
                                                   || ', p_Drug_ID='
                                                   || p_drug_id
                                                   || ', v_Map_Reported_Term_ID='
                                                   || v_map_reported_term_id);

            -- Update the ICSR Drug, and point it to this Drug Map record
                log_debug('CODE_ICSR_PARENT_DRUG', 'Updating ICSR Parent Past Drug with Map...');
                update gom_e2br3_d_10_8_r d
                set
                    d.map_reported_term_id = v_map_reported_term_id,
                    d.scientific_code = null
                where
                    d.id = p_drug_id;
            
            -- Code Map Drug, if the Map is new
                if k_always_recode_map
                or not map_rep_term_coded(p_map_rep_term_id => v_map_reported_term_id) then
                    log_debug('CODE_ICSR_PARENT_DRUG', 'Coding map for (specific MPID) p_Master_ID='
                                                       || p_master_id
                                                       || ', p_Revision='
                                                       || p_revision
                                                       || ', p_Drug_ID='
                                                       || p_drug_id
                                                       || ', v_Map_Reported_Term_ID='
                                                       || v_map_reported_term_id);

                    code_map_reported_term(p_map_reported_drug_id => v_map_reported_term_id);
                    code_map_reported_term_whodd(p_map_reported_drug_id => v_map_reported_term_id);
                end if;

            end if;

        end if;

      -- Check if Blinded was Reported
      -- Peter says only set the Blinded Suggested flag if the R3 field doesn't tell us either way
        if v_blinded_reported_flag is null then
         -- Set the Blinded Derived flag
            update gom_e2br3_d_10_8_r d
            set
                d.blinded_derived_flag =
                    case
                        when regexp_count(v_drug_name, k_blinded_terms_regexp) > 0 then
                            1
                        else
                            0
                    end
            where
                d.id = p_drug_id;

        end if;
      
      -- Check for Intensive Monitoring (Black Triangle for MHRA) and set TAG
        select
            count(1)
        into v_intensive_monitoring_count
        from
                 gom_e2br3_d_10_8_r d
            join map_reported_term  m on d.map_reported_term_id = m.map_reported_term_id
            join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
            join mpd_pi_link_mp     l on pi.mpd_pi_id = l.mpd_pi_id
            join mpd_mp             mp on l.mpd_mp_id = mp.mpd_mp_id
            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                and ( mp.revision = gpm_mp.revision )
                                                and ( gpm_mp.current_revision = 1 ) )
        where
                d.id = p_drug_id
            and mp.additional_monitoring = k_intensive_mon_flag_true;

      -- Set Intensive Monitoring / Black Triangle flag on the Drug
        update gom_e2br3_d_10_8_r d
        set
            d.black_triangle_flag =
                case
                    when v_intensive_monitoring_count >= 1 then
                        1
                    else
                        0
                end
        where
            d.id = p_drug_id;

      -- ************************************************ WHODD CODING ************************************************

      -- Specific region/customer codings
      -- N.B. These have a dependency on the MPD_PI_ID, and therefore need to be after primary coding

      -- ************************************************ IDF JP DIRECT CODING ************************************************
        if get_coding_preference(p_key => k_coding_idf_jp_direct) then
            log_info('CODE_ICSR_PARENT_DRUG',
                     'Calling CODE_ICSR_IDF_JP_DIRECT_PRPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id
                     || '...');

            code_icsr_idf_jp_direct_prpd(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_PARENT_DRUG',
                     'Coding to IDF JP Direct DISABLED.  Not calling CODE_ICSR_IDF_JP_DIRECT_PRPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ WHODD FIELDS ************************************************

      -- WHODD coding derived from PI
        if get_coding_preference(p_key => k_coding_via_whodd) then
            log_info('CODE_ICSR_PARENT_DRUG', 'Calling CODE_ICSR_WHODD_PRPD...');
            code_icsr_whodd_prpd(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_PARENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_WHODD_PRPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ KOREAN MPID FROM MPD ************************************************

        if get_coding_preference(p_key => k_coding_via_whodd_kr_link) then
            log_info('CODE_ICSR_PARENT_DRUG', 'Calling CODE_ICSR_KR_PRPD...');
            code_icsr_kr_prpd(p_master_id, p_revision, p_drug_id);
        else
            log_info('CODE_ICSR_PARENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_KR_PRPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

      -- ************************************************ CHINESE TRANSLATIONS ************************************************

        if get_coding_preference(p_key => k_coding_via_whodd_zh) then
            log_info('CODE_ICSR_PARENT_DRUG', 'Calling CODE_ICSR_ZH_PRPD...');
         --CODE_ICSR_ZH_PRPD (p_Master_ID, p_Revision);   -- TODO but field equivalent to G.k.2.2 CN does not exist!
        else
            log_info('CODE_ICSR_PARENT_DRUG',
                     'WHODD KR Coding DISABLED.  Not calling CODE_ICSR_ZH_PRPD for p_Master_ID='
                     || to_char(p_master_id)
                     || ', p_Revision='
                     || to_char(p_revision)
                     || ', p_Drug_ID='
                     || p_drug_id);
        end if;

        log_debug('CODE_ICSR_PARENT_DRUG', 'END p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id
                                           || ', p_Report_Date='
                                           || p_report_date
                                           || ', p_Report_Prd_Type='
                                           || p_report_prd_type
                                           || ', p_Coding_Scope='
                                           || p_coding_scope);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PARENT_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_parent_drug;

   -- Overload without Report Date or Type
    procedure code_icsr_parent_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Input for Report
        v_report_date     timestamp;
        v_report_prd_type number := mpd_lookups.k_product_type_medicine_id;
        v_coding_scope    number;
        v_lang_code       varchar2(10 char);
    begin
        log_debug('CODE_ICSR_PARENT_DRUG', 'BEGIN Wrapper p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id);

      -- Get the Reported Date of the ICSR
        v_report_date := get_icsr_date(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Get the Coding Scope Type of the ICSR (Development vs. Authorised)
        v_coding_scope := get_coding_scope(p_report_type => get_icsr_report_type(
            p_master_id => p_master_id,
            p_revision  => p_revision
        ));

      -- Get the Language Code for the case
        v_lang_code := get_icsr_lang_code(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Call full CODE_ICSR_PARENT_DRUG
        code_icsr_parent_drug(
            p_master_id       => p_master_id,
            p_revision        => p_revision,
            p_drug_id         => p_drug_id,
            p_report_date     => v_report_date,
            p_report_prd_type => v_report_prd_type,
            p_coding_scope    => v_coding_scope,
            p_lang_code       => v_lang_code
        );

        log_debug('CODE_ICSR_PARENT_DRUG', 'END Wrapper p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision
                                           || ', p_Drug_ID='
                                           || p_drug_id);

    end code_icsr_parent_drug;

    procedure code_icsr_drug_dosage (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_coding_scope in number
    ) is

        v_phf_coding_source_slc varchar2(4000 char);
        v_rows_affected         number;
        v_whodd_version         varchar2(100 char);
        v_whodd_version_en_id   number;
        v_whodd_version_zh_id   number;
    begin
        log_debug('CODE_ICSR_DRUG_DOSAGE',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id)
                  || ', p_Coding_Scope='
                  || to_char(p_coding_scope));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- N.B. 1 Drug (GOM_E2BR3_G_K) has many Dosages (GOM_E2BR3_G_K_4_R)

      -- **** PHARM FORM to MPD ****

      --   G_K_4_R_9_1          = Pharm Form free text
      --   G_K_4_R_9_1_LOCAL    = Pharm Form free text (local language)
      --   G_K_4_R_9_2A         = Pharm Form Term ID Version
      --   G_K_4_R_9_2B         = Pharm Form Term ID Value
      --   G_K_4_R_9_1_CODELIST = Pharm Form Halo Code (pick-list selection or coded to)
      --   WHO_PHARM_FORM_ID    = WHO Coding result
      --
      --   G_K_4_R_10_1          = Admin Route free text
      --   G_K_4_R_10_1_LOCAL    = Admin Route free text (local language)
      --   G_K_4_R_10_2A         = Admin Route Term ID Version
      --   G_K_4_R_10_2B         = Admin Route Term ID Value
      --   G_K_4_R_10_1_CODELIST = Admin Route Halo Code (pick-list selection or coded to)

      -- HLP-7683 - Get coding preference of coding source to use for Pharm Form
        v_phf_coding_source_slc := nvl(
            upper(trim(global_config.get_value(
                p_parameter => 'Coding',
                p_key       => k_coding_icsr_drug_phf_by_source_slc
            ))),
            k_coding_icsr_drug_phf_source_slc_default
        );

      -- Clear Coding to MPD
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Clearing Pharm Form coding to MPD...');
        update gom_e2br3_g_k_4_r tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
            tgt.product_id = p_drug_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Clearing Pharm Form coding to MPD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows updated!');

      -- 1. Code Pharm Form by Code - G_K_4_R_9_1_CODELIST (probably a native Halo selection)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Code (G_K_4_R_9_1_CODELIST)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_9_2a,
                src2.mpd_st_pharm_form_id,
                src2.pharm_form_name,
                src2.version_date,
                seq
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_9_2a,
                        pf.mpd_st_pharm_form_id,
                        pf.pharm_form_name,
                        pf.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,
                                 pf.version_date desc
                        ) seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_pharm_form pf on d.g_k_4_r_9_1_codelist = pf.mpd_st_pharm_form_id
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                    where
                            d.product_id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_9_1_codelist = nvl(tgt.g_k_4_r_9_1_codelist, src.mpd_st_pharm_form_id),   -- Set coded drop-down if not already set:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1, src.pharm_form_name),   -- Set term text, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2a = nvl(tgt.g_k_4_r_9_2a, src.version_date),   -- Set term version, but don't overwrite verbatim
            tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Code (G_K_4_R_9_1_CODELIST)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 2. Code Pharm Form by Code - G_K_4_R_9_2B (prefer interpreting as an EDQM code)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Code (G_K_4_R_9_2B)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_9_2a,
                src2.mpd_st_pharm_form_id,
                src2.pharm_form_name,
                src2.version_date,
                seq
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_9_2a,
                        pf.mpd_st_pharm_form_id,
                        pf.pharm_form_name,
                        pf.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_pharm_form   pf on upper(d.g_k_4_r_9_2b) = upper(pf.sender_local_code)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_9_1_codelist = nvl(tgt.g_k_4_r_9_1_codelist, src.mpd_st_pharm_form_id),   -- Set coded drop-down if not already set:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1, src.pharm_form_name),   -- Set term text, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2a = nvl(tgt.g_k_4_r_9_2a, src.version_date),   -- Set term version, but don't overwrite verbatim
            tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Code (G_K_4_R_9_2B)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 3. Code Pharm Form by Name - G_K_4_R_9_1 (prefer EDQM match)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Name (G_K_4_R_9_1)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_9_2a,
                src2.g_k_4_r_9_2b,
                src2.mpd_st_pharm_form_id,
                src2.sender_local_code,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_9_2a,
                        d.g_k_4_r_9_2b,
                        pf.mpd_st_pharm_form_id,
                        pf.sender_local_code,
                        pf.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_pharm_form   pf on upper(d.g_k_4_r_9_1) = upper(pf.pharm_form_name)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_9_1_codelist = nvl(tgt.g_k_4_r_9_1_codelist, src.mpd_st_pharm_form_id),   -- Set coded drop-down if not already set:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2b = nvl(tgt.g_k_4_r_9_2b, src.sender_local_code),   -- Set term Code, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2a = nvl(tgt.g_k_4_r_9_2a, src.version_date),   -- Set term version, but don't overwrite verbatim
            tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Name (G_K_4_R_9_1)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 4. Code Pharm Form by Name - G_K_4_R_9_1_LOCAL (prefer EDQM match)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Name local (G_K_4_R_9_1_LOCAL)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_9_2a,
                src2.g_k_4_r_9_2b,
                src2.mpd_st_pharm_form_id,
                src2.sender_local_code,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_9_2a,
                        d.g_k_4_r_9_2b,
                        pf.mpd_st_pharm_form_id,
                        pf.sender_local_code,
                        pf.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(pf.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, pf.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                              then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 pf.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_pharm_form   pf on upper(d.g_k_4_r_9_1_local) = upper(pf.pharm_form_name)
                                                     and pf.nullified_date is null
                                                     and pf.replaced_date is null
                        left join mpd_st_source       s on pf.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(pf.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and d.mpd_st_pharm_form_id is null   -- Only code uncoded
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_9_1_codelist = nvl(tgt.g_k_4_r_9_1_codelist, src.mpd_st_pharm_form_id),   -- Set coded drop-down if not already set:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2b = nvl(tgt.g_k_4_r_9_2b, src.sender_local_code),   -- Set term Code, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_9_2a = nvl(tgt.g_k_4_r_9_2a, src.version_date),   -- Set term version, but don't overwrite verbatim
            tgt.mpd_st_pharm_form_id = src.mpd_st_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Name (G_K_4_R_9_1_LOCAL)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** CODE PHARM FORM to WHODD ****

      -- Get WHODD Versions
        v_whodd_version := get_whodd_c_version;
        v_whodd_version_en_id := get_whodd_c_version_id(
            p_short_version => v_whodd_version,
            p_lang_code     => k_lang_code_english
        );
        v_whodd_version_zh_id := get_whodd_c_version_id(
            p_short_version => v_whodd_version,
            p_lang_code     => k_lang_code_chinese
        );

      -- Clear Coding to WHODD
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Clearing Pharm Form coding to WHODDD...');
        update gom_e2br3_g_k_4_r tgt
        set
            tgt.who_pharm_form_id = null
        where
            tgt.product_id = p_drug_id;

        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Clearing Pharm Form coding to WHODDD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 1. Code Pharm Form by Code - G_K_4_R_9_2B (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Code (G_K_4_R_9_2B) to WHODD...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_g_k_4_r d
                join whodd_c_pharm_form pf on upper(d.g_k_4_r_9_2b) = upper(pf.pharma_form_id)
            where
                    d.product_id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_en_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Code (G_K_4_R_9_2B) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 2. Code Pharm Form by Name (EN) - G_K_4_R_9_1 (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Name (G_K_4_R_9_1) to WHODD...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_g_k_4_r d
                join whodd_c_pharm_form pf on upper(d.g_k_4_r_9_1) = upper(pf.form_text)
            where
                    d.product_id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_en_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Name (G_K_4_R_9_1) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- 3. Code Pharm Form by Name (ZH) - G_K_4_R_9_1_LOCAL (to WHODD WHODD_C_PHARM_FORM)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Pharm Form by Name local (G_K_4_R_9_1_LOCAL) to WHODD...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                d.id,
                pf.pharma_form_id as who_pharm_form_id
            from
                     gom_e2br3_g_k_4_r d
                join whodd_c_pharm_form pf on upper(d.g_k_4_r_9_1_local) = upper(pf.form_text)
            where
                    d.product_id = p_drug_id
                and d.who_pharm_form_id is null   -- Only code uncoded
                and pf.whodd_c_version_id = v_whodd_version_zh_id
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.who_pharm_form_id = src.who_pharm_form_id;   -- New coded target field
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Pharm Form by Name local (G_K_4_R_9_1_LOCAL) to WHODD...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** ADMIN ROUTE ****

      -- Code Admin Route by Code - G_K_4_R_10_2B (prefer EDQM)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Admin Route by Code (G_K_4_R_10_2B)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_10_2a,
                src2.mpd_st_admin_route_id,
                src2.admin_route_name,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_10_2a,
                        d.g_k_4_r_10_2b,
                        a.mpd_st_admin_route_id,
                        a.admin_route_name,
                        a.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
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
                        ) seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_admin_route  a on upper(d.g_k_4_r_10_2b) = upper(a.sender_local_code)
                        left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(a.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and a.replaced_date is null
                        and a.nullified_date is null
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_10_1_codelist = src.mpd_st_admin_route_id,   -- Always set coded choice:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_10_1 = nvl(tgt.g_k_4_r_10_1, src.admin_route_name),   -- Set term Text, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_10_2a = nvl(tgt.g_k_4_r_10_2a, src.version_date);   -- Set term version, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Admin Route by Code (G_K_4_R_10_2B)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- Code Admin Route by Name - G_K_4_R_10_1 (prefer EDQM)
      -- if code is invalid
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Admin Route by Name (G_K_4_R_10_1)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_10_2a,
                src2.g_k_4_r_10_2b,
                src2.mpd_st_admin_route_id,
                src2.sender_local_code,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_10_2a,
                        d.g_k_4_r_10_2b,
                        a.mpd_st_admin_route_id,
                        a.sender_local_code,
                        a.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(lk.lk_mpd_term_type_coding_scope, mpd_lookups.k_tt_standard_id) desc,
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
                        ) seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_admin_route  a on upper(d.g_k_4_r_10_1) = upper(a.admin_route_name)
                        left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(a.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and a.replaced_date is null
                        and a.nullified_date is null
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                        and not exists (
               -- There is no matching current code at all
                            select
                                1
                            from
                                mpd_st_admin_route a2
                            where
                                    upper(a2.sender_local_code) = upper(d.g_k_4_r_10_2b)
                                and a2.replaced_date is null
                                and a2.nullified_date is null
                        )
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_10_1_codelist = src.mpd_st_admin_route_id,   -- Always set coded choice:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_10_2b = nvl(tgt.g_k_4_r_10_2b, src.sender_local_code),   -- Set term Code, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_10_2a = nvl(tgt.g_k_4_r_10_2a, src.version_date);   -- Set term version, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Admin Route by Name (G_K_4_R_10_1)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- **** PARENT ADMIN ROUTE - no use for coding Drugs ****

      -- Code Parent Admin Route by Code (prefer EDQM)
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Parent Admin Route by Code (G_K_4_R_11_2B)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_11_2a,
                src2.mpd_st_admin_route_id,
                src2.admin_route_name,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_11_2a,
                        d.g_k_4_r_11_2b,
                        a.mpd_st_admin_route_id,
                        a.admin_route_name,
                        a.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(a.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, a.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                             then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 a.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_admin_route  a on upper(d.g_k_4_r_11_2b) = upper(a.sender_local_code)
                        left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(a.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and a.replaced_date is null
                        and a.nullified_date is null
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_11_1_codelist = src.mpd_st_admin_route_id,   -- Always set coded choice:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_11_1 = nvl(tgt.g_k_4_r_11_1, src.admin_route_name),   -- Set term Text, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_11_2a = nvl(tgt.g_k_4_r_11_2a, src.version_date);   -- Set term version, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Parent Admin Route by Code (G_K_4_R_11_2B)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');

      -- Code Parent Admin Route by Name (prefer EDQM)
      -- if code is invalid
        log_debug('CODE_ICSR_DRUG_DOSAGE', 'Code Parent Admin Route by Name (G_K_4_R_11_1)...');
        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                src2.id,
                src2.g_k_4_r_11_2a,
                src2.g_k_4_r_11_2b,
                src2.mpd_st_admin_route_id,
                src2.sender_local_code,
                src2.version_date
            from
                (
                    select
                        d.id,
                        d.g_k_4_r_11_2a,
                        d.g_k_4_r_11_2b,
                        a.mpd_st_admin_route_id,
                        a.sender_local_code,
                        a.version_date,
                        row_number()
                        over(partition by d.id
                             order by
                                 nvl(a.term_type_id, mpd_lookups.k_tt_standard_id) desc,   -- Prefer Standard terms over Proposed or Development
                                 case
                                         when nvl(s.sender_local_code, 'X') = upper(coalesce(v_phf_coding_source_slc, a.sender_local_code
                                         , 'X')) then
                                             1   -- Prefer specified source
                                         when nvl(s.sender_local_code, 'X') = 'EDQM'                                                             then
                                             2   -- Next prefer EDQM
                                         when nvl(s.sender_local_code, 'X') <> 'EDQM'
                                              and s.mpd_st_source_id is not null then
                                             3   -- Other Sources
                                         else
                                             4   -- Probably no source, or something else
                                 end,
                                 a.version_date desc
                        ) as seq
                    from
                             gom_e2br3_g_k_4_r d
                        join mpd_st_admin_route  a on upper(d.g_k_4_r_11_1) = upper(a.admin_route_name)
                        left join mpd_st_source       s on a.mpd_st_source_id = s.mpd_st_source_id
                        left join vw_lk_mpd_term_type lk on nvl(a.term_type_id, mpd_lookups.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            d.product_id = p_drug_id
                        and a.replaced_date is null
                        and a.nullified_date is null
                        and lk.lk_mpd_term_type_coding_scope >= nvl(p_coding_scope, mpd_lookups.k_tt_standard_id)
                        and not exists (
               -- There is no matching current code at all
                            select
                                1
                            from
                                mpd_st_admin_route a2
                            where
                                    upper(a2.sender_local_code) = upper(d.g_k_4_r_11_2b)
                                and a2.replaced_date is null
                                and a2.nullified_date is null
                        )
                ) src2
            where
                src2.seq = 1
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.g_k_4_r_11_1_codelist = src.mpd_st_admin_route_id,   -- Always set coded choice:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_11_2b = nvl(tgt.g_k_4_r_11_2b, src.sender_local_code),   -- Set term Code, but don't overwrite verbatim:  CAUSES LOOP/LOCK-IN
            tgt.g_k_4_r_11_2a = nvl(tgt.g_k_4_r_11_2a, src.version_date);   -- Set term version, but don't overwrite verbatim
        v_rows_affected := sql%rowcount;
        log_info('CODE_ICSR_DRUG_DOSAGE',
                 'Code Parent Admin Route by Name (G_K_4_R_11_1)...   ...'
                 || to_char(v_rows_affected)
                 || ' rows merged!');
        log_debug('CODE_ICSR_DRUG_DOSAGE',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id)
                  || ', p_Coding_Scope='
                  || to_char(p_coding_scope));

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_DRUG_DOSAGE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr_drug_dosage;

    procedure derive_country (
        p_master_id in number,
        p_revision  in number
    ) is
        v_count   number;
        v_country varchar2(3 char);
    begin
        log_debug('DERIVE_COUNTRY',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

      -- Check if the case has a valid Country
        select
            count(1)
        into v_count
        from
            gom_e2br3_c_2_r p
        where
                p.master_id = p_master_id
            and p.revision = p_revision
            and p.c_2_r_5 = 1
            and ( exists (
                select
                    1
                from
                    halo.gom_lv lk
                where
                        lk.lv_refid = 1
                    and lk.lv_charval2 = upper(trim(p.c_2_r_3))
            )
                  or exists (
                select
                    1
                from
                    halo.gom_lv lk
                where
                        lk.lv_refid = 1
                    and lk.lv_charval3 = upper(trim(p.c_2_r_3))
            ) );

      -- If no valid Country...
        if v_count = 0 then
         -- Get country from events
            select
                max(upper(trim(e.e_i_9)))
            into v_country
            from
                gom_e2br3_e e
            where
                    e.master_id = p_master_id
                and e.revision = p_revision
                and exists (
                    select
                        1
                    from
                        halo.gom_lv lk
                    where
                            lk.lv_refid = 1
                        and lk.lv_charval2 = upper(trim(e.e_i_9))
                )
            having
                count(distinct upper(trim(e.e_i_9))) = 1;

         -- If we got a Country, update the Primary Reporter
            if v_country is not null then
                update gom_e2br3_c_2_r tgt
                set
                    tgt.c_2_r_3 = v_country
                where
                        tgt.master_id = p_master_id
                    and tgt.revision = p_revision
                    and tgt.c_2_r_5 = 1
                    and tgt.c_2_r_3 is null;

            end if;

        end if;

        log_debug('DERIVE_COUNTRY',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

    exception
        when no_data_found then   -- HLP-11314???
            null;
        when others then
         -- Log Error
            log_error('DERIVE_COUNTRY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end derive_country;

   -- HLP-10603: Aryan
    procedure case_seriousness_calculate (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('CASE_SERIOUSNESS_CALCULATE',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        update gom_e2br3_h tgt
        set
            tgt.case_ser_calculated = (
                case
                    when (
                        select
                            count(1)
                        from
                            gom_e2br3_e e
                        where
                                e.master_id = tgt.master_id
                            and e.revision = tgt.revision
                            and ( upper(trim(e_i_3_2a)) = 'TRUE'
                                  or upper(trim(e_i_3_2b)) = 'TRUE'
                                  or upper(trim(e_i_3_2c)) = 'TRUE'
                                  or upper(trim(e_i_3_2d)) = 'TRUE'
                                  or upper(trim(e_i_3_2f)) = 'TRUE' )
                    ) > 0 then
                        'True'
                    else
                        'False'
                end
            )
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        log_debug('CASE_SERIOUSNESS_CALCULATE',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

    exception
        when others then
         -- Log Error
            log_error('CASE_SERIOUSNESS_CALCULATE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end case_seriousness_calculate;

   -- Common direct coding to IDF Japan lookup function
    function lookup_idf_combined (
        p_drug_name       in varchar2,
        p_drug_name_local in varchar2,
        p_mpid            in varchar2,
        p_phpid           in varchar2,
        p_lang_code       in varchar2
    ) return varchar2 is

      -- Reported Fields from G.k. / G.k.2.2
        v_reported_drug_name       varchar2(4000 char) := upper(trim(p_drug_name));
        v_reported_drug_name_local varchar2(4000 char) := upper(trim(p_drug_name_local));
        v_reported_mpid            varchar2(4000 char) := upper(trim(p_mpid));
        v_reported_phpid           varchar2(4000 char) := upper(trim(p_phpid));
        v_lang_code                varchar2(100 char) := upper(trim(nvl(p_lang_code, k_default_language)));
        v_unq_only                 number;
        v_result                   varchar2(4000 char);
    begin
      -- Get preference - Should we only code if code is unique?
        v_unq_only :=
            case get_coding_preference(p_key => k_coding_via_whodd_idf_jp_only_unq)
                when true then
                    1
                else
                    null
            end;

        log_debug('LOOKUP_IDF_COMBINED',
                  'BEGIN p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Name_Local="'
                  || p_drug_name_local
                  || '", p_MPID="'
                  || p_mpid
                  || '", p_PhPID="'
                  || p_phpid
                  || '", v_unq_only='
                  || to_char(v_unq_only));

      -- *** CODE BY PhPID ***

      -- Look up PhPID as DRUG_CODE 
        if
            ( v_result is null )
            and ( v_reported_phpid is not null )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_code = v_reported_phpid
                    and c.nullified_timestamp is null;

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by PhPID (code "'
                              || v_reported_phpid
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- *** CODE BY MPID ***

      -- Look up MPID as DRUG_CODE 
        if
            ( v_result is null )
            and ( v_reported_mpid is not null )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_code = v_reported_mpid
                    and c.nullified_timestamp is null;

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by MPID (code "'
                              || v_reported_mpid
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- *** CODE BY LOCAL DRUG NAME ***

      -- Look up Drug Name Local in IDF JP as Kana
        if
            ( v_result is null )
            and ( v_reported_drug_name_local is not null )
            and ( v_lang_code = k_lang_code_jp_kana )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_kana = v_reported_drug_name_local
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by Local Name ("'
                              || v_reported_drug_name_local
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name Local in IDF JP as Kanji
        if
            ( v_result is null )
            and ( v_reported_drug_name_local is not null )
            and ( v_lang_code = k_lang_code_jp_kanji )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_kanji = v_reported_drug_name_local
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by Local Name ("'
                              || v_reported_drug_name_local
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name Local in IDF JP as Generic Kana
        if
            ( v_result is null )
            and ( v_reported_drug_name_local is not null )
            and ( v_lang_code = k_lang_code_jp_kana )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.generic_name_kana = v_reported_drug_name_local
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by Local Name ("'
                              || v_reported_drug_name_local
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name Local in IDF JP as Generic Kanji
        if
            ( v_result is null )
            and ( v_reported_drug_name_local is not null )
            and ( v_lang_code = k_lang_code_jp_kanji )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.generic_name_kanji = v_reported_drug_name_local
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by Local Name ("'
                              || v_reported_drug_name_local
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name Local in IDF JP as English
        if
            ( v_result is null )
            and ( v_reported_drug_name_local is not null )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_english = v_reported_drug_name_local
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by Local Name ("'
                              || v_reported_drug_name_local
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- *** CODE BY NON-LOCAL DRUG NAME ***

      -- Look up Drug Name in IDF JP as English
        if
            ( v_result is null )
            and ( v_reported_drug_name is not null )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_english = v_reported_drug_name
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by non-local Name ("'
                              || v_reported_drug_name
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name in IDF JP as Kana
        if
            ( v_result is null )
            and ( v_reported_drug_name is not null )
            and ( v_lang_code = k_lang_code_jp_kana )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_kana = v_reported_drug_name
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by non-local Name ("'
                              || v_reported_drug_name
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name in IDF JP as Generic Kana
        if
            ( v_result is null )
            and ( v_reported_drug_name is not null )
            and ( v_lang_code = k_lang_code_jp_kana )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.generic_name_kana = v_reported_drug_name
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by non-local Name ("'
                              || v_reported_drug_name
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name in IDF JP as Generic Kanji
        if
            ( v_result is null )
            and ( v_reported_drug_name is not null )
            and ( v_lang_code = k_lang_code_jp_kanji )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.generic_name_kanji = v_reported_drug_name
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by non-local Name ("'
                              || v_reported_drug_name
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Look up Drug Name in IDF JP as Kanji
        if
            ( v_result is null )
            and ( v_reported_drug_name is not null )
            and ( v_lang_code = k_lang_code_jp_kanji )
        then
            begin
                select
                    min(c.drug_code) as drug_code
                into v_result
                from
                    idf_drug_combined c
                where
                        c.drug_name_kanji = v_reported_drug_name
                    and c.nullified_timestamp is null
                having
                    count(1) = nvl(v_unq_only,
                                   count(1));

            exception
                when no_data_found then
                    null;
                when others then
                    log_error('LOOKUP_IDF_COMBINED',
                              'Error in lookup of IDF JP Coding by non-local Name ("'
                              || v_reported_drug_name
                              || '"); Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

        log_debug('LOOKUP_IDF_COMBINED',
                  'END p_Drug_Name="'
                  || p_drug_name
                  || '", p_Drug_Name_Local="'
                  || p_drug_name_local
                  || '", p_MPID="'
                  || p_mpid
                  || '", p_PhPID="'
                  || p_phpid
                  || '", v_unq_only='
                  || to_char(v_unq_only)
                  || ', Result='
                  || v_result);

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('LOOKUP_IDF_COMBINED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end lookup_idf_combined;

    procedure code_icsr_idf_jp_direct_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Reported Fields from G.k. / G.k.2.2
        v_reported_drug_name       varchar2(4000 char);
        v_reported_drug_name_local varchar2(4000 char);
        v_reported_mpid            varchar2(4000 char);
        v_reported_phpid           varchar2(4000 char);
        v_lang_code                varchar2(100 char);
        v_result                   varchar2(4000 char);
    begin
        log_debug('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'BEGIN p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

      -- **************** FETCH FIELDS ****************
        log_info('CODE_ICSR_IDF_JP_DIRECT_DRUG',
                 'Processing p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get reported Drug Name (G.k.2.2)
      -- Get reported Drug Name Local (G.k.2.2 LOCAL)
      -- Get reported MPID (G.k.2.1.1b)
      -- Get reported PhPID (G.k.2.1.2b)
        log_debug('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...');
        begin
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.g_k_2_2))) as drug_name,
                upper(trim(d.g_k_2_2_local))                                                  as drug_name_local,
                upper(trim(coalesce(d.mpid_target_override,
                                    case d.migration_drug_type
                                        when 'M' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.g_k_2_1_1b)))                                                             as mpid,
                upper(trim(coalesce(d.phpid_target_override,
                                    case d.migration_drug_type
                                        when 'P' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.g_k_2_1_2b)))                                                             as phpid,
                nvl(gpm.local_language_code, k_default_language)                              as lang_code
            into
                v_reported_drug_name,
                v_reported_drug_name_local,
                v_reported_mpid,
                v_reported_phpid,
                v_lang_code
            from
                     gom_e2br3_g_k d
                join gom_process_master gpm on d.master_id = gpm.master_id
                                               and d.revision = gpm.revision
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id;

        exception
            when others then
                log_error('CODE_ICSR_IDF_JP_DIRECT_DRUG',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                raise;
        end;

        log_info('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...   ...done!  Reported Drug Name = "'
                                                 || v_reported_drug_name
                                                 || '", Reported MPID = "'
                                                 || v_reported_mpid
                                                 || '", Reported PhPID = "'
                                                 || v_reported_phpid
                                                 || '"');

      -- Look up Drug Name Local in IDF JP as Kana
        v_result := lookup_idf_combined(v_reported_drug_name, v_reported_drug_name_local, v_reported_mpid, v_reported_phpid, v_lang_code
        );

      -- Write result.
      -- OK to overwrite IDF code becaused this proc is responsible for its coding.
      -- Not OK to overwrite WHODD code which is set by the other proc.
        if ( v_result is not null ) then
            log_debug('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'Updating with resulting IDF Code result=' || v_result);
            update gom_e2br3_g_k tgt
            set
                tgt.idf_jp_mpid = v_result,                                -- OK to overwrite
                tgt.last_modified_date = current_timestamp
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id;

        else
            log_debug('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'No resulting IDF Code to write');
        end if;

        log_debug('CODE_ICSR_IDF_JP_DIRECT_DRUG', 'END p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_IDF_JP_DIRECT_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_idf_jp_direct_drug;

    procedure code_icsr_idf_jp_direct_ptpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Reported Fields from G.k. / G.k.2.2
        v_reported_drug_name       varchar2(4000 char);
        v_reported_drug_name_local varchar2(4000 char);
        v_reported_mpid            varchar2(4000 char);
        v_reported_phpid           varchar2(4000 char);
        v_lang_code                varchar2(100 char);
        v_result                   varchar2(4000 char);
    begin
        log_debug('CODE_ICSR_IDF_JP_DIRECT_PTPD', 'BEGIN p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

      -- **************** FETCH FIELDS ****************
        log_info('CODE_ICSR_IDF_JP_DIRECT_PTPD',
                 'Processing p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get reported Drug Name (D.8.r.1)
      -- Get reported Drug Name Local (D.8.r.1 LOCAL)
      -- Get reported MPID (D.8.r.2b)
      -- Get reported PhPID (D.8.r.3b)
        log_debug('CODE_ICSR_IDF_JP_DIRECT_PTPD', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...');
        begin
         -- Code Pharm Form, by Term ID (G_K_4_R_9_2B) = PHARMA_FORM_ID
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_8_r_1))) as drug_name,
                upper(trim(d_8_r_1_local))                                                    as drug_name_local,
                upper(trim(coalesce(d.mpid_target_override,
                                    case d.migration_drug_type
                                        when 'M' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.d_8_r_2b)))                                                               as mpid,
                upper(trim(coalesce(d.phpid_target_override,
                                    case d.migration_drug_type
                                        when 'P' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.d_8_r_3b)))                                                               as phpid,
                nvl(gpm.local_language_code, k_default_language)                              as lang_code
            into
                v_reported_drug_name,
                v_reported_drug_name_local,
                v_reported_mpid,
                v_reported_phpid,
                v_lang_code
            from
                     gom_e2br3_d_8_r d
                join gom_process_master gpm on d.master_id = gpm.master_id
                                               and d.revision = gpm.revision
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id;

        exception
            when others then
                log_error('CODE_ICSR_IDF_JP_DIRECT_PTPD',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                raise;
        end;

        log_info('CODE_ICSR_IDF_JP_DIRECT_PTPD', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...   ...done!  Reported Drug Name = "'
                                                 || v_reported_drug_name
                                                 || '", Reported MPID = "'
                                                 || v_reported_mpid
                                                 || '", Reported PhPID = "'
                                                 || v_reported_phpid
                                                 || '"');

      -- Look up Drug Name Local in IDF JP as Kana
        v_result := lookup_idf_combined(v_reported_drug_name, v_reported_drug_name_local, v_reported_mpid, v_reported_phpid, v_lang_code
        );

      -- Write result
        if ( v_result is not null ) then
            update gom_e2br3_d_8_r tgt
            set
                tgt.idf_jp_mpid = v_result,
                tgt.last_modified_date = current_timestamp
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id;

        end if;

        log_debug('CODE_ICSR_IDF_JP_DIRECT_PTPD', 'END p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_IDF_JP_DIRECT_PTPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_idf_jp_direct_ptpd;

    procedure code_icsr_idf_jp_direct_prpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is

      -- Reported Fields from G.k. / G.k.2.2
        v_reported_drug_name       varchar2(4000 char);
        v_reported_drug_name_local varchar2(4000 char);
        v_reported_mpid            varchar2(4000 char);
        v_reported_phpid           varchar2(4000 char);
        v_lang_code                varchar2(100 char);
        v_result                   varchar2(4000 char);
    begin
        log_debug('CODE_ICSR_IDF_JP_DIRECT_PRPD', 'BEGIN p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

      -- **************** FETCH FIELDS ****************
        log_info('CODE_ICSR_IDF_JP_DIRECT_PRPD',
                 'Processing p_Master_ID='
                 || to_char(p_master_id)
                 || ', p_Revision='
                 || to_char(p_revision));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get reported Drug Name (D.10.8.r.1)
      -- Get reported Drug Name Local (D.10.8.r.1 LOCAL)
      -- Get reported MPID (D.10.8.r.2b)
      -- Get reported PhPID (D.10.8.r.3b)
        log_debug('CODE_ICSR_IDF_JP_DIRECT_PRPD', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...');
        begin
         -- Code Pharm Form, by Term ID (G_K_4_R_9_2B) = PHARMA_FORM_ID
            select
                upper(trim(coalesce(d.drug_name_override, d.migration_drug_term, d.d_10_8_r_1))) as drug_name,
                upper(trim(d_10_8_r_1_local))                                                    as drug_name_local,
                upper(trim(coalesce(d.mpid_target_override,
                                    case d.migration_drug_type
                                        when 'M' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.d_10_8_r_2b)))                                                               as mpid,
                upper(trim(coalesce(d.phpid_target_override,
                                    case d.migration_drug_type
                                        when 'P' then
                                            d.migration_drug_code
                                        else
                                            null
                                    end, d.d_10_8_r_3b)))                                                               as phpid,
                nvl(gpm.local_language_code, k_default_language)                                 as lang_code
            into
                v_reported_drug_name,
                v_reported_drug_name_local,
                v_reported_mpid,
                v_reported_phpid,
                v_lang_code
            from
                     gom_e2br3_d_10_8_r d
                join gom_process_master gpm on d.master_id = gpm.master_id
                                               and d.revision = gpm.revision
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
                and d.id = p_drug_id;

        exception
            when others then
                log_error('CODE_ICSR_IDF_JP_DIRECT_PRPD',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                raise;
        end;

        log_info('CODE_ICSR_IDF_JP_DIRECT_PRPD', 'WHO Drug Direct: Fetching Drug Name, MPID and PhPID from G.k...   ...done!  Reported Drug Name = "'
                                                 || v_reported_drug_name
                                                 || '", Reported MPID = "'
                                                 || v_reported_mpid
                                                 || '", Reported PhPID = "'
                                                 || v_reported_phpid
                                                 || '"');

      -- Look up Drug Name Local in IDF JP as Kana
        v_result := lookup_idf_combined(v_reported_drug_name, v_reported_drug_name_local, v_reported_mpid, v_reported_phpid, v_lang_code
        );

      -- Write result
        if ( v_result is not null ) then
            update gom_e2br3_d_10_8_r tgt
            set
                tgt.idf_jp_mpid = v_result,
                tgt.last_modified_date = current_timestamp
            where
                    tgt.master_id = p_master_id
                and tgt.revision = p_revision
                and tgt.id = p_drug_id;

        end if;

        log_debug('CODE_ICSR_IDF_JP_DIRECT_PRPD', 'END p_Master_ID="'
                                                  || p_master_id
                                                  || '", p_Revision="'
                                                  || p_revision
                                                  || ', p_Drug_ID='
                                                  || p_drug_id);

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_IDF_JP_DIRECT_PRPD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_idf_jp_direct_prpd;

   -- Used by both Single + Bulk
    procedure code_per_icsr_common (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('CODE_PER_ICSR_COMMON',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

      -- All currently Bulkified - nothing to do
      -- Put new PER-ICSR logic here if you want it to happen for both Single + Batch mode
      -- If you do put anything in there, be sure to turn k_Do_ICSR_Common_logic back on (set to TRUE).
        meddra_coding.code_icsr_events(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Dont add DERIVE_COUNTRY - there is a bulk version in ICSR_CODING_BULK

        log_debug('CODE_PER_ICSR_COMMON',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

    exception
        when others then
         -- Log Error
            log_error('CODE_PER_ICSR_COMMON',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_per_icsr_common;

   -- Event-Driven / Single ICSR Coding only
    procedure code_icsr (
        p_master_id in number,
        p_revision  in number
    ) is

      -- Input for Report
        v_report_date     timestamp;
        v_report_type     number;
        v_report_prd_type number := mpd_lookups.k_product_type_medicine_id;
        v_coding_scope    number;
        v_lang_code       varchar2(10 char);
        p_age_days        number;
    begin
        log_debug('CODE_ICSR', 'BEGIN p_Master_ID='
                               || p_master_id
                               || ', p_Revision='
                               || p_revision);
        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Get the Reported Date of the ICSR
        v_report_date := get_icsr_date(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Get Report Type
        v_report_type := nvl(
            get_icsr_report_type(
                p_master_id => p_master_id,
                p_revision  => p_revision
            ),
            mpd_lookups.k_product_type_medicine_id
        );

      -- Get the Coding Scope Type of the ICSR (Development vs. Authorised)
        v_coding_scope := get_coding_scope(p_report_type => v_report_type);

      -- Get the Language Code for the case
        v_lang_code := get_icsr_lang_code(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Get the Report Type of the ICSR (Development vs. Authorised)
        update gom_e2br3_c tgt
        set
            tgt.report_visibility_type = nvl(v_coding_scope, mpd_lookups.k_at_authorised_id)
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision;

      -- Translate the ICSR
        if k_translate_icsr then
            icsr_management.translate_icsr(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
      
      --CUST-831/HLP-9659   -- DL: This should not really be in this package.
        begin
            select
                ( nvl(to_date((
                    select
                        min(e_i_4)
                    from
                        gom_e2br3_e e
                    where
                        e_i_4 is not null
                        and length(e_i_4) = 8
                        and d.master_id = e.master_id
                        and d.revision = e.revision
                ),
    'YYYYMMDD'),
                      (
                                      select
                                          to_date(c_1_4, 'YYYYMMDD')
                                      from
                                          gom_e2br3_c c
                                      where
                                              length(c_1_4) = 8
                                          and c.master_id = d.master_id
                                          and c.revision = d.revision
                                  )) - to_date(d_2_1, 'YYYYMMDD') )
            into p_age_days
            from
                gom_e2br3_d d
            where
                d_2_1 is not null
                and d_2_2a is null
                and master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                p_age_days := null;
            when others then   -- DL:  Added this because the above crashes if the year is zero
            -- Log Error
                log_error('CODE_ICSR',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                p_age_days := null;
        end;

        if p_age_days is not null then
            if p_age_days >= 365 then
                update gom_e2br3_d
                set
                    d_2_2a = floor(p_age_days / 365),
                    d_2_2b = 'a'
                where
                        master_id = p_master_id
                    and revision = p_revision;

            else
                update gom_e2br3_d
                set
                    d_2_2a = p_age_days,
                    d_2_2b = 'd'
                where
                        master_id = p_master_id
                    and revision = p_revision;

            end if;
        end if;
      
      -- Loop through all Drugs in the ICSR
        for c_drug in (
            select
                d.master_id,
                d.revision,
                d.id
            from
                gom_e2br3_g_k d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
        ) loop
         -- Code to PI
            code_icsr_drug(
                p_master_id       => c_drug.master_id,
                p_revision        => c_drug.revision,
                p_drug_id         => c_drug.id,
                p_report_date     => v_report_date,
                p_report_prd_type => v_report_prd_type,
                p_coding_scope    => v_coding_scope,
                p_lang_code       => v_lang_code
            );
        end loop;   -- Processing Drugs

      -- Loop through all Patient Past Drugs in the ICSR
        for c_ptpd in (
            select
                d.master_id,
                d.revision,
                d.id
            from
                gom_e2br3_d_8_r d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
        ) loop
         -- Code to PI
            code_icsr_patient_drug(
                p_master_id       => c_ptpd.master_id,
                p_revision        => c_ptpd.revision,
                p_drug_id         => c_ptpd.id,
                p_report_date     => v_report_date,
                p_report_prd_type => v_report_prd_type,
                p_coding_scope    => v_coding_scope,
                p_lang_code       => v_lang_code
            );
        end loop;   -- Processing Drugs
      
      -- Loop through all Parent Past Drugs in the ICSR
        for c_prpd in (
            select
                d.master_id,
                d.revision,
                d.id
            from
                gom_e2br3_d_10_8_r d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
        ) loop
         -- Code to PI
            code_icsr_parent_drug(
                p_master_id       => c_prpd.master_id,
                p_revision        => c_prpd.revision,
                p_drug_id         => c_prpd.id,
                p_report_date     => v_report_date,
                p_report_prd_type => v_report_prd_type,
                p_coding_scope    => v_coding_scope,
                p_lang_code       => v_lang_code
            );
        end loop;   -- Processing Drugs

      -- Do the common, procedural parts of coding an ICSR
        code_per_icsr_common(p_master_id, p_revision);

      -- Derive the Primary Source country from the Events
        derive_country(p_master_id, p_revision);
      
      -- HLP-10603: Aryan
        case_seriousness_calculate(p_master_id, p_revision);

      -- For others
      -- HLP-6299: Fix hierarchy if not populated (PSP)
        meddra_coding.gom_update_meddra_version_and_hierarchy(
            p_upversiontolatest => 0,
            p_populatehierarchy => 1,
            p_master_id         => p_master_id
        );

      -- Update MedDRA
        if get_coding_preference(p_key => k_coding_icsr_event_recode_deprecated_meddra) then   -- TRUE for DKMA only
         -- For DKMA Only
         -- HLP-6299: Fix deprecated values + hierarchy and version
            meddra_coding.gom_deprecated_meddra_llt_recode(
                p_tag               => 'Deprecated MedDRA code updated',
                p_upversiontolatest => 1,
                p_populatehierarchy => 1,
                p_master_id         => p_master_id
            );
        end if;

        log_debug('CODE_ICSR', 'END p_Master_ID='
                               || p_master_id
                               || ', p_Revision='
                               || p_revision);
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_icsr;

    procedure code_icsr (
        p_safety_report_id in number
    ) is
        v_master_id number;
        v_revision  number;
    begin
      -- Look up MASTER_ID + REVISION
        select
            c.master_id,
            c.revision
        into
            v_master_id,
            v_revision
        from
            gom_e2br3_c c
        where
            c.id = p_safety_report_id;

      -- Call Main (the only one better as MASTER_ID + REVISION)
        code_icsr(
            p_master_id => v_master_id,
            p_revision  => v_revision
        );
    end code_icsr;

   -- *** TODO

    procedure reset_icsr_drug_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    ) is
    begin
        log_debug('RESET_ICSR_DRUG_SUB_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear child Substances
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.subid_target_override = null,
            tgt.substance_name_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
            tgt.g_k_2_3_r_1_kr_1a = null,
            tgt.g_k_2_3_r_1_kr_1b = null,
            tgt.map_icsr_substance_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
      --AND   TGT.PRODUCT_ID = p_Drug_ID
            and tgt.id = p_substance_id;

        log_debug('RESET_ICSR_DRUG_SUB_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_DRUG_SUB_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_drug_sub_coding;

    procedure reset_icsr_ptpd_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    ) is
    begin
        log_debug('RESET_ICSR_PTPD_SUB_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear child Substances
        update gom_e2br3_d_8_r_substance tgt
        set
            tgt.subid_target_override = null,
            tgt.substance_name_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
         --TGT.G_K_2_3_R_1_KR_1A = NULL,
         --TGT.G_K_2_3_R_1_KR_1B = NULL,
            tgt.map_icsr_substance_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
      --AND   TGT.PRODUCT_ID = p_Drug_ID
            and tgt.id = p_substance_id;

        log_debug('RESET_ICSR_PTPD_SUB_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_PTPD_SUB_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_ptpd_sub_coding;

    procedure reset_icsr_prpd_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    ) is
    begin
        log_debug('RESET_ICSR_PRPD_SUB_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear child Substances
        update gom_e2br3_d_10_8_r_substance tgt
        set
            tgt.subid_target_override = null,
            tgt.substance_name_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
         --TGT.G_K_2_3_R_1_KR_1A = NULL,
         --TGT.G_K_2_3_R_1_KR_1B = NULL,
            tgt.map_icsr_substance_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
      --AND   TGT.PRODUCT_ID = p_Drug_ID
            and tgt.id = p_substance_id;

        log_debug('RESET_ICSR_PRPD_SUB_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_PRPD_SUB_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_prpd_sub_coding;

    procedure reset_icsr_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is
    begin
        log_debug('RESET_ICSR_DRUG_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear
        update gom_e2br3_g_k tgt
        set
            tgt.drug_name_override = null,
            tgt.mpid_target_override = null,
            tgt.phpid_target_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
            tgt.unique_safety_db_product_id = null,
            tgt.idf_jp_mpid = null,
            tgt.g_k_2_1_kr_1a = null,
            tgt.g_k_2_1_kr_1b = null,
            tgt.map_reported_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.id = p_drug_id
            and tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        log_debug('RESET_ICSR_PRPD_SUB_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_DRUG_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_drug_coding;

    procedure reset_icsr_patient_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is
    begin
        log_debug('RESET_ICSR_PATIENT_DRUG_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear
        update gom_e2br3_d_8_r tgt
        set
            tgt.drug_name_override = null,
            tgt.mpid_target_override = null,
            tgt.phpid_target_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
         --TGT.UNIQUE_SAFETY_DB_PRODUCT_ID = NULL,
            tgt.idf_jp_mpid = null,
            tgt.d_8_r_1_kr_1a = null,
            tgt.d_8_r_1_kr_1b = null,
            tgt.map_reported_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.id = p_drug_id
            and tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        log_debug('RESET_ICSR_PATIENT_DRUG_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_PATIENT_DRUG_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_patient_drug_coding;

    procedure reset_icsr_parent_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) is
    begin
        log_debug('RESET_ICSR_PARENT_DRUG_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear
        update gom_e2br3_d_10_8_r tgt
        set
            tgt.drug_name_override = null,
            tgt.mpid_target_override = null,
            tgt.phpid_target_override = null,
            tgt.whodrug_id = null,
            tgt.whodrug_version = null,
         --TGT.UNIQUE_SAFETY_DB_PRODUCT_ID = NULL,
            tgt.idf_jp_mpid = null,
            tgt.d_10_8_r_1_kr_1a = null,
            tgt.d_10_8_r_1_kr_1b = null,
            tgt.map_reported_term_id = null,
            tgt.last_modified_date = current_timestamp
        where
                tgt.id = p_drug_id
            and tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        log_debug('RESET_ICSR_PARENT_DRUG_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_Drug_ID='
                  || to_char(p_drug_id));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_PARENT_DRUG_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_parent_drug_coding;

    procedure reset_icsr_coding (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('RESET_ICSR_CODING',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        halo_db_util.set_lock_timeout(5);   -- Wait up to 5s if records are locked

      -- Clear child Drugs
        for c_drug in (
            select
                d.id
            from
                gom_e2br3_g_k d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
            order by
                d.seq_num
        ) loop
            reset_icsr_drug_coding(
                p_master_id => p_master_id,
                p_revision  => p_revision,
                p_drug_id   => c_drug.id
            );

         -- Clear child Substances
            for c_sub in (
                select
                    s.id
                from
                    gom_e2br3_g_k_2_3_r s
                where
                        s.master_id = p_master_id
                    and s.revision = p_revision
                    and s.product_id = c_drug.id
                order by
                    s.seq_num
            ) loop
                reset_icsr_drug_sub_coding(
                    p_master_id    => p_master_id,
                    p_revision     => p_revision,
                    p_substance_id => c_sub.id
                );
            end loop;

        end loop;

      -- Clear child Patient Past Drugs
        for c_ptpd in (
            select
                d.id
            from
                gom_e2br3_d_8_r d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
            order by
                d.seq_num
        ) loop
            reset_icsr_patient_drug_coding(
                p_master_id => p_master_id,
                p_revision  => p_revision,
                p_drug_id   => c_ptpd.id
            );

         -- Clear child Substances
            for c_ptpd_sub in (
                select
                    s.id
                from
                    gom_e2br3_d_8_r_substance s
                where
                        s.master_id = p_master_id
                    and s.revision = p_revision
                    and s.gom_e2br3_d_8_r_id = c_ptpd.id
                order by
                    s.seq_num
            ) loop
                reset_icsr_ptpd_sub_coding(
                    p_master_id    => p_master_id,
                    p_revision     => p_revision,
                    p_substance_id => c_ptpd_sub.id
                );
            end loop;

        end loop;

      -- Clear child Parent Past Drugs
        for c_prpd in (
            select
                d.id
            from
                gom_e2br3_d_10_8_r d
            where
                    d.master_id = p_master_id
                and d.revision = p_revision
            order by
                d.seq_num
        ) loop
            reset_icsr_parent_drug_coding(
                p_master_id => p_master_id,
                p_revision  => p_revision,
                p_drug_id   => c_prpd.id
            );

         -- Clear child Substances
            for c_prpd_sub in (
                select
                    s.id
                from
                    gom_e2br3_d_10_8_r_substance s
                where
                        s.master_id = p_master_id
                    and s.revision = p_revision
                    and s.gom_e2br3_d_10_8_r_id = c_prpd.id
                order by
                    s.seq_num
            ) loop
                reset_icsr_prpd_sub_coding(
                    p_master_id    => p_master_id,
                    p_revision     => p_revision,
                    p_substance_id => c_prpd_sub.id
                );
            end loop;

        end loop;

        log_debug('RESET_ICSR_CODING',
                  'END p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

    exception
        when others then
         -- Log Error
            log_error('RESET_ICSR_CODING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reset_icsr_coding;

    procedure calculate_metrics_drug is
        v_count_coded number;
        v_count_all   number;
        v_count_pc    number;
    begin
        log_debug('CALCULATE_METRICS_DRUG', 'BEGIN');

      -- ***** DRUGS *****

      -- Drugs terms instances - coded
        select
            nvl(
                sum(count_instances),
                0
            ) count_coded
        into v_count_coded
        from
            map_reported_term m
        where
            m.reported_drug_name is not null
            and m.mpd_pi_id is not null;

      -- Drugs terms instances - all
        select
            nvl(
                sum(count_instances),
                0
            ) count_all
        into v_count_all
        from
            map_reported_term m
        where
            m.reported_drug_name is not null;  

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_drg_by_instance,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Drugs are coded (by Instance)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

      -- Drugs ICSRs - coded
        select
            nvl(
                sum(count_icsrs),
                0
            ) count_coded
        into v_count_coded
        from
            map_reported_term m
        where
            m.reported_drug_name is not null
            and m.mpd_pi_id is not null;

      -- Drugs ICSRs - all
        select
            nvl(
                sum(count_icsrs),
                0
            ) count_all
        into v_count_all
        from
            map_reported_term m
        where
            m.reported_drug_name is not null;

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_drg_by_icsr,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Drugs are coded (by ICSR)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

      -- Drugs Unique Terms - coded
        select
            nvl(
                count(1),
                0
            ) as count_coded
        into v_count_coded
        from
            map_reported_term m
        where
            m.reported_drug_name is not null
            and m.mpd_pi_id is not null;

      -- Drugs Unique Terms - all
        select
            nvl(
                count(1),
                0
            ) as count_all
        into v_count_all
        from
            map_reported_term m
        where
            m.reported_drug_name is not null;

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_drg_by_term,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Drugs are coded (by Term)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

        log_debug('CALCULATE_METRICS_DRUG', 'END');
    exception
        when others then
         -- Log Error
            log_error('CALCULATE_METRICS_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end calculate_metrics_drug;

    procedure calculate_metrics_sub is
        v_count_coded number;
        v_count_all   number;
        v_count_pc    number;
    begin
        log_debug('CALCULATE_METRICS_SUB', 'BEGIN');

      -- ***** SUBSTANCES *****

      -- Substances terms instances - coded
        select
            nvl(
                sum(count_instances),
                0
            ) count_coded
        into v_count_coded
        from
            map_icsr_substance_term m
        where
            m.reported_substance_name is not null
            and m.mpd_substance_id is not null;

      -- Substance terms instances - all
        select
            nvl(
                sum(count_instances),
                0
            ) as count_all
        into v_count_all
        from
            map_icsr_substance_term m;

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_sub_by_instance,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Substances are coded (by Instance)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

      -- Substances ICSRs - coded
        select
            nvl(
                sum(count_icsrs),
                0
            ) count_coded
        into v_count_coded
        from
            map_icsr_substance_term m
        where
            m.reported_substance_name is not null
            and m.mpd_substance_id is not null;

      -- Substances ICSRs - all
        select
            nvl(
                sum(count_icsrs),
                0
            ) count_all
        into v_count_all
        from
            map_icsr_substance_term m
        where
            m.reported_substance_name is not null;

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_sub_by_icsr,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Substances are coded (by ICSR)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

      -- Substance Unique Terms - coded
        select
            nvl(
                count(1),
                0
            ) as count_coded
        into v_count_coded
        from
            map_icsr_substance_term m
        where
            m.reported_substance_name is not null
            and m.mpd_substance_id is not null;

      -- Substance Unique Terms - all
        select
            nvl(
                count(1),
                0
            ) as count_all
        into v_count_all
        from
            map_icsr_substance_term m
        where
            m.reported_substance_name is not null;

      -- Calculate percentage coded
        if v_count_all > 0 then
            v_count_pc := ( v_count_coded / v_count_all ) * 100;
        else
            v_count_pc := 100;
        end if;

        set_coding_preference(
            p_key             => halo.icsr_coding.k_coding_metric_coding_sub_by_term,
            p_value           => to_char(v_count_pc),
            p_description     => 'What percentage of Substances are coded (by Term)?',
            p_visible         => 1,
            p_entity_specific => 1
        );

        log_debug('CALCULATE_METRICS_SUB', 'END');
    exception
        when others then
         -- Log Error
            log_error('CALCULATE_METRICS_SUB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end calculate_metrics_sub;

    procedure calculate_metrics is
    begin
        log_debug('CALCULATE_METRICS', 'BEGIN');
        calculate_metrics_drug;
        calculate_metrics_sub;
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

    procedure reprocess_maps_batch is
        v_count number := 0;
    begin
        log_debug('REPROCESS_MAPS_BATCH', 'BEGIN');
        halo_db_util.set_lock_timeout(1);

      -- *** SUBSTANCES ***

      -- Quick coding of Substances to their top suggestion; but only if equal
        log_debug('REPROCESS_MAPS_BATCH', 'Start Quick processing of uncoded Substance Maps, based on their Top Suggestion...');
        update map_icsr_substance_term tgt
        set
            ( tgt.mpd_substance_id,
              tgt.stage_coded ) = (
                select
                    max(s.mpd_substance_id),
                    1.2 stage_coded
                from
                    mpd_substance s
                where
                        upper(s.substance_preferred_name) = tgt.reported_substance_name
                    and s.replaced_date is null
                    and s.nullified_date is null
                    and nvl(s.suppress_coding_flag, 0) = 0
                having
                    count(1) = 1
            )
        where
            tgt.mpd_substance_id is null
            and tgt.reported_substance_name = tgt.top_suggestion;

        v_count := sql%rowcount;
        commit;  -- Permitted here
        log_debug('REPROCESS_MAPS_BATCH',
                  'Finished Quick processing of uncoded Substance Maps, based on their Top Suggestion... '
                  || halo_db_util.format_number(v_count)
                  || ' records updated!');

      -- Uncoded Substance Maps
        v_count := 0;
        log_debug('REPROCESS_MAPS_BATCH', 'Start Batch processing of uncoded Substance Maps...');
        for c_map in (
            select
                m.map_icsr_substance_term_id
            from
                map_icsr_substance_term m
         --WHERE  M.MPD_SUBSTANCE_ID IS NULL
            order by
                nvl2(m.mpd_substance_id, 1, 0),
                m.count_instances desc,
                m.count_icsrs desc
        ) loop
            begin
                code_map_icsr_substance(p_map_icsr_substance_id => c_map.map_icsr_substance_term_id);
                commit;
                v_count := v_count + 1;
            exception
                when others then
                    log_error('REPROCESS_MAPS_BATCH',
                              'Unexpected exception whilst coding ICSR Substance Map ('
                              || to_char(c_map.map_icsr_substance_term_id)
                              || '): '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('REPROCESS_MAPS_BATCH',
                 'Finished Batch processing of uncoded Substance Maps!  '
                 || halo_db_util.format_number(v_count)
                 || ' maps processed!');

      -- *** DRUGS ***

      -- Quick coding of Drugs to their top suggestion; but only if equal
        log_debug('REPROCESS_MAPS_BATCH', 'Start Quick processing of uncoded Drug Maps, based on their Top Suggestion...');
        update map_reported_term tgt
        set
            ( tgt.mpd_pi_id,
              tgt.stage_coded ) = (
                select
                    max(pi.mpd_pi_id),
                    5 stage_coded
                from
                    mpd_pi pi
                where
                        pi.product_name_variation_display = tgt.reported_drug_name
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                having
                    count(1) = 1
            )
        where
            tgt.mpd_pi_id is null
            and tgt.reported_drug_name = tgt.top_suggestion;

        v_count := sql%rowcount;
        commit;  -- Permitted here
        log_debug('REPROCESS_MAPS_BATCH',
                  'Finished Quick processing of uncoded Drug Maps, based on their Top Suggestion... '
                  || halo_db_util.format_number(v_count)
                  || ' records updated!');

      -- Uncoded Drug Maps
        v_count := 0;
        log_debug('REPROCESS_MAPS_BATCH', 'Start Batch processing of uncoded Drug Maps...');
        for c_map in (
            select
                m.map_reported_term_id
            from
                map_reported_term m
         --WHERE  M.MPD_PI_ID IS NULL
            order by
                nvl2(m.mpd_pi_id, 1, 0),
                m.count_instances desc,
                m.count_icsrs desc
        ) loop
            begin
                code_map_reported_term(p_map_reported_drug_id => c_map.map_reported_term_id);
                code_map_reported_term_whodd(p_map_reported_drug_id => c_map.map_reported_term_id);
                commit;  -- Permitted here
                v_count := v_count + 1;
            exception
                when others then
                    log_error('REPROCESS_MAPS_BATCH',
                              'Unexpected exception whilst coding ICSR Drug Map ('
                              || to_char(c_map.map_reported_term_id)
                              || '): '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('REPROCESS_MAPS_BATCH',
                 'Finished Batch processing of uncoded Drug Maps!  '
                 || halo_db_util.format_number(v_count)
                 || ' maps processed!');
        log_debug('REPROCESS_MAPS_BATCH', 'END');
    exception
        when others then
         -- Log Error
            log_error('REPROCESS_MAPS_BATCH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reprocess_maps_batch;

    procedure reprocess_top_drugs_icsrs is
    begin
        log_debug('REPROCESS_TOP_DRUGS_ICSRS', 'BEGIN');

      -- Code uncoded top drugs
        log_info('REPROCESS_TOP_DRUGS_ICSRS', 'Coding ICSRs for top uncoded Drugs...');
        for c_drg in (
            select
                c.master_id,
                max(c.revision) revision
            from
                     gom_e2br3_c c
                join gom_e2br3_g_k d on c.master_id = d.master_id
                                        and c.revision = d.revision
            where
                d.map_reported_term_id is null
                and d.g_k_2_2 is not null
            group by
                c.master_id
            order by
                c.master_id desc
        ) loop
            begin
                code_icsr(c_drg.master_id, c_drg.revision);
            exception
                when others then
                    log_error('REPROCESS_TOP_DRUGS_ICSRS',
                              'Unhandled exception in CODE_ICSR #1: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

      -- Code already-mapped top drugs
        log_info('REPROCESS_TOP_DRUGS_ICSRS', 'Coding ICSRs for top already coded Drugs...');
        for c_drg in (
            select
                c2.master_id,
                c2.revision
            from
                     gom_e2br3_c c2
                join (
                    select
                        max(c.id) pk,
                        m.map_reported_term_id,
                        m.count_instances
                    from
                             gom_e2br3_c c
                        join gom_e2br3_g_k     d on c.master_id = d.master_id
                                                and c.revision = d.revision
                        join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                    group by
                        m.map_reported_term_id,
                        m.count_instances
                ) src on c2.id = src.pk
            order by
                src.count_instances desc
        ) loop
            begin
                code_icsr(c_drg.master_id, c_drg.revision);
            exception
                when others then
                    log_error('REPROCESS_TOP_DRUGS_ICSRS',
                              'Unhandled exception in CODE_ICSR #2: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_debug('REPROCESS_TOP_DRUGS_ICSRS', 'END');
    exception
        when others then
         -- Log Error
            log_error('REPROCESS_TOP_DRUGS_ICSRS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end reprocess_top_drugs_icsrs;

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

    procedure do_special is
    begin
      -- Whatever you'd like to do in the background here
      --REPROCESS_MAPS_BATCH;
        reprocess_top_drugs_icsrs;
    end do_special;

    procedure do_special_background is
    begin
        log_debug('DO_SPECIAL_BACKGROUND', 'BEGIN');
        job_schedule;
        start_scheduled_job;
        log_debug('DO_SPECIAL_BACKGROUND', 'END');
    end do_special_background;

end icsr_coding;
/

