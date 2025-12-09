-- liquibase formatted sql
-- changeset HALO:1764324880122 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\product_management.sql
-- sqlcl_snapshot src/database/halo/package_bodies/product_management.sql:null:a4867e68f0ea4da2a039ebbbef2d7ae558f94dbf:create

create or replace package body halo.product_management is
/******************************************************************************
   NAME:       PRODUCT_MANAGEMENT
   PURPOSE:    Management of entities in the Medicinal Product Dictionary.
               Provide services implementation, and Execute actions for events.
               Some actions are delegated - see MPD_PI_SP.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   4.60       2024/02/27  lomaxd     55. HLP-7957: Nullification fixes.
   4.51       2023/11/15  JD         54. HLP-6686: Added SUPPRESS_CODING_FLAG to clonig procedures CLONE_PRODUCT_GROUP, CLONE_LICENSE and CLONE_MP.
   4.5        2023/11/15  lomaxd     53. HLP-6968: Added missing logic to handle Substance Groups PI/SP delegation.
   4.44       2023/11/13  lomaxd     52. Disabled CLEAR_REFS_* which is a bulk operation, and therefore belongs in PRODUCT_MANAGEMENT_BULK.
   4.43       2023/11/14  lomaxd     51. Eliminated dependency on MPD_MIGRATION package because it has bulk operations which cant be done from HALO.
   4.42       2023/11/14  lomaxd     50. Synchronized updated constants with new MPD_PI_SP.  Removed CLEAR_REFS_MEDICINES, CLEAR_REFS_DEVICES, CLEAR_REFS_ALL since they are bulk operations.
   4.41       2023/10/30  lomaxd     49. ProHalo: Checked unique indexes for compatibility.
   4.4        2023/09/26  lomaxd     48. ProHalo version - refactored.
   4.31       2023/09/25  lomaxd     47. Corrected/Renamed MPD_PHARM_FORM_ID to MPD_ST_PHARM_FORM_ID, and HALO_CODE_PHARMFORM to HALO_CODE_PHARM_FORM.
   4.3        2023/08/15  lomaxd     46. HLP-6060: Added missing logic to add new/updated/nullified Unspecific Terms to PI.
   4.21       2023/08/13  lomaxd     45. Sorted out Index drop/create procedures.  Split into Medicines + Devices.  Moved SP/PI ones to MPD_PI_SP_BULK.
   4.2        2023/08/11  lomaxd     44. Overhaul.  Moved event-based coding invokations to EVENT_MANAGEMENT, where they should be.
   4.11       2023/08/10  VK         43. HLP-5927: minor bugfix- removed halo_code from mpd_mp_pp insert statement in CLONE_MP as the column is virtual
   4.1        2023/07/08  lomaxd     42. Restructured CREATE_MISSPELLING + CREATE_SUB_MISSPELLING from optional parameters to overloads.  Simplified Misspelling creation logic to fix bug.
   4.03       2023/07/07  lomaxd     41. HLP-5565: Fixed DENULLIFY_SUB_MISSPELLING to nullify MPD_SUBSTANCE_NAME_MISSPELLING!
   4.02       2023/06/24  lomaxd     40. Added filters to CLEAR_REFS_MEDICINES + CLEAR_REFS_DEVICES, and logging.
   4.01       2023/06/22  lomaxd     39. Consolidated enabling of constraints to the end of DELETE_ALL.
   4.0        2023/06/20  lomaxd     38. Restructured deletes into separate procedures and tidied.  Added missing deletes, deleted duplicate deletes!   Bugfix: Check Auto Misspelling <> Target term.
   3.6        2023/06/08  lomaxd     37. Reworked DELETE_REDUNDANT_MSG so that it checks properly for the absence of associated records in the MPD.
   3.51       2023/06/07  lomaxd     35. Added call to truncate the PI tables conditional upon new k_DELETE_ALL_TRUNCATE_PI_SP switch.
   3.5        2023/05/23  lomaxd     34. Fixed bugs found by Jens in DELETE_ALL by Source (truncate) and finished Devices delete
   3.41       2023/05/23  lomaxd     33. Added missing indexes for MPD_ST_PHARM_FORM.
   3.4        2023/05/20  lomaxd     32. Cleanup.  Moved orphan cleaning steps to DATA_CLEANING pkg.  Added Source filter throughout Products + Devices.
   3.31       2023/05/18  lomaxd     31. Added Domain index refresh for Substance Names. DO_IDX_MPD_SUBSTANCE_CTX_REFRESH.  Renamed call to UNCODE_MAP_SUBSTANCE + UNCODE_MAP_DRUG.
   3.3        2023/05/15  lomaxd     30. Added delete single MP
   3.2        2023/05/10  lomaxd     29. Moved Indexes here from MPD_MIGRATION.
   3.16       2023/05/04  lomaxd     28. Added DELETE_MP_GRPS.
   3.15       2023/05/03  lomaxd     27. Added DELETE_SCI_ING_GRPS.
   3.14       2023/05/01  lomaxd     26. Added SHARE_MISSPELLINGS.
   3.13       2023/03/28  lomaxd     25. Added CLEAR_REFS_MEDICINES.
   3.12       2023/03/28  lomaxd     24. Checked PI/SP switch
   3.11       2023/04/09  lomaxd     23. Remove nullified Substance from TBR Suggestions
   3.1        2023/03/28  lomaxd     22. Added PI/SP switch
   3.01       2023/03/12  lomaxd     21. Renamed Inspecific to Unspecific.
   3.0        2023/02/09  lomaxd     20. HLP-2099: Added procedures for Substance Group APIs
   2.9        2023/01/30  lomaxd     19. HLP-3190: Eliminated GROUP_NAME from tables MPD_MP_GROUP + MPD_SCI_ING_GRP.
   2.81       2023/01/06  lomaxd     18. Adding missing fields in Product Clone, and reverted Source + Sender Local Code to straight cloning.
   2.8        2022/11/05  lomaxd     17. Added missing Substance Created/Updated/Nullified events.
   2.7        2022/11/04  lomaxd     16. Added overloads for NULLIFY_UNSPECIFIC_TERM + DENULLIFY_UNSPECIFIC_TERM
   2.6        2022/10/27  lomaxd     15. Added missing Substance Group events for missing Automators!
   2.5        2022/09/15  lomaxd     17. Added delete of date for CSL.
   2.42       2022/09/07  lomaxd     16. Dont clone Source, because then its not possible to distinguish Migrated vs. Manually created records.
   2.41       2022/08/11  lomaxd     15. Drop HALO_CODE_ADMIN_ROUTE from column MPD_MP_PP_ROA, as part of fixing form issues in Apex.
   2.4        2022/07/29  lomaxd     14. HLP-1864: Added wrappers with Master_ID + Revision as parameters, to aid calling from automator function.
   2.3        2022/07/20  lomaxd     13. Added Unspecific Term events and actions.
   2.2        2022/07/12  Jaina      12. HLP-1411,1412,1413: Added clone for Scientific Ingredient Group, Substance Group and Product Group   
   2.1        2022/07/05  lomaxd     11. HLP-1464: Added PRODUCT_GRP_UNLINKED + PRODUCT_GRP_LINKED
   2.0        2022/07/05  lomaxd     10. HLP-1465: Added MP_LICENSE_UNLINKED + MP_LICENSE_LINKED
   1.9        2022/07/04  Jaina      9. Added clone Substance   
   1.8        2022/07/04  Jaina      8. Added clone MFLs
   1.7        2022/07/04  Jaina      7. Added clone pharma forms
   1.6        2022/07/04  Jaina      6. Added clone sources
   1.5        2022/07/01  lomaxd     5. Added clone Admin Route
   1.4        2022/06/14  lomaxd     4. Added wrappers with Master_ID + Revision
   1.3        2022/06/16  lomaxd     Fix GIT corruption
   1.2        2022/06/14  lomaxd     3. Added wrappers for Product Events, to use Master_ID + Revision
   1.2        2022/05/30  PSP        3. Added WHODRUG_MPID to CLONE_LICENSE JIRA-HLP-1283
   1.1        2022/05/27  lomaxd     2. Added Clone Device + Clone License, tested versions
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

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
        null;
    end recompile_me;

--   PROCEDURE DELETE_ALL_DATA (p_HALO_Code_Source IN VARCHAR2) IS
--
--   BEGIN
--      DELETE FROM MPD_MP_IND TGT
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MPD_MP MP
--         LEFT JOIN MPD_ST_SOURCE S ON MP.MPD_ST_SOURCE_ID = S.MPD_ST_SOURCE_ID
--         WHERE  TGT.MPD_MP_ID = MP.MPD_MP_ID
--         AND    S.HALO_CODE = UPPER(p_HALO_Code_Source)
--      );
--
--      UPDATE MAP_REPORTED_DEVICE SET MPD_PI_ID = NULL;
--      UPDATE MAP_ICSR_SUBSTANCE_TERM SET MPD_PI_ID = NULL;
--      UPDATE MAP_REPORTED_DEVICE SET MPD_PI_ID = NULL;
--      DELETE FROM MPD_MP_ATC;
--      DELETE FROM MPD_MP_LICENSE;
--      DELETE FROM MPD_MP_PACKAGE;
--      DELETE FROM MPD_SUBSTANCE_NAME;
--      DELETE FROM MPD_MP_PP_PHPID;
--      DELETE FROM MPD_MP_PP_ROA;
--      DELETE FROM MPD_SP_LINK_MP_PP;
--      DELETE FROM MPD_MP_PP_ING;
--      DELETE FROM MPD_MP_PP;
--      DELETE FROM MPD_SP_LINK_PI;
--      DELETE FROM MPD_PI_LINK_MP;
--      DELETE FROM MPD_PI;
--      DELETE FROM MPD_MP_MPID;
--      DELETE FROM MPD_MP_PREV_DEV_PRD;
--      DELETE FROM MPD_MP;
--      DELETE FROM MPD_SP_ING;
--      DELETE FROM MPD_SP;
--      DELETE FROM MPD_SUBSTANCE;
--      DELETE FROM MPD_SUBSTANCE_GROUP;
--      DELETE FROM MPD_ST_ATC;
--      DELETE FROM MPD_ST_MFL;
--      DELETE FROM MPD_ST_PHARM_FORM;
--      DELETE FROM MPD_ST_ADMIN_ROUTE;
--      DELETE FROM MPD_ST_SOURCE;
--   END DELETE_ALL_DATA;

--   PROCEDURE CLEAR_REFS_MEDICINES IS
--
--      v_count   NUMBER;
--
--   BEGIN
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references...');
--
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Uncoding all Substances/Drugs/Devices...');
--      ICSR_CODING.UNCODE_MAP_SUBSTANCE;
--      ICSR_CODING.UNCODE_MAP_DRUG;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Uncoding all Substances/Drugs/Devices...   ...done!');
--
--      --   MPD_SP
--      --
--      --   MPD_PI
--      --   MPD_SCI_ING_GRP
--      --   MPD_SP
--      --   MPD_SP_ING
--      --   MPD_SP_LINK_MP_PP
--      --   MPD_SP_LINK_PI
--      --   MPD_SUBSTANCE
--
--      -- Clear PK forward-references: MPD_SP_ID
--
--
--      -- Clear MPD_PI.MPD_SP_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_PI.MPD_SP_ID to MPD_SP...');
--      UPDATE /*+ FULL(TGT) */ MPD_PI TGT SET
--         TGT.MPD_SP_ID = NULL
--      WHERE TGT.MPD_SP_ID IS NOT NULL;
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_PI.MPD_SP_ID to MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_SCI_ING_GRP.MPD_SP_ID
--      LOG_DEBUG ('MPD_SCI_ING_GRP', 'Clearing references from MPD_SCI_ING_GRP.MPD_SP_ID to MPD_SP...');
--      UPDATE /*+ FULL(TGT) */ MPD_SCI_ING_GRP TGT SET
--         TGT.MPD_SP_ID = NULL
--      WHERE TGT.MPD_SP_ID IS NOT NULL;
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SCI_ING_GRP.MPD_SP_ID to MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_SUBSTANCE.MPD_SP_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_SP_ID to MPD_SP...');
--      UPDATE /*+ FULL(TGT) */ MPD_SUBSTANCE TGT SET
--         TGT.MPD_SP_ID = NULL
--      WHERE TGT.MPD_SP_ID IS NOT NULL;
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_SP_ID to MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      --   MPD_PI
--      --
--      --   MAP_REPORTED_DEVICE
--      --   MAP_REPORTED_TERM
--      --   MPD_DEVICE
--      --   MPD_MP
--      --   MPD_MP_GROUP
--      --   MPD_MP_PP
--      --   MPD_PI
--      --   MPD_PI_LINK_DEVICE
--      --   MPD_PI_LINK_MP
--      --   MPD_SCI_ING_GRP
--      --   MPD_SP
--      --   MPD_SP_LINK_PI
--      --   MPD_SUBSTANCE
--
--      -- Clear PK forward-references: MPD_PI_ID
--
--
--      -- Clear MAP_REPORTED_TERM.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MAP_REPORTED_TERM TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_MP.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_MP_GROUP.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP_GROUP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_MP_PP.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP_PP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_SCI_ING_GRP.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SCI_ING_GRP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_SP.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear MPD_SUBSTANCE.MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for all but Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SUBSTANCE TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND NOT EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for all but Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      LOG_INFO ('CLEAR_REFS_MEDICINES', 'Clearing references...   ...done!');
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('CLEAR_REFS_MEDICINES', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--
--         -- Make the caller aware
--         RAISE;   
--   END CLEAR_REFS_MEDICINES;
--
--   PROCEDURE CLEAR_REFS_DEVICES IS
--
--      v_count   NUMBER;
--
--   BEGIN
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references...');
--
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Uncoding all Substances/Drugs/Devices...');
--      --MIR_CODING_BULK.UNCODE_DEVICES;  -- TODO: UNCOMMENT/FIX Later
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Uncoding all Substances/Drugs/Devices...   ...done!');
--
--      --   MPD_PI
--      --
--      --   MAP_REPORTED_DEVICE
--      --   MAP_REPORTED_TERM
--      --   MPD_DEVICE
--      --   MPD_MP
--      --   MPD_MP_GROUP
--      --   MPD_MP_PP
--      --   MPD_PI
--      --   MPD_PI_LINK_DEVICE
--      --   MPD_PI_LINK_MP
--      --   MPD_SCI_ING_GRP
--      --   MPD_SP
--      --   MPD_SP_LINK_PI
--      --   MPD_SUBSTANCE
--
--      -- Clear PK forward-references: MPD_PI_ID
--
--
--      -- Clear Device PI references in MAP_REPORTED_TERM
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MAP_REPORTED_TERM TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear Device PI references in MPD_MP
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL           
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear Device PI references in MPD_MP_GROUP
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP_GROUP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL           
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear Device PI references in MPD_MP_PP
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_MP_PP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL        
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear Device PI references in MPD_SCI_ING_GRP
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SCI_ING_GRP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL  
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear Device PI references in MPD_SP
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SP TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--         
--
--      -- Clear Device PI references in MPD_SUBSTANCE
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_SUBSTANCE TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL
--      AND EXISTS
--      (
--         SELECT 1
--         FROM   MPD_PI PI
--         WHERE  PI.MPD_PI_ID = TGT.MPD_PI_ID
--         AND    ((PI.PRODUCT_TYPE_ID = MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID) OR (PI.NAME_VARIATION_TYPE_ID >= MPD_PI_SP.k_PI_NVT_DEV_PN_ID))
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      -- Clear PK forward-references: MPD_PI_ID
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_DEVICE.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MPD_DEVICE TGT SET
--         TGT.MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL;
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MPD_DEVICE.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--      LOG_DEBUG ('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_DEVICE.MPD_PI_ID to MPD_PI for Devices...');
--      UPDATE /*+ FULL(TGT) */ MAP_REPORTED_DEVICE TGT SET
--         MPD_PI_ID = NULL
--      WHERE TGT.MPD_PI_ID IS NOT NULL;
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_DEVICE.MPD_PI_ID to MPD_PI for Devices...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
--
--
--
--      LOG_INFO ('CLEAR_REFS_DEVICES', 'Clearing references...   ...done!');
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('CLEAR_REFS_DEVICES', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--
--         -- Make the caller aware
--         RAISE;   
--   END CLEAR_REFS_DEVICES;
--
--   PROCEDURE CLEAR_REFS_ALL IS
--
--   BEGIN
--      LOG_DEBUG ('CLEAR_REFS_ALL', 'Clearing references...');
--
--      CLEAR_REFS_MEDICINES;
--      CLEAR_REFS_DEVICES;
--
--      LOG_INFO ('CLEAR_REFS_ALL', 'Clearing references...   ...done!');
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('CLEAR_REFS_ALL', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--
--         -- Make the caller aware
--         RAISE;   
--   END CLEAR_REFS_ALL;

    procedure change_owner (
        p_from_org_id in number,
        p_to_org_id   in number
    ) is

        v_from_org_id number := p_from_org_id;
        v_to_org_id   number := p_to_org_id;
        v_new_ts      timestamp := current_timestamp;
        v_count       number;
    begin
        log_debug('CHANGE_OWNER', 'BEGIN');
        halo_db_util.set_lock_timeout(300);
        if v_to_org_id is null then
            log_debug('CHANGE_OWNER', 'Target Org not specified, looking up root Org...');
            begin
                select
                    o.orgentities_id
                into v_to_org_id
                from
                    gom_orgentities o
                where
                    upper(o.e2b_identifier) = 'ROOT';

            exception
                when others then
                    v_to_org_id := 1;
            end;

            log_debug('CHANGE_OWNER',
                      'Target Org not specified, looking up root Org...   ...root Org has code ' || to_char(v_to_org_id));
        end if;

        log_debug('CHANGE_OWNER', 'Updating records in GOM_PROCESS_MASTER...');
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');
        update gom_process_master tgt
        set
            tgt.master_orgentity_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
                nvl(tgt.master_orgentity_id, 1) = nvl(p_from_org_id,
                                                      nvl(tgt.master_orgentity_id, 1))
            and tgt.master_coreprocess in ( master.k_cp_entities_id, master.k_cp_products_id );

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');
        log_info('CHANGE_OWNER',
                 'Updating records in GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_PI...');
        halo_db_util.disable_tbl_triggers('MPD_PI');
        update mpd_pi tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_PI');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_PI...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_ST_SOURCE...');
        halo_db_util.disable_tbl_triggers('MPD_ST_SOURCE');
        update mpd_st_source tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_ST_SOURCE');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_ST_SOURCE...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_ST_MFL...');
        halo_db_util.disable_tbl_triggers('MPD_ST_MFL');
        update mpd_st_mfl tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_ST_MFL');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_ST_MFL...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_ST_ATC...');
        halo_db_util.disable_tbl_triggers('MPD_ST_ATC');
        update mpd_st_atc tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_ST_ATC');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_ST_ATC...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_ST_PHARM_FORM...');
        halo_db_util.disable_tbl_triggers('MPD_ST_PHARM_FORM');
        update mpd_st_pharm_form tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_ST_PHARM_FORM');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_ST_PHARM_FORM...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_SUBSTANCE...');
        halo_db_util.disable_tbl_triggers('MPD_SUBSTANCE');
        update mpd_substance tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_SUBSTANCE');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_SUBSTANCE...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_SP...');
        halo_db_util.disable_tbl_triggers('MPD_SP');
        update mpd_sp tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_SP');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_ST_ADMIN_ROUTE...');
        halo_db_util.disable_tbl_triggers('MPD_ST_ADMIN_ROUTE');
        update mpd_st_admin_route tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_ST_ADMIN_ROUTE');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_ST_ADMIN_ROUTE...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_PI_MISSPELLING...');
        halo_db_util.disable_tbl_triggers('MPD_PI_MISSPELLING');
        update mpd_pi_misspelling tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_PI_MISSPELLING');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_PI_MISSPELLING...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_PI_INSPECIFIC_TERM...');
        halo_db_util.disable_tbl_triggers('MPD_PI_INSPECIFIC_TERM');
        update mpd_pi_inspecific_term tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_PI_INSPECIFIC_TERM');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_PI_INSPECIFIC_TERM...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MPD_SUBSTANCE_NAME_MISSPELLING...');
        halo_db_util.disable_tbl_triggers('MPD_SUBSTANCE_NAME_MISSPELLING');
        update mpd_substance_name_misspelling tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MPD_SUBSTANCE_NAME_MISSPELLING');
        log_info('CHANGE_OWNER',
                 'Updating records in MPD_SUBSTANCE_NAME_MISSPELLING...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

--      LOG_DEBUG ('CHANGE_OWNER', 'Updating records in MPD_SP_TMP...');
--      HALO_DB_UTIL.DISABLE_TBL_TRIGGERS ('MPD_SP_TMP');
--      UPDATE MPD_SP_TMP TGT SET TGT.OWNER_ORG_ID=v_to_org_id, TGT.LAST_MODIFIED_DATE = v_new_ts WHERE NVL(TGT.OWNER_ORG_ID, 1) = NVL(v_from_org_id, NVL(TGT.OWNER_ORG_ID, 1));
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('MPD_SP_TMP');
--      LOG_INFO ('CHANGE_OWNER', 'Updating records in MPD_SP_TMP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows updated!');
        log_debug('CHANGE_OWNER', 'Updating records in MEDDRA_SYNONYM...');
        halo_db_util.disable_tbl_triggers('MEDDRA_SYNONYM');
        update meddra_synonym tgt
        set
            tgt.owner_org_id = v_to_org_id,
            tgt.last_modified_date = v_new_ts
        where
            nvl(tgt.owner_org_id, 1) = nvl(v_from_org_id,
                                           nvl(tgt.owner_org_id, 1));

        v_count := sql%rowcount;
        commit;
        halo_db_util.enable_tbl_triggers('MEDDRA_SYNONYM');
        log_info('CHANGE_OWNER',
                 'Updating records in MEDDRA_SYNONYM...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CHANGE_OWNER', 'END');
    end change_owner;

   -- CTX INDEX REFRESH for: MPD_SUBSTANCE_NAME.SUBSTANCE_NAME

    procedure do_idx_mpd_substance_pn_ctx_refresh is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Refresh PI Context index
        halo_db_util.refresh_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_PN_CTX_REFRESH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_pn_ctx_refresh;

    procedure do_idx_mpd_substance_pn_ctx_optimize is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Optimise it
        halo_db_util.optimize_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_PN_CTX_OPTIMIZE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_pn_ctx_optimize;

   -- CTX INDEX REFRESH for: MPD_SUBSTANCE_NAME.SUBSTANCE_NAME

    procedure do_idx_mpd_substance_name_ctx_refresh is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Refresh PI Context index
        halo_db_util.refresh_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE_NAME');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_NAME_CTX_REFRESH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_name_ctx_refresh;

    procedure do_idx_mpd_substance_name_ctx_optimize is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Optimise it
        halo_db_util.optimize_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE_NAME');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_NAME_CTX_OPTIMIZE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_name_ctx_optimize;

   -- CTX INDEX REFRESH for: MPD_SUBSTANCE_NAME_MISSPELLING.MISSPELLING_NAME
   -- No Context/Domain Index required for STANDARD_NAME, as logically redundant since it would've been caught by MPD_SUBSTANCE_NAME.SUBSTANCE_NAME, which has a Context/Domain Index.

    procedure do_idx_mpd_substance_name_misspelling_ctx_refresh is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Refresh PI Context index
        halo_db_util.refresh_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE_NAME_MISSPELLING');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_CTX_REFRESH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_name_misspelling_ctx_refresh;

    procedure do_idx_mpd_substance_name_misspelling_ctx_optimize is
      -- Autonomous transaction so it can be committed
        pragma autonomous_transaction;
    begin
      -- Optimise it
        halo_db_util.optimize_tbl_domain_indexes(p_tablename => 'MPD_SUBSTANCE_NAME_MISSPELLING');
        commit;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_CTX_OPTIMIZE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_name_misspelling_ctx_optimize;

   -- Wrapper to do all above, if needed
    procedure do_idx_mpd_substance_all_ctx_refresh is
    begin

      -- Substance Preferred Name
      -- MPD_SUBSTANCE.SUBSTANCE_PREFERRED_NAME
        do_idx_mpd_substance_pn_ctx_refresh;
        do_idx_mpd_substance_pn_ctx_optimize;

      -- Substance Names (non-preferred0
      -- MPD_SUBSTANCE_NAME.SUBSTANCE_NAME
        do_idx_mpd_substance_name_ctx_refresh;
        do_idx_mpd_substance_name_ctx_optimize;

      -- Substance Misspellings
      -- MPD_SUBSTANCE_NAME_MISSPELLING.MISSPELLING_NAME
        do_idx_mpd_substance_name_misspelling_ctx_refresh;
        do_idx_mpd_substance_name_misspelling_ctx_optimize;
    exception
        when others then
            log_error('DO_IDX_MPD_SUBSTANCE_ALL_CTX_REFRESH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_idx_mpd_substance_all_ctx_refresh;

    procedure do_idx_mpd_substance is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE...');

      -- Add missing/important constraints:
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'ALTER TABLE HALO.MPD_SUBSTANCE ADD CONSTRAINT MPD_SUBSTANCE_HALO_CODE_NN CHECK (HALO_CODE IS NOT NULL) ENABLE NOVALIDATE;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'ALTER TABLE HALO.MPD_SUBSTANCE MODIFY CONSTRAINT MPD_SUBSTANCE_HALO_CODE_NN VALIDATE;'
        );

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_PK ON MPD_SUBSTANCE TGT (MPD_SUBSTANCE_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_HALO_CODE ON MPD_SUBSTANCE TGT (HALO_CODE) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_OWNER_ORG_ID ON MPD_SUBSTANCE TGT (OWNER_ORG_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SENDER_LOCAL_CODE ON MPD_SUBSTANCE TGT (SENDER_LOCAL_CODE) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_MPD_ST_SOURCE_ID ON MPD_SUBSTANCE TGT (MPD_ST_SOURCE_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_MPD_PI_ID ON MPD_SUBSTANCE TGT (MPD_PI_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_MPD_SP_ID ON MPD_SUBSTANCE TGT (MPD_SP_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_VARIATION_TYPE_ID ON MPD_SUBSTANCE TGT (NAME_VARIATION_TYPE_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_TERM_TYPE_ID ON MPD_SUBSTANCE TGT (TERM_TYPE_ID) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_PN ON MPD_SUBSTANCE TGT (SUBSTANCE_PREFERRED_NAME) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_PN_U ON MPD_SUBSTANCE TGT (UPPER(SUBSTANCE_PREFERRED_NAME)) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUPPRESS_CODING_FLAG ON MPD_SUBSTANCE TGT (SUPPRESS_CODING_FLAG) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_LAST_MODIFIED_DATE ON MPD_SUBSTANCE TGT (LAST_MODIFIED_DATE) LOGGING PARALLEL TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SUBSTANCE');

      -- Create context index for SUBSTANCE_PREFERRED_NAME to search inside string
        if halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_IDX_MPD_SUBSTANCE', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_PRN ON MPD_SUBSTANCE TGT (SUBSTANCE_PREFERRED_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        ) < 0 then
         -- If creating the index returned an error, it may be that it already exists.
         -- In that scenario only, refresh the index
            do_idx_mpd_substance_pn_ctx_refresh;
            do_idx_mpd_substance_pn_ctx_optimize;
        end if;

        log_info('DO_IDX_MPD_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE...   ...done!');
    end do_idx_mpd_substance;

    procedure do_idx_mpd_substance_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_DELETE_LOG...');

      -- MPD_SUBSTANCE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_DELETE_LOG');
    end do_idx_mpd_substance_delete_log;

    procedure do_idx_mpd_substance_subid is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID', 'Creating indexes on MPD_SUBSTANCE_SUBID...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_SUBID_PK ON MPD_SUBSTANCE_SUBID (MPD_SUBSTANCE_SUBID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_SUBID_UNQ ON MPD_SUBSTANCE_SUBID (MPD_SUBSTANCE_ID, PUBLIC_SUBID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_MPD_ST_SOURCE_ID ON MPD_SUBSTANCE_SUBID (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_MPD_SUBSTANCE_ID ON MPD_SUBSTANCE_SUBID (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID ON MPD_SUBSTANCE_SUBID (PUBLIC_SUBID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_SOURCE_KEY ON MPD_SUBSTANCE_SUBID (MPD_ST_SOURCE_ID, SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_SUBID (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_SUBID', 'Creating indexes on MPD_SUBSTANCE_SUBID...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_SUBID');
    end do_idx_mpd_substance_subid;

    procedure do_idx_mpd_substance_subid_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_SUBID_DELETE_LOG...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_SUBID_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_SUBID_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_SUBID_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_SUBID_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_SUBID_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_SUBID_DELETE_LOG');
    end do_idx_mpd_substance_subid_delete_log;

    procedure do_idx_mpd_substance_name is
    begin
      
      -- Create indexes
        log_info('DO_IDX_MPD_SUBSTANCE_NAME', 'Creating indexes on MPD_SUBSTANCE_NAME...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_NAME_PK ON MPD_SUBSTANCE_NAME TGT (MPD_SUBSTANCE_NAME_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_FK ON MPD_SUBSTANCE_NAME TGT (MPD_SUBSTANCE_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_SOURCE_FK ON MPD_SUBSTANCE_NAME TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_TYPE_ID ON MPD_SUBSTANCE_NAME TGT (SUBSTANCE_NAME_TYPE_ID) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME ON MPD_SUBSTANCE_NAME TGT (SUBSTANCE_NAME) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_U ON MPD_SUBSTANCE_NAME TGT (UPPER(SUBSTANCE_NAME)) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_SENDER_LOCAL_CODE ON MPD_SUBSTANCE_NAME TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_NAME TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD'
        );

      -- Analyze Table
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME');

      -- Create context index for MISSPELLING_NAME to search inside string
        if halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_IDX_MPD_SUBSTANCE_NAME', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_NAME ON MPD_SUBSTANCE_NAME TGT (SUBSTANCE_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        ) < 0 then
         -- If creating the index returned an error, it may be that it already exists.
         -- In that scenario only, refresh the index
            do_idx_mpd_substance_name_ctx_refresh;
        end if;

        do_idx_mpd_substance_name_ctx_optimize;
        log_info('DO_IDX_MPD_SUBSTANCE_NAME', 'Creating indexes on MPD_SUBSTANCE_NAME...   ...done!');
    end do_idx_mpd_substance_name;

    procedure do_idx_mpd_substance_name_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_DELETE_LOG...');

      -- MPD_SUBSTANCE_NAME_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_NAME_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_NAME_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_NAME_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_NAME_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME_DELETE_LOG');
    end do_idx_mpd_substance_name_delete_log;

    procedure do_idx_mpd_substance_name_misspelling is
    begin
      
      -- Create indexes
        log_info('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'Creating indexes on MPD_SUBSTANCE_NAME_MISSPELLING...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_PK ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MPD_SUBSTANCE_NAME_MISSPELLING_ID) LOGGING PARALLEL TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_UNQ ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MISSPELLING_NAME, MPD_SOURCE_ID, NULLIFIED_DATE) LOGGING PARALLEL TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_SOURCE_FK ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_MISSPELLING_NAME ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MISSPELLING_NAME) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_MISSPELLING_NAME_U ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (UPPER(MISSPELLING_NAME)) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (STANDARD_NAME) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME_U ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (UPPER(STANDARD_NAME)) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_OWNER_ORG_ID ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (OWNER_ORG_ID) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_NULLIFIED_DATE ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (NULLIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_SENDER_LOCAL_CODE ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD'
        );

      -- Analyze Table
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME_MISSPELLING');

      -- Create context index for MISSPELLING_NAME to search inside string
        if halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_NAME_MISSPELLING ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MISSPELLING_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        ) < 0 then
         -- If creating the index returned an error, it may be that it already exists.
         -- In that scenario only, refresh the index
            do_idx_mpd_substance_name_misspelling_ctx_refresh;
        end if;

        do_idx_mpd_substance_name_misspelling_ctx_optimize;
        log_info('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'Creating indexes on DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING...   ...done!');
    end do_idx_mpd_substance_name_misspelling;

    procedure do_idx_mpd_substance_name_misspelling_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG...'
        );

      -- MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG...   ...done!'
        );
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG');
    end do_idx_mpd_substance_name_misspelling_delete_log;

    procedure do_idx_mpd_mp is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP', 'Creating indexes on MPD_MP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PK ON MPD_MP TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MASTER_REVISION_AK ON MPD_MP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPD_ST_MFL_ID_FK ON MPD_MP TGT (MPD_ST_MFL_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_OWNER_ORG_ID ON MPD_MP TGT (MAH_ORG_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PRODUCT_NAME ON MPD_MP TGT (FULL_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_FULL_NAME_U ON MPD_MP TGT (UPPER(FULL_NAME)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_STRENGTH_PART_U ON MPD_MP TGT (STRENGTH_PART) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_STRENGTH_PART_U ON MPD_MP TGT (UPPER(STRENGTH_PART)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PHARM_FORM_PART_U ON MPD_MP TGT (PHARM_FORM_PART) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PHARM_FORM_PART_U ON MPD_MP TGT (UPPER(PHARM_FORM_PART)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_SLC ON MPD_MP TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_HALO_CODE ON MPD_MP TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_SLC ON MPD_MP TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_SLC_U ON MPD_MP TGT (UPPER(SENDER_LOCAL_CODE)) TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP', 'Creating indexes on MPD_MP...   ...done!');
        halo_db_util.analyze_table('MPD_MP');
    end do_idx_mpd_mp;

    procedure do_idx_mpd_mp_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_DELETE_LOG', 'Creating indexes on MPD_MP_DELETE_LOG...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_DELETE_LOG_DELETED_BY ON MPD_MP_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_DELETE_LOG_DELETED_ROWID ON MPD_MP_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_DELETE_LOG_SESSION_ID ON MPD_MP_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_DELETE_LOG', 'Creating indexes on MPD_MP_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_DELETE_LOG');
    end do_idx_mpd_mp_delete_log;

    procedure do_idx_mpd_license is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_LICENSE', 'Creating indexes on MPD_MP_LICENSE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_PK ON MPD_MP_LICENSE (MPD_MP_LICENSE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_MASTER_REV_AK ON MPD_MP_LICENSE (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_HALO_CODE ON MPD_MP_LICENSE (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_AUTH_NUM_COUNTRY ON MPD_MP_LICENSE (AUTH_NUM, AUTH_COUNTRY_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_SOURCE_ID ON MPD_MP_LICENSE (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_LAST_MODIFIED_DATE ON MPD_MP_LICENSE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX MPD_MP_LICENSE_WHODRUG_MPID ON MPD_MP_LICENSE (WHODRUG_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_LICENSE', 'Creating indexes on MPD_MP_LICENSE...   ...done!');
        halo_db_util.analyze_table('MPD_MP_LICENSE');
    end do_idx_mpd_license;

    procedure do_idx_mpd_license_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_LICENSE_DELETE_LOG', 'Creating indexes on MPD_MP_LICENSE_DELETE_LOG...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_DELETE_LOG_DELETED_BY ON MPD_MP_LICENSE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_DELETE_LOG_DELETED_ROWID ON MPD_MP_LICENSE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_LICENSE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_DELETE_LOG_SESSION_ID ON MPD_MP_LICENSE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_LICENSE_DELETE_LOG', 'Creating indexes on MPD_MP_LICENSE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_LICENSE_DELETE_LOG');
    end do_idx_mpd_license_delete_log;

    procedure do_idx_mpd_mp_group is
    begin
        log_debug('DO_IDX_MPD_MP_GROUP', 'Creating indexes on MPD_MP_GROUP...');

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_GRP_PK ON MPD_MP_GROUP (MPD_MP_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_GRP_MASTER_REV_AK ON MPD_MP_GROUP (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_MASTER_ID ON MPD_MP_GROUP (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_HALO_CODE ON MPD_MP_GROUP (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_SOURCE_ID ON MPD_MP_GROUP (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_LAST_MODIFIED_DATE ON MPD_MP_GROUP (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_MP_GROUP');
        log_info('DO_IDX_MPD_MP_GROUP', 'Creating indexes on MPD_MP_GROUP...   ...done!');
    end do_idx_mpd_mp_group;

    procedure do_idx_mpd_mp_group_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'Creating indexes on MPD_MP_GROUP_DELETE_LOG...');

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GROUP_DELETE_LOG_DELETED_BY ON MPD_MP_GROUP_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GROUP_DELETE_LOG_DELETED_ROWID ON MPD_MP_GROUP_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GROUP_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_GROUP_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GROUP_DELETE_LOG_SESSION_ID ON MPD_MP_GROUP_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_MP_GROUP_DELETE_LOG');
        log_info('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'Creating indexes on MPD_MP_GROUP_DELETE_LOG...   ...done!');
    end do_idx_mpd_mp_group_delete_log;

    procedure do_idx_mpd_sci_ing_grp is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP', 'Creating indexes on MPD_SCI_ING_GRP...');

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_PK ON MPD_SCI_ING_GRP (MPD_SCI_ING_GRP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_MASTER_REV_AK ON MPD_SCI_ING_GRP (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_MASTER_ID ON MPD_SCI_ING_GRP (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SOURCE_ID ON MPD_SCI_ING_GRP (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SLC ON MPD_SCI_ING_GRP (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_LAST_MODIFIED_DATE ON MPD_SCI_ING_GRP (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SCI_CODE ON MPD_SCI_ING_GRP (SCIENTIFIC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SCI_ING_GRP');
        log_info('DO_IDX_MPD_SCI_ING_GRP', 'Creating indexes on MPD_SCI_ING_GRP...   ...done!');
    end do_idx_mpd_sci_ing_grp;

    procedure do_idx_mpd_sci_ing_grp_delete_log is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_DELETE_LOG...');

      -- MPD_SCI_ING_GRP_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_DELETE_LOG_DELETED_BY ON MPD_SCI_ING_GRP_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_DELETE_LOG_DELETED_ROWID ON MPD_SCI_ING_GRP_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SCI_ING_GRP_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_DELETE_LOG_SESSION_ID ON MPD_SCI_ING_GRP_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SCI_ING_GRP_DELETE_LOG');
        log_info('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_DELETE_LOG...   ...done!');
    end do_idx_mpd_sci_ing_grp_delete_log;

    procedure do_idx_mpd_substance_grp is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP', 'Creating indexes on MPD_SUBSTANCE_GROUP...');

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_PK ON MPD_SUBSTANCE_GROUP (MPD_SUBSTANCE_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_MASTER_REV_AK ON MPD_SUBSTANCE_GROUP (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_MASTER_ID ON MPD_SUBSTANCE_GROUP (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_GROUP (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_BASE_SUB_HALO_CODE ON MPD_SUBSTANCE_GROUP (BASE_SUBSTANCE_HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_HALO_CODE ON MPD_SUBSTANCE_GROUP (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_MPD_ST_SOURCE_ID ON MPD_SUBSTANCE_GROUP (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SLC ON MPD_SUBSTANCE_GROUP (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_TYPE_ID ON MPD_SUBSTANCE_GROUP (SUBSTANCE_GROUP_TYPE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP');
        log_info('DO_IDX_MPD_SUBSTANCE_GRP', 'Creating indexes on MPD_SUBSTANCE_GROUP...   ...done!');
    end do_idx_mpd_substance_grp;

    procedure do_idx_mpd_substance_grp_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_DELETE_LOG...');

      -- Create indexes
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_GROUP_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_GROUP_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_GROUP_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_GROUP_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP_DELETE_LOG');
        log_info('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_DELETE_LOG...   ...done!');
    end do_idx_mpd_substance_grp_delete_log;

    procedure do_idx_mpd_device is
    begin
        log_debug('DO_IDX_MPD_DEVICE', 'Creating indexes on MPD_DEVICE...');

      -- Create indexes on MPD_DEVICE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_PK ON MPD_DEVICE TGT (MPD_DEVICE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_MASTER_REV_AK ON MPD_DEVICE TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_TRADEMARK ON MPD_DEVICE TGT (TRADEMARK_NAME) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_TRADEMARK_U ON MPD_DEVICE TGT (UPPER(TRADEMARK_NAME)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_MODELNUM ON MPD_DEVICE TGT (MODEL_NUM) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_MODELNUM_U ON MPD_DEVICE TGT (UPPER(MODEL_NUM)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_UDI ON MPD_DEVICE TGT (UDI) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_UDI_U ON MPD_DEVICE TGT (UPPER(UDI)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_IDENTIFIER ON MPD_DEVICE TGT (DEVICE_IDENTIFIER) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_IDENTIFIER_U ON MPD_DEVICE TGT (UPPER(DEVICE_IDENTIFIER)) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_MAH_ORG_ID ON MPD_DEVICE TGT (MAH_ORG_ID) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_PI_ID ON MPD_DEVICE TGT (MPD_PI_ID) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_SLC ON MPD_DEVICE TGT (SENDER_LOCAL_CODE) TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_DEVICE');
        log_info('DO_IDX_MPD_DEVICE', 'Creating indexes on MPD_DEVICE...   ...done!');
    end do_idx_mpd_device;

    procedure do_idx_mpd_device_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DELETE_LOG...');

      -- Create indexes on MPD_DEVICE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DELETE_LOG_DELETED_BY ON MPD_DEVICE_DELETE_LOG TGT (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DELETE_LOG_DELETED_ROWID ON MPD_DEVICE_DELETE_LOG TGT (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_DEVICE_DELETE_LOG TGT (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DELETE_LOG_SESSION_ID ON MPD_DEVICE_DELETE_LOG TGT (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_DEVICE_DELETE_LOG');
        log_info('DO_IDX_MPD_DEVICE_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DELETE_LOG...   ...done!');
    end do_idx_mpd_device_delete_log;

    procedure do_idx_mpd_device_batch is
    begin
        log_debug('DO_IDX_MPD_DEVICE_BATCH', 'Creating indexes on MPD_DEVICE_BATCH...');

      -- Create indexes on MPD_DEVICE_BATCH
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_BATCH_PK ON MPD_DEVICE_BATCH TGT (MPD_DEVICE_BATCH_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_MPD_DEVICE_FK ON MPD_DEVICE_BATCH TGT (MPD_DEVICE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_BATCH_NUM ON MPD_DEVICE_BATCH TGT (BATCH_NUM) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_LAST_MODIFIED_DATE ON MPD_DEVICE_BATCH TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_DEVICE_BATCH');
        log_info('DO_IDX_MPD_DEVICE_BATCH', 'Creating indexes on MPD_DEVICE_BATCH...   ...done!');
    end do_idx_mpd_device_batch;

    procedure do_idx_mpd_device_batch_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'Creating indexes on MPD_DEVICE_BATCH_DELETE_LOG...');

      -- Create indexes on MPD_DEVICE_BATCH_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_DELETE_LOG_DELETED_BY ON MPD_DEVICE_BATCH_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_DELETE_LOG_DELETED_ROWID ON MPD_DEVICE_BATCH_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_DELETE_LOG_DELETED_TIMESTAMP ON MPD_DEVICE_BATCH_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_BATCH_DELETE_LOG_SESSION_ID ON MPD_DEVICE_BATCH_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_DEVICE_BATCH_DELETE_LOG');
        log_info('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'Creating indexes on MPD_DEVICE_BATCH_DELETE_LOG...   ...done!');
    end do_idx_mpd_device_batch_delete_log;

    procedure do_idx_mpd_device_devid is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DEVID', 'Creating indexes on MPD_DEVICE_DEVID...');

      -- Create indexes on MPD_DEVICE_DEVID
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_DEVID_PK ON MPD_DEVICE_DEVID (MPD_DEVICE_DEVID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_DEVID_SRC_UNQ ON MPD_DEVICE_DEVID (MPD_DEVICE_ID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DEV_NOM_CS ON MPD_DEVICE_DEVID (MPD_DEVICE_ID, DEVICE_NOMENCLATURE_CODE_SYSTEM) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DEV_NOM_VALUE ON MPD_DEVICE_DEVID (MPD_DEVICE_ID, DEVICE_NOMENCLATURE_VALUE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_LAST_MODIFIED_DATE ON MPD_DEVICE_DEVID (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_MPD_DEVICE_FK ON MPD_DEVICE_DEVID (MPD_DEVICE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_VALUE ON MPD_DEVICE_DEVID (DEVICE_NOMENCLATURE_VALUE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.analyze_table('MPD_DEVICE_DEVID');
        log_info('DO_IDX_MPD_DEVICE_DEVID', 'Creating indexes on MPD_DEVICE_DEVID...   ...done!');
    end do_idx_mpd_device_devid;

    procedure do_idx_mpd_device_devid_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DEVID_DELETE_LOG...');

      -- Create indexes on MPD_DEVICE_DEVID_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DELETE_LOG_DELETED_BY ON MPD_DEVICE_DEVID_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DELETE_LOG_DELETED_ROWID ON MPD_DEVICE_DEVID_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DELETE_LOG_DELETED_TIMESTAMP ON MPD_DEVICE_DEVID_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DELETE_LOG_SESSION_ID ON MPD_DEVICE_DEVID_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DEVID_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE_DEVID_DELETE_LOG');
    end do_idx_mpd_device_devid_delete_log;

    procedure do_all_device_indexes is
    begin
        log_debug('DO_ALL_DEVICE_INDEXES', 'Creating all Device indexes...');

      -- Main Device indexes
        do_idx_mpd_device;
        do_idx_mpd_device_batch;
        do_idx_mpd_device_batch_delete_log;
        do_idx_mpd_device_delete_log;
        do_idx_mpd_device_devid;
        do_idx_mpd_device_devid_delete_log;
        log_info('DO_ALL_DEVICE_INDEXES', 'Creating all Device indexes...   ...done!');
    end do_all_device_indexes;

    procedure do_idx_mpd_mp_atc is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_ATC', 'Creating indexes on MPD_MP_ATC...');

      -- MPD_MP_ATC
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_ATC_PK ON MPD_MP_ATC (MPD_MP_ATC_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_ATC_UNQ ON MPD_MP_ATC (MPD_MP_ID, ATC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_LAST_MODIFIED_DATE ON MPD_MP_ATC (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_MPD_MP_ID ON MPD_MP_ATC (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_ATC', 'Creating indexes on MPD_MP_ATC...   ...done!');
        halo_db_util.analyze_table('MPD_MP_ATC');
    end do_idx_mpd_mp_atc;

    procedure do_idx_mpd_mp_atc_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_ATC_DELETE_LOG', 'Creating indexes on MPD_MP_ATC_DELETE_LOG...');

      -- MPD_MP_ATC_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_DELETE_LOG_DELETED_BY ON MPD_MP_ATC_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_DELETE_LOG_DELETED_ROWID ON MPD_MP_ATC_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_ATC_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_DELETE_LOG_SESSION_ID ON MPD_MP_ATC_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_ATC_DELETE_LOG', 'Creating indexes on MPD_MP_ATC_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_ATC_DELETE_LOG');
    end do_idx_mpd_mp_atc_delete_log;

    procedure do_idx_mpd_mp_ind is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_IND', 'Creating indexes on MPD_MP_IND...');

      -- MPD_MP_IND
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_IND ON MPD_MP_IND_PK (MPD_MP_IND_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_IND ON MPD_MP_IND_UNQ (MPD_MP_ID, MEDDRA_VERSION, MEDDRA_LEVEL, MEDDRA_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_LAST_MODIFIED_DATE ON MPD_MP_IND (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_IND', 'Creating indexes on MPD_MP_IND...   ...done!');
        halo_db_util.analyze_table('MPD_MP_IND');
    end do_idx_mpd_mp_ind;

    procedure do_idx_mpd_mp_ind_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_IND_DELETE_LOG', 'Creating indexes on MPD_MP_IND_DELETE_LOG...');

      -- MPD_MP_IND_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_DELETE_LOG_DELETED_BY ON MPD_MP_IND_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_DELETE_LOG_DELETED_ROWID ON MPD_MP_IND_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_IND_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_DELETE_LOG_SESSION_ID ON MPD_MP_IND_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_IND_DELETE_LOG', 'Creating indexes on MPD_MP_IND_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_IND_DELETE_LOG');
    end do_idx_mpd_mp_ind_delete_log;

    procedure do_idx_mpd_mp_mpid is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_MPID', 'Creating indexes on MPD_MP_MPID...');

      -- MPD_MP_MPID
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MPID_PK ON MPD_MP_MPID (MPD_MP_MPID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MPID_UNQ ON MPD_MP_MPID (MPD_MP_ID, MPD_ST_SOURCE_ID, PUBLIC_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_LAST_MODIFIED_DATE ON MPD_MP_MPID (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_MPID ON MPD_MP_MPID (PUBLIC_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_MP_ID ON MPD_MP_MPID (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_SLC ON MPD_MP_MPID (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_SOURCE_ID ON MPD_MP_MPID (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_MPID', 'Creating indexes on MPD_MP_MPID...   ...done!');
        halo_db_util.analyze_table('MPD_MP_MPID');
    end do_idx_mpd_mp_mpid;

    procedure do_idx_mpd_mp_mpid_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_MPID_DELETE_LOG', 'Creating indexes on MPD_MP_MPID_DELETE_LOG...');

      -- MPD_MP_MPID_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_DELETE_LOG_DELETED_BY ON MPD_MP_MPID_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_DELETE_LOG_DELETED_ROWID ON MPD_MP_MPID_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_MPID_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_DELETE_LOG_SESSION_ID ON MPD_MP_MPID_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_MPID_DELETE_LOG', 'Creating indexes on MPD_MP_MPID_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_MPID_DELETE_LOG');
    end do_idx_mpd_mp_mpid_delete_log;

    procedure do_idx_mpd_mp_name is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_NAME', 'Creating indexes on MPD_MP_NAME...');

      -- MPD_MP_NAME
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_NAME_PK ON MPD_MP_NAME (MPD_MP_ID, MPD_ST_SOURCE_ID, LANGUAGE_CODE, NAME_VARIATION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_NAME_UNQ ON MPD_MP_NAME (MPD_MP_NAME_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_LAST_MODIFIED_DATE ON MPD_MP_NAME (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_MPD_MP_ID ON MPD_MP_NAME (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_PNV ON MPD_MP_NAME (NAME_VARIATION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_LANG ON MPD_MP_NAME (LANGUAGE_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_SLC ON MPD_MP_NAME (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_SOURCE ON MPD_MP_NAME (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_NAME', 'Creating indexes on MPD_MP_NAME...   ...done!');
        halo_db_util.analyze_table('MPD_MP_NAME');
    end do_idx_mpd_mp_name;

    procedure do_idx_mpd_mp_name_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_NAME_DELETE_LOG', 'Creating indexes on MPD_MP_NAME_DELETE_LOG...');

      -- MPD_MP_NAME_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_DELETE_LOG_DELETED_BY ON MPD_MP_NAME_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_DELETE_LOG_DELETED_ROWID ON MPD_MP_NAME_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_NAME_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_DELETE_LOG_SESSION_ID ON MPD_MP_NAME_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_NAME_DELETE_LOG', 'Creating indexes on MPD_MP_NAME_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_NAME_DELETE_LOG');
    end do_idx_mpd_mp_name_delete_log;

    procedure do_idx_mpd_mp_package is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PACKAGE', 'Creating indexes on MPD_MP_PACKAGE...');

      -- MPD_MP_PACKAGE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PACKAGE_PK ON MPD_MP_PACKAGE (MPD_MP_PACKAGE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PACKAGE_UNQ ON MPD_MP_PACKAGE (MPD_MP_ID, PACKAGE_DESCRIPTION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_LAST_MODIFIED_DATE ON MPD_MP_PACKAGE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_SLC ON MPD_MP_PACKAGE (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PACKAGE', 'Creating indexes on MPD_MP_PACKAGE...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PACKAGE');
    end do_idx_mpd_mp_package;

    procedure do_idx_mpd_mp_package_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PACKAGE_DELETE_LOG', 'Creating indexes on MPD_MP_PACKAGE_DELETE_LOG...');

      -- MPD_MP_PACKAGE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_BY ON MPD_MP_PACKAGE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_ROWID ON MPD_MP_PACKAGE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PACKAGE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_DELETE_LOG_SESSION_ID ON MPD_MP_PACKAGE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PACKAGE_DELETE_LOG', 'Creating indexes on MPD_MP_PACKAGE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PACKAGE_DELETE_LOG');
    end do_idx_mpd_mp_package_delete_log;

    procedure do_idx_mpd_mp_pp is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP', 'Creating indexes on MPD_MP_PP...');

      -- MPD_MP_PP
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PK ON MPD_MP_PP (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_MPD_MP_ID_FK ON MPD_MP_PP (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_MPD_ST_MPD_PHARM_FORM_ID_FK ON MPD_MP_PP (MPD_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_SLC ON MPD_MP_PP (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PI_ID ON MPD_MP_PP (MPD_PI_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_LAST_MODIFIED_DATE ON MPD_MP_PP (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP', 'Creating indexes on MPD_MP_PP...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP');
    end do_idx_mpd_mp_pp;

    procedure do_idx_mpd_mp_pp_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_DELETE_LOG', 'Creating indexes on MPD_MP_PP_DELETE_LOG...');

      -- MPD_MP_PP_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_DELETE_LOG_DELETED_BY ON MPD_MP_PP_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_DELETE_LOG_DELETED_ROWID ON MPD_MP_PP_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PP_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_DELETE_LOG_SESSION_ID ON MPD_MP_PP_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_DELETE_LOG', 'Creating indexes on MPD_MP_PP_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_DELETE_LOG');
    end do_idx_mpd_mp_pp_delete_log;

    procedure do_idx_mpd_mp_pp_ing is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_ING', 'Creating indexes on MPD_MP_PP_ING...');

      -- MPD_MP_PP_ING
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_ING_PK ON MPD_MP_PP_ING (MPD_MP_PP_ING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_MPD_MP_PP_ID_FK ON MPD_MP_PP_ING (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_MPD_SUBSTANCE_FK ON MPD_MP_PP_ING (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ID_ING_SHC ON MPD_MP_PP_ING (MPD_MP_PP_ID, HALO_CODE_SUBSTANCE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_SHC ON MPD_MP_PP_ING (HALO_CODE_SUBSTANCE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_LAST_MODIFIED_DATE ON MPD_MP_PP_ING (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ING', 'Creating indexes on MPD_MP_PP_ING...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ING');
    end do_idx_mpd_mp_pp_ing;

    procedure do_idx_mpd_mp_pp_ing_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_ING_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ING_DELETE_LOG...');

      -- MPD_MP_PP_ING_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_DELETE_LOG_DELETED_BY ON MPD_MP_PP_ING_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_DELETE_LOG_DELETED_ROWID ON MPD_MP_PP_ING_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PP_ING_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_DELETE_LOG_SESSION_ID ON MPD_MP_PP_ING_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ING_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ING_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ING_DELETE_LOG');
    end do_idx_mpd_mp_pp_ing_delete_log;

    procedure do_idx_mpd_mp_pp_phpid is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_PHPID', 'Creating indexes on MPD_MP_PP_PHPID...');

      -- MPD_MP_PP_PHPID
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PHPID_PK ON MPD_MP_PP_PHPID (MPD_MP_PP_PHPID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PHPID_PHPID_UNQ ON MPD_MP_PP_PHPID (MPD_MP_PP_ID, PUBLIC_PHPID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_LAST_MODIFIED_DATE ON MPD_MP_PP_PHPID (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_MPD_MP_PP_ID ON MPD_MP_PP_PHPID (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_MPD_ST_SOURCE_ID ON MPD_MP_PP_PHPID (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );
      --HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'DO_IDX_MPD_MP_PP_PHPID', p_Cmd => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_PUBLIC_PHPID_UPP ON MPD_MP_PP_PHPID (SYS_NC00006$) LOGGING TABLESPACE TS_HALO_MPD;');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_PUBLIC_PHPIP ON MPD_MP_PP_PHPID (PUBLIC_PHPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_SOURCE_KEY ON MPD_MP_PP_PHPID (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_PHPID', 'Creating indexes on MPD_MP_PP_PHPID...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_PHPID');
    end do_idx_mpd_mp_pp_phpid;

    procedure do_idx_mpd_mp_pp_phpid_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG', 'Creating indexes on MPD_MP_PP_PHPID_DELETE_LOG...');

      -- MPD_MP_PP_PHPID_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_DELETE_LOG_DELETED_BY ON MPD_MP_PP_PHPID_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_DELETE_LOG_DELETED_ROWID ON MPD_MP_PP_PHPID_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PP_PHPID_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_DELETE_LOG_SESSION_ID ON MPD_MP_PP_PHPID_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG', 'Creating indexes on MPD_MP_PP_PHPID_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_PHPID_DELETE_LOG');
    end do_idx_mpd_mp_pp_phpid_delete_log;

    procedure do_idx_mpd_mp_pp_roa is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_ROA', 'Creating indexes on MPD_MP_PP_ROA...');

      -- MPD_MP_PP_ROA
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_ROA_PK ON MPD_MP_PP_ROA (MPD_MP_PP_ROA_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_ROA_MPD_MP_PP_ID ON MPD_MP_PP_ROA (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_LAST_MODIFIED_DATE ON MPD_MP_PP_ROA (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ROA', 'Creating indexes on MPD_MP_PP_ROA...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ROA');
    end do_idx_mpd_mp_pp_roa;

    procedure do_idx_mpd_mp_pp_roa_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PP_ROA_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ROA_DELETE_LOG...');

      -- MPD_MP_PP_ROA_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_DELETE_LOG_DELETED_BY ON MPD_MP_PP_ROA_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_DELETE_LOG_DELETED_ROWID ON MPD_MP_PP_ROA_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PP_ROA_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_DELETE_LOG_SESSION_ID ON MPD_MP_PP_ROA_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ROA_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ROA_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ROA_DELETE_LOG');
    end do_idx_mpd_mp_pp_roa_delete_log;

    procedure do_idx_mpd_mp_prev_dev_prd is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD', 'Creating indexes on MPD_MP_PREV_DEV_PRD...');

      -- MPD_MP_PREV_DEV_PRD
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PREV_DEV_PRD_PK ON MPD_MP_PREV_DEV_PRD (MPD_MP_PREV_DEV_PRD_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PREV_DEV_PRD_UNQ ON MPD_MP_PREV_DEV_PRD (MPD_MP_ID, OTHER_MPDID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_MPD_MP_ID_FK ON MPD_MP_PREV_DEV_PRD (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_LAST_MODIFIED_DATE ON MPD_MP_PREV_DEV_PRD (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_SLC ON MPD_MP_PREV_DEV_PRD (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PREV_DEV_PRD', 'Creating indexes on MPD_MP_PREV_DEV_PRD...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PREV_DEV_PRD');
    end do_idx_mpd_mp_prev_dev_prd;

    procedure do_idx_mpd_mp_prev_dev_prd_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG', 'Creating indexes on MPD_MP_PREV_DEV_PRD_DELETE_LOG...');

      -- MPD_MP_PREV_DEV_PRD_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_DELETED_BY ON MPD_MP_PREV_DEV_PRD_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_DELETED_ROWID ON MPD_MP_PREV_DEV_PRD_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MP_PREV_DEV_PRD_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_SESSION_ID ON MPD_MP_PREV_DEV_PRD_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG', 'Creating indexes on MPD_MP_PREV_DEV_PRD_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PREV_DEV_PRD_DELETE_LOG');
    end do_idx_mpd_mp_prev_dev_prd_delete_log;

    procedure do_idx_mpd_pi_unspecific_term is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'Creating indexes on MPD_PI_INSPECIFIC_TERM...');

      -- MPD_PI_UNSPECIFIC_TERM
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_INSPECIFIC_TERM_PK ON MPD_PI_INSPECIFIC_TERM (MPD_PI_INSPECIFIC_TERM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_INSPECIFIC_TERM_UNQ ON MPD_PI_INSPECIFIC_TERM (INSPECIFIC_TERM, NULLIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_LAST_MODIFIED_DATE ON MPD_PI_INSPECIFIC_TERM (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'Creating indexes on MPD_PI_INSPECIFIC_TERM...   ...done!');
        halo_db_util.analyze_table('MPD_PI_INSPECIFIC_TERM');
    end do_idx_mpd_pi_unspecific_term;

    procedure do_idx_mpd_pi_unspecific_term_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG', 'Creating indexes on MPD_PI_INSPECIFIC_TERM_DELETE_LOG...');

      -- MPD_PI_UNSPECIFIC_TERM_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_BY ON MPD_PI_INSPECIFIC_TERM_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_ROWID ON MPD_PI_INSPECIFIC_TERM_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_TIMESTAMP ON MPD_PI_INSPECIFIC_TERM_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_SESSION_ID ON MPD_PI_INSPECIFIC_TERM_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG', 'Creating indexes on MPD_PI_INSPECIFIC_TERM_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_PI_INSPECIFIC_TERM_DELETE_LOG');
    end do_idx_mpd_pi_unspecific_term_delete_log;

    procedure do_idx_mpd_pi_misspelling is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_PI_MISSPELLING', 'Creating indexes on MPD_PI_MISSPELLING...');

      -- MPD_PI_MISSPELLING
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_MISSPELLING ON MPD_PI_MISSPELLING_PK (MPD_PI_MISSPELLING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_MISSPELLING ON MPD_PI_MISSPELLING_UNQ (MISSPELLING_NAME, NULLIFIED_DATE, ENTITY_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );   -- MPD_ST_SOURCE_ID?
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_FK_SRC ON MPD_PI_MISSPELLING (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_LAST_MODIFIED_DATE ON MPD_PI_MISSPELLING (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_NAME ON MPD_PI_MISSPELLING (MISSPELLING_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_OWNER ON MPD_PI_MISSPELLING (OWNER_ORG_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_STD_NAME ON MPD_PI_MISSPELLING (STANDARD_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_MISSPELLING', 'Creating indexes on MPD_PI_MISSPELLING...   ...done!');
        halo_db_util.analyze_table('MPD_PI_MISSPELLING');
    end do_idx_mpd_pi_misspelling;

    procedure do_idx_mpd_pi_misspelling_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_PI_MISSPELLING_DELETE_LOG...');

      -- MPD_PI_MISSPELLING_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_DELETE_LOG_DELETED_BY ON MPD_PI_MISSPELLING_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_DELETE_LOG_DELETED_ROWID ON MPD_PI_MISSPELLING_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_DELETE_LOG_DELETED_TIMESTAMP ON MPD_PI_MISSPELLING_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_DELETE_LOG_SESSION_ID ON MPD_PI_MISSPELLING_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_PI_MISSPELLING_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_PI_MISSPELLING_DELETE_LOG');
    end do_idx_mpd_pi_misspelling_delete_log;

    procedure do_idx_mpd_sci_ing_grp_ing is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING', 'Creating indexes on MPD_SCI_ING_GRP_ING...');

      -- MPD_SCI_ING_GRP_ING
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_ING ON MPD_SCI_ING_GRP_ING_PK (MPD_SCI_ING_GRP_ING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_ING_MASTER_REV_AK ON MPD_SCI_ING_GRP_ING (MASTER_ID, REVISION, MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_MASTER_REV ON MPD_SCI_ING_GRP_ING (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_MPD_SCI_ING_GRP_FK ON MPD_SCI_ING_GRP_ING (MPD_SCI_ING_GRP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SUBSTANCE_FK ON MPD_SCI_ING_GRP_ING (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_HALO_CODE ON MPD_SCI_ING_GRP_ING (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_LAST_MODIFIED_DATE ON MPD_SCI_ING_GRP_ING (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SCI_ING_GRP_ING', 'Creating indexes on MPD_SCI_ING_GRP_ING...   ...done!');
        halo_db_util.analyze_table('MPD_SCI_ING_GRP_ING');
    end do_idx_mpd_sci_ing_grp_ing;

    procedure do_idx_mpd_sci_ing_grp_ing_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_ING_DELETE_LOG...');

      -- MPD_SCI_ING_GRP_ING_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_BY ON MPD_SCI_ING_GRP_ING_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_ROWID ON MPD_SCI_ING_GRP_ING_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SCI_ING_GRP_ING_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_SESSION_ID ON MPD_SCI_ING_GRP_ING_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_ING_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SCI_ING_GRP_ING_DELETE_LOG');
    end do_idx_mpd_sci_ing_grp_ing_delete_log;

    procedure do_idx_mpd_st_admin_route is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE', 'Creating indexes on MPD_ST_ADMIN_ROUTE...');

      -- MPD_ST_ADMIN_ROUTE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_ADMIN_ROUTE_PK ON MPD_ST_ADMIN_ROUTE (MPD_ST_ADMIN_ROUTE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_HALO_CODE ON MPD_ST_ADMIN_ROUTE (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_NAME ON MPD_ST_ADMIN_ROUTE (ADMIN_ROUTE_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_SOURCE_ID ON MPD_ST_ADMIN_ROUTE (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_SLC ON MPD_ST_ADMIN_ROUTE (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_LAST_MODIFIED_DATE ON MPD_ST_ADMIN_ROUTE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ADMIN_ROUTE', 'Creating indexes on MPD_ST_ADMIN_ROUTE...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ADMIN_ROUTE');
    end do_idx_mpd_st_admin_route;

    procedure do_idx_mpd_st_admin_route_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG', 'Creating indexes on MPD_ST_ADMIN_ROUTE_DELETE_LOG...');

      -- MPD_ST_ADMIN_ROUTE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_DELETED_BY ON MPD_ST_ADMIN_ROUTE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_DELETED_ROWID ON MPD_ST_ADMIN_ROUTE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_ST_ADMIN_ROUTE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_SESSION_ID ON MPD_ST_ADMIN_ROUTE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG', 'Creating indexes on MPD_ST_ADMIN_ROUTE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ADMIN_ROUTE_DELETE_LOG');
    end do_idx_mpd_st_admin_route_delete_log;

    procedure do_idx_mpd_st_atc is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_ATC', 'Creating indexes on MPD_ST_ATC...');

      -- MPD_ST_ATC
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_ATC_PK ON MPD_ST_ATC (MPD_ST_ATC_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_CODE ON MPD_ST_ATC (ATC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_CODE_DESC ON MPD_ST_ATC (ATC_CODE_DESC) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_LEVEL ON MPD_ST_ATC (ATC_LEVEL) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_SOURCE_ID ON MPD_ST_ATC (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_SLC ON MPD_ST_ATC (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_LAST_MODIFIED_DATE ON MPD_ST_ATC (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ATC', 'Creating indexes on MPD_ST_ATC...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ATC');
    end do_idx_mpd_st_atc;

    procedure do_idx_mpd_st_atc_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_ATC_DELETE_LOG', 'Creating indexes on MPD_ST_ATC_DELETE_LOG...');

      -- MPD_ST_ATC_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_DELETE_LOG_DELETED_BY ON MPD_ST_ATC_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_DELETE_LOG_DELETED_ROWID ON MPD_ST_ATC_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_DELETE_LOG_DELETED_TIMESTAMP ON MPD_ST_ATC_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_DELETE_LOG_SESSION_ID ON MPD_ST_ATC_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ATC_DELETE_LOG', 'Creating indexes on MPD_ST_ATC_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ATC_DELETE_LOG');
    end do_idx_mpd_st_atc_delete_log;

    procedure do_idx_mpd_st_mfl is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_MFL', 'Creating indexes on MPD_ST_MFL...');

      -- MPD_ST_MFL
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_MFL_PK ON MPD_ST_MFL (MPD_ST_MFL_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_HALO_CODE ON MPD_ST_MFL (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_LAST_MODIFIED_DATE ON MPD_ST_MFL (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_MFL', 'Creating indexes on MPD_ST_MFL...   ...done!');
        halo_db_util.analyze_table('MPD_ST_MFL');
    end do_idx_mpd_st_mfl;

    procedure do_idx_mpd_st_mfl_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_MFL_DELETE_LOG', 'Creating indexes on MPD_ST_MFL_DELETE_LOG...');

      -- MPD_ST_MFL_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_DELETE_LOG_DELETED_BY ON MPD_ST_MFL_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_DELETE_LOG_DELETED_ROWID ON MPD_ST_MFL_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_DELETE_LOG_DELETED_TIMESTAMP ON MPD_ST_MFL_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_DELETE_LOG_SESSION_ID ON MPD_ST_MFL_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_MFL_DELETE_LOG', 'Creating indexes on MPD_ST_MFL_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_ST_MFL_DELETE_LOG');
    end do_idx_mpd_st_mfl_delete_log;

    procedure do_idx_mpd_st_pharm_form is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_PHARM_FORM', 'Creating indexes on MPD_ST_PHARM_FORM...');

      -- MPD_ST_PHARM_FORM
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_PHARM_FORM_PK ON MPD_ST_PHARM_FORM (MPD_ST_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_HALO_CODE ON MPD_ST_PHARM_FORM (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_MPD_ST_SOURCE_ID ON MPD_ST_PHARM_FORM (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_SLC ON MPD_ST_PHARM_FORM (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_NAME ON MPD_ST_PHARM_FORM (PHARM_FORM_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_PARENT_ST_PHARM_FORM_ID ON MPD_ST_PHARM_FORM (PARENT_ST_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_LAST_MODIFIED_DATE ON MPD_ST_PHARM_FORM (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_PHARM_FORM', 'Creating indexes on MPD_ST_PHARM_FORM...   ...done!');
        halo_db_util.analyze_table('MPD_ST_PHARM_FORM');
    end do_idx_mpd_st_pharm_form;

    procedure do_idx_mpd_st_pharm_form_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG', 'Creating indexes on MPD_ST_PHARM_FORM_DELETE_LOG...');

      -- MPD_ST_PHARM_FORM_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_DELETE_LOG_DELETED_BY ON MPD_ST_PHARM_FORM_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_DELETE_LOG_DELETED_ROWID ON MPD_ST_PHARM_FORM_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_DELETE_LOG_DELETED_TIMESTAMP ON MPD_ST_PHARM_FORM_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_DELETE_LOG_SESSION_ID ON MPD_ST_PHARM_FORM_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG', 'Creating indexes on MPD_ST_PHARM_FORM_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_ST_PHARM_FORM_DELETE_LOG');
    end do_idx_mpd_st_pharm_form_delete_log;

    procedure do_idx_mpd_st_source is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_SOURCE', 'Creating indexes on MPD_ST_SOURCE...');

      -- MPD_ST_SOURCE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_SOURCE_PK ON MPD_ST_SOURCE (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_NAME ON MPD_ST_SOURCE (SOURCE_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_HALO_CODE ON MPD_ST_SOURCE (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_SLC ON MPD_ST_SOURCE (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_LAST_MODIFIED_DATE ON MPD_ST_SOURCE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_SOURCE', 'Creating indexes on MPD_ST_SOURCE...   ...done!');
        halo_db_util.analyze_table('MPD_ST_SOURCE');
    end do_idx_mpd_st_source;

    procedure do_idx_mpd_st_source_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_ST_SOURCE_DELETE_LOG', 'Creating indexes on MPD_ST_SOURCE_DELETE_LOG...');

      -- MPD_ST_SOURCE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_DELETE_LOG_DELETED_BY ON MPD_ST_SOURCE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_DELETE_LOG_DELETED_ROWID ON MPD_ST_SOURCE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_ST_SOURCE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_DELETE_LOG_SESSION_ID ON MPD_ST_SOURCE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_SOURCE_DELETE_LOG', 'Creating indexes on MPD_ST_SOURCE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_ST_SOURCE_DELETE_LOG');
    end do_idx_mpd_st_source_delete_log;

    procedure do_idx_mpd_substance_group_substance is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE...');

      -- MPD_SUBSTANCE_GROUP_SUBSTANCE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_SUB_PK ON MPD_SUBSTANCE_GROUP_SUBSTANCE (MPD_SUBSTANCE_GROUP_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_SUB_FK ON MPD_SUBSTANCE_GROUP_SUBSTANCE (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_GRP_FK ON MPD_SUBSTANCE_GROUP_SUBSTANCE (SUBSTANCE_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_GROUP_SUBSTANCE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP_SUBSTANCE');
    end do_idx_mpd_substance_group_substance;

    procedure do_idx_mpd_substance_group_substance_delete_log is
    begin

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG...'
        );

      -- MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_BY ON MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_ROWID ON MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_SESSION_ID ON MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG...   ...done!'
        );
        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG');
    end do_idx_mpd_substance_group_substance_delete_log;

    procedure do_all_medicine_indexes is
    begin
        log_debug('DO_ALL_MEDICINE_INDEXES', 'Creating all Medicine indexes...');

      -- Main indexes

      -- Licenses (Mastered)
        do_idx_mpd_license;
        do_idx_mpd_license_delete_log;

      -- Medicinal Product (Mastered)
        do_idx_mpd_mp;
        do_idx_mpd_mp_atc;
        do_idx_mpd_mp_atc_delete_log;
        do_idx_mpd_mp_delete_log;
        do_idx_mpd_mp_ind;
        do_idx_mpd_mp_ind_delete_log;
        do_idx_mpd_mp_mpid;
        do_idx_mpd_mp_mpid_delete_log;
        do_idx_mpd_mp_name;
        do_idx_mpd_mp_name_delete_log;
        do_idx_mpd_mp_package;
        do_idx_mpd_mp_package_delete_log;
        do_idx_mpd_mp_pp;
        do_idx_mpd_mp_pp_delete_log;
        do_idx_mpd_mp_pp_ing;
        do_idx_mpd_mp_pp_ing_delete_log;
        do_idx_mpd_mp_pp_phpid;
        do_idx_mpd_mp_pp_phpid_delete_log;
        do_idx_mpd_mp_pp_roa;
        do_idx_mpd_mp_pp_roa_delete_log;
        do_idx_mpd_mp_prev_dev_prd;
        do_idx_mpd_mp_prev_dev_prd_delete_log;

      -- MP Group / PBG (Mastered)
        do_idx_mpd_mp_group;
        do_idx_mpd_mp_group_delete_log;

      -- Sci. Ing. Group / NPCG (Mastered)
        do_idx_mpd_sci_ing_grp;
        do_idx_mpd_sci_ing_grp_delete_log;
        do_idx_mpd_sci_ing_grp_ing;
        do_idx_mpd_sci_ing_grp_ing_delete_log;

      -- Inspecific Terms
        do_idx_mpd_pi_unspecific_term;
        do_idx_mpd_pi_unspecific_term_delete_log;

      -- PI Misspellings
        do_idx_mpd_pi_misspelling;
        do_idx_mpd_pi_misspelling_delete_log;

      -- Substances
        do_idx_mpd_substance;
        do_idx_mpd_substance_delete_log;
        do_idx_mpd_substance_group_substance;
        do_idx_mpd_substance_group_substance_delete_log;
        do_idx_mpd_substance_grp;
        do_idx_mpd_substance_grp_delete_log;
        do_idx_mpd_substance_name;
        do_idx_mpd_substance_name_delete_log;
        do_idx_mpd_substance_name_misspelling;
        do_idx_mpd_substance_name_misspelling_delete_log;
        do_idx_mpd_substance_subid;
        do_idx_mpd_substance_subid_delete_log;

      -- Standard Terminology
        do_idx_mpd_st_admin_route;
        do_idx_mpd_st_admin_route_delete_log;
        do_idx_mpd_st_atc;
        do_idx_mpd_st_atc_delete_log;
        do_idx_mpd_st_mfl;
        do_idx_mpd_st_mfl_delete_log;
        do_idx_mpd_st_pharm_form;
        do_idx_mpd_st_pharm_form_delete_log;
        do_idx_mpd_st_source;
        do_idx_mpd_st_source_delete_log;

      -- Create / Refresh / Optimize Context/Domain Indexes
        do_idx_mpd_substance_all_ctx_refresh;
      -- Covers:
      --DO_IDX_MPD_SUBSTANCE_NAME_CTX_REFRESH;
      --DO_IDX_MPD_SUBSTANCE_NAME_CTX_OPTIMIZE;
      --DO_IDX_MPD_SUBSTANCE_PN_CTX_REFRESH;
      --DO_IDX_MPD_SUBSTANCE_PN_CTX_OPTIMIZE;
      --DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_CTX_REFRESH;
      --DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_CTX_OPTIMIZE;

        log_info('DO_ALL_MEDICINE_INDEXES', 'Creating all Medicine indexes...   ...done!');
    end do_all_medicine_indexes;

    procedure do_all_indexes is
    begin
        log_debug('DO_ALL_INDEXES', 'Creating all indexes...');
        do_all_device_indexes;
        do_all_medicine_indexes;

      -- MPD_MESSAGE
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MESSAGE_PK ON MPD_MESSAGE (MPD_MESSAGE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_REQUEST_TIMESTAMP ON MPD_MESSAGE (REQUEST_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RESPONSE_TIMESTAMP ON MPD_MESSAGE (RESPONSE_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_SENDER ON MPD_MESSAGE (SENDER) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_SESSION_ID ON MPD_MESSAGE (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_LAST_MODIFIED_DATE ON MPD_MESSAGE (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

      -- MPD_MESSAGE_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_DELETE_LOG_DELETED_BY ON MPD_MESSAGE_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_DELETE_LOG_DELETED_ROWID ON MPD_MESSAGE_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MESSAGE_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_DELETE_LOG_SESSION_ID ON MPD_MESSAGE_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

      -- MPD_MESSAGE_RESULT
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MESSAGE_RESULT_PK ON MPD_MESSAGE_RESULT (MPD_MESSAGE_RESULT_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RESULT_MSG_FK ON MPD_MESSAGE_RESULT (MPD_MESSAGE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_ENTITY_TYPE_CODE ON MPD_MESSAGE_RESULT (ENTITY_TYPE_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_HALO_CODE_IN ON MPD_MESSAGE_RESULT (HALO_CODE_IN) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_HALO_CODE_OUT ON MPD_MESSAGE_RESULT (HALO_CODE_OUT) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_OPERATION_TYPE ON MPD_MESSAGE_RESULT (OPERATION_TYPE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_CODE ON MPD_MESSAGE_RESULT (RESULT_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_STATUS ON MPD_MESSAGE_RESULT (RESULT_STATUS) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_TEXT ON MPD_MESSAGE_RESULT (RESULT_TEXT) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_TIMESTAMP ON MPD_MESSAGE_RESULT (RESULT_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_SENDER_LOCAL_CODE ON MPD_MESSAGE_RESULT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_RESULT_LAST_MODIFIED_DATE ON MPD_MESSAGE_RESULT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

      -- MPD_MESSAGE_RESULT_DELETE_LOG
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_RESULT_DELETE_LOG_DELETED_BY ON MPD_MESSAGE_RESULT_DELETE_LOG (DELETED_BY) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_RESULT_DELETE_LOG_DELETED_ROWID ON MPD_MESSAGE_RESULT_DELETE_LOG (DELETED_ROWID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_RESULT_DELETE_LOG_DELETED_TIMESTAMP ON MPD_MESSAGE_RESULT_DELETE_LOG (DELETED_TIMESTAMP) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_ALL_INDEXES',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MESSAGE_RESULT_DELETE_LOG_SESSION_ID ON MPD_MESSAGE_RESULT_DELETE_LOG (SESSION_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_ALL_INDEXES', 'Creating all indexes...   ...done!');
    end do_all_indexes;

    procedure enable_all_constraints is
        v_count number;
    begin
        log_debug('ENABLE_ALL_CONSTRAINTS', 'BEGIN');
        log_debug('ENABLE_ALL_CONSTRAINTS', 'Enabling all Constraints...');
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER',
            p_raise_errors => false,
            p_validate     => false
        );

        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER',
            p_raise_errors => false,
            p_validate     => true
        );

        halo_db_util.enable_tbls_constraints(
            p_pattern      => 'MPD_%',
            p_raise_errors => false,
            p_validate     => false
        );

        halo_db_util.enable_tbls_constraints(
            p_pattern      => 'MPD_%',
            p_raise_errors => false,
            p_validate     => true
        );

        log_info('ENABLE_ALL_CONSTRAINTS', 'Enabling all Constraints...   ...done!');

      -- Check Constraints
        v_count := 0;
        for c_cns in (
            select
                c.table_name,
                c.constraint_name
            from
                user_constraints c
            where
                c.table_name like 'MPD_%'
                and c.status <> 'ENABLED'
        ) loop
            v_count := v_count + 1;
            log_warn('DELETE_MEDICINES', 'Constraint not enabled: '
                                         || c_cns.constraint_name
                                         || ' for table: '
                                         || c_cns.table_name);

        end loop;

        if v_count > 0 then
            log_warn('DELETE_MEDICINES',
                     to_char(v_count)
                     || ' constraints were not enabled');
        else
            log_info('DELETE_MEDICINES', 'All MPD constraints enabled OK!');
        end if;

    end enable_all_constraints;

    procedure disable_all_constraints is
    begin
        log_debug('DISABLE_ALL_CONSTRAINTS', 'Disabling all Constraints...');
        halo_db_util.disable_tbls_constraints(
            p_pattern => 'MPD_%',
            p_cascade => false
        );
        log_info('DISABLE_ALL_CONSTRAINTS', 'Disabling all Constraints...   ...done!');
    end disable_all_constraints;

    procedure enable_all_triggers is
        v_count number;
    begin
        log_debug('ENABLE_ALL_TRIGGERS', 'BEGIN');
        log_debug('ENABLE_ALL_TRIGGERS', 'Enabling all Triggers...');
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');
        halo_db_util.enable_tbls_triggers('MPD_%');
        log_info('ENABLE_ALL_TRIGGERS', 'Enabling all Triggers...   ...done!');

      -- Check Triggers
        v_count := 0;
        for c_trg in (
            select
                t.table_name,
                t.trigger_name
            from
                user_triggers t
            where
                t.table_name like 'MPD_%'
                and t.status <> 'ENABLED'
        ) loop
            v_count := v_count + 1;
            log_warn('ENABLE_ALL_TRIGGERS', 'Trigger not enabled: '
                                            || c_trg.trigger_name
                                            || ' for table: '
                                            || c_trg.table_name);

        end loop;

        if v_count > 0 then
            log_warn('ENABLE_ALL_TRIGGERS',
                     to_char(v_count)
                     || ' triggers were not enabled');
        else
            log_info('ENABLE_ALL_TRIGGERS', 'All MPD triggers enabled OK!');
        end if;

        log_debug('ENABLE_ALL_TRIGGERS', 'END');
    end enable_all_triggers;

    procedure disable_all_triggers is
    begin
        log_debug('DISABLE_ALL_TRIGGERS', 'Disabling all Triggers...');
        halo_db_util.disable_tbls_triggers(p_pattern => 'MPD_%');
        log_info('DISABLE_ALL_TRIGGERS', 'Disabling all Triggers...   ...done!');
    end disable_all_triggers;

    procedure delete_mp_grps (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_MP_GRPS', 'BEGIN p_Source_SLC=' || p_source_slc);
        halo_db_util.set_lock_timeout(60);
        log_info('DELETE_MP_GRPS', 'Disabling Triggers for MPD_MP_GROUP* Tables...');
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers('MPD_MP_GROUP');
        halo_db_util.disable_tbl_triggers('MPD_MP_GROUP_DELETE_LOG');
        log_info('DELETE_MP_GRPS', 'Disabling Constraints for MPD_MP_GROUP* Tables...');
        halo_db_util.disable_tbl_constraints('MPD_MP_GROUP', true);
        halo_db_util.disable_tbl_constraints('MPD_MP_GROUP_DELETE_LOG', true);

      -- Delete MP to MP Group links
        log_debug('DELETE_ALL_MEDICINES', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Groups in MPD_MP_GROUP...');
        delete from gom_process_master_linked_records x
        where
            exists (
                select
                    1
                from
                    mpd_mp_group l
                where
                    l.master_id = x.linked_master_id
            )
            and not exists (
                select
                    1
                from
                    mpd_device d
                where
                    d.master_id = x.master_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Groups in MPD_MP_GROUP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete GPM records for MP Groups
        log_debug('DELETE_ALL_MEDICINES', 'Deleting MP Group process records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
                gpm.master_coreprocess = master.k_cp_products_id
            and gpm.master_wf_id = 841
            and gpm.master_type is null
            and exists (
                select
                    1
                from
                    mpd_mp_group g
                where
                    g.master_id = gpm.master_id
            )
            and not exists (
                select
                    1
                from
                    mpd_device d
                where
                    d.master_id = gpm.master_id
            )
            and not exists (
                select
                    1
                from
                    gom_process_child c
                where
                    c.child_id = gpm.master_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting MP Group process records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP_GRPS', 'Deleting from MPD_MP_GROUP...');
        delete from mpd_mp_group;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP_GRPS',
                 'Deleting from MPD_MP_GROUP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_info('DELETE_MP_GRPS', 'Truncating MPD_MP_GROUP* Tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MPD_MP_GROUP',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MPD_MP_GROUP_DELETE_LOG',
            p_purge        => true,
            p_drop_storage => true
        );

        log_info('DELETE_MP_GRPS', 'Enabling Constraints for MPD_MP_GROUP* Tables...');
        halo_db_util.enable_tbl_constraints('GOM_PROCESS_MASTER', false);
        halo_db_util.enable_tbl_constraints('MPD_MP_GROUP', false);
        halo_db_util.enable_tbl_constraints('MPD_MP_GROUP_DELETE_LOG', false);
        log_info('DELETE_MP_GRPS', 'Enabling Triggers for MPD_MP_GROUP* Tables...');
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');
        halo_db_util.enable_tbl_triggers('MPD_MP_GROUP');
        halo_db_util.enable_tbl_triggers('MPD_MP_GROUP_DELETE_LOG');
        log_debug('DELETE_MP_GRPS', 'END');
    end delete_mp_grps;

   -- Delete a single Medicinal Product (from UI)
    procedure delete_mp (
        p_mpd_mp_id in number
    ) is
        v_count number;
    begin
        log_debug('DELETE_MP',
                  'BEGIN p_MPD_MP_ID=' || to_char(p_mpd_mp_id));

      -- Clear refs
        log_debug('DELETE_MP', 'Updating MPD_PI to clear reference to MPD_MP...');
        update mpd_pi
        set
            mpd_mp_id = null,
            last_modified_date = current_timestamp
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Updating MPD_PI to clear reference to MPD_MP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_IND...');
        delete from mpd_mp_ind
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_IND...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_ATC...');
        delete from mpd_mp_atc
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_ATC...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PACKAGE...');
        delete from mpd_mp_package
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PACKAGE...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_NAME...');
        delete from mpd_mp_name
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_NAME...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PP_PHPID...');
        delete from mpd_mp_pp_phpid tgt
        where
            exists (
                select
                    1
                from
                         mpd_mp_pp pp
                    join mpd_mp mp on pp.mpd_mp_id = mp.mpd_mp_id
                where
                        pp.mpd_mp_id = p_mpd_mp_id
                    and tgt.mpd_mp_pp_id = pp.mpd_mp_pp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PP_PHPID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PP_ROA...');
        delete from mpd_mp_pp_roa tgt
        where
            exists (
                select
                    1
                from
                         mpd_mp_pp pp
                    join mpd_mp mp on pp.mpd_mp_id = mp.mpd_mp_id
                where
                        pp.mpd_mp_id = p_mpd_mp_id
                    and tgt.mpd_mp_pp_id = pp.mpd_mp_pp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PP_ROA...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_SP_LINK_MP_PP...');
        delete from mpd_sp_link_mp_pp tgt
        where
            exists (
                select
                    1
                from
                         mpd_mp_pp pp
                    join mpd_mp mp on pp.mpd_mp_id = mp.mpd_mp_id
                where
                        pp.mpd_mp_id = p_mpd_mp_id
                    and tgt.mpd_mp_pp_id = pp.mpd_mp_pp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_SP_LINK_MP_PP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PP_ING...');
        delete from mpd_mp_pp_ing tgt
        where
            exists (
                select
                    1
                from
                         mpd_mp_pp pp
                    join mpd_mp mp on pp.mpd_mp_id = mp.mpd_mp_id
                where
                        pp.mpd_mp_id = p_mpd_mp_id
                    and tgt.mpd_mp_pp_id = pp.mpd_mp_pp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PP_ING...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

--      LOG_DEBUG ('DELETE_MP', 'Deleting from MPD_SP_TMP...');
--      DELETE FROM MPD_SP_TMP TGT
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MPD_MP_PP PP
--         WHERE  PP.MPD_MP_ID = p_MPD_MP_ID
--         AND    TGT.MPD_MP_PP_ID = PP.MPD_MP_PP_ID
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('DELETE_MP', 'Deleting from MPD_SP_TMP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PP...');
        delete from mpd_mp_pp
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_PI_LINK_MP...');
        delete from mpd_pi_link_mp
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_PI_LINK_MP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_MPID...');
        delete from mpd_mp_mpid
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_MPID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP_PREV_DEV_PRD...');
        delete from mpd_mp_prev_dev_prd
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP_PREV_DEV_PRD...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'Deleting from MPD_MP...');
        delete from mpd_mp
        where
            mpd_mp_id = p_mpd_mp_id;

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MP',
                 'Deleting from MPD_MP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_MP', 'END');
    end delete_mp;

    procedure delete_unspecified_terms (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_UNSPECIFIED_TERMS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- ************************** Delete independent entities with no dependencies **************************

      -- Delete Unspecific Terms
        if k_delete_unspecific_terms then
            halo_db_util.disable_tbls_triggers('MPD_PI_INSPECIFIC_TERM%');
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'MPD_PI_INSPECIFIC_TERM%',
                p_cascade => false
            );
            if
                k_delete_all_data
                and ( p_source_slc is null )
            then
                log_debug('DELETE_UNSPECIFIED_TERMS', 'Deleting ALL DATA from MPD_PI_INSPECIFIC_TERM...');
                delete from mpd_pi_inspecific_term tgt;

                commit;
            else
                log_debug('DELETE_UNSPECIFIED_TERMS', 'Deleting from MPD_PI_INSPECIFIC_TERM by Source...');
                delete from mpd_pi_inspecific_term tgt
                where
                    tgt.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    );

                commit;
            end if;

            if
                k_delete_all_data
                and ( p_source_slc is null )
            then
                log_debug('DELETE_UNSPECIFIED_TERMS', 'Deleting ALL DATA from MPD_PI_INSPECIFIC_TERM_DELETE_LOG...');
                delete from mpd_pi_inspecific_term_delete_log tgt;

                commit;
            end if;

         -- Clean PI
            log_debug('DELETE_UNSPECIFIED_TERMS', 'Deleting Unspecified Terms which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = mpd_pi_sp.k_pi_nvt_unspecific_id
                and not exists (
                    select
                        1
                    from
                        mpd_pi_inspecific_term u
                    where
                        u.inspecific_term = tgt.product_name_variation
                )
                and not exists (
                    select
                        1
                    from
                        mpd_pi_inspecific_term u
                    where
                        u.inspecific_term = tgt.product_name_variation_display
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_UNSPECIFIED_TERMS',
                     'Deleting Unspecified Terms which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_UNSPECIFIED_TERMS', 'END');
    end delete_unspecified_terms;

    procedure delete_misspellings (
        p_source_slc in varchar2
    ) is
    begin
        log_debug('DELETE_MISSPELLINGS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Delete Misspellings
        if k_delete_misspellings then
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'MPD_PI_MISSPELLING%',
                p_cascade => false
            );
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'MPD_SUBSTANCE_NAME_MISSPELLING%',
                p_cascade => false
            );

         -- Delete Drug Misspellings
            if
                k_delete_all_data
                and ( p_source_slc is null )
            then
                halo_db_util.disable_tbls_triggers('MPD_PI_MISSPELLING%');
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_PI_MISSPELLING...');
                delete from mpd_pi_misspelling tgt;

                commit;
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_PI_MISSPELLING_DELETE_LOG...');
                delete from mpd_pi_misspelling_delete_log tgt;

                commit;
            else
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_PI_MISSPELLING...');
                delete from mpd_pi_misspelling tgt
                where
                    tgt.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    );

                commit;
            end if;

         -- Delete Substance Name Misspellings
            if
                k_delete_all_data
                and ( p_source_slc is null )
            then
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_SUBSTANCE_NAME_MISSPELLING...');
                halo_db_util.disable_tbls_triggers('MPD_SUBSTANCE_NAME_MISSPELLING%');
                delete from mpd_substance_name_misspelling tgt;

                commit;
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG...');
                delete from mpd_substance_name_misspelling_delete_log tgt;

                commit;
            else
                log_debug('DELETE_MISSPELLINGS', 'Deleting from MPD_SUBSTANCE_NAME_MISSPELLING...');
                delete from mpd_substance_name_misspelling tgt
                where
                    tgt.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    );

                commit;
            end if;

        end if;

        log_debug('DELETE_MISSPELLINGS', 'END');
    end delete_misspellings;

    procedure delete_licenses (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_LICENSES', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- DELETE LICENSES
        if k_delete_licenses then
            halo_db_util.disable_tbls_triggers('GOM_PROCESS_MASTER%');
            halo_db_util.disable_tbls_triggers('GOM_PROCESS_MASTER_X_TERRITORY%');
            halo_db_util.disable_tbls_triggers('GOM_PROCESS_CHILD%');
            halo_db_util.disable_tbls_triggers('MPD_MP_LICENSE%');
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'GOM_PROCESS_MASTER%',
                p_cascade => false
            );
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'GOM_PROCESS_MASTER_X_TERRITORY%',
                p_cascade => false
            );
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'GOM_PROCESS_CHILD%',
                p_cascade => false
            );
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'MPD_MP_LICENSE%',
                p_cascade => false
            );

         -- Delete Territories for Licenses
            log_debug('DELETE_ALL_MEDICINES', 'Deleting from GOM_PROCESS_MASTER_X_TERRITORY...');
            delete from gom_process_master_x_territory tgt
            where
                exists (
                    select
                        1
                    from
                        gom_process_master gpm
                    where
                            gpm.master_coreprocess = master.k_cp_products_id
                        and gpm.master_wf_id = master.k_wf_mp_license_id
            --AND    GPM.MASTER_TYPE IS NULL
                        and gpm.master_id = tgt.gxt_master_id
                        and exists (
               -- To License
                            select
                                1
                            from
                                mpd_mp_license l
                            where
                                    l.master_id = gpm.master_parent_id
                                and l.mpd_st_source_id in (
                                    select
                                        s.mpd_st_source_id
                                    from
                                        mpd_st_source s
                                    where
                                        s.sender_local_code = p_source_slc
                                )
                        )
                        and not exists (
               -- Unless a child record exists
                            select
                                1
                            from
                                gom_process_child c
                            where
                                c.child_id = gpm.master_id
                        )
                        and not exists (
               -- Unless the parent is a Device
                            select
                                1
                            from
                                mpd_device d
                            where
                                d.master_id = gpm.master_parent_id
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_ALL_MEDICINES',
                     'Deleting from GOM_PROCESS_MASTER_X_TERRITORY...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clear parent links from GPM which point to a parent License (old, deprecated method of linking; should be no data)
         -- These shouldn't exist anyway, because the Product was the Parent and the License was the child.
         -- No point in nullifying the parent reference of the License GPM, because its going to be deleted anyway.
            log_debug('DELETE_LICENSES', 'Clearing MASTER_PARENT_ID from GOM_PROCESS_MASTER for references to MPD_MP_LICENSE...');
            update gom_process_master tgt
            set
                tgt.master_parent_id = null,
                tgt.last_modified_date = current_timestamp
            where
                exists (
            -- To License
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = tgt.master_parent_id
                        and l.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the parent is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_parent_id
                );

            v_count := sql%rowcount;
            commit;
            log_debug('DELETE_LICENSES',
                      'Clearing MASTER_PARENT_ID from GOM_PROCESS_MASTER for references to MPD_MP_LICENSE...   ...'
                      || halo_db_util.format_number(v_count)
                      || ' rows updated!');

         -- Delete License to MP M:M links (except where the License is also linked to a Device)
            log_debug('DELETE_LICENSES', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Licenses in MPD_MP_LICENSE...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- For Licenses
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = tgt.linked_master_id
                        and l.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the other is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_LICENSES',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Licenses in MPD_MP_LICENSE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Linked Records for Licenses
            log_debug('DELETE_LICENSES', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Licenses in GOM_PROCESS_CHILD...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = tgt.master_id
                        and l.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
                    select
                        1
                    from
                        gom_process_child c
                    where
                        c.child_id = tgt.master_id
                )
                and not exists (
            -- Unless the other is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_LICENSES',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Licenses in GOM_PROCESS_CHILD...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete GPM records for Licenses (except where the License is also linked to a Device)
            log_debug('DELETE_LICENSES', 'Deleting License process records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                exists (
            -- For license records
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = gpm.master_id
                        and l.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Except if there is a Device Record
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = gpm.master_id
                )
                and not exists (
            -- Except if there is a GPC record
                    select
                        1
                    from
                        gom_process_child c
                    where
                        c.child_id = gpm.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_LICENSES',
                     'Deleting License process records from GOM_PROCESS_MASTER...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Licenses
            log_debug('DELETE_LICENSES', 'Deleting from MPD_MP_LICENSE...');
            delete from mpd_mp_license tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_LICENSES',
                     'Deleting from MPD_MP_LICENSE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         ---- Clean PI
         --LOG_DEBUG ('DELETE_UNSPECIFIED_TERMS', 'Deleting Unspecified Terms which no longer exist from MPD_PI...');
         --DELETE FROM MPD_PI TGT
         --WHERE NAME_VARIATION_TYPE_ID = MPD_LOOKUPS.k_PI_NVT_LICENSE_ID
         --AND NOT EXISTS
         --(
         --   SELECT 1
         --   FROM   MPD_MP_LICENSE L
         --   WHERE  L.HALO_CODE = PI.HALO_CODE
         --);
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_UNSPECIFIED_TERMS', 'Deleting Unspecified Terms which no longer exist from MPD_PI...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');
        end if;

        log_debug('DELETE_LICENSES', 'END');
    end delete_licenses;

    procedure delete_mp_groups (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_MP_GROUPS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Delete MP Groups
        if k_delete_mp_groups then
            halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
            halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_GROUP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_PI');
            halo_db_util.disable_tbl_constraints(
                p_table   => 'GOM_PROCESS_MASTER_LINKED_RECORDS',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'GOM_PROCESS_MASTER',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_GROUP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_PI',
                p_cascade => false
            );

         -- Delete M:M links where MP Group is the Parent
         -- Delete MP to MP Group M:M links (except where the MP Group is also linked to a Device)
            log_debug('DELETE_MP_GROUPS', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Groups in MPD_MP_GROUP...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- For Groups
                    select
                        1
                    from
                        mpd_mp_group g
                    where
                            g.master_id = tgt.linked_master_id
                        and g.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MP_GROUPS',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP_GROUP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete M:M links where MP Group is the Child
         -- Delete License to MP M:M links (except where the License is also linked to a Device)
            log_debug('DELETE_MP_GROUPS', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- For MP
                    select
                        1
                    from
                        mpd_mp_group g
                    where
                            g.master_id = tgt.master_id
                        and g.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the other is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.linked_master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MP_GROUPS',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete GPM records for MP Groups
            log_debug('DELETE_MP_GROUPS', 'Deleting MP Group records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                exists (
            -- For MP Groups
                    select
                        1
                    from
                        mpd_mp_group g
                    where
                            g.master_id = gpm.master_id
                        and g.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Except if there is a Device Record
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = gpm.master_id
                )
                and not exists (
            -- Except if there is a GPC record
                    select
                        1
                    from
                        gom_process_child c
                    where
                        c.child_id = gpm.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MP_GROUPS',
                     'Deleting MP Group records from GOM_PROCESS_MASTER...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete MP Groups
            log_debug('DELETE_MP_GROUPS', 'Deleting from MPD_MP_GROUP...');
            delete from mpd_mp_group tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MP_GROUPS',
                     'Deleting from MPD_MP_GROUP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clean PI
            log_debug('DELETE_MP_GROUPS', 'Deleting MP Groups which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = ( mpd_pi_sp.k_pi_nvt_grp_pgr_id )
                and tgt.halo_code like 'PGR%'
                and not exists (
                    select
                        1
                    from
                        mpd_mp_group g
                    where
                        g.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MP_GROUPS',
                     'Deleting MP Groups which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_MP_GROUPS', 'END');
    end delete_mp_groups;

    procedure delete_sci_ing_grps (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_SCI_ING_GRPS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Delete Scientific Ingredient Groups
        if k_delete_sci_ing_groups then
            halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SCI_ING_GRP_ING');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SCI_ING_GRP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_PI');
            halo_db_util.disable_tbl_constraints(
                p_table   => 'GOM_PROCESS_MASTER',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SCI_ING_GRP_ING',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SCI_ING_GRP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_PI',
                p_cascade => false
            );

         -- Delete GPM records for Sci. Ing. Groups
            log_debug('DELETE_SCI_ING_GRPS', 'Deleting Sci. Ing. Group records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                exists (
            -- For Sci. Ing. Groups
                    select
                        1
                    from
                        mpd_sci_ing_grp sig
                    where
                            sig.master_id = gpm.master_id
                        and sig.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SCI_ING_GRPS',
                     'Deleting Sci. Ing. Group records from GOM_PROCESS_MASTER...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete SIG child Ingredients
            log_debug('DELETE_SCI_ING_GRPS', 'Deleting from MPD_SCI_ING_GRP_ING...');
            delete from mpd_sci_ing_grp_ing tgt
            where
                exists (
            -- Only for the Sci. Ing. Groups we want to delete by Source
                    select
                        1
                    from
                        mpd_sci_ing_grp g
                    where
                            g.mpd_sci_ing_grp_id = tgt.mpd_sci_ing_grp_id
                        and g.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SCI_ING_GRPS',
                     'Deleting from MPD_SCI_ING_GRP_ING...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Sci. Ing. Groups
            log_debug('DELETE_SCI_ING_GRPS', 'Deleting from MPD_SCI_ING_GRP...');
            delete from mpd_sci_ing_grp tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SCI_ING_GRPS',
                     'Deleting from MPD_SCI_ING_GRP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clean PI
            log_debug('DELETE_SCI_ING_GRPS', 'Deleting Sci. Ing. Groups which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = ( mpd_pi_sp.k_pi_nvt_spn_sig_id )
                and tgt.halo_code like 'SIG%'
                and not exists (
                    select
                        1
                    from
                        mpd_sci_ing_grp g
                    where
                        g.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SCI_ING_GRPS',
                     'Deleting Sci. Ing. Groups which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_SCI_ING_GRPS', 'END');
    end delete_sci_ing_grps;

    procedure delete_substance_groups (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_SUBSTANCE_GROUPS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Delete Substance Groups
        if k_delete_substance_groups then
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SUBSTANCE_GROUP_SUBSTANCE');
            halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SUBSTANCE_GROUP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_PI');
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SUBSTANCE_GROUP_SUBSTANCE',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'GOM_PROCESS_MASTER',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SUBSTANCE_GROUP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_PI',
                p_cascade => false
            );

         -- Delete Sub Grp members (Substance references)
            log_debug('DELETE_SUBSTANCE_GROUPS', 'Deleting from MPD_SUBSTANCE_GROUP_SUBSTANCE...');
            delete from mpd_substance_group_substance tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_substance_group g
                    where
                            g.mpd_substance_group_id = tgt.mpd_substance_id
                        and g.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCE_GROUPS',
                     'Deleting from MPD_SUBSTANCE_GROUP_SUBSTANCE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete GPM records for Substance Groups
            log_debug('DELETE_SUBSTANCE_GROUPS', 'Deleting Substance Group records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                exists (
            -- For Substance Groups
                    select
                        1
                    from
                        mpd_substance_group sg
                    where
                            sg.master_id = gpm.master_id
                        and sg.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCE_GROUPS',
                     'Deleting Substance Group records from GOM_PROCESS_MASTER...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Substance Groups
            log_debug('DELETE_SUBSTANCE_GROUPS', 'Deleting from MPD_SUBSTANCE_GROUP...');
            delete from mpd_substance_group tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCE_GROUPS',
                     'Deleting from MPD_SUBSTANCE_GROUP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clean PI
            log_debug('DELETE_SCI_ING_GRPS', 'Deleting Substance Groups which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = ( mpd_pi_sp.k_pi_nvt_spn_sig_id )
                and tgt.halo_code like 'SGR%'
                and not exists (
                    select
                        1
                    from
                        mpd_substance_group g
                    where
                        g.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SCI_ING_GRPS',
                     'Deleting Substance Groups which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_SUBSTANCE_GROUPS', 'END');
    end delete_substance_groups;

   -- Delete all Medicinal Products by Source
    procedure delete_mps (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_MPS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- DELETE MPS
        if k_delete_mps then
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_PI');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_IND');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_ATC');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PACKAGE');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_NAME');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PP_PHPID');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PP_ROA');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SP_LINK_MP_PP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PP_ING');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_SP_TMP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_PI_LINK_MP');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_MPID');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP_PREV_DEV_PRD');
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_MP');
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_PI',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_IND',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_ATC',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PACKAGE',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_NAME',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PP_PHPID',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PP_ROA',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SP_LINK_MP_PP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PP_ING',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_SP_TMP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_PI_LINK_MP',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_MPID',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP_PREV_DEV_PRD',
                p_cascade => false
            );
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_MP',
                p_cascade => false
            );

         -- Clear any parent links from GPM which point to an MP (old, deprecated method of linking; should be no data)
         -- The parent of Licenses was Products in the old structure.  But those dont need to be nullified if the License GPM record is going to be deleted.
         -- So this nullification is more affecting anything which is linked as a child of MPs which are going to be deleted.
            log_debug('DELETE_MPS', 'Clearing MASTER_PARENT_ID from GOM_PROCESS_MASTER for references to MPD_MP...');
            update gom_process_master tgt
            set
                tgt.master_parent_id = null,
                tgt.last_modified_date = current_timestamp
            where
                exists (
            -- To MPs
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.master_id = tgt.master_parent_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the parent is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_parent_id
                );

            v_count := sql%rowcount;
            commit;
            log_debug('DELETE_MPS',
                      'Clearing MASTER_PARENT_ID from GOM_PROCESS_MASTER for references to MPD_MP...   ...'
                      || halo_db_util.format_number(v_count)
                      || ' rows updated!');

         -- Delete M:M links where MP is the Parent
         -- (Delete License to MP M:M links (except where the License is also linked to a Device))
            log_debug('DELETE_MPS', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- For MP
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.master_id = tgt.master_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the other is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.linked_master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete M:M links where MP is the Child
         -- Delete License to MP M:M links (except where the License is also linked to a Device)
            log_debug('DELETE_MPS', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...');
            delete from gom_process_master_linked_records tgt
            where
                exists (
            -- For MP
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.master_id = tgt.linked_master_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Unless the other is a Device
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = tgt.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Products in MPD_MP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete GPM records for MPs (except where the MP is also linked to a Device)
            log_debug('DELETE_MPS', 'Deleting MP process records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                    gpm.master_coreprocess = master.k_cp_products_id
                and gpm.master_wf_id = master.k_wf_mp_id
                and gpm.master_type is null
                and exists (
            -- For MP records
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.master_id = gpm.master_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                )
                and not exists (
            -- Except if there is a Device Record
                    select
                        1
                    from
                        mpd_device d
                    where
                        d.master_id = gpm.master_id
                )
                and not exists (
            -- Except if there is a GPC record
                    select
                        1
                    from
                        gom_process_child c
                    where
                        c.child_id = gpm.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting MP process records from GOM_PROCESS_MASTER...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- DELETE MP CHILD HIERARCHY
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_IND...');
            delete from mpd_mp_ind tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_IND...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_ATC...');
            delete from mpd_mp_atc tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_ATC...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PACKAGE...');
            delete from mpd_mp_package tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PACKAGE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_NAME...');
            delete from mpd_mp_name tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_NAME...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PP_PHPID...');
            delete from mpd_mp_pp_phpid tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                             mpd_mp mp
                        join mpd_mp_pp pp on mp.mpd_mp_id = pp.mpd_mp_id
                    where
                            pp.mpd_mp_pp_id = tgt.mpd_mp_pp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PP_PHPID...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PP_ROA...');
            delete from mpd_mp_pp_roa tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                             mpd_mp mp
                        join mpd_mp_pp pp on mp.mpd_mp_id = pp.mpd_mp_id
                    where
                            pp.mpd_mp_pp_id = tgt.mpd_mp_pp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PP_ROA...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_SP_LINK_MP_PP...');
            delete from mpd_sp_link_mp_pp tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                             mpd_mp mp
                        join mpd_mp_pp pp on mp.mpd_mp_id = pp.mpd_mp_id
                    where
                            pp.mpd_mp_pp_id = tgt.mpd_mp_pp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_SP_LINK_MP_PP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PP_ING...');
            delete from mpd_mp_pp_ing tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                             mpd_mp mp
                        join mpd_mp_pp pp on mp.mpd_mp_id = pp.mpd_mp_id
                    where
                            pp.mpd_mp_pp_id = tgt.mpd_mp_pp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PP_ING...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PP...');
            delete from mpd_mp_pp tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         --LOG_DEBUG ('DELETE_MPS', 'Deleting from MPD_SP_LINK_PI...');
         --DELETE FROM MPD_SP_LINK_PI;
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_MPS', 'Deleting from MPD_SP_LINK_PI...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_PI_LINK_MP...');
            delete from mpd_pi_link_mp tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_PI_LINK_MP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_MPID...');
            delete from mpd_mp_mpid tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_MPID...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP_PREV_DEV_PRD...');
            delete from mpd_mp_prev_dev_prd tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.mpd_mp_id = tgt.mpd_mp_id
                        and mp.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP_PREV_DEV_PRD...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            log_debug('DELETE_MPS', 'Deleting from MPD_MP...');
            delete from mpd_mp tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting from MPD_MP...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         --LOG_DEBUG ('DELETE_MPS', 'Deleting from MPD_SP_ING...');
         --DELETE FROM MPD_SP_ING;
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_MPS', 'Deleting from MPD_SP_ING...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');

         --LOG_DEBUG ('DELETE_MPS', 'Deleting from MPD_SP...');
         --UPDATE MPD_SP SET MPD_SUBSTANCE_ID = NULL;
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_MPS', 'Deleting from MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');

         -- Clean PPs in PI
            log_debug('DELETE_MPS', 'Deleting Pharmaceutical Products which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = ( mpd_pi_sp.k_pi_nvt_mp_phpid_id )
                and tgt.halo_code like 'PHP%'
                and not exists (
                    select
                        1
                    from
                        mpd_mp_pp pp
                    where
                        pp.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting Pharmaceutical Products which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clean MPs PI
            log_debug('DELETE_MPS', 'Deleting Medicinal Products which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                    name_variation_type_id = ( mpd_pi_sp.k_pi_nvt_mp_mpid_id )
                and tgt.halo_code like 'PRD%'
                and not exists (
                    select
                        1
                    from
                        mpd_mp mp
                    where
                        mp.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MPS',
                     'Deleting Medicinal Products which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_MPS', 'END');
    end delete_mps;

    procedure delete_substances (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_SUBSTANCES', 'BEGIN p_Source_SLC=' || p_source_slc);
        if k_delete_substances then

         -- Delete Substance Group members (Substance references)
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SUBSTANCE_GROUP_SUBSTANCE...');
            delete from mpd_substance_group_substance tgt
            where
                exists (
            -- Only for the Substances we want to delete by Source
                    select
                        1
                    from
                        mpd_substance s
                    where
                            s.mpd_substance_id = tgt.mpd_substance_id
                        and s.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SUBSTANCE_GROUP_SUBSTANCE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Sci. Ing. Group members (Substance references)
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SCI_ING_GRP_ING...');
            delete from mpd_sci_ing_grp_ing tgt
            where
                exists (
            -- Only for the Substances we want to delete by Source
                    select
                        1
                    from
                        mpd_substance s
                    where
                            s.mpd_substance_id = tgt.mpd_substance_id
                        and s.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SCI_ING_GRP_ING...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete PP Ingredient members (Substance references)
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SCI_ING_GRP_ING...');
            delete from mpd_mp_pp_ing tgt
            where
                exists (
            -- Only for the Substances we want to delete by Source
                    select
                        1
                    from
                        mpd_substance s
                    where
                            s.mpd_substance_id = tgt.mpd_substance_id
                        and s.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SCI_ING_GRP_ING...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Substance Names
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SUBSTANCE_NAME...');
            delete from mpd_substance_name tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_substance s
                    where
                            s.mpd_substance_id = tgt.mpd_substance_id
                        and s.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SUBSTANCE_NAME...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Substances SUBIDs
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SUBSTANCE_SUBID for Substances to be deleted...');
            delete from mpd_substance_subid tgt
            where
                exists (
            -- Only for the MPs we want to delete by Source
                    select
                        1
                    from
                        mpd_substance s
                    where
                            s.mpd_substance_id = tgt.mpd_substance_id
                        and s.mpd_st_source_id in (
                            select
                                s.mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                s.sender_local_code = p_source_slc
                        )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SUBSTANCE_SUBID for Substances to be deleted...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete SUBIDs by their Source
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SUBSTANCE_SUBID for Sources to be deleted...');
            delete from mpd_substance_subid tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SUBSTANCE_SUBID for Sources to be deleted...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Substances
            log_debug('DELETE_SUBSTANCES', 'Deleting from MPD_SUBSTANCE...');
            delete from mpd_substance tgt
            where
                tgt.mpd_st_source_id in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code = p_source_slc
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting from MPD_SUBSTANCE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Clean PI
            log_debug('DELETE_SUBSTANCES', 'Deleting Substances which no longer exist from MPD_PI...');
            delete from mpd_pi tgt
            where
                name_variation_type_id in ( mpd_pi_sp.k_pi_nvt_spn_sub_id, mpd_pi_sp.k_pi_nvt_spn_sub_syn_id, mpd_pi_sp.k_pi_nvt_spn_sub_var_id
                , mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id )
                and tgt.halo_code like 'SUB%'
                and not exists (
                    select
                        1
                    from
                        mpd_substance s
                    where
                        s.halo_code = tgt.halo_code
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_SUBSTANCES',
                     'Deleting Substances which no longer exist from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_SUBSTANCES', 'END');
    end delete_substances;

    procedure delete_admin_routes (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_ADMIN_ROUTES', 'BEGIN');

      -- Delete Admin Routes
        if k_delete_admin_routes then
            log_debug('DELETE_ADMIN_ROUTES', 'Deleting from MPD_ST_ADMIN_ROUTE...');
            delete from mpd_st_admin_route tgt
            where
                tgt.mpd_st_source_id not in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code in ( 'WHO', 'EDQM' )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_ADMIN_ROUTES',
                     'Deleting from MPD_ST_ADMIN_ROUTE...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_ADMIN_ROUTES', 'END');
    end delete_admin_routes;

    procedure delete_pharm_forms (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_PHARM_FORMS', 'BEGIN p_Source_SLC=' || p_source_slc);
        if k_delete_pharm_forms then
            log_debug('DELETE_PHARM_FORMS', 'Deleting from MPD_ST_PHARM_FORM...');
            delete from mpd_st_pharm_form tgt
            where
                tgt.mpd_st_source_id not in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code in ( 'WHO', 'EDQM' )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_PHARM_FORMS',
                     'Deleting from MPD_ST_PHARM_FORM...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_PHARM_FORMS', 'END');
    end delete_pharm_forms;

    procedure delete_atcs (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_ATCS', 'BEGIN p_Source_SLC=' || p_source_slc);
        if k_delete_atcs then
            halo_db_util.disable_tbl_triggers(p_table => 'MPD_ST_ATC');
            halo_db_util.disable_tbl_constraints(
                p_table   => 'MPD_ST_ATC',
                p_cascade => false
            );
            log_debug('DELETE_ATCS', 'Deleting from MPD_ST_ATC...');
            delete from mpd_st_atc tgt
            where
                tgt.mpd_st_source_id not in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code in ( 'WHO', 'EDQM' )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_ATCS',
                     'Deleting from MPD_ST_ATC...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_ATCS', 'END');
    end delete_atcs;

    procedure delete_mfls (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_MFLS', 'BEGIN p_Source_SLC=' || p_source_slc);
        if k_delete_mfls then
            halo_db_util.disable_tbls_triggers(p_pattern => 'MPD_ST_MFL%');
            halo_db_util.disable_tbls_constraints(
                p_pattern => 'MPD_ST_MFL%',
                p_cascade => false
            );

         -- Delete MFLs
            log_debug('DELETE_MFLS', 'Deleting from MPD_ST_MFL...');
            delete from mpd_st_mfl tgt
            where
                tgt.mpd_st_source_id not in (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                        s.sender_local_code in ( 'WHO', 'EDQM' )
                );

            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MFLS',
                     'Deleting from MPD_ST_MFL...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
        end if;

        log_debug('DELETE_MFLS', 'END');
    end delete_mfls;

    procedure delete_pi (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_PI', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Disable Triggers
        log_debug('DELETE_PI', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers('MPD_PI');
        halo_db_util.disable_tbl_triggers('MPD_PI_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_PI_LINK_MP');
        halo_db_util.disable_tbl_triggers('MPD_PI_LINK_MP_DELETE_LOG');

      -- Disable Constraints
        log_debug('DELETE_PI', 'Disabling Constraints...');
        halo_db_util.disable_tbl_constraints('MPD_PI', true);
        halo_db_util.disable_tbl_constraints('MPD_PI_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_PI_LINK_MP', true);
        halo_db_util.disable_tbl_constraints('MPD_PI_LINK_MP_DELETE_LOG', true);
        log_debug('DELETE_PI', 'Deleting from MPD_PI_LINK_MP...');
        delete from mpd_pi_link_mp tgt
        where
            not exists (
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.mpd_mp_id = tgt.mpd_mp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PI',
                 'Deleting from MPD_PI_LINK_MP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_PI', 'Deleting from MPD_PI...');
        delete from mpd_pi tgt
        where
            not exists (
                select
                    1
                from
                    mpd_pi_link_mp pp
                where
                    pp.mpd_pi_id = tgt.mpd_pi_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PI',
                 'Deleting from MPD_PI...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_PI', 'Deleting from MPD_SP_LINK_PI...');
        delete from mpd_sp_link_pi tgt
        where
            not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                    pi.mpd_pi_id = tgt.mpd_pi_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PI',
                 'Deleting from MPD_SP_LINK_PI...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_PI', 'Deleting from MPD_SP_LINK_PI...');
        delete from mpd_sp_link_pi tgt
        where
            not exists (
                select
                    1
                from
                    mpd_sp sp
                where
                    sp.mpd_sp_id = tgt.mpd_sp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PI',
                 'Deleting from MPD_SP_LINK_PI...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_PI', 'END');
    end delete_pi;

    procedure delete_sp (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_SP', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Disable Triggers
        log_debug('DELETE_SP', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers('MPD_SP');
        halo_db_util.disable_tbl_triggers('MPD_SP_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_SP_ING');
        halo_db_util.disable_tbl_triggers('MPD_SP_ING_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_SP_LINK_MP_PP');
        halo_db_util.disable_tbl_triggers('MPD_SP_LINK_MP_PP_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_SP_LINK_PI');
        halo_db_util.disable_tbl_triggers('MPD_SP_LINK_PI_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_SP_TMP');
        halo_db_util.disable_tbl_triggers('MPD_SP_TMP_DELETE_LOG');

      -- Disable Constraints
        log_debug('DELETE_SP', 'Disabling Constraints...');
        halo_db_util.disable_tbl_constraints('MPD_SP', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_ING', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_ING_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_LINK_MP_PP', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_LINK_MP_PP_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_LINK_PI', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_LINK_PI_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_TMP', true);
        halo_db_util.disable_tbl_constraints('MPD_SP_TMP_DELETE_LOG', true);
        log_debug('DELETE_SP', 'Deleting from MPD_SP_LINK_MP_PP...');
        delete from mpd_sp_link_mp_pp tgt
        where
            not exists (
                select
                    1
                from
                    mpd_mp_pp pp
                where
                    pp.mpd_mp_pp_id = tgt.mpd_mp_pp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP_LINK_MP_PP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP_ING...');
        delete from mpd_sp_ing tgt
        where
            exists (
                select
                    1
                from
                    mpd_sp sp
                where
                        tgt.mpd_sp_id = sp.mpd_sp_id
                    and not exists (
                        select
                            1
                        from
                            mpd_sp_link_mp_pp x
                        where
                            x.mpd_sp_id = tgt.mpd_sp_id
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP_ING...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP...');
        delete from mpd_sp tgt
        where
            not exists (
                select
                    1
                from
                    mpd_sp_link_mp_pp x
                where
                    x.mpd_sp_id = tgt.mpd_sp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP_ING...');
        delete from mpd_sp_ing tgt
        where
            exists (
                select
                    1
                from
                    mpd_sp sp
                where
                        tgt.mpd_sp_id = sp.mpd_sp_id
                    and not exists (
                        select
                            1
                        from
                            mpd_sp_link_pi x
                        where
                            x.mpd_sp_id = tgt.mpd_sp_id
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP_ING...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP...');
        delete from mpd_sp tgt
        where
            not exists (
                select
                    1
                from
                    mpd_sp_link_pi x
                where
                    x.mpd_sp_id = tgt.mpd_sp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP_LINK_PI...');
        delete from mpd_sp_link_pi tgt
        where
            not exists (
                select
                    1
                from
                    mpd_sp sp
                where
                    sp.mpd_sp_id = tgt.mpd_sp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP_LINK_PI...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'Deleting from MPD_SP_LINK_MP_PP...');
        delete from mpd_sp_link_mp_pp tgt
        where
            not exists (
                select
                    1
                from
                    mpd_sp sp
                where
                    sp.mpd_sp_id = tgt.mpd_sp_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_SP',
                 'Deleting from MPD_SP_LINK_MP_PP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
        log_debug('DELETE_SP', 'END');
    end delete_sp;

    procedure delete_medicines (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
      -- N.B. General principle of scope here is that it only deletes things on the basis of existence in an MPD* table.
      -- The DATA_CLEANING package takes care of everything where parent/child do not exist - so will do the cleanup of core/GOM tables afterwards.

      -- Initialise
        log_debug('DELETE_MEDICINES', 'BEGIN p_Source_SLC=' || p_source_slc);
      --v_start_ts := CURRENT_TIMESTAMP;
        halo_db_util.set_lock_timeout(600);

      -- ************************** INITIALIZE:  Disable Triggers and Constraints **************************

      -- Disable Triggers
        log_debug('DELETE_MEDICINES', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');
        disable_all_triggers;
        log_info('DELETE_MEDICINES', 'Disabling Triggers...   ...done!');

      -- Disable Constraints
        log_debug('DELETE_MEDICINES', 'Disabling Constraints...');
        halo_db_util.disable_tbl_constraints('GOM_PROCESS_MASTER', true);
        disable_all_constraints;
        log_info('DELETE_MEDICINES', 'Disabling Constraints...   ...done!');
        if not k_truncate_skip_delete then

         -- Delete labelling? / MedDRA Collections?

         -- ************************** Delete independent entities **************************

            delete_unspecified_terms(p_source_slc => p_source_slc);
            delete_misspellings(p_source_slc => p_source_slc);

         -- ************************** Delete on the basis of existence in MPD tables **************************

            delete_licenses(p_source_slc => p_source_slc);
            delete_mp_groups(p_source_slc => p_source_slc);
            delete_sci_ing_grps(p_source_slc => p_source_slc);
            delete_substance_groups(p_source_slc => p_source_slc);
            delete_mps(p_source_slc => p_source_slc);

         -- ************************** Substances + dependencies **************************

         --LOG_DEBUG ('DELETE_MEDICINES', 'Deleting from MPD_SP...');
         --DELETE FROM MPD_SP TGT
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_MEDICINES', 'Deleting from MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');

            log_debug('DELETE_MEDICINES', 'Deleting from MPD_PI...');
         --DELETE FROM MPD_PI;
            delete from mpd_pi tgt
            where
                product_type_id < 20;  -- Medicines, not Devices
            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MEDICINES',
                     'Deleting from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');
            delete_substances(p_source_slc => p_source_slc);

         -- ************************** Standard Terminology **************************

            delete_admin_routes(p_source_slc => p_source_slc);
            delete_pharm_forms(p_source_slc => p_source_slc);
            delete_atcs(p_source_slc => p_source_slc);
            delete_mfls(p_source_slc => p_source_slc);

         -- ************************** Organizations **************************

         -- Delete Organisations
            if k_delete_organisations then

            -- Delete GPM records for unwanted Organisations
                log_debug('DELETE_MEDICINES', 'Deleting from GOM_PROCESS_MASTER Process Records for Organisations...');
                delete from gom_process_master gpm
                where
                    exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                                o.orgentities_id = gpm.master_id
                            and o.revision = gpm.revision
                            and o.mpd_st_source_id in (
                                select
                                    s.mpd_st_source_id
                                from
                                    mpd_st_source s
                                where
                                    s.sender_local_code = p_source_slc
                            )
                    );

                v_count := sql%rowcount;
                commit;
                log_info('DELETE_MEDICINES',
                         'Deleting from GOM_PROCESS_MASTER...   ...'
                         || halo_db_util.format_number(v_count)
                         || ' rows deleted!');

            -- Delete unwanted Organisations
                log_debug('DELETE_MEDICINES', 'Deleting from GOM_ORGENTITIES...');
                delete from gom_orgentities o
                where
                    o.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    );

                v_count := sql%rowcount;
                commit;
                log_info('DELETE_MEDICINES',
                         'Deleting from GOM_ORGENTITIES...   ...'
                         || halo_db_util.format_number(v_count)
                         || ' rows deleted!');
            end if;

         -- ************************** Other deletes **************************

         -- Delete from GPC - not covered by data cleaning
            if k_delete_from_legacy_gpc then
                log_debug('DELETE_MEDICINES', 'Deleting process records from GOM_PROCESS_CHILD...');
                delete from gom_process_child tgt
                where
                    exists (
               -- If its parent is a MPD record we are deleting
                        select
                            1
                        from
                            gom_process_master gpm
                        where
                                gpm.master_coreprocess = master.k_cp_products_id
                            and gpm.master_wf_id in ( master.k_wf_mp_id, master.k_wf_mp_license_id, master.k_wf_mp_grp_id, master.k_wf_sbg_id
                            , master.k_wf_sig_id )
               --AND    GPM.MASTER_TYPE IS NULL
                            and gpm.master_id = tgt.child_id
                    )
                    and not exists (
               -- Unless its parent is a Device record!
                        select
                            1
                        from
                            gom_process_master gpm
                        where
                                gpm.master_coreprocess = master.k_cp_products_id
                            and gpm.master_wf_id in ( master.k_wf_devices_id )
               --AND    GPM.MASTER_TYPE IS NULL
                            and gpm.master_id = tgt.child_id
                    );

                v_count := sql%rowcount;
                commit;
                log_info('DELETE_MEDICINES',
                         'Deleting process records from GOM_PROCESS_CHILD...   ...'
                         || halo_db_util.format_number(v_count)
                         || ' rows deleted!');
            end if;

        end if;

      -- TODO: Delete labelling? / MedDRA Collections?

        if k_delete_all_data then

         -- ************************** Sources **************************

         -- Delete Sources
            if k_delete_all_sources then
                log_debug('DELETE_MEDICINES', 'Deleting from MPD_ST_SOURCE...');
                delete from mpd_st_source  -- Caution: dont delete user-reusable ones like WHO/EDQM
                where
                    upper(sender_local_code) not in ( 'APPIAN', 'ARGUS', 'EDQM', 'MEDDRA', 'SENTINEL',
                                                      'WHO', 'WHODD', 'WHODD KOREA-LINK' );

                v_count := sql%rowcount;
                commit;
                log_info('DELETE_MEDICINES',
                         'Deleting from MPD_ST_SOURCE...   ...'
                         || halo_db_util.format_number(v_count)
                         || ' rows deleted!');
            end if;

         -- ************************** Truncate tables and analyze to reclaim space (can't do it earlier because of xrefs) **************************

         -- Now truncate the tables
            if k_truncate_unspecific_terms then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_PI_INSPECIFIC_TERM* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_PI_INSPECIFIC_TERM',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_PI_INSPECIFIC_TERM_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_PI_INSPECIFIC_TERM* tables...   ...done!');
            end if;

            if k_truncate_misspellings then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_PI_MISSPELLING* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_PI_MISSPELLING',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_PI_MISSPELLING_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_PI_MISSPELLING* tables...   ...done!');
                log_debug('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE_NAME_MISSPELLING* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_NAME_MISSPELLING',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE_NAME_MISSPELLING* tables...   ...done!');
            end if;

            if k_truncate_substance_groups then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE_GROUP* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_GROUP_SUBSTANCE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_GROUP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_GROUP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE_GROUP* tables...   ...done!');
            end if;

            if k_truncate_mp_groups then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_MP_GROUP* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_GROUP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_GROUP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_MP_GROUP* tables...   ...done!');
            end if;

            if k_truncate_sci_ing_groups then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_SCI_ING_GRP* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SCI_ING_GRP_ING',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SCI_ING_GRP_ING_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SCI_ING_GRP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SCI_ING_GRP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_SCI_ING_GRP* tables...   ...done!');
            end if;

            if k_truncate_mps then
                log_debug('DELETE_MEDICINES', 'Truncating all MPD_MP_* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_IND',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_IND_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_ATC',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_ATC_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_LICENSE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_LICENSE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PACKAGE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PACKAGE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_NAME',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_NAME_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_PHPID',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_PHPID_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_ROA',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_ROA_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SP_LINK_MP_PP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SP_LINK_MP_PP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_ING',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_ING_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_MPID',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_MPID_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PREV_DEV_PRD',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_PREV_DEV_PRD_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MP_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating all MPD_MP_* tables...   ...done!');
            end if;

            if k_truncate_admin_routes then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_ST_ADMIN_ROUTE* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_ADMIN_ROUTE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_ADMIN_ROUTE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_ST_ADMIN_ROUTE* tables...   ...done!');
            end if;

            if k_truncate_pharm_forms then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_ST_PHARM_FORM* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_PHARM_FORM',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_PHARM_FORM_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_ST_PHARM_FORM* tables...   ...done!');
            end if;

            if k_truncate_atcs then
                log_debug('DELETE_MEDICINES', 'Truncating ATC* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_ATC',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_ATC_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating ATC* tables...   ...done!');
            end if;

            if k_truncate_mfls then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_ST_MFL* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_MFL',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_MFL_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_ST_MFL* tables...   ...done!');
            end if;

            if k_truncate_substances then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_SUBID',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_SUBID_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_NAME',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_NAME_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_SUBSTANCE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_SUBSTANCE* tables...   ...done!');
            end if;

            if k_truncate_sources then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_ST_SOURCE_DELETE_LOG table...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_ST_SOURCE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_ST_SOURCE_DELETE_LOG...   ...done!');
            end if;

            if k_truncate_msgs then
                log_debug('DELETE_MEDICINES', 'Truncating MPD_MESSAGE* tables...');
                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MESSAGE',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MESSAGE_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MESSAGE_RESULT',
                    p_purge        => true,
                    p_drop_storage => true
                );

                halo_db_util.truncate_and_analyze(
                    p_tablename    => 'MPD_MESSAGE_RESULT_DELETE_LOG',
                    p_purge        => true,
                    p_drop_storage => true
                );

                log_info('DELETE_MEDICINES', 'Truncating MPD_MESSAGE* tables...   ...done!');
            end if;

        end if;   -- IF k_DELETE_ALL_DATA
    end delete_medicines;

    procedure delete_devices (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
      -- Initialise
        log_debug('DELETE_DEVICES', 'BEGIN p_Source_SLC=' || p_source_slc);

      --v_start_ts := CURRENT_TIMESTAMP;
        halo_db_util.set_lock_timeout(600);

      -- ************************** Disable Triggers and Constraints **************************

      -- Disable Triggers
        log_debug('DELETE_DEVICES', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE');
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE_RESULT');
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE_RESULT_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE_BATCH');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE_BATCH_DELETE_LOG');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE_DEVID');
        halo_db_util.disable_tbl_triggers('MPD_DEVICE_DEVID_DELETE_LOG');

      -- Disable Constraints
        log_debug('DELETE_ALL_MEDICINES', 'Disabling Constraints...');
        halo_db_util.disable_tbl_constraints('GOM_PROCESS_MASTER', true);
        halo_db_util.disable_tbl_constraints('MPD_MESSAGE', true);
        halo_db_util.disable_tbl_constraints('MPD_MESSAGE_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_MESSAGE_RESULT', true);
        halo_db_util.disable_tbl_constraints('MPD_MESSAGE_RESULT_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE_BATCH', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE_BATCH_DELETE_LOG', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE_DEVID', true);
        halo_db_util.disable_tbl_constraints('MPD_DEVICE_DEVID_DELETE_LOG', true);

      -- Delete GPM records for Devices (except where the Device is also linked to a MP)
        log_debug('DELETE_ALL_MEDICINES', 'Deleting Device Product process records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
                gpm.master_coreprocess = master.k_cp_products_id
            and gpm.master_wf_id = master.k_wf_devices_id
            and exists (
         -- For Device Records
                select
                    1
                from
                    mpd_device d
                where
                        d.master_id = gpm.master_id
                    and d.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    )
            )
            and not exists (
         -- Except if there is an MP
                select
                    1
                from
                    mpd_mp mp
                where
                    mp.master_id = gpm.master_id
            )
            and not exists (
         -- Except if there a GPC record
                select
                    1
                from
                    gom_process_child c
                where
                    c.child_id = gpm.master_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting Device Product process records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE_DEVID
        log_debug('DELETE_ALL_MEDICINES', 'Deleting Device Product records from MPD_DEVICE_DEVID...');
        delete from mpd_device_devid tgt
        where
            exists (
         -- For Device Records
                select
                    1
                from
                    mpd_device d
                where
                        d.mpd_device_id = tgt.mpd_device_id
                    and d.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    )
            )
            and not exists (
         -- Except if there the GPM record remains (above exclusions)
                select
                    1
                from
                         gom_process_master gpm
                    join mpd_device d on gpm.master_id = d.master_id
                                         and gpm.revision = d.revision
                where
                    d.mpd_device_id = tgt.mpd_device_id
            )
            and not exists (
         -- Except if there a GPC record
                select
                    1
                from
                         gom_process_child c
                    join mpd_device d on c.child_id = d.master_id
                                         and c.child_revision = d.revision
                where
                    d.mpd_device_id = tgt.mpd_device_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting Device Product records from MPD_DEVICE_DEVID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE_BATCH
        log_debug('DELETE_ALL_MEDICINES', 'Deleting Device Product records from MPD_DEVICE_BATCH...');
        delete from mpd_device_batch tgt
        where
            exists (
         -- For Device Records
                select
                    1
                from
                    mpd_device d
                where
                        d.mpd_device_id = tgt.mpd_device_id
                    and d.mpd_st_source_id in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code = p_source_slc
                    )
            )
            and not exists (
         -- Except if there the GPM record remains (above exclusions)
                select
                    1
                from
                         gom_process_master gpm
                    join mpd_device d on gpm.master_id = d.master_id
                                         and gpm.revision = d.revision
                where
                    d.mpd_device_id = tgt.mpd_device_id
            )
            and not exists (
         -- Except if there a GPC record
                select
                    1
                from
                         gom_process_child c
                    join mpd_device d on c.child_id = d.master_id
                                         and c.child_revision = d.revision
                where
                    d.mpd_device_id = tgt.mpd_device_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting Device Product records from MPD_DEVICE_BATCH...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE
        log_debug('DELETE_ALL_MEDICINES', 'Deleting Device Product records from MPD_DEVICE...');
        delete from mpd_device tgt
        where
            tgt.mpd_st_source_id in (
                select
                    s.mpd_st_source_id
                from
                    mpd_st_source s
                where
                    s.sender_local_code = p_source_slc
            )
            and not exists (
         -- Except if there the GPM record remains (above exclusions)
                select
                    1
                from
                    gom_process_master gpm
                where
                        tgt.master_id = gpm.master_id
                    and tgt.revision = gpm.revision
            )
            and not exists (
         -- Except if there a GPC record
                select
                    1
                from
                         gom_process_child c
                    join mpd_device d on c.child_id = d.master_id
                                         and c.child_revision = d.revision
                where
                    d.mpd_device_id = tgt.mpd_device_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ALL_MEDICINES',
                 'Deleting Device Product records from MPD_DEVICE...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Only truncate if no Source is specified
        if p_source_slc is null then
            halo_db_util.truncate_and_analyze('MPD_DEVICE_DEVID_DELETE_LOG');
            halo_db_util.truncate_and_analyze('MPD_DEVICE_DEVID');
            halo_db_util.truncate_and_analyze('MPD_DEVICE_BATCH_DELETE_LOG');
            halo_db_util.truncate_and_analyze('MPD_DEVICE_BATCH');
            halo_db_util.truncate_and_analyze('MPD_DEVICE_DELETE_LOG');
            halo_db_util.truncate_and_analyze('MPD_DEVICE');
            halo_db_util.truncate_and_analyze('MPD_PI_LINK_DEVICE');
            halo_db_util.truncate_and_analyze('MPD_PI_LINK_DEVICE_DELETE_LOG');
        end if;

      -- ************************** Reenable Constraints and Triggers **************************

      -- Enable Constraints - top down so that PKs referred by FKs are enabled to avoid error: "no matching unique or primary key for this column-list"
        log_info('DELETE_ALL_MEDICINES', 'Enabling Constraints...');
        halo_db_util.enable_tbl_constraints('GOM_PROCESS_MASTER', false);
        halo_db_util.enable_tbl_constraints('MPD_MESSAGE', false);
        halo_db_util.enable_tbl_constraints('MPD_MESSAGE_DELETE_LOG', false);
        halo_db_util.enable_tbl_constraints('MPD_MESSAGE_RESULT', false);
        halo_db_util.enable_tbl_constraints('MPD_MESSAGE_RESULT_DELETE_LOG', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE_DELETE_LOG', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE_BATCH', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE_BATCH_DELETE_LOG', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE_DEVID', false);
        halo_db_util.enable_tbl_constraints('MPD_DEVICE_DEVID_DELETE_LOG', false);
        halo_db_util.enable_tbl_constraints('MPD_PI_LINK_DEVICE', false);
        halo_db_util.enable_tbl_constraints('MPD_PI_LINK_DEVICE_DELETE_LOG', false);

      -- Enable Triggers
        log_info('DELETE_DEVICES', 'Enabling Triggers...');
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE');
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE_DELETE_LOG');
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE_RESULT');
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE_RESULT_DELETE_LOG');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE_DELETE_LOG');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE_BATCH');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE_BATCH_DELETE_LOG');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE_DEVID');
        halo_db_util.enable_tbl_triggers('MPD_DEVICE_DEVID_DELETE_LOG');
        halo_db_util.enable_tbl_triggers('MPD_PI_LINK_DEVICE');
        halo_db_util.enable_tbl_triggers('MPD_PI_LINK_DEVICE_DELETE_LOG');

      -- MPD_PI_LINK_DEVICE, MPD_PI_LINK_DEVICE_DELETE_LOG
    end delete_devices;

    procedure delete_redundant_msgs is
        v_count number;
    begin
        log_debug('DELETE_REDUNDANT_MSGS', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE');
        halo_db_util.disable_tbl_triggers('MPD_MESSAGE_RESULT');

      -- **** PRODUCTS ****

      -- Delete Product result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Products (1/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PRD'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp mp
                        where
                            mp.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Products (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Product result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Products (2/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PRD'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp mp
                        where
                            mp.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Products (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** LICENSES ****

      -- Delete License result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Licenses (1/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'LIC'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp_license l
                        where
                            l.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Licenses (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete License result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Licenses (2/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'LIC'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp_license l
                        where
                            l.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Licenses (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** SUBSTANCES ****

      -- Delete Substance result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Substances (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SUB'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_substance s
                        where
                            s.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Substances (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Substance result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Substances (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SUB'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_substance s
                        where
                            s.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Substances (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** PRODUCT GROUPS ****

      -- Delete Product Groups result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Groups (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PGR'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp_group g
                        where
                            g.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Groups (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Product Groups result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Groups (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PGR'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_mp_group g
                        where
                            g.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Groups (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** PRODUCT - LICENSE links ****

      -- Delete Product to License result messages (based on Product HALO_CODEs in Comments)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Medicinal Products...'
        );
        delete from mpd_message_result tgt
        where
                tgt.entity_type_code = 'MPLIC'
            and exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'MPLIC'
                    and r.result_status = 'PASS'
                    and not exists (
                        select
                            1
                        from
                            mpd_mp mp
                        where
                            mp.halo_code = regexp_substr(r.result_text, 'PRD\d+')
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Medicinal Products...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Product to License result messages (based on License HALO_CODEs in Comments)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Licenses...'
        );
        delete from mpd_message_result tgt
        where
                tgt.entity_type_code = 'MPLIC'
            and exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'MPLIC'
                    and r.result_status = 'PASS'
                    and not exists (
                        select
                            1
                        from
                            mpd_mp_license l
                        where
                            l.halo_code = regexp_substr(r.result_text, 'LIC\d+')
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Product Licenses...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** ATCs ****

      -- Delete ATCs result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted ATCs (1/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ATC'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_atc a
                        where
                            a.atc_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted ATCs (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete ATCs result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted ATCs (2/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ATC'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_atc a
                        where
                            a.atc_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted ATCs (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** ORGANISATIONS ****

      -- Delete ORGANISATION result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Organisations (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Organisations (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete ORGANISATION result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Organisations (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ORG'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Organisations (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** ADMIN ROUTEs ****

      -- Delete ADMIN ROUTE result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Admin Routes (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ADM'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_admin_route ar
                        where
                            ar.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Admin Routes (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete ADMIN ROUTE result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Admin Routes (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'ADM'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_admin_route ar
                        where
                            ar.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Admin Routes (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** PHARM FORMs ****

      -- Delete PHARM FORM result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Pharm Forms (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PHF'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_pharm_form pf
                        where
                            pf.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Pharm Forms (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete PHARM FORM result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Pharm Forms (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'PHF'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_pharm_form pf
                        where
                            pf.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Pharm Forms (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** SCIENTIFIC INGREDIENT GROUPs ****

      -- Delete SCIENTIFIC INGREDIENT GROUP result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Scientific Ingredient Groups (1/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SIG'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_sci_ing_grp g
                        where
                            g.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Scientific Ingredient Groups (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete SCIENTIFIC INGREDIENT GROUP result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Scientific Ingredient Groups (2/2)...'
        );
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SIG'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_sci_ing_grp g
                        where
                            g.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Scientific Ingredient Groups (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** SOURCEs ****

      -- Delete SOURCE result messages (based on HALO_CODE_OUT)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Sources (1/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SRC'
                    and r.halo_code_out is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                            s.halo_code = r.halo_code_out
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Sources (1/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete SOURCE result messages (based on HALO_CODE_IN)
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Sources (2/2)...');
        delete from mpd_message_result tgt
        where
            exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_result_id = r.mpd_message_result_id
                    and r.entity_type_code = 'SRC'
                    and r.halo_code_in is not null
                    and not exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                            s.halo_code = r.halo_code_in
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT records which refer to deleted Sources (2/2)...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Warnings with there is no PASS, FAIL or ERROR
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE_RESULT WARNing records where there is no corresponding PASS, FAIL or ERROR result...'
        );
        delete from mpd_message_result tgt
        where
            tgt.result_status in ( 'WARN' )
            and tgt.entity_type_code is not null
            and tgt.sender_local_code is not null
            and not exists (
                select
                    1
                from
                    mpd_message_result r
                where
                        tgt.mpd_message_id = r.mpd_message_id
                    and tgt.entity_type_code = r.entity_type_code
                    and tgt.sender_local_code = r.sender_local_code
                    and r.result_status in ( 'PASS', 'FAIL', 'ERROR' )
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE_RESULT WARNing records where there is no corresponding PASS, FAIL or ERROR result...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Messages without any child RESULTs
        log_debug('DELETE_REDUNDANT_MSGS', 'Deleting redundant MPD_MESSAGE records which do not have any records under MPD_MESSAGE_RESULT...'
        );
        delete from mpd_message tgt
        where
            not exists (
                select
                    1
                from
                    mpd_message_result r
                where
                    tgt.mpd_message_id = r.mpd_message_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_REDUNDANT_MSGS',
                 'Deleting redundant MPD_MESSAGE records which do not have any records under MPD_MESSAGE_RESULT...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Enable Triggers
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE');
        halo_db_util.enable_tbl_triggers('MPD_MESSAGE_RESULT');
        log_debug('DELETE_REDUNDANT_MSGS', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_REDUNDANT_MSGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end delete_redundant_msgs;

    procedure count_tbl_recs (
        p_tablename in varchar2
    ) is
        v_count  number;
        v_result varchar2(2000 char);
    begin
      --v_count := HALO_DB_UTIL.EXEC_NO_ERR_F (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'COUNT_TBL_RECS', p_Cmd => 'SELECT COUNT(1) FROM ' || p_Tablename || ';');
        begin
            execute immediate ( 'SELECT COUNT(1) FROM ' || p_tablename )
            into v_count;
        exception
            when others then
                null;
        end;

        v_result := halo_db_util.format_number(v_count)
                    || ' records in table '
                    || p_tablename;
        log_info('COUNT_TBL_RECS', v_result);
    end count_tbl_recs;

    procedure count_all_recs is
    begin
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                t.table_name like 'MPD_%'
            order by
                1
        ) loop
            count_tbl_recs(p_tablename => c_tbl.table_name);
        end loop;

        count_tbl_recs(p_tablename => 'GOM_PROCESS_MASTER');
        count_tbl_recs(p_tablename => 'GOM_ORGENTITIES');
    end count_all_recs;

    procedure delete_all (
        p_source_slc in varchar2
    ) is
    begin
        log_debug('DELETE_ALL', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- Specify SENDER_LOCAL_CODE of Source to be migrated
        if k_delete_medicines then
            delete_medicines(p_source_slc => p_source_slc);
        end if;
        if k_delete_devices then
            delete_devices(p_source_slc => p_source_slc);
        end if;

      -- Delete unlinked records in PI/SP
        delete_pi(p_source_slc => p_source_slc);
        delete_sp(p_source_slc => p_source_slc);

      -- Delete redundant messages - those for the entities now deleted
        delete_redundant_msgs;

      -- Count after
        count_all_recs;

      -- Align sequences
      --MPD_MIGRATION.ALIGN_SEQS;
      -- N.B. CANNOT and MUST NOT do this from HALO because we cant see all of the data

      -- ************************** FINALIZE: Reenable Constraints and Triggers **************************

      -- Reenable all Constraints
        enable_all_constraints;
        enable_all_triggers;
        log_debug('DELETE_ALL', 'END');
    end delete_all;

    procedure share_misspellings is
    begin
        log_debug('SHARE_MISSPELLINGS', 'BEGIN');

      -- Copy PI misspellings to Substance misspellings
        insert into mpd_substance_name_misspelling tgt (
            mpd_substance_name_misspelling_id,
            mpd_st_source_id,
            standard_name,
            misspelling_name,
            owner_org_id,
            created_date,
            created_by,
            nullified_date,
            nullified_by,
            sender_local_code,
            last_modified_date
        )
            select
                seq_mpd_substance_name_misspelling_pk.nextval,
                mpd_st_source_id,
                standard_name,
                misspelling_name,
                owner_org_id,
                created_date,
                created_by,
                nullified_date,
                nullified_by,
                sender_local_code,
                current_timestamp
            from
                mpd_pi_misspelling d
            where
                not exists (
         -- Not already in MPD_SUBSTANCE_NAME_MISSPELLING
                    select
                        1
                    from
                        mpd_substance_name_misspelling s
                    where
                        d.standard_name = s.standard_name
                )
                    and exists (
         -- The target exists also a Substance Name (otherwise theres no point)
                    select
                        1
                    from
                        mpd_substance_name sn
                    where
                        d.standard_name = sn.substance_name
                );

        commit;

      -- Copy Substance misspellings to PI misspellings
        insert into mpd_pi_misspelling tgt (
            mpd_pi_misspelling_id,
            mpd_st_source_id,
            standard_name,
            misspelling_name,
            owner_org_id,
            created_date,
            created_by,
            nullified_date,
            nullified_by,
            sender_local_code,
            last_modified_date
        )
            select
                seq_mpd_pi_misspelling_pk.nextval,
                mpd_st_source_id,
                standard_name,
                misspelling_name,
                owner_org_id,
                created_date,
                created_by,
                nullified_date,
                nullified_by,
                sender_local_code,
                current_timestamp
            from
                mpd_substance_name_misspelling d
            where
                not exists (
         -- Not already in MPD_PI_MISSPELLING
                    select
                        1
                    from
                        mpd_pi_misspelling s
                    where
                        d.standard_name = s.standard_name
                )
                    and exists (
         -- The target exists also a Product Name Variation in the PI (otherwise theres no point)
                    select
                        1
                    from
                        mpd_pi pi
                    where
                        d.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation)
                );

        commit;
        log_debug('SHARE_MISSPELLINGS', 'END');
    end share_misspellings;

   -- ##################################################### EVENTS #####################################################

   -- **************************************************** MEDICINAL PRODUCT ****************************************************

   -- Call this when a new product has been created in MPD_MP
    procedure product_created (
        p_product_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_created(p_product_id);
        end if;
    end product_created;

   -- Wrapper
    procedure product_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_mp_id number;
    begin
        v_mp_id := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_created(p_product_id => v_mp_id);
    end product_created;

    procedure product_updated (
        p_product_id in number
    ) is
    begin
      -- For now just nullify and recreate
        if k_call_pi_sp then
            mpd_pi_sp.product_updated(p_product_id);
        end if;
    end product_updated;   

   -- Wrapper
    procedure product_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_mp_id number;
    begin
        v_mp_id := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_updated(p_product_id => v_mp_id);
    end product_updated; 

   -- Call this when a Product was Nullified or Replaced (superseded)
    procedure product_nullified (
        p_product_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_nullified(p_product_id);
        end if;
    end product_nullified;

   -- Wrapper
    procedure product_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_mp_id number;
    begin
        v_mp_id := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_nullified(p_product_id => v_mp_id);
    end product_nullified;

    procedure product_denullified (
        p_product_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_denullified(p_product_id);
        end if;
    end product_denullified;

   -- Wrapper
    procedure product_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_mp_id number;
    begin
        v_mp_id := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_denullified(p_product_id => v_mp_id);
    end product_denullified; 

   -- *************************************************** DEVICES ***************************************************

   -- Call this when a new DEVICE Product has been created in MPD_MP
    procedure device_created (
        p_device_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.device_created(p_device_id);
        end if;
    end device_created;

   -- Wrapper
    procedure device_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_device_id number;
    begin
        v_device_id := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_created(p_device_id => v_device_id);
    end device_created; 

   -- Call this when a new DEVICE Product has been created in MPD_MP
    procedure device_updated (
        p_device_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.device_updated(p_device_id);
        end if;
    end device_updated;

   -- Wrapper
    procedure device_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_device_id number;
    begin
        v_device_id := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_updated(p_device_id => v_device_id);
    end device_updated; 

   -- Call this when a new DEVICE Product has been created in MPD_MP
    procedure device_nullified (
        p_device_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.device_nullified(p_device_id);
        end if;
    end device_nullified;

   -- Wrapper
    procedure device_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_device_id number;
    begin
        v_device_id := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_nullified(p_device_id => v_device_id);
    end device_nullified;

    procedure device_denullified (
        p_device_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.device_denullified(p_device_id);
        end if;
    end device_denullified;

   -- Wrapper
    procedure device_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_device_id number;
    begin
        v_device_id := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_denullified(p_device_id => v_device_id);
    end device_denullified; 

   -- *************************************************** MEDICINAL PRODUCT - DEVICE COMBINATIONS ***************************************************

    procedure product_device_comb_created (
        p_product_id in number,
        p_device_id  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_device_comb_created(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
        end if;
    end product_device_comb_created;

    procedure product_device_comb_created (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_device_comb_created(
                p_product_master_id => p_product_master_id,
                p_product_revision  => p_product_revision,
                p_device_master_id  => p_device_master_id,
                p_device_revision   => p_device_revision
            );

        end if;
    end product_device_comb_created;

    procedure product_device_comb_updated (
        p_product_id in number,
        p_device_id  in number
    ) is
    begin
        if k_call_pi_sp then
         -- TODO:  For now call CREATED only
            mpd_pi_sp.product_device_comb_created(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
        end if;
    end;

    procedure product_device_comb_updated (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_device_comb_updated(
                p_product_master_id => p_product_master_id,
                p_product_revision  => p_product_revision,
                p_device_master_id  => p_device_master_id,
                p_device_revision   => p_device_revision
            );

        end if;
    end product_device_comb_updated;

    procedure product_device_comb_nullified (
        p_product_id in number,
        p_device_id  in number
    ) is
    begin
        if k_call_pi_sp then
         -- TODO:  For now call CREATED only
            mpd_pi_sp.product_device_comb_created(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
        end if;
    end;

    procedure product_device_comb_nullified (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_device_comb_nullified(
                p_product_master_id => p_product_master_id,
                p_product_revision  => p_product_revision,
                p_device_master_id  => p_device_master_id,
                p_device_revision   => p_device_revision
            );

        end if;
    end product_device_comb_nullified;

   -- *************************************************** CLONE MP ***************************************************

    function clone_mp (
        p_product_id    in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is

        v_old_master_id number := null;
        v_old_revision  number := null;
        v_new_master_id number := p_new_master_id;
        v_new_revision  number := p_new_revision;
        v_new_mp_pk     number := null;
    begin
        log_debug('CLONE_MP', 'BEGIN p_Product_ID='
                              || p_product_id
                              || ', p_New_Master_ID='
                              || p_new_master_id
                              || ', p_New_Revision='
                              || p_new_revision);
      -- Roll back to the very beginning if it fails
        savepoint pre_clone_mp;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_MP',
                  'Finding old Master+Revision for Product_ID=' || to_char(p_product_id));
        select
            master_id,
            revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_mp p
        where
            p.mpd_mp_id = p_product_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_MP',
                  'Checking for existing new target Master+Revision for Product_ID='
                  || to_char(p_product_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_new_mp_pk := mpd_lookups.get_mp_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_new_mp_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'Product record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone Product!');
        end if;

      -- Create new MP
        v_new_mp_pk := seq_mpd_mp_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_MP',
                      'Creating new Revision for target Master for Product_ID='
                      || to_char(p_product_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_MP',
                      'Creating new Revision for target Master for Product_ID='
                      || to_char(p_product_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- MPD_MP_GROUP - Clone references

      -- The MP Revision is not present in the link table for Group membership - so NOTHING TO DO HERE 
      --SELECT G.MPD_MP_GROUP_ID, G.HALO_CODE, G.GROUP_NAME, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME, X.*
      --FROM   GOM_PROCESS_MASTER_LINKED_RECORDS X
      --JOIN   MPD_MP_GROUP G ON X.MASTER_ID = G.MASTER_ID AND X.REVISION = G.REVISION
      --JOIN   MPD_MP MP ON X.LINKED_MASTER_ID = MP.MASTER_ID 
      --WHERE  X.REASON = 'PBG:MP'   -- k_GPM_LR_REASON_PBG_TO_MP

      -- MPD_MP_LICENSE - Clone references

      -- The MP Revision *IS* present in the link table - so we need to copy
      -- Product = MASTER_ID + REVISION
      -- License = LINKED_MASTER_ID
        merge into gom_process_master_linked_records tgt
        using (
            select --L.MASTER_ID, L.REVISION, L.AUTH_NUM, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME,
                --X.ID, X.MASTER_ID, X.REVISION,
                v_new_master_id master_id,
                v_new_revision  revision,
                x.linked_master_id,
                x.link_type_id,
                x.reason
            from
                gom_process_master_linked_records x
         --JOIN   MPD_MP MP ON X.MASTER_ID = MP.MASTER_ID AND X.REVISION = MP.REVISION
         --JOIN   MPD_MP_LICENSE L ON X.LINKED_MASTER_ID = L.MASTER_ID
            where
                    x.master_id = v_old_master_id
                and x.revision = v_old_revision
                and x.reason = master.k_gpm_lr_reason_mp_to_license
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.linked_master_id = tgt.linked_master_id ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.link_type_id,
            tgt.reason )
        values
            ( gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.revision,
              src.linked_master_id,
              src.link_type_id,
              src.reason );

      -- Create new MP
        insert into mpd_mp tgt (
            tgt.mpd_mp_id,
            tgt.mpd_st_mfl_id,
            tgt.master_id,
            tgt.revision,
            tgt.product_type_id,
            tgt.auth_type_id,
            tgt.mpd_st_source_id,
            tgt.sender_local_code,
            tgt.info_date,
            tgt.product_code,
            tgt.invented_name_part,
            tgt.scientific_name_part,
            tgt.strength_part,
            tgt.pharm_form_part,
            tgt.formulation_part,
            tgt.intended_use_part,
            tgt.target_pop_part,
            tgt.container_pack_part,
            tgt.device_part,
            tgt.trademark_name_part,
            tgt.time_period_part,
            tgt.flavour_part,
            tgt.delimiter_part,
            tgt.product_other_name,
            tgt.product_short_name,
            tgt.product_generic_name,
            tgt.orphan_designation_flag,
            tgt.orphan_indication_type,
            tgt.orphan_procedure_num,
            tgt.orphan_auth_status,
            tgt.orphan_auth_date,
            tgt.orphan_designation_num,
            tgt.comment_product,
            tgt.additional_monitoring,
            tgt.special_measures,
            tgt.paediatric_use_flag,
            tgt.halo_code_mfl,
            tgt.mah_org_id,
            tgt.effective_date,
            tgt.product_company_name,
            tgt.country_iso2_code,
            tgt.withdrawn_date,
            tgt.jurisdiction,
            tgt.language_code,
            tgt.suppress_coding_flag
        )
            select
                v_new_mp_pk     mpd_mp_id,
                src.mpd_st_mfl_id,
                v_new_master_id master_id,   -- MASTER_ID
                v_new_revision  revision,   -- REVISION
                src.product_type_id,
                src.auth_type_id,
                src.mpd_st_source_id,
                src.sender_local_code,
                src.info_date,
                src.product_code,
                src.invented_name_part,
                src.scientific_name_part,
                src.strength_part,
                src.pharm_form_part,
                src.formulation_part,
                src.intended_use_part,
                src.target_pop_part,
                src.container_pack_part,
                src.device_part,
                src.trademark_name_part,
                src.time_period_part,
                src.flavour_part,
                src.delimiter_part,
                src.product_other_name,
                src.product_short_name,
                src.product_generic_name,
                src.orphan_designation_flag,
                src.orphan_indication_type,
                src.orphan_procedure_num,
                src.orphan_auth_status,
                src.orphan_auth_date,
                src.orphan_designation_num,
                src.comment_product,
                src.additional_monitoring,
                src.special_measures,
                src.paediatric_use_flag,
                src.halo_code_mfl,
                src.mah_org_id,
                src.effective_date,
                src.product_company_name,
                src.country_iso2_code,
                src.withdrawn_date,
                src.jurisdiction,
                src.language_code,
                src.suppress_coding_flag
            from
                mpd_mp src
            where
                mpd_mp_id = p_product_id;

      -- MP IDs
        insert into mpd_mp_mpid tgt (
            tgt.mpd_mp_mpid_id,
            tgt.mpd_mp_id,
            tgt.mpd_st_source_id,
            tgt.public_mpid,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_mpid_pk.nextval mpd_mp_mpid_id,
                v_new_mp_pk                mpd_mp_id,
                src.mpd_st_source_id       mpd_st_source_id,
                src.public_mpid            public_mpid,
                src.mpd_mp_mpid_id         sender_local_code
            from
                mpd_mp_mpid src
            where
                mpd_mp_id = p_product_id;

      -- MP Prev Dev Prds
        insert into mpd_mp_prev_dev_prd tgt (
            tgt.mpd_mp_prev_dev_prd_id,
            tgt.mpd_mp_id,
            tgt.mpd_st_source_id,
            tgt.other_mpdid,
            tgt.other_mpdid_type,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_prev_dev_prd_pk.nextval mpd_mp_prev_dev_prd_id,
                v_new_mp_pk                        mpd_mp_id,
                src.mpd_st_source_id               mpd_st_source_id,
                src.other_mpdid                    other_mpdid,
                src.other_mpdid_type               other_mpdid_type,
                src.mpd_mp_prev_dev_prd_id         sender_local_code
            from
                mpd_mp_prev_dev_prd src
            where
                mpd_mp_id = p_product_id;

      -- MP Indications
        insert into mpd_mp_ind tgt (
            tgt.mpd_mp_ind_id,
            tgt.mpd_mp_id,
            tgt.meddra_version,
            tgt.meddra_level,
            tgt.meddra_code,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_ind_pk.nextval mpd_mp_ind_id,
                v_new_mp_pk               mpd_mp_id,
                src.meddra_version        meddra_version,
                src.meddra_level          meddra_level,
                src.meddra_code           meddra_code,
                src.mpd_mp_ind_id         sender_local_code
            from
                mpd_mp_ind src
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_ATC
        insert into mpd_mp_atc tgt (
            tgt.mpd_mp_atc_id,
            tgt.mpd_mp_id,
            tgt.mpd_st_atc_id,
            tgt.atc_code,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_atc_pk.nextval mpd_mp_atc_id,
                v_new_mp_pk               mpd_mp_id,
                src.mpd_st_atc_id         mpd_st_atc_id,
                src.atc_code              atc_code,
                src.mpd_mp_atc_id         sender_local_code
            from
                mpd_mp_atc src
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_PACKAGE
        insert into mpd_mp_package tgt (
            tgt.mpd_mp_package_id,
            tgt.mpd_mp_id,
            tgt.package_description,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_package_pk.nextval mpd_mp_package_id,
                v_new_mp_pk                   mpd_mp_id,
                src.package_description       package_description,
                src.mpd_mp_package_id         sender_local_code
            from
                mpd_mp_package src
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_NAME 
        insert into mpd_mp_name tgt (
            tgt.mpd_mp_name_id,
            tgt.mpd_mp_id,
            tgt.mpd_st_source_id,
            tgt.name_variation,
            tgt.language_code,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_name_pk.nextval mpd_mp_name_id,
                v_new_mp_pk                mpd_mp_id,
                src.mpd_st_source_id       mpd_st_source_id,
                src.name_variation         name_variation,
                src.language_code          language_code,
                src.mpd_mp_name_id         sender_local_code
            from
                mpd_mp_name src
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_PP 
        insert into mpd_mp_pp tgt (
            tgt.mpd_mp_pp_id,
            tgt.mpd_mp_id,
            tgt.mpd_st_pharm_form_id,   -- HLP-5927: VC
         --TGT.HALO_CODE,   -- HLP-5927: VC
            tgt.halo_code_pharm_form,
            tgt.unit_of_presentation,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_pp_pk.nextval mpd_mp_pp_id,
                v_new_mp_pk              mpd_mp_id,
                src.mpd_st_pharm_form_id mpd_st_pharm_form_id,   -- HLP-5927: VC
         --SRC.HALO_CODE              HALO_CODE,  --  HLP-5927: VC
                src.halo_code_pharm_form halo_code_pharm_form,
                src.unit_of_presentation unit_of_presentation,
                src.mpd_mp_pp_id         sender_local_code
            from
                mpd_mp_pp src
            where
                mpd_mp_id = p_product_id;

      -- 2nd level:  From here on, they need careful lookups of the new parent PP ID

      -- MPD_MP_PP_PHPID 
        insert into mpd_mp_pp_phpid tgt (
            tgt.mpd_mp_pp_phpid_id,
            tgt.mpd_mp_pp_id,
            tgt.mpd_st_source_id,
            tgt.public_phpid,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_pp_phpid_pk.nextval mpd_mp_pp_phpid_id,
                (
            -- Get the new PP ID
                    select
                        lk.mpd_mp_pp_id
                    from
                        mpd_mp_pp lk
                    where
                            lk.mpd_mp_id = v_new_mp_pk
                        and lk.sender_local_code = pp.mpd_mp_pp_id  -- New SLC = Old PP ID
                )                              mpd_mp_pp_id,
                src.mpd_st_source_id           mpd_st_source_id,
                src.public_phpid               public_phpid,
                src.mpd_mp_pp_phpid_id         sender_local_code
            from
                     mpd_mp_pp_phpid src
                join mpd_mp_pp pp on src.mpd_mp_pp_id = pp.mpd_mp_pp_id
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_PP_ROA 
        insert into mpd_mp_pp_roa tgt (
            tgt.mpd_mp_pp_roa_id,
            tgt.mpd_mp_pp_id,
            tgt.mpd_st_admin_route_id,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_pp_roa_pk.nextval mpd_mp_pp_roa_id,
                (
            -- Get the new PP ID
                    select
                        lk.mpd_mp_pp_id
                    from
                        mpd_mp_pp lk
                    where
                            lk.mpd_mp_id = v_new_mp_pk
                        and lk.sender_local_code = pp.mpd_mp_pp_id  -- New SLC = Old PP ID
                )                            mpd_mp_pp_id,
                src.mpd_st_admin_route_id    mpd_st_admin_route_id,
                src.mpd_mp_pp_roa_id         sender_local_code
            from
                     mpd_mp_pp_roa src
                join mpd_mp_pp pp on src.mpd_mp_pp_id = pp.mpd_mp_pp_id
            where
                mpd_mp_id = p_product_id;

      -- MPD_MP_PP_ING 
        insert into mpd_mp_pp_ing tgt (
            tgt.mpd_mp_pp_ing_id,
            tgt.mpd_mp_pp_id,
            tgt.mpd_substance_id,
            tgt.halo_code_substance,
            tgt.ingredient_role_id,
            tgt.low_amount_numer_value,
            tgt.low_amount_numer_prefix_id,
            tgt.low_amount_numer_unit_id,
            tgt.low_amount_denom_value,
            tgt.low_amount_denom_prefix_id,
            tgt.low_amount_denom_unit_id,
            tgt.high_amount_numer_value,
            tgt.high_amount_numer_prefix_id,
            tgt.high_amount_numer_unit_id,
            tgt.high_amount_denom_value,
            tgt.high_amount_denom_prefix_id,
            tgt.high_amount_denom_unit_id,
            tgt.sender_local_code
        )
            select
                seq_mpd_mp_pp_ing_pk.nextval    mpd_mp_pp_roa_id,
                (
            -- Get the new PP ID
                    select
                        lk.mpd_mp_pp_id
                    from
                        mpd_mp_pp lk
                    where
                            lk.mpd_mp_id = v_new_mp_pk
                        and lk.sender_local_code = pp.mpd_mp_pp_id  -- New SLC = Old PP ID
                )                               mpd_mp_pp_id,
                src.mpd_substance_id            mpd_substance_id,
                src.halo_code_substance         halo_code_substance,
                src.ingredient_role_id          ingredient_role_id,
                src.low_amount_numer_value      low_amount_numer_value,
                src.low_amount_numer_prefix_id  low_amount_numer_prefix_id,
                src.low_amount_numer_unit_id    low_amount_numer_unit_id,
                src.low_amount_denom_value      low_amount_denom_value,
                src.low_amount_denom_prefix_id  low_amount_denom_prefix_id,
                src.low_amount_denom_unit_id    low_amount_denom_unit_id,
                src.high_amount_numer_value     high_amount_numer_value,
                src.high_amount_numer_prefix_id high_amount_numer_prefix_id,
                src.high_amount_numer_unit_id   high_amount_numer_unit_id,
                src.high_amount_denom_value     high_amount_denom_value,
                src.high_amount_denom_prefix_id high_amount_denom_prefix_id,
                src.high_amount_denom_unit_id   high_amount_denom_unit_id,
                src.mpd_mp_pp_ing_id            sender_local_code
            from
                     mpd_mp_pp_ing src
                join mpd_mp_pp pp on src.mpd_mp_pp_id = pp.mpd_mp_pp_id
            where
                mpd_mp_id = p_product_id;

      -- Notify MP updated - NO, this should happen upon completion of the workflow!
      --PRODUCT_UPDATED (v_new_mp_pk);
        return v_new_mp_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_mp;
            log_error('CLONE_MP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_mp;

   -- Wrapper to Clone based on Master_ID + Revision
    function clone_mp (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_mp(
            mpd_lookups.get_mp_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_mp;

   -- *************************************************** CLONE DEVICE ***************************************************

    function clone_device (
        p_device_id     in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is

        v_old_master_id number := null;
        v_old_revision  number := null;
        v_new_master_id number := p_new_master_id;
        v_new_revision  number := p_new_revision;
        v_new_device_pk number := null;
    begin
        log_debug('CLONE_DEVICE', 'BEGIN p_Device_ID='
                                  || p_device_id
                                  || ', p_New_Master_ID='
                                  || p_new_master_id
                                  || ', p_New_Revision='
                                  || p_new_revision);

      -- Roll back to the very beginning if it fails
        savepoint pre_clone_device;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_DEVICE',
                  'Finding old Master+Revision for Device_ID=' || to_char(p_device_id));
        select
            d.master_id,
            d.revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_device d
        where
            d.mpd_device_id = p_device_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_DEVICE',
                  'Checking for existing new target Master+Revision for Device_ID='
                  || to_char(p_device_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_new_device_pk := mpd_lookups.get_device_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_new_device_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'Device record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone Device!');
        end if;

      -- Create new Device
        v_new_device_pk := seq_mpd_device_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_DEVICE',
                      'Creating new Revision for target Master for Device_ID='
                      || to_char(p_device_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_DEVICE',
                      'Creating new Revision for target Master for Device_ID='
                      || to_char(p_device_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- MPD_MP_GROUP - Clone references - NA for Device (yet!)

      -- The MP Revision is not present in the link table for Group membership - so NOTHING TO DO HERE 
      --SELECT G.MPD_MP_GROUP_ID, G.HALO_CODE, G.GROUP_NAME, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME, X.*
      --FROM   GOM_PROCESS_MASTER_LINKED_RECORDS X
      --JOIN   MPD_MP_GROUP G ON X.MASTER_ID = G.MASTER_ID AND X.REVISION = G.REVISION
      --JOIN   MPD_MP MP ON X.LINKED_MASTER_ID = MP.MASTER_ID 
      --WHERE  X.REASON = 'PBG:MP'

      -- MPD_MP_LICENSE - Clone references

      -- The Device Product Revision *IS* present in the link table - so we need to copy
      -- Product = MASTER_ID + REVISION
      -- License = LINKED_MASTER_ID
        merge into gom_process_master_linked_records tgt
        using (
            select --L.MASTER_ID, L.REVISION, L.AUTH_NUM, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME,
                --X.ID, X.MASTER_ID, X.REVISION,
                v_new_master_id master_id,
                v_new_revision  revision,
                x.linked_master_id,
                x.link_type_id,
                x.reason
            from
                gom_process_master_linked_records x
         --JOIN   MPD_DEVICE D ON X.MASTER_ID = MP.MASTER_ID AND X.REVISION = MP.REVISION
         --JOIN   MPD_MP_LICENSE L ON X.LINKED_MASTER_ID = L.MASTER_ID
            where
                    x.master_id = v_old_master_id
                and x.revision = v_old_revision
                and x.reason = master.k_gpm_lr_reason_dev_to_license  --'DEV:LIC'
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.linked_master_id = tgt.linked_master_id ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.link_type_id,
            tgt.reason )
        values
            ( gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.revision,
              src.linked_master_id,
              src.link_type_id,
              src.reason );

         
      -- MPD_DEVICE 
        log_debug('CLONE_DEVICE',
                  'Cloning MPD_DEVICE new revision for Device_ID='
                  || to_char(p_device_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_new_device_pk='
                  || to_char(v_new_device_pk));

        insert into mpd_device tgt (
            tgt.mpd_device_id,
            tgt.master_id,
            tgt.revision,
            tgt.sender_local_code,
            tgt.active_flag,
            tgt.auth_type_id,
            tgt.availability,
            tgt.comment_device,
            tgt.custom_made_flag,
            tgt.date_returned_to_mfr,
            tgt.device_identifier,
            tgt.device_risk_classification_id,
            tgt.device_sub_type_code,
            tgt.device_sub_type_desc,
            tgt.device_sub_type_id,
            tgt.device_type_code,
            tgt.device_type_desc,
            tgt.device_type_id,
            tgt.dev_usage_count,
            tgt.implantable_flag,
            tgt.listing_num,
            tgt.mah_org_id,
            tgt.measuring_flag,
            tgt.model_num,
            tgt.mpd_pi_id,
            tgt.mpd_st_source_id,
            tgt.product_type_id,
            tgt.quantity_per_pkg,
            tgt.registration_status_id,
            tgt.sterilisation_method,
            tgt.sterilisation_req_flag,
            tgt.sterility_indicator_flag,
            tgt.trademark_name,
            tgt.udi
        )
            select
                v_new_device_pk   mpd_device_id,
                v_new_master_id   master_id,
                v_new_revision    revision,
                src.mpd_device_id sender_local_code,   -- Need old Device reference
                src.active_flag,
                src.auth_type_id,
                src.availability,
                src.comment_device,
                src.custom_made_flag,
                src.date_returned_to_mfr,
                src.device_identifier,
                src.device_risk_classification_id,
                src.device_sub_type_code,
                src.device_sub_type_desc,
                src.device_sub_type_id,
                src.device_type_code,
                src.device_type_desc,
                src.device_type_id,
                src.dev_usage_count,
                src.implantable_flag,
                src.listing_num,
                src.mah_org_id,
                src.measuring_flag,
                src.model_num,
                src.mpd_pi_id,
                src.mpd_st_source_id,
                src.product_type_id,
                src.quantity_per_pkg,
                src.registration_status_id,
                src.sterilisation_method,
                src.sterilisation_req_flag,
                src.sterility_indicator_flag,
                src.trademark_name,
                src.udi
            from
                mpd_device src
            where
                ( ( src.master_id = v_old_master_id )
                  and ( src.revision = v_old_revision ) );

      -- MPD_DEVICE_BATCH
        log_debug('CLONE_DEVICE',
                  'Cloning MPD_DEVICE_BATCH new revision for Device_ID='
                  || to_char(p_device_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_new_device_pk='
                  || to_char(v_new_device_pk));

        insert into mpd_device_batch tgt (
            tgt.mpd_device_batch_id,
            tgt.mpd_device_id,
            tgt.batch_num,
            tgt.expiration_date,
            tgt.sender_local_code
        )
            select
                seq_mpd_device_batch_pk.nextval mpd_device_batch_id,
                v_new_device_pk                 mpd_device_id,
                src.batch_num                   batch_num,
                src.expiration_date             expiration_date,
                src.mpd_device_batch_id         sender_local_code   -- Need old Device Batch reference
            from
                     mpd_device_batch src
                join mpd_device dev on src.mpd_device_id = dev.mpd_device_id
            where
                ( ( dev.master_id = v_old_master_id )
                  and ( dev.revision = v_old_revision ) );         

      -- MPD_DEVICE_DEVID 
        log_debug('CLONE_DEVICE',
                  'Cloning MPD_DEVICE_DEVID new revision for Device_ID='
                  || to_char(p_device_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_new_device_pk='
                  || to_char(v_new_device_pk));

        insert into mpd_device_devid tgt (
            tgt.mpd_device_devid_id,
            tgt.mpd_device_id,
            tgt.mpd_st_source_id,
            tgt.device_nomenclature_code_system,
            tgt.device_nomenclature_value,
            tgt.sender_local_code
        )
            select
                seq_mpd_device_devid_pk.nextval     mpd_device_devid_id,
                v_new_device_pk                     mpd_device_id,
                src.mpd_st_source_id                mpd_st_source_id,
                src.device_nomenclature_code_system device_nomenclature_code_system,
                src.device_nomenclature_value       device_nomenclature_value,
                src.mpd_device_devid_id             sender_local_code
            from
                     mpd_device_devid src
                join mpd_device dev on src.mpd_device_id = dev.mpd_device_id
            where
                ( ( dev.master_id = v_old_master_id )
                  and ( dev.revision = v_old_revision ) );

      -- Notify Device updated - NO, this should happen upon completion of the workflow!
      --DEVICE_UPDATED (v_new_device_pk);
        return v_new_device_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_device;
            log_error('CLONE_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_device;

   -- Wrapper to Clone based on Master_ID + Revision
    function clone_device (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_device(
            mpd_lookups.get_device_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_device;

   -- *************************************************** CLONE LICENSE ***************************************************

    function clone_license (
        p_license_id    in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is

        v_old_master_id  number := null;
        v_old_revision   number := null;
        v_new_master_id  number := p_new_master_id;
        v_new_revision   number := p_new_revision;
        v_new_license_pk number := null;
    begin
        log_debug('CLONE_LICENSE', 'BEGIN p_License_ID='
                                   || p_license_id
                                   || ', p_New_Master_ID='
                                   || p_new_master_id
                                   || ', p_New_Revision='
                                   || p_new_revision);

      -- Roll back to the very beginning if it fails
        savepoint pre_clone_license;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_LICENSE',
                  'Finding old Master+Revision for License_ID=' || to_char(p_license_id));
        select
            d.master_id,
            d.revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_mp_license d
        where
            d.mpd_mp_license_id = p_license_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_LICENSE',
                  'Checking for existing new target Master+Revision for License_ID='
                  || to_char(p_license_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_new_license_pk := mpd_lookups.get_license_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_new_license_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'License record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone License!');
        end if;

      -- Create new LICENSE
        v_new_license_pk := seq_mpd_mp_license_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_LICENSE',
                      'Creating new Revision for target Master for License_ID='
                      || to_char(p_license_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_LICENSE',
                      'Creating new Revision for target Master for License_ID='
                      || to_char(p_license_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- Clone GOM_PROCESS_MASTER_LINKED_RECORDS links
      -- License is not revisioned in GOM_PROCESS_MASTER_LINKED_RECORDS; so nothing to do!
      --SELECT L.MASTER_ID, L.REVISION, L.AUTH_NUM, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME, X.*
      --FROM   GOM_PROCESS_MASTER_LINKED_RECORDS X
      --JOIN   MPD_MP MP ON X.MASTER_ID = MP.MASTER_ID AND X.REVISION = MP.REVISION
      --JOIN   MPD_MP_LICENSE L ON X.LINKED_MASTER_ID = L.MASTER_ID
      -- WHERE  X.REASON = 'MP:LIC'  --k_GPM_LR_REASON_MP_TO_LICENSE
         
      -- MPD_MP_LICENSE 
        log_debug('CLONE_LICENSE',
                  'Cloning MPD_MP_LICENSE new revision for Device_ID='
                  || to_char(p_license_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_new_device_pk='
                  || to_char(v_new_license_pk));

        insert into mpd_mp_license tgt (
            tgt.mpd_mp_license_id,
            tgt.master_id,
            tgt.revision,
            tgt.mpd_st_source_id,
            tgt.application_num,
            tgt.application_type_id,
            tgt.application_date,
            tgt.auth_country_code,
            tgt.auth_date,
            tgt.auth_num,
            tgt.auth_procedure_id,
            tgt.auth_procedure,
            tgt.auth_procedure_start_date,
            tgt.auth_procedure_end_date,
            tgt.auth_status_id,
            tgt.auth_jurisdiction,
            tgt.trade_name,
            tgt.legal_basis_id,
            tgt.validity_period_start_date,
            tgt.validity_period_end_date,
            tgt.exclusivity_start_date,
            tgt.exclusivity_end_date,
            tgt.first_authorised_date,
            tgt.international_birth_date,
            tgt.mah_org_id,
            tgt.marketing_status_id,
            tgt.marketing_start_date,
            tgt.marketing_stop_date,
            tgt.risk_of_supply_shortage_flag,
            tgt.risk_of_supply_shortage_comments,
            tgt.withdrawal_date,
            tgt.sender_local_code,
            tgt.comment_license,
            tgt.whodrug_mpid,
            tgt.suppress_coding_flag
        )
            select
                seq_mpd_mp_license_pk.nextval mpd_mp_license_id,
                p_new_master_id               master_id,
                p_new_revision                master_revision,
                src.mpd_st_source_id,
                src.application_num,
                src.application_type_id,
                src.application_date,
                src.auth_country_code,
                src.auth_date,
                src.auth_num,
                src.auth_procedure_id,
                src.auth_procedure,
                src.auth_procedure_start_date,
                src.auth_procedure_end_date,
                src.auth_status_id,
                src.auth_jurisdiction,
                src.trade_name,
                src.legal_basis_id,
                src.validity_period_start_date,
                src.validity_period_end_date,
                src.exclusivity_start_date,
                src.exclusivity_end_date,
                src.first_authorised_date,
                src.international_birth_date,
                src.mah_org_id,
                src.marketing_status_id,
                src.marketing_start_date,
                src.marketing_stop_date,
                src.risk_of_supply_shortage_flag,
                src.risk_of_supply_shortage_comments,
                src.withdrawal_date,
                src.sender_local_code,   -- Need old LICENSE reference
                src.comment_license,
                src.whodrug_mpid,
                src.suppress_coding_flag
            from
                mpd_mp_license src
            where
                ( ( src.master_id = v_old_master_id )
                  and ( src.revision = v_old_revision ) );

      -- Notify License updated - NO, this should happen upon completion of the workflow!
      --LICENSE_UPDATED (v_new_License_pk);
        return v_new_license_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_license;
            log_error('CLONE_LICENSE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_license;

   -- Wrapper to Clone based on Master_ID + Revision
    function clone_license (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_license(
            mpd_lookups.get_license_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_license;

   
  -- Wrapper to Clone SCI_ING_GROUP based on Master_ID + Revision 
    function clone_sci_ing_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_sci_ing_group(
            mpd_lookups.get_sci_ing_grp_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_sci_ing_group;
   
   
      -- *************************************************** CLONE SCI_ING_GROUP ***************************************************

    function clone_sci_ing_group (
        p_sci_ing_group_id in number,
        p_new_master_id    in number,
        p_new_revision     in number
    ) return number is

        v_old_master_id    number := null;
        v_old_revision     number := null;
        v_new_master_id    number := p_new_master_id;
        v_new_revision     number := p_new_revision;
        v_sci_ing_group_pk number := null;
    begin
        log_debug('CLONE_SCI_ING_GROUP', 'BEGIN p_Sci_Ing_Group_ID='
                                         || p_sci_ing_group_id
                                         || ', p_New_Master_ID='
                                         || p_new_master_id
                                         || ', p_New_Revision='
                                         || p_new_revision);

      -- Roll back to the very beginning if it fails
        savepoint pre_clone_sci_ing_group;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_SCI_ING_GROUP',
                  'Finding old Master+Revision for Sci Ing Group ID=' || to_char(p_sci_ing_group_id));
        select
            d.master_id,
            d.revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_sci_ing_grp d
        where
            d.mpd_sci_ing_grp_id = p_sci_ing_group_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_SCI_ING_GROUP',
                  'Checking for existing new target Master+Revision for Sci Ing Group ID='
                  || to_char(p_sci_ing_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_sci_ing_group_pk := mpd_lookups.get_sci_ing_grp_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_sci_ing_group_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'Sci Ing Group record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone Sci Ing Group ID!');
        end if;

      -- Create new Sci Ing Group
        v_sci_ing_group_pk := seq_mpd_sci_ing_grp_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_SCI_ING_GROUP',
                      'Creating new Revision for target Master for SCI_ING_GRP_ID='
                      || to_char(p_sci_ing_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_SCI_ING_GROUP',
                      'Creating new Revision for target Master for SCI_ING_GRP_ID='
                      || to_char(p_sci_ing_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- The Device Product Revision *IS* present in the link table - so we need to copy
      -- Product = MASTER_ID + REVISION
      -- License = LINKED_MASTER_ID
        merge into gom_process_master_linked_records tgt
        using (
            select
                v_new_master_id master_id,
                v_new_revision  revision,
                x.linked_master_id,
                x.link_type_id,
                x.reason
            from
                gom_process_master_linked_records x
            where
                    x.master_id = v_old_master_id
                and x.revision = v_old_revision
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.linked_master_id = tgt.linked_master_id ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.link_type_id,
            tgt.reason )
        values
            ( gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.revision,
              src.linked_master_id,
              src.link_type_id,
              src.reason );

         
      -- MPD_SCI_ING_GRP 
        log_debug('CLONE_SCI_ING_GROUP',
                  'Cloning CLONE_SCI_ING_GROUP new revision for SCI_ING_GROUP_ID='
                  || to_char(p_sci_ing_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_sci_ing_group_pk='
                  || to_char(v_sci_ing_group_pk));

        insert into mpd_sci_ing_grp tgt (
            tgt.mpd_sci_ing_grp_id,
            tgt.master_id,
            tgt.revision,
            tgt.mpd_st_source_id,
            tgt.name_variation_type_id,
            tgt.sender_local_code,
            tgt.product_type_id,
            tgt.comment_sci_ing_grp,
            tgt.mpd_sp_id,
            tgt.mpd_pi_id,
            tgt.scientific_code
        )
            select
                v_sci_ing_group_pk mpd_sci_ing_grp_id,
                v_new_master_id    master_id,
                v_new_revision     revision,
                src.mpd_st_source_id,
                src.name_variation_type_id,
                src.sender_local_code,
                src.product_type_id,
                src.comment_sci_ing_grp,
                src.mpd_sp_id,
                src.mpd_pi_id,
                src.scientific_code
            from
                mpd_sci_ing_grp src
            where
                ( ( src.master_id = v_old_master_id )
                  and ( src.revision = v_old_revision ) );

      -- MPD_SCI_ING_GRP_ING
        log_debug('CLONE_DEVICE',
                  'Cloning MPD_SCI_ING_GRP_ING new revision for p_Sci_Ing_Group_ID='
                  || to_char(p_sci_ing_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_sci_ing_group_pk='
                  || to_char(v_sci_ing_group_pk));

        insert into mpd_sci_ing_grp_ing tgt (
            tgt.mpd_sci_ing_grp_ing_id,
            tgt.master_id,
            tgt.mpd_sci_ing_grp_id,
            tgt.mpd_substance_id,
            tgt.revision
        )
            select
                seq_mpd_sci_ing_grp_ing_pk.nextval mpd_sci_ing_grp_ing_id,
                v_new_master_id                    master_id,
                v_sci_ing_group_pk                 mpd_sci_ing_grp_id,
                src.mpd_substance_id               mpd_substance_id,
                v_new_revision                     revision
            from
                     mpd_sci_ing_grp_ing src
                join mpd_sci_ing_grp dev on src.mpd_sci_ing_grp_id = dev.mpd_sci_ing_grp_id
            where
                ( ( dev.master_id = v_old_master_id )
                  and ( dev.revision = v_old_revision ) );

        return v_sci_ing_group_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_sci_ing_group;
            log_error('CLONE_SCI_ING_GROUP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_sci_ing_group;
   
    -- Wrapper to Clone SUBSTANCE_GROUP based on Master_ID + Revision
    function clone_substance_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_substance_group(
            mpd_lookups.get_substance_group_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_substance_group;
   
   
      -- *************************************************** CLONE SUBSTANCE_GROUP ***************************************************

    function clone_substance_group (
        p_substance_group_id in number,
        p_new_master_id      in number,
        p_new_revision       in number
    ) return number is

        v_old_master_id      number := null;
        v_old_revision       number := null;
        v_new_master_id      number := p_new_master_id;
        v_new_revision       number := p_new_revision;
        v_substance_group_pk number := null;
    begin
        log_debug('CLONE_SUBSTANCE_GROUP', 'BEGIN p_Substance_Group_ID='
                                           || p_substance_group_id
                                           || ', p_New_Master_ID='
                                           || p_new_master_id
                                           || ', p_New_Revision='
                                           || p_new_revision);

      -- Roll back to the very beginning if it fails
        savepoint pre_clone_substance_group;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_SUBSTANCE_GROUP',
                  'Finding old Master+Revision for Substance Group ID=' || to_char(p_substance_group_id));
        select
            d.master_id,
            d.revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_substance_group d
        where
            d.mpd_substance_group_id = p_substance_group_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_SUBSTANCE_GROUP',
                  'Checking for existing new target Master+Revision for Substanc Group ID='
                  || to_char(p_substance_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_substance_group_pk := mpd_lookups.get_substance_group_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_substance_group_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'Substanc Group record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone Substanc Group ID!');
        end if;

      -- Create new Sci Ing Group
        v_substance_group_pk := seq_mpd_substance_group_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_SUBSTANCE_GROUP',
                      'Creating new Revision for target Master for SUBSTANC_GRP_ID='
                      || to_char(p_substance_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_SUBSTANCE_GROUP',
                      'Creating new Revision for target Master for SUBSTANC_GRP_ID='
                      || to_char(p_substance_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- The Substance Group Revision *IS* present in the link table - so we need to copy
      -- Product = MASTER_ID + REVISION
      -- License = LINKED_MASTER_ID
        merge into gom_process_master_linked_records tgt
        using (
            select
                v_new_master_id master_id,
                v_new_revision  revision,
                x.linked_master_id,
                x.link_type_id,
                x.reason
            from
                gom_process_master_linked_records x
            where
                    x.master_id = v_old_master_id
                and x.revision = v_old_revision
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.linked_master_id = tgt.linked_master_id ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.link_type_id,
            tgt.reason )
        values
            ( gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.revision,
              src.linked_master_id,
              src.link_type_id,
              src.reason );

         
      -- MPD_SUBSTANCE_GROUP 
        log_debug('CLONE_SUBSTANCE_GROUP',
                  'Cloning CLONE_SUBSTANCE_GROUP new revision for SUBSTANC_GROUP_ID='
                  || to_char(p_substance_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_substance_group_pk='
                  || to_char(v_substance_group_pk));

        insert into mpd_substance_group tgt (
            tgt.mpd_substance_group_id,
            tgt.master_id,
            tgt.revision,
            tgt.substance_group_type_id,
            tgt.mpd_st_source_id,
            tgt.sender_local_code,
            tgt.base_substance_halo_code,
            tgt.comment_sub_grp
        )
            select
                v_substance_group_pk mpd_substance_group_id,
                v_new_master_id      master_id,
                v_new_revision       revision,
                src.substance_group_type_id,
                src.mpd_st_source_id,
                src.sender_local_code,
                src.base_substance_halo_code,
                src.comment_sub_grp
            from
                mpd_substance_group src
            where
                ( ( src.master_id = v_old_master_id )
                  and ( src.revision = v_old_revision ) );

      -- MPD_SUBSTANCE_GROUP_ID
        log_debug('CLONE_DEVICE',
                  'Cloning MPD_SUBSTANCE_GROUP_ID new revision for p_Substance_Group_ID='
                  || to_char(p_substance_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_substance_group_pk='
                  || to_char(v_substance_group_pk));

        insert into mpd_substance_group_substance tgt (
            tgt.mpd_substance_group_substance_id,
            tgt.mpd_substance_group_id,
            tgt.mpd_substance_id
        )
            select
                seq_mpd_substance_group_substance_pk.nextval mpd_substance_group_substance_id,
                v_substance_group_pk                         mpd_substance_group_id,
                src.mpd_substance_id                         mpd_substance_id   -- Need old reference
            from
                     mpd_substance_group_substance src
                join mpd_substance_group dev on src.mpd_substance_group_id = dev.mpd_substance_group_id
            where
                ( ( dev.master_id = v_old_master_id )
                  and ( dev.revision = v_old_revision ) );

        return v_substance_group_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_substance_group;
            log_error('CLONE_SUBSTANCE_GROUP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_substance_group;
   
   -- Wrapper to Clone PRODUCT_GROUP based on Master_ID + Revision
    function clone_product_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
    begin
        return clone_product_group(
            mpd_lookups.get_mpd_mp_group_id(p_master_id, p_revision),
            p_new_master_id,
            p_new_revision
        );
    end clone_product_group;
   
   
      -- *************************************************** CLONE PRODUCT_GROUP ***************************************************

    function clone_product_group (
        p_product_group_id in number,
        p_new_master_id    in number,
        p_new_revision     in number
    ) return number is

        v_old_master_id    number := null;
        v_old_revision     number := null;
        v_new_master_id    number := p_new_master_id;
        v_new_revision     number := p_new_revision;
        v_product_group_pk number := null;
    begin
        log_debug('CLONE_PRODUCT_GROUP', 'BEGIN p_Product_Group_ID='
                                         || p_product_group_id
                                         || ', p_New_Master_ID='
                                         || p_new_master_id
                                         || ', p_New_Revision='
                                         || p_new_revision);

      -- Roll back to the very beginning if it fails
        savepoint pre_clone_product_group;

      -- Get Master ID and Revision for this ID
      -- If not found, an exception will be thrown to abort
        log_debug('CLONE_PRODUCT_GROUP',
                  'Finding old Master+Revision for Product Group ID=' || to_char(p_product_group_id));
        select
            d.master_id,
            d.revision
        into
            v_old_master_id,
            v_old_revision
        from
            mpd_mp_group d
        where
            d.mpd_mp_group_id = p_product_group_id;

      -- Check if the target Master + Revision already exists
        log_debug('CLONE_PRODUCT_GROUP',
                  'Checking for existing new target Master+Revision for Product Group ID='
                  || to_char(p_product_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision));

        begin
            v_product_group_pk := mpd_lookups.get_mpd_mp_group_id(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );
        exception
            when no_data_found then
            -- It means it doesn't exist; this is OK!  Other exceptions could be raised.
                null;
        end;

      -- ABORT If the target revision exists already
        if nvl(v_product_group_pk, 0) > 0 then
         -- Throw exception to stop processing
            raise_application_error(k_ex_business_rule_violation, 'Product Group record with Master='
                                                                  || p_new_master_id
                                                                  || ' and Revision='
                                                                  || p_new_revision
                                                                  || ' already exists, aborting Clone Sci Ing Group ID!');
        end if;

      -- Create new Sci Ing Group
        v_product_group_pk := seq_mpd_mp_group_pk.nextval;

      -- Check if the GPM record exists for this Master + Revision
      -- The form may have created it, and that's OK
        if not master.master_revision_exists(
            p_master_id => p_new_master_id,
            p_revision  => p_new_revision
        ) then
         -- The new revision might not be the one requested
            log_debug('CLONE_PRODUCT_GROUP',
                      'Creating new Revision for target Master for PRODUCT_GRP_ID='
                      || to_char(p_product_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...');

            v_new_revision := master.create_new_revision(p_master_id => p_new_master_id);
            log_debug('CLONE_PRODUCT_GROUP',
                      'Creating new Revision for target Master for PRODUCT_GRP_ID='
                      || to_char(p_product_group_id)
                      || ', v_new_master_id='
                      || to_char(v_new_master_id)
                      || '...  ...overridden v_new_revision='
                      || to_char(v_new_revision));

        end if;

      -- Clone GOM_MASTER_METADATA
        master.copy_gom_master_metadata(
            p_src_master_id => v_old_master_id,
            p_src_revision  => v_old_revision,
            p_tgt_master_id => v_new_master_id,
            p_tgt_revision  => v_new_revision
        );

      -- MPD_MP_GROUP - Clone references - NA for Device (yet!)

      -- The Product Group Revision *IS* present in the link table - so we need to copy
      -- Product = MASTER_ID + REVISION
      -- License = LINKED_MASTER_ID
        merge into gom_process_master_linked_records tgt
        using (
            select
                v_new_master_id master_id,
                v_new_revision  revision,
                x.linked_master_id,
                x.link_type_id,
                x.reason
            from
                gom_process_master_linked_records x
            where
                    x.master_id = v_old_master_id
                and x.revision = v_old_revision
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision )
                   and ( src.linked_master_id = tgt.linked_master_id ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.revision,
            tgt.linked_master_id,
            tgt.link_type_id,
            tgt.reason )
        values
            ( gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.revision,
              src.linked_master_id,
              src.link_type_id,
              src.reason );
       
      -- MPD_PRODUCT_GRP 
        log_debug('CLONE_PRODUCT_GROUP',
                  'Cloning CLONE_PRODUCT_GROUP new revision for PRODUCT_GROUP_ID='
                  || to_char(p_product_group_id)
                  || ', v_new_master_id='
                  || to_char(v_new_master_id)
                  || ', v_new_revision='
                  || to_char(v_new_revision)
                  || ', v_PRODUCT_group_pk='
                  || to_char(v_product_group_pk));

        insert into mpd_mp_group tgt (
            tgt.mpd_mp_group_id,
            tgt.master_id,
            tgt.revision,
            tgt.mpd_st_source_id,
            tgt.name_variation_type_id,
            tgt.sender_local_code,
            tgt.product_type_id,
            tgt.comment_mp_group,
            tgt.mpd_pi_id,
            tgt.suppress_coding_flag
        )
            select
                v_product_group_pk mpd_mp_group_id,
                v_new_master_id    master_id,
                v_new_revision     revision,
                src.mpd_st_source_id,
                src.name_variation_type_id,
                src.sender_local_code,
                src.product_type_id,
                src.comment_mp_group,
                src.mpd_pi_id,
                src.suppress_coding_flag
            from
                mpd_mp_group src
            where
                ( ( src.master_id = v_old_master_id )
                  and ( src.revision = v_old_revision ) );

        return v_product_group_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_product_group;
            log_error('CLONE_PRODUCT_GROUP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_product_group;

   -- CLONE_MP_GROUP / PBG MISSING - TODO!

      -- MPD_MP_GROUP - Clone references

      -- The MP Revision is not present in the link table for Group membership - so NOTHING TO DO HERE 
      --SELECT G.MPD_MP_GROUP_ID, G.HALO_CODE, G.GROUP_NAME, MP.MPD_MP_ID, MP.HALO_CODE, MP.FULL_NAME, X.*
      --FROM   GOM_PROCESS_MASTER_LINKED_RECORDS X
      --JOIN   MPD_MP_GROUP G ON X.MASTER_ID = G.MASTER_ID AND X.REVISION = G.REVISION
      --JOIN   MPD_MP MP ON X.LINKED_MASTER_ID = MP.MASTER_ID 
      --WHERE  X.REASON = 'PBG:MP'   -- k_GPM_LR_REASON_PBG_TO_MP

   -- CLONE_SCI_ING_GRP / NPCG MISSING - TODO!

   -- *************************************************** ADMIN ROUTE ***************************************************

    function clone_admin_route (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number is
        v_new_pk      number := seq_mpd_st_admin_route_pk.nextval;
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('CLONE_ADMIN_ROUTE', 'BEGIN Clone Admin Route for p_Halo_Code='
                                       || p_halo_code
                                       || ', p_User='
                                       || p_user);
        savepoint pre_clone_admin_route;

      -- Insert new (copy current)
        insert into mpd_st_admin_route tgt (
            tgt.mpd_st_admin_route_id,
            tgt.halo_code,
            tgt.admin_route_name,
            tgt.term_type_id,
            tgt.version_date,
            tgt.owner_org_id,
            tgt.comment_admroute,
            tgt.created_date,
            tgt.created_by,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.mpd_st_source_id,
            tgt.parent_st_admin_route_id
        )
            select
                v_new_pk                     mpd_st_admin_route_id,
                src.halo_code                halo_code,
                src.admin_route_name         admin_route_name,
                nvl(src.term_type_id, 3)     term_type_id,
                v_change_date                version_date,
                src.owner_org_id             owner_org_id,
                src.comment_admroute         comment_admroute,
                src.created_date             created_date,
                p_user                       created_by,
                nvl(src.deprecated_flag, 0)  deprecated_flag,
                src.sender_local_code        sender_local_code,
                src.mpd_st_source_id         mpd_st_source_id,
                src.parent_st_admin_route_id parent_st_admin_route_id
            from
                mpd_st_admin_route src
            where
                    src.halo_code = p_halo_code
                and src.replaced_date is null
                and src.nullified_date is null;
      
      -- Mark prior versions as replaced
        update mpd_st_admin_route tgt
        set
            tgt.replaced_date = v_change_date,
            tgt.replaced_by = p_user,
            tgt.last_modified_date = v_change_date
        where
                tgt.halo_code = p_halo_code
            and tgt.mpd_st_admin_route_id <> v_new_pk
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        commit;
        log_debug('CLONE_ADMIN_ROUTE', 'END');
        return v_new_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_admin_route;
            log_error('CLONE_ADMIN_ROUTE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_admin_route;
   
   -- *************************************************** CLONE SOURCES***************************************************

    function clone_sources (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number is
        v_new_pk      number := seq_mpd_st_source_pk.nextval;
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('CLONE_SOURCES', 'BEGIN Clone Sources for p_Halo_Code='
                                   || p_halo_code
                                   || ', p_User='
                                   || p_user);
        savepoint pre_clone_sources;

      -- Insert new (copy current)
        insert into mpd_st_source tgt (
            tgt.mpd_st_source_id,
            tgt.halo_code,
            tgt.source_name,
            tgt.owner_org_id,
            tgt.comment_source,
            tgt.created_date,
            tgt.created_by,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.country_iso2_code
        )
            select
                v_new_pk                    mpd_st_source_id,
                src.halo_code               halo_code,
                src.source_name             source_name,
                src.owner_org_id            owner_org_id,
                src.comment_source          comment_source,
                src.created_date            created_date,
                p_user                      created_by,
                nvl(src.deprecated_flag, 0) deprecated_flag,
                src.sender_local_code       sender_local_code,
                src.country_iso2_code       country_iso2_code
            from
                mpd_st_source src
            where
                    src.halo_code = p_halo_code
                and src.replaced_date is null
                and src.nullified_date is null;
      
      -- Mark prior versions as replaced
        update mpd_st_source tgt
        set
            tgt.replaced_date = v_change_date,
            tgt.replaced_by = p_user,
            tgt.last_modified_date = v_change_date
        where
                tgt.halo_code = p_halo_code
            and tgt.mpd_st_source_id <> v_new_pk
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        commit;
        log_debug('CLONE_SOURCES', 'END');
        return v_new_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_sources;
            log_error('CLONE_SOURCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_sources; 
   
   -- *************************************************** CLONE PHARMA FORMS***************************************************   
    function clone_pharm_form (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number is
        v_new_pk      number := seq_mpd_st_pharm_form_pk.nextval;
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('CLONE_PHARM_FORM', 'BEGIN Clone Pharma Forms for p_Halo_Code='
                                      || p_halo_code
                                      || ', p_User='
                                      || p_user);
        savepoint pre_clone_pharm_form;

      -- Insert new (copy current)
        insert into mpd_st_pharm_form tgt (
            tgt.mpd_st_pharm_form_id,
            tgt.halo_code,
            tgt.pharm_form_name,
            tgt.term_type_id,
            tgt.version_date,
            tgt.owner_org_id,
            tgt.comment_pharmform,
            tgt.created_date,
            tgt.created_by,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.mpd_st_source_id,
            tgt.parent_st_pharm_form_id
        )
            select
                v_new_pk                    mpd_st_pharm_form_id,
                src.halo_code               halo_code,
                src.pharm_form_name         pharm_form_name,
                nvl(src.term_type_id, 3)    term_type_id,
                v_change_date               version_date,
                src.owner_org_id            owner_org_id,
                src.comment_pharmform       comment_pharmform,
                src.created_date            created_date,
                p_user                      created_by,
                nvl(src.deprecated_flag, 0) deprecated_flag,
                src.sender_local_code       sender_local_code,
                src.mpd_st_source_id        mpd_st_source_id,
                src.parent_st_pharm_form_id parent_st_pharm_form_id
            from
                mpd_st_pharm_form src
            where
                    src.halo_code = p_halo_code
                and src.replaced_date is null
                and src.nullified_date is null;
      
      -- Mark prior versions as replaced
        update mpd_st_pharm_form tgt
        set
            tgt.replaced_date = v_change_date,
            tgt.replaced_by = p_user,
            tgt.last_modified_date = v_change_date
        where
                tgt.halo_code = p_halo_code
            and tgt.mpd_st_pharm_form_id <> v_new_pk
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        commit;
        log_debug('CLONE_PHARM_FORM', 'END');
        return v_new_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_pharm_form;
            log_error('CLONE_PHARM_FORM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_pharm_form;
   
   -- *************************************************** CLONE MLFs***************************************************    
    function clone_mfls (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number is
        v_new_pk      number := seq_mpd_st_mfl_pk.nextval;
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('CLONE_MFLs', 'BEGIN Clone MLFs for p_Halo_Code='
                                || p_halo_code
                                || ', p_User='
                                || p_user);
        savepoint pre_clone_mfls;

      -- Insert new (copy current)
        insert into mpd_st_mfl tgt (
            tgt.mpd_st_mfl_id,
            tgt.halo_code,
            tgt.comment_mfl,
            tgt.company_name,
            tgt.department,
            tgt.building,
            tgt.street,
            tgt.city,
            tgt.state,
            tgt.postcode,
            tgt.owner_org_id,
            tgt.created_date,
            tgt.created_by,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.mpd_st_source_id,
            tgt.country_iso2_code
        )
            select
                v_new_pk                    mpd_st_mfl_id,
                src.halo_code               halo_code,
                src.comment_mfl             comment_mfl,
                src.company_name            company_name,
                src.department              department,
                src.building                building,
                src.street                  street,
                src.city                    city,
                src.state                   state,
                src.postcode                postcode,
                src.owner_org_id            owner_org_id,
                src.created_date            created_date,
                p_user                      created_by,
                nvl(src.deprecated_flag, 0) deprecated_flag,
                src.sender_local_code       sender_local_code,
                src.mpd_st_source_id        mpd_st_source_id,
                src.country_iso2_code       country_iso2_code
            from
                mpd_st_mfl src
            where
                    src.halo_code = p_halo_code
                and src.replaced_date is null
                and src.nullified_date is null;
      
      -- Mark prior versions as replaced
        update mpd_st_mfl tgt
        set
            tgt.replaced_date = v_change_date,
            tgt.replaced_by = p_user,
            tgt.last_modified_date = v_change_date
        where
                tgt.halo_code = p_halo_code
            and tgt.mpd_st_mfl_id <> v_new_pk
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        commit;
        log_debug('CLONE_MFLs', 'END');
        return v_new_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_mfls;
            log_error('CLONE_MFLs',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_mfls;
   
   -- *************************************************** CLONE SUBSTANCE***************************************************

    function clone_substance (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number is
        v_new_substance_pk number := seq_mpd_substance_pk.nextval;
        v_change_date      timestamp := current_timestamp;
        v_mpd_substance_id number;
    begin
        log_debug('CLONE_SUBSTANCE', 'BEGIN Clone substance for p_Halo_Code='
                                     || p_halo_code
                                     || ', p_User='
                                     || p_user);
        savepoint pre_clone_substance;
  
      --DATA_CLEANING.CLEAN_SUBSTANCE ();

        begin
            select
                mpd_substance_id
            into v_mpd_substance_id
            from
                mpd_substance
            where
                    halo_code = p_halo_code
                and replaced_date is null
                and nullified_date is null;

        exception
            when no_data_found then
                v_mpd_substance_id := -1;
        end;

      -- Insert new (copy current)

        insert into mpd_substance tgt (
            tgt.mpd_substance_id,
            tgt.halo_code,
            tgt.comment_substance,
            tgt.term_type_id,
            tgt.owner_org_id,
            tgt.cas_number,
            tgt.molecular_formula,
            tgt.classification,
            tgt.cbd,
            tgt.created_date,
            tgt.created_by,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.mpd_st_source_id,
            tgt.mpd_pi_id,
            tgt.mpd_sp_id,
            tgt.name_variation_type_id,
            tgt.substance_preferred_name
        )
            select
                v_new_substance_pk           mpd_substance_id,
                src.halo_code                halo_code,
                src.comment_substance        comment_substance,
                nvl(src.term_type_id, 3)     term_type_id,
                src.owner_org_id             owner_org_id,
                src.cas_number               cas_number,
                src.molecular_formula        molecular_formula,
                src.classification           classification,
                src.cbd                      cbd,
                src.created_date             created_date,
                p_user                       created_by,
                nvl(src.deprecated_flag, 0)  deprecated_flag,
                src.sender_local_code        sender_local_code,
                src.mpd_st_source_id         mpd_st_source_id,
                src.mpd_pi_id                mpd_pi_id,
                src.mpd_sp_id                mpd_sp_id,
                src.name_variation_type_id   name_variation_type_id,
                src.substance_preferred_name substance_preferred_name
            from
                mpd_substance src
            where
                src.mpd_substance_id = v_mpd_substance_id;
      
      -- Mark prior versions as replaced
        update mpd_substance tgt
        set
            tgt.replaced_date = v_change_date,
            tgt.replaced_by = p_user,
            tgt.last_modified_date = v_change_date
        where
                tgt.halo_code = p_halo_code
            and tgt.mpd_substance_id = v_mpd_substance_id;

        insert into mpd_substance_name tgt (
            tgt.mpd_substance_name_id,
            tgt.mpd_substance_id,
            tgt.mpd_st_source_id,
            tgt.substance_name,
            tgt.language_code,
            tgt.substance_name_type_id,
            tgt.deprecated_flag,
            tgt.sender_local_code
        )
            select
                seq_mpd_substance_name_pk.nextval mpd_substance_name_id,
                v_new_substance_pk                mpd_substance_id,
                src.mpd_st_source_id              mpd_st_source_id,
                src.substance_name                substance_name,
                src.language_code                 language_code,
                src.substance_name_type_id        substance_name_type_id,
                src.deprecated_flag               deprecated_flag,
                src.sender_local_code             sender_local_code
            from
                mpd_substance_name src
            where
                src.mpd_substance_id = v_mpd_substance_id;

        insert into mpd_substance_subid tgt (
            tgt.mpd_substance_subid_id,
            tgt.mpd_substance_id,
            tgt.mpd_st_source_id,
            tgt.public_subid,
            tgt.sender_local_code
        )
            select
                seq_mpd_substance_subid_pk.nextval mpd_substance_name_id,
                v_new_substance_pk                 mpd_substance_id,
                src.mpd_st_source_id               mpd_st_source_id,
                src.public_subid                   substance_name,
                src.sender_local_code              language_code
            from
                mpd_substance_subid src
            where
                src.mpd_substance_id = v_mpd_substance_id;

        commit;

      -- Dont call SUBSTANCE_CREATED / UPDATED event yet - the application needs to do that when the user clicks save.
        log_debug('CLONE_SUBSTANCE', 'END');
        return v_new_substance_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_clone_substance;
            log_error('CLONE_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_substance;
   
   -- *************************************************** Substances ***************************************************

   -- Call this when a new Substance has been created in MPD_SUBSTANCE
    procedure substance_created (
        p_substance_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.substance_created(p_substance_id);
         --DO_IDX_MPD_SUBSTANCE_ALL_CTX_REFRESH;   -- Done in PI
        end if;
    end substance_created;

   -- Call this when a Substance has been update in MPD_SUBSTANCE
    procedure substance_updated (
        p_substance_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.substance_updated(p_substance_id);
         --DO_IDX_MPD_SUBSTANCE_ALL_CTX_REFRESH;   -- Done in PI 
        end if;
    end substance_updated;   

   -- Call this when a Substance has been update in MPD_SUBSTANCE
    procedure substance_nullified (
        p_substance_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.substance_nullified(p_substance_id);
         --DO_IDX_MPD_SUBSTANCE_ALL_CTX_REFRESH;   -- Done in PI 
        end if;

      -- Remove Substance from suggestions
        update map_icsr_substance_term tgt
        set
            tgt.top_suggestion = null,
            tgt.modified_date = current_timestamp
        where
            exists (
                select
                    1
                from
                    mpd_substance_name sn
                where
                        sn.mpd_substance_id = p_substance_id
                    and upper(sn.substance_name) = tgt.top_suggestion
            )
            and not exists (
                select
                    1
                from
                         mpd_substance s
                    join mpd_substance_name sn on s.mpd_substance_id = sn.mpd_substance_id
                where
                        sn.mpd_substance_id <> p_substance_id
                    and upper(sn.substance_name) = tgt.top_suggestion
                    and s.replaced_date is null
                    and s.nullified_date is null
            );

    end substance_nullified;   

   -- *************************************************** Sources ***************************************************

   -- Call this when a new Source has been created in MPD_ST_SOURCE
    procedure source_created (
        p_source_id in number
    ) is
    begin
      -- TO DO
        null;
    end source_created;   

   -- Call this when a Source has been update in MPD_ST_SOURCE
    procedure source_updated (
        p_source_id in number
    ) is
    begin
      -- TO DO
        null;
    end source_updated;   

   -- Call this when a Source has been update in MPD_ST_SOURCE
    procedure source_nullified (
        p_source_id in number
    ) is
    begin
      -- TO DO
        null;
    end source_nullified;   

   -- *************************************************** Admin Routes ***************************************************
   
   -- Call this when a new Admin Route has been created in MPD_ST_ADMIN_ROUTE
    procedure admin_route_created (
        p_admin_route_id in number
    ) is
    begin
      -- TO DO
        null;
    end admin_route_created;   

   -- Call this when a Admin Route has been update in MPD_ST_ADMIN_ROUTE
    procedure admin_route_updated (
        p_admin_route_id in number
    ) is
    begin
      -- TO DO
        null;
    end admin_route_updated;   

   -- Call this when a Admin Route has been update in MPD_ST_ADMIN_ROUTE
    procedure admin_route_nullified (
        p_admin_route_id in number
    ) is
    begin
      -- TO DO
        null;
    end admin_route_nullified;      
   
   -- *************************************************** Pharm Forms ***************************************************

   -- Call this when a new Pharm Form has been created in MPD_ST_PHARM_FORM
    procedure pharm_form_created (
        p_pharm_form_id in number
    ) is
    begin
      -- TO DO
        null;
    end pharm_form_created;   

   -- Call this when a Pharm Form has been update in MPD_ST_PHARM_FORM
    procedure pharm_form_updated (
        p_pharm_form_id in number
    ) is
    begin
      -- TO DO
        null;
    end pharm_form_updated;   

   -- Call this when a Pharm Form has been update in MPD_ST_PHARM_FORM
    procedure pharm_form_nullified (
        p_pharm_form_id in number
    ) is
    begin
      -- TO DO
        null;
    end pharm_form_nullified;

   -- *************************************************** ATCs ***************************************************

   -- Call this when a new ATC has been created in MPD_ST_ATC
    procedure atc_created (
        p_atc_id in number
    ) is
    begin
      -- TO DO
        null;
    end atc_created;   

   -- Call this when a ATC has been update in MPD_ST_ATC
    procedure atc_updated (
        p_atc_id in number
    ) is
    begin
      -- TO DO
        null;
    end atc_updated;   

   -- Call this when a ATC has been update in MPD_ST_ATC
    procedure atc_nullified (
        p_atc_id in number
    ) is
    begin
      -- TO DO
        null;
    end atc_nullified;   

   -- *************************************************** MFLs ***************************************************

   -- Call this when a new MFL has been created in MPD_ST_MFL
    procedure mfl_created (
        p_mfl_id in number
    ) is
    begin
      -- TO DO
        null;
    end mfl_created;   

   -- Call this when a MFL has been update in MPD_ST_MFL
    procedure mfl_updated (
        p_mfl_id in number
    ) is
    begin
      -- TO DO
        null;
    end mfl_updated;   

   -- Call this when a MFL has been update in MPD_ST_MFL
    procedure mfl_nullified (
        p_mfl_id in number
    ) is
    begin
      -- TO DO
        null;
    end mfl_nullified;   

   -- *************************************************** Licenses ***************************************************

   -- Call this when a new License has been created in MPD_MP_LICENSE
    procedure license_created (
        p_license_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_created(p_license_id => p_license_id);
        end if;
    end license_created;

   -- Call this when a new License has been created in MPD_MP_LICENSE
    procedure license_created (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_created(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end license_created;   

   -- Call this when a License has been update in MPD_MP_LICENSE
    procedure license_updated (
        p_license_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_updated(p_license_id => p_license_id);
        end if;
    end license_updated;   

   -- Call this when a new License has been updated in MPD_MP_LICENSE
    procedure license_updated (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_updated(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end license_updated;   

   -- Call this when a License has been update in MPD_MP_LICENSE
    procedure license_nullified (
        p_license_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_nullified(p_license_id => p_license_id);
        end if;
    end license_nullified;

   -- Call this when a new License has been nullified in MPD_MP_LICENSE
    procedure license_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_nullified(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end license_nullified;   

   -- Call this when a License has been update in MPD_MP_LICENSE
    procedure license_denullified (
        p_license_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_denullified(p_license_id => p_license_id);
        end if;
    end license_denullified;

   -- Call this when a new License has been nullified in MPD_MP_LICENSE
    procedure license_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.license_denullified(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end license_denullified;   

   -- *************************************************** Product (Parent) : License (Child) linkeage ***************************************************

    procedure mp_license_linked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.mp_license_linked(p_license_master_id, p_mpd_mp_master_id);
        end if;
    end mp_license_linked;

    procedure mp_license_unlinked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.mp_license_unlinked(p_license_master_id, p_mpd_mp_master_id);
        end if;
    end mp_license_unlinked;

   -- *************************************************** Product Groups (Manual PI) ***************************************************

   -- Call this when a new MP_GROUP has been created in MPD_MP_GROUP
    procedure product_grp_created (
        p_mp_group_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_created(p_mp_group_id => p_mp_group_id);
        end if;
    end product_grp_created;

   -- Call this when a new MP_GROUP has been created in MPD_MP_GROUP
    procedure product_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_created(p_mp_group_id => mpd_lookups.get_mpd_mp_group_id(
                p_master_id => p_master_id,
                p_revision  => p_revision
            ));

        end if;
    end product_grp_created;

   -- Call this when a MP_GROUP has been updated in MPD_MP_GROUP
    procedure product_grp_updated (
        p_mp_group_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_updated(p_mp_group_id => p_mp_group_id);
        end if;
    end product_grp_updated;

   -- Call this when a MP_GROUP has been updated in MPD_MP_GROUP
    procedure product_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_updated(p_mp_group_id => mpd_lookups.get_mpd_mp_group_id(
                p_master_id => p_master_id,
                p_revision  => p_revision
            ));

        end if;
    end product_grp_updated;

   -- Call this when a MP_GROUP has been nullified in MPD_MP_GROUP
    procedure product_grp_nullified (
        p_mp_group_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_updated(p_mp_group_id => p_mp_group_id);
        end if;
    end product_grp_nullified;   

   -- Call this when a MP_GROUP has been nullified in MPD_MP_GROUP
    procedure product_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_nullified(p_mp_group_id => mpd_lookups.get_mpd_mp_group_id(
                p_master_id => p_master_id,
                p_revision  => p_revision
            ));

        end if;
    end product_grp_nullified;

   -- Call this when a MP_GROUP has been DEnullified in MPD_MP_GROUP
    procedure product_grp_denullified (
        p_mp_group_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_denullified(p_mp_group_id => p_mp_group_id);
        end if;
    end product_grp_denullified;   

   -- Call this when a MP_GROUP has been DEnullified in MPD_MP_GROUP
    procedure product_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_denullified(p_mp_group_id => mpd_lookups.get_mpd_mp_group_id(
                p_master_id => p_master_id,
                p_revision  => p_revision
            ));

        end if;
    end product_grp_denullified;

   -- ************** LINKING **************

   -- Call this when MP:Group links have been added
    procedure product_grp_linked (
        p_grp_master_id    in varchar2,
        p_mpd_mp_master_id in varchar2
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_linked(p_grp_master_id, p_mpd_mp_master_id);
        end if;
    end product_grp_linked;

   -- Call this when MP:Group links have been removed
    procedure product_grp_unlinked (
        p_grp_master_id    in varchar2,
        p_mpd_mp_master_id in varchar2
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.product_grp_unlinked(p_grp_master_id, p_mpd_mp_master_id);
        end if;
    end product_grp_unlinked;

   -- *************************************************** Sci Ing Groups (Manual SP) ***************************************************

   -- Call this when a new SCI_ING_GRP has been created in SCI_ING_GRP (by ID)
    procedure sci_ing_grp_created (
        p_sci_ing_grp_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_created(p_sci_ing_grp_id => p_sci_ing_grp_id);
        end if;
    end sci_ing_grp_created;   

   -- Call this when a new SCI_ING_GRP has been created in SCI_ING_GRP (by Master ID + Revision)
    procedure sci_ing_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_created(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end sci_ing_grp_created;   

   -- Call this when a new SCI_ING_GRP has been updated in SCI_ING_GRP (by ID)
    procedure sci_ing_grp_updated (
        p_sci_ing_grp_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_updated(p_sci_ing_grp_id => p_sci_ing_grp_id);
        end if;
    end sci_ing_grp_updated;   

   -- Call this when a new SCI_ING_GRP has been created in SCI_ING_GRP (by Master ID + Revision)
    procedure sci_ing_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_updated(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end sci_ing_grp_updated;

   -- Call this when a new SCI_ING_GRP has been nullified in SCI_ING_GRP (by ID)
    procedure sci_ing_grp_nullified (
        p_sci_ing_grp_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_nullified(p_sci_ing_grp_id => p_sci_ing_grp_id);
        end if;
    end sci_ing_grp_nullified;   

   -- Call this when a new SCI_ING_GRP has been created in SCI_ING_GRP (by Master ID + Revision)
    procedure sci_ing_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_nullified(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end sci_ing_grp_nullified;

   -- Call this when a new SCI_ING_GRP has been nullified in SCI_ING_GRP (by ID)
    procedure sci_ing_grp_denullified (
        p_sci_ing_grp_id in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_denullified(p_sci_ing_grp_id => p_sci_ing_grp_id);
        end if;
    end sci_ing_grp_denullified;   

   -- Call this when a new SCI_ING_GRP has been created in SCI_ING_GRP (by Master ID + Revision)
    procedure sci_ing_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.sci_ing_grp_denullified(
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
        end if;
    end sci_ing_grp_denullified;

   -- *************************************************** Substance Groups ***************************************************

   -- Call this when a new SUBSTANCE_GROUP has been created in MPD_SUBSTANCE_GROUP
    procedure substance_grp_created (
        p_substance_group_id in number
    ) is
    begin
      -- HLP-6968: Added missing logic!
        if k_call_pi_sp then
            mpd_pi_sp.substance_grp_created(p_sub_grp_id => p_substance_group_id);
        end if;
    end substance_grp_created;

   -- Wrapper: Call this when a new SUBSTANCE_GROUP has been created in MPD_SUBSTANCE_GROUP
    procedure substance_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
      -- HLP-6968: Added missing logic!
      -- Lookup the PK of the Substance Group, and call main proc
        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_created(p_substance_group_id => v_pk);
    end substance_grp_created;

   -- Call this when a SUBSTANCE_GROUP has been updated in MPD_SUBSTANCE_GROUP
    procedure substance_grp_updated (
        p_substance_group_id in number
    ) is
    begin
      -- HLP-6968: Added missing logic!
      -- TODO: For now call SUBSTANCE_GRP_CREATED
        substance_grp_created(p_substance_group_id => p_substance_group_id);
    end substance_grp_updated;

   -- Wrapper: Call this when a SUBSTANCE_GROUP has been updated in MPD_SUBSTANCE_GROUP
    procedure substance_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
      -- HLP-6968: Added missing logic!
      -- Lookup the PK of the Substance Group, and call main proc
        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_updated(p_substance_group_id => v_pk);
    end substance_grp_updated;

   -- Call this when a SUBSTANCE_GROUP has been nullified in MPD_SUBSTANCE_GROUP
    procedure substance_grp_nullified (
        p_substance_group_id in number
    ) is
    begin
      -- HLP-6968: Added missing logic!
      -- TODO: For now call SUBSTANCE_GRP_UPDATED
        substance_grp_updated(p_substance_group_id => p_substance_group_id);
    end substance_grp_nullified;   

   -- Wrapper: Call this when a SUBSTANCE_GROUP has been nullified in MPD_SUBSTANCE_GROUP
    procedure substance_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
      -- HLP-6968: Added missing logic!
      -- Lookup the PK of the Substance Group, and call main proc
        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_nullified(p_substance_group_id => v_pk);
    end substance_grp_nullified;

   -- Call this when a SUBSTANCE_GROUP has been nullified in MPD_SUBSTANCE_GROUP
    procedure substance_grp_denullified (
        p_substance_group_id in number
    ) is
    begin
      -- HLP-6968: Added missing logic!
      -- TODO: For now call SUBSTANCE_GRP_CREATED
        substance_grp_created(p_substance_group_id => p_substance_group_id);
    end substance_grp_denullified;   

   -- Wrapper: Call this when a SUBSTANCE_GROUP has been nullified in MPD_SUBSTANCE_GROUP
    procedure substance_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
      -- HLP-6968: Added missing logic!
      -- Lookup the PK of the Substance Group, and call main proc
        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_denullified(p_substance_group_id => v_pk);
    end substance_grp_denullified;

   -- ************** LINKING **************

   -- Call this when MP:Group links have been added
    procedure substance_grp_linked (
        p_substance_group_id in number,
        p_substance_id       in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.substance_grp_linked(p_substance_group_id, p_substance_id);
        end if;
    end substance_grp_linked;

   -- Call this when MP:Group links have been removed
    procedure substance_grp_unlinked (
        p_substance_group_id in number,
        p_substance_id       in number
    ) is
    begin
        if k_call_pi_sp then
            mpd_pi_sp.substance_grp_unlinked(p_substance_group_id, p_substance_id);
        end if;
    end substance_grp_unlinked;

   -- *************************************************** Unspecific Terms ***************************************************

	-- HLP-6060: Added missing logic to add new/updated/nullified Unspecific Terms to PI.
    procedure unspecific_term_created (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_CREATED', 'BEGIN Handler UNSPECIFIC_TERM_CREATED invoked, for p_Unspecific_Term_ID=' || p_unspecific_term_id
        );
      -- Like the appearance of a Misspelling
      -- Update PI
        if k_call_pi_sp then
            mpd_pi_sp.unspecific_term_created(p_unspecific_term_id => p_unspecific_term_id);
        end if;
    end unspecific_term_created;

   -- HLP-6060: Added missing logic to add new/updated/nullified Unspecific Terms to PI.
    procedure unspecific_term_updated (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_UPDATED', 'BEGIN Handler UNSPECIFIC_TERM_UPDATED invoked, for p_Unspecific_Term_ID=' || p_unspecific_term_id
        );
      -- Like the disappearance of a Misspelling (undo coding), and creation of a new one
      -- TODO - For now just call created
        unspecific_term_created(p_unspecific_term_id => p_unspecific_term_id);
    end unspecific_term_updated;

   -- HLP-6060: Added missing logic to add new/updated/nullified Unspecific Terms to PI.
    procedure unspecific_term_nullified (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_NULLIFIED', 'BEGIN Handler UNSPECIFIC_TERM_NULLIFIED invoked, for p_Unspecific_Term_ID=' || p_unspecific_term_id
        );
      -- Like the disappearance of a Misspelling (undo coding), and creation of a new one
      -- TODO - For now just call created
        unspecific_term_created(p_unspecific_term_id => p_unspecific_term_id);
    end unspecific_term_nullified;

   -- HLP-6060: Added missing logic to add new/updated/nullified Unspecific Terms to PI.
    procedure unspecific_term_denullified (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_DENULLIFIED', 'BEGIN Handler UNSPECIFIC_TERM_DENULLIFIED invoked, for p_Unspecific_Term_ID=' || p_unspecific_term_id
        );
      -- Like the disappearance of a Misspelling (undo coding), and creation of a new one
      -- TODO - For now just call created
        unspecific_term_created(p_unspecific_term_id => p_unspecific_term_id);
    end unspecific_term_denullified;

   -- Wrappers for bad naming backwards compatibility

--   -- Rename with Apex to Unspecific
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_CREATED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_CREATED', 'BEGIN INSPECIFIC_TERM_CREATED Old name wrapper, for p_Inspecific_Term_ID=' || p_Inspecific_Term_ID);
--      UNSPECIFIC_TERM_CREATED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_CREATED;

--   -- Rename with Apex to Unspecific
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_UPDATED', 'BEGIN INSPECIFIC_TERM_UPDATED Old name wrapper, for p_Inspecific_Term_ID=' || p_Inspecific_Term_ID);
--      UNSPECIFIC_TERM_UPDATED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_UPDATED;

--   -- Rename with Apex to Unspecific
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_NULLIFIED', 'BEGIN INSPECIFIC_TERM_NULLIFIED Old name wrapper, for p_Inspecific_Term_ID=' || p_Inspecific_Term_ID);
--      UNSPECIFIC_TERM_NULLIFIED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_NULLIFIED;

--   -- Rename with Apex to Unspecific
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_DENULLIFIED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_DENULLIFIED', 'BEGIN INSPECIFIC_TERM_DENULLIFIED Old name wrapper, for p_Inspecific_Term_ID=' || p_Inspecific_Term_ID);
--      UNSPECIFIC_TERM_DENULLIFIED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_DENULLIFIED;

   -- *************************************************** Misspelling event handling ***************************************************

   -- Relevant configs:
   -- CODING_ICSR_DRUG_VIA_SUB_MISSPELLING
   -- CODING_ICSR_DRUG_SUB_VIA_DRUG_MISSPELLING

   -- Product Misspelling Created (master proc, now redundant)
    procedure prd_misspelling_created (
        p_misspelling_name in varchar2
    ) is
    begin
        log_debug('PRD_MISSPELLING_CREATED', 'BEGIN REDUNDANT Handler PRD_MISSPELLING_CREATED invoked, for Term=' || p_misspelling_name
        );
      -- Redundant
    end prd_misspelling_created;

   -- Wrapper, now redundant
    procedure prd_misspelling_created (
        p_mpd_pi_misspelling_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRD_MISSPELLING_CREATED',
                  'BEGIN REDUNDANT Handler PRD_MISSPELLING_CREATED invoked, for p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_pi_misspelling_id
                  ));
      -- Redundant, no need to do the lookup below
        return;

      -- Lookup Misspelling Name
        select
            m.misspelling_name
        into v_term
        from
            mpd_pi_misspelling m
        where
            m.mpd_pi_misspelling_id = p_mpd_pi_misspelling_id;

      -- Code ICSRs + MIRs
        prd_misspelling_created(p_misspelling_name => v_term);
    end prd_misspelling_created;

   -- Wrapper, now redundant
    procedure prd_misspelling_updated (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        prd_misspelling_created(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);
    end prd_misspelling_updated;

   -- Wrapper, now redundant
    procedure prd_misspelling_nullified (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
      -- TODO
        prd_misspelling_created(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);
    end prd_misspelling_nullified;

   -- Wrapper, now redundant
    procedure prd_misspelling_denullified (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
      -- TODO
        prd_misspelling_created(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);
    end prd_misspelling_denullified;

   -- Substance Misspelling Created (master proc, now redundant)
    procedure sub_misspelling_created (
        p_misspelling_name in varchar2
    ) is
    begin
        log_debug('SUB_MISSPELLING_CREATED', 'BEGIN REDUNDANT Handler SUB_MISSPELLING_CREATED invoked, for Term=' || p_misspelling_name
        );
      -- Redundant
    end sub_misspelling_created;

   -- Wrapper, now redundant
    procedure sub_misspelling_created (
        p_mpd_sub_name_misspelling_id in number
    ) is
        v_term varchar2(4000 char);
    begin
      -- Lookup Misspelling Name
        select
            m.misspelling_name
        into v_term
        from
            mpd_substance_name_misspelling m
        where
            m.mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id;

        sub_misspelling_created(p_misspelling_name => v_term);
    end sub_misspelling_created;

   -- Wrapper, now redundant
    procedure sub_misspelling_updated (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
      -- TODO
        sub_misspelling_created(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
    end sub_misspelling_updated;

   -- Wrapper, now redundant
    procedure sub_misspelling_nullified (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
      -- TODO
        sub_misspelling_created(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
    end sub_misspelling_nullified;

   -- Wrapper, now redundant
    procedure sub_misspelling_denullified (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
      -- TODO
        sub_misspelling_created(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
    end sub_misspelling_denullified;

   -- ####################################################################### ACTIONS #######################################################################


   -- *************************************************** Product Drug/Device Misspelling actions ***************************************************

    function create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) return number is

        v_term     varchar2(2000 char) := upper(trim(p_term));
        v_tgt_term varchar2(2000 char) := upper(trim(p_target_term));
        v_user_id  varchar2(2000 char) := trim(p_user);
        v_pk       number;
        v_new_ts   timestamp := current_timestamp;
        v_count    number;
    begin
        log_debug('CREATE_MISSPELLING',
                  'BEGIN p_Term="'
                  || p_term
                  || '", p_Target_Term="'
                  || p_target_term
                  || '", p_Org_ID='
                  || to_char(p_org_id)
                  || ', p_User='
                  || p_user);

        savepoint pre_misspelling;
        if
            ( v_term is not null )
            and ( v_tgt_term is not null )
            and ( v_term <> v_tgt_term )
        then

         -- Nullify any existing Misspelling of the same name, regardless of target (avoid conflicts)
            update mpd_pi_misspelling tgt
            set
                tgt.nullified_date = v_new_ts,
                tgt.nullified_by = v_user_id,
                tgt.last_modified_date = v_new_ts
            where
                    tgt.misspelling_name = v_term
                and tgt.nullified_date is null;

            v_count := sql%rowcount;
            if v_count > 0 then
                log_info('CREATE_MISSPELLING',
                         'Nullified '
                         || halo_db_util.format_number(v_count)
                         || ' existing Misspellings, having Term='
                         || v_term);
            end if;

         -- Create new / Update existing Misspelling of the desired name, to the desired target
            merge into mpd_pi_misspelling tgt
            using (
                select
                    v_term     misspelling_name,
                    v_tgt_term standard_name,
                    p_org_id   owner_org_id,
                    v_user_id  user_id,
                    v_new_ts   created_date,
                    v_new_ts   updated_date,
                    v_new_ts   last_modified_date
                from
                    dual
            ) src on ( ( src.misspelling_name = tgt.misspelling_name )
                       and ( src.standard_name = tgt.standard_name ) )
            when matched then update
            set tgt.owner_org_id = src.owner_org_id,
                tgt.nullified_date = null,
                tgt.updated_date = src.updated_date,
                tgt.updated_by = src.user_id,
                tgt.last_modified_date = src.last_modified_date
            when not matched then
            insert (
                tgt.mpd_pi_misspelling_id,
                tgt.misspelling_name,
                tgt.standard_name,
                tgt.created_date,
                tgt.created_by,
                tgt.owner_org_id,
                tgt.last_modified_date )
            values
                ( seq_mpd_pi_misspelling_pk.nextval,
                  src.misspelling_name,
                  src.standard_name,
                  src.created_date,
                  src.user_id,
                  src.owner_org_id,
                  src.last_modified_date );

            v_count := sql%rowcount;
            log_info('CREATE_MISSPELLING',
                     'Created/Updated '
                     || halo_db_util.format_number(v_count)
                     || ' Misspellings, having Term='
                     || v_term);

         -- Get the PK for this Misspelling
            select
                max(tgt.mpd_pi_misspelling_id)
            into v_pk
            from
                mpd_pi_misspelling tgt
            where
                    tgt.misspelling_name = v_term
                and tgt.standard_name = v_tgt_term
                and tgt.nullified_date is null
            having
                max(tgt.mpd_pi_misspelling_id) is not null;

            log_debug('CREATE_MISSPELLING',
                      'Misspelling PK='
                      || to_char(v_pk)
                      || ', for Term='
                      || v_term);

         -- Trigger the Event
            log_debug('CREATE_MISSPELLING',
                      'Triggering EVENT_MANAGEMENT.PRD_MISSPELLING_CREATED for Misspelling PK='
                      || to_char(v_pk)
                      || ', (for Term='
                      || v_term
                      || ')...');

            event_management.prd_misspelling_created(p_mpd_pi_misspelling_id => v_pk);
         --EVENT_MANAGEMENT.PRD_MISSPELLING_CREATED (p_Misspelling_Name => v_pk);
         
         -- All successful; commit!
            log_info('CREATE_MISSPELLING',
                     'Misspelling "'
                     || p_term
                     || '" successfully created for "'
                     || p_target_term
                     || '".  (MPD_PI_MISSPELLING_ID='
                     || to_char(v_pk)
                     || ')');

            commit;
        else
            log_warn('CREATE_MISSPELLING',
                     'Source or Target term are NULL, or are the same; nothing to do!  (p_Term="'
                     || p_term
                     || '", p_Target_Term="'
                     || p_target_term
                     || '", p_Org_ID='
                     || to_char(p_org_id)
                     || ', p_User='
                     || p_user
                     || ')');
        end if;

      -- Return result
        return v_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_misspelling;
            log_error('CREATE_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end create_misspelling;

    procedure create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) is
        v_pk number;
    begin
        v_pk := create_misspelling(
            p_term        => p_term,
            p_target_term => p_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );
    end create_misspelling;

   -- Called by TBR in Apex!
    procedure create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_user        in varchar2
    ) is
    begin
        create_misspelling(
            p_term        => p_term,
            p_target_term => p_target_term,
            p_org_id      => null,
            p_user        => p_user
        );
    exception
        when others then
         -- Log Error
            log_error('CREATE_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_misspelling;

    procedure create_misspelling (
        p_term      in varchar2,
        p_mpd_pi_id in number,
        p_org_id    in number,
        p_user      in varchar2
    ) is
        v_target_term varchar2(2000 char);
    begin

      -- Get Drug Preferred Name 
        v_target_term := mpd_lookups.get_pi_name(p_mpd_pi_id => p_mpd_pi_id);

      -- Create Misspelling
        create_misspelling(
            p_term        => p_term,
            p_target_term => v_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );

    exception
        when others then
         -- Log Error
            log_error('CREATE_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_misspelling;

    procedure create_misspelling (
        p_term             in varchar2,
        p_mpd_pi_halo_code in varchar2,
        p_org_id           in number,
        p_user             in varchar2
    ) is
        v_target_term varchar2(2000 char);
    begin

      -- Get Drug Preferred Name
        v_target_term := mpd_pi_sp.get_pi_id(p_halo_code => p_mpd_pi_halo_code);

      -- Create Misspelling
        create_misspelling(
            p_term        => p_term,
            p_target_term => v_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );

    exception
        when others then
         -- Log Error
            log_error('CREATE_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_misspelling;

    procedure auto_misspelling_drug (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) is

        v_term        varchar2(2000 char) := upper(trim(p_term));
        v_target_term varchar2(2000 char) := upper(trim(p_target_term));
        v_similarity  number;
    begin
        if
            ( v_term is not null )
            and ( v_target_term is not null )
            and ( v_term <> v_target_term )
        then
            v_similarity := halo_db_util.compare_strings(v_term, v_target_term);
            if v_similarity >= k_auto_misspelling_threshold then
                create_misspelling(
                    p_term        => v_term,
                    p_target_term => v_target_term,
                    p_org_id      => p_org_id,
                    p_user        => nvl(p_user, 'AUTO')
                );

            end if;

        end if;
    exception
        when others then
         -- Log Error
            log_error('AUTO_MISSPELLING_DRUG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end auto_misspelling_drug;

   -- *** NULLIFY MISSPELLING ***

   -- Main by Term PK
    procedure nullify_misspelling (
        p_mpd_pi_misspelling_id in number,
        p_user                  in varchar2
    ) is

        v_user_id varchar2(2000 char) := trim(p_user);
        v_new_ts  timestamp := current_timestamp;
        v_count   number;
    begin

      -- Mark Misspelling as nullified
        update mpd_pi_misspelling
        set
            nullified_date = v_new_ts,
            nullified_by = v_user_id,
            last_modified_date = v_new_ts
        where
                mpd_pi_misspelling_id = p_mpd_pi_misspelling_id
            and nullified_date is null;

        v_count := sql%rowcount;

      -- Call knock-on events (recoding of ICSRs having same term)
        event_management.prd_misspelling_nullified(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);

      -- All successful; commit!
        log_info('NULLIFY_MISSPELLING',
                 'Nullified Product Misspelling (p_MPD_PI_Misspelling_ID='
                 || p_mpd_pi_misspelling_id
                 || ', p_User='
                 || p_user
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

        commit;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end nullify_misspelling;

   -- Wrapper without User ID
    procedure nullify_misspelling (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        nullify_misspelling(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user                  => null
        );
    end nullify_misspelling;

   -- Main by Term Name
    procedure nullify_misspelling (
        p_term in varchar2,
        p_user in varchar2
    ) is

        v_term    varchar2(2000 char) := upper(trim(p_term));
        v_user_id varchar2(2000 char) := trim(p_user);
        v_new_ts  timestamp := current_timestamp;
        v_count   number := 0;
    begin
        log_debug('NULLIFY_MISSPELLING', 'BEGIN p_Term='
                                         || p_term
                                         || ', p_User='
                                         || p_user);

      -- Loop through Misspellings just in case there is more than one
      -- Cant call NULLIFY_MISSPELLING by PK because it would commit the transaction for each Misspelling.
        for c_rec in (
            select
                mpd_pi_misspelling_id
            from
                mpd_pi_misspelling m
            where
                    upper(misspelling_name) = v_term
                and nullified_date is null
        ) loop

         -- Mark Misspelling as nullified
            update mpd_pi_misspelling
            set
                nullified_date = v_new_ts,
                nullified_by = v_user_id,
                last_modified_date = v_new_ts
            where
                mpd_pi_misspelling_id = c_rec.mpd_pi_misspelling_id;

            v_count := v_count + sql%rowcount;

         -- Call knock-on events (recoding of ICSRs having same term)
            event_management.prd_misspelling_nullified(p_mpd_pi_misspelling_id => c_rec.mpd_pi_misspelling_id);
        end loop;

      -- All successful; commit!
        log_info('NULLIFY_MISSPELLING',
                 'Nullified Product Misspelling (p_Term='
                 || p_term
                 || ', p_User='
                 || p_user
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

        commit;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end nullify_misspelling;

   -- Wrapper without User ID
    procedure nullify_misspelling (
        p_term in varchar2
    ) is
    begin
        nullify_misspelling(
            p_term => p_term,
            p_user => null
        );
    end nullify_misspelling;

   -- *** DENULLIFY MISSPELLING ***

   -- Main
    procedure denullify_misspelling (
        p_mpd_pi_misspelling_id in number,
        p_user                  in varchar2
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number := 0;
    begin
        log_debug('DENULLIFY_MISSPELLING', 'BEGIN p_MPD_PI_Misspelling_ID='
                                           || p_mpd_pi_misspelling_id
                                           || ', p_User='
                                           || p_user);

      -- Mark Misspelling as denullified
        update mpd_pi_misspelling
        set
            nullified_date = null,
            last_modified_date = v_new_ts
        where
                mpd_pi_misspelling_id = p_mpd_pi_misspelling_id
            and nullified_date is not null;

        v_count := sql%rowcount;
        event_management.prd_misspelling_denullified(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);

      -- All successful; commit!
        log_info('DENULLIFY_MISSPELLING',
                 'Denullified Product Misspelling (p_MPD_PI_Misspelling_ID='
                 || to_char(p_mpd_pi_misspelling_id)
                 || ', p_User='
                 || p_user
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

        commit;
    exception
        when others then
         -- Log Error
            log_error('DENULLIFY_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end denullify_misspelling;

   -- Wrapper without User ID
    procedure denullify_misspelling (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        denullify_misspelling(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user                  => null
        );
    end denullify_misspelling;

   -- *************************************************** Substance Misspellings ***************************************************   

    function create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) return number is

        v_term     varchar2(2000 char) := upper(trim(p_term));
        v_tgt_term varchar2(2000 char) := upper(trim(p_target_term));
        v_user_id  varchar2(2000 char) := trim(p_user);
        v_pk       number;
        v_new_ts   timestamp := current_timestamp;
    begin
        log_debug('CREATE_SUB_MISSPELLING',
                  'BEGIN p_Term='
                  || p_term
                  || ', p_Target_Term='
                  || p_target_term
                  || ', p_Org_ID='
                  || to_char(p_org_id)
                  || ', p_User='
                  || p_user);

        savepoint pre_sub_misspelling;
        if
            ( v_term is not null )
            and ( v_tgt_term is not null )
            and ( v_term <> v_tgt_term )
        then

         -- Nullify any existing Misspelling of the same name, regardless of target (avoid conflicts)
            update mpd_substance_name_misspelling tgt
            set
                tgt.nullified_date = v_new_ts,
                tgt.nullified_by = v_user_id,
                tgt.last_modified_date = v_new_ts
            where
                    upper(tgt.misspelling_name) = v_term
                and tgt.nullified_date is null;

         -- Create new / Update existing Misspelling of the desired name, to the desired target
            merge into mpd_substance_name_misspelling tgt
            using (
                select
                    v_new_ts   created_date,
                    v_term     misspelling_name,
                    v_tgt_term standard_name,
                    p_org_id   owner_org_id,
                    v_user_id  user_id,
                    v_new_ts   updated_date,
                    v_new_ts   last_modified_date
                from
                    dual
            ) src on ( ( src.misspelling_name = upper(tgt.misspelling_name) )
                       and ( src.standard_name = upper(tgt.standard_name) ) )
            when matched then update
            set tgt.owner_org_id = src.owner_org_id,
                tgt.nullified_date = null,
                tgt.updated_date = src.updated_date,
                tgt.updated_by = src.user_id,
                tgt.last_modified_date = src.last_modified_date
            when not matched then
            insert (
                tgt.mpd_substance_name_misspelling_id,
                tgt.misspelling_name,
                tgt.standard_name,
                tgt.created_date,
                tgt.created_by,
                tgt.owner_org_id,
                tgt.last_modified_date )
            values
                ( seq_mpd_substance_name_misspelling_pk.nextval,
                  src.misspelling_name,
                  src.standard_name,
                  src.created_date,
                  src.user_id,
                  src.owner_org_id,
                  src.last_modified_date );

         -- Get the PK for this Misspelling
            select
                max(mpd_substance_name_misspelling_id)
            into v_pk
            from
                mpd_substance_name_misspelling
            where
                    upper(misspelling_name) = v_term
                and upper(standard_name) = v_tgt_term
                and nullified_date is null;

         -- Trigger the Event
            event_management.sub_misspelling_created(p_mpd_sub_name_misspelling_id => v_pk);
         
         -- All successful; commit!
            commit;
        else
            log_debug('CREATE_SUB_MISSPELLING', 'Source or Target term are NULL, or are the same; nothing to do!');
        end if;

        log_debug('CREATE_SUB_MISSPELLING',
                  'Success.  Misspelling PK=' || to_char(v_pk));
        return v_pk;
    exception
        when others then
         -- Log Error
            rollback to pre_sub_misspelling;
            log_error('CREATE_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end create_sub_misspelling;

    procedure create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) is
        v_pk number;
    begin
        v_pk := create_sub_misspelling(
            p_term        => p_term,
            p_target_term => p_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );
    end create_sub_misspelling;

   -- Called by TBR in Apex!
    procedure create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_user        in varchar2
    ) is
    begin
        create_sub_misspelling(
            p_term        => p_term,
            p_target_term => p_target_term,
            p_org_id      => null,
            p_user        => p_user
        );
    exception
        when others then
         -- Log Error
            log_error('CREATE_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_sub_misspelling;

    procedure create_sub_misspelling (
        p_term             in varchar2,
        p_mpd_substance_id in number,
        p_org_id           in number,
        p_user             in varchar2
    ) is
        v_target_term varchar2(2000 char);
    begin

      -- Get Substance Preferred Name 
        v_target_term := mpd_lookups.get_sub_name_by_id(p_mpd_substance_id => p_mpd_substance_id);

      -- Create Misspelling
        create_sub_misspelling(
            p_term        => p_term,
            p_target_term => v_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );

    exception
        when others then
         -- Log Error
            log_error('CREATE_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_sub_misspelling;

    procedure create_sub_misspelling (
        p_term                    in varchar2,
        p_mpd_substance_halo_code in varchar2,
        p_org_id                  in number,
        p_user                    in varchar2
    ) is
        v_target_term varchar2(2000 char);
    begin

      -- Get Substance Preferred Name
        v_target_term := mpd_lookups.get_sub_name_by_code(p_mpd_halo_code_sub => p_mpd_substance_halo_code);

      -- Create Misspelling
        create_sub_misspelling(
            p_term        => p_term,
            p_target_term => v_target_term,
            p_org_id      => p_org_id,
            p_user        => p_user
        );

    exception
        when others then
         -- Log Error
            log_error('CREATE_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_sub_misspelling;

    procedure auto_misspelling_substance (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) is

        v_term        varchar2(2000 char) := upper(trim(p_term));
        v_target_term varchar2(2000 char) := upper(trim(p_target_term));
        v_similarity  number;
    begin
        if
            ( v_term is not null )
            and ( v_target_term is not null )
            and ( v_term <> v_target_term )
        then
            v_similarity := halo_db_util.compare_strings(v_term, v_target_term);
            if v_similarity >= k_auto_misspelling_threshold then
                create_sub_misspelling(
                    p_term        => v_term,
                    p_target_term => v_target_term,
                    p_org_id      => p_org_id,
                    p_user        => nvl(p_user, 'AUTO')
                );

            end if;

        end if;
    exception
        when others then
         -- Log Error
            log_error('AUTO_MISSPELLING_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end auto_misspelling_substance;

   -- *** NULLIFY SUBSTANCE MISSPELLING

   -- Main by PK
    procedure nullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number,
        p_user                        in varchar2
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number;
    begin
        log_debug('NULLIFY_SUB_MISSPELLING',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User='
                  || p_user);

      -- Mark Misspelling as nullified
        update mpd_substance_name_misspelling
        set
            nullified_date = v_new_ts,
            nullified_by = p_user,
            last_modified_date = v_new_ts
        where
                mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id
            and nullified_date is null;

        v_count := sql%rowcount;
        log_info('NULLIFY_SUB_MISSPELLING',
                 'Nullified Substance Misspelling (p_MPD_Sub_Name_Misspelling_ID='
                 || to_char(p_mpd_sub_name_misspelling_id)
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

      -- Call knock-on events (recoding of ICSRs having same term)
        event_management.sub_misspelling_nullified(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);

      -- All successful; commit!
        commit;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end nullify_sub_misspelling;

   -- Wrapper without User ID
    procedure nullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        nullify_sub_misspelling(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user                        => null
        );
    end nullify_sub_misspelling;

   -- Main by Term text
    procedure nullify_sub_misspelling (
        p_term in varchar2,
        p_user in varchar2
    ) is

        v_term   varchar2(2000 char) := upper(trim(p_term));
        v_new_ts timestamp := current_timestamp;
        v_count  number := 0;
    begin
        log_debug('NULLIFY_SUB_MISSPELLING', 'BEGIN p_Term='
                                             || p_term
                                             || ', p_User='
                                             || p_user);

      -- Loop through Misspellings just in case there is more than one
      -- Cant call NULLIFY_SUB_MISSPELLING by PK because it would commit the transaction for each Misspelling.
        for c_rec in (
            select
                mpd_substance_name_misspelling_id
            from
                mpd_substance_name_misspelling m
            where
                    upper(misspelling_name) = v_term
                and nullified_date is null
        ) loop

         -- Mark Misspelling as nullified
            update mpd_substance_name_misspelling
            set
                nullified_date = v_new_ts,
                nullified_by = p_user,
                last_modified_date = v_new_ts
            where
                mpd_substance_name_misspelling_id = c_rec.mpd_substance_name_misspelling_id;

            v_count := v_count + sql%rowcount;

         -- Call knock-on events (recoding of ICSRs having same term)
            event_management.sub_misspelling_nullified(p_mpd_sub_name_misspelling_id => c_rec.mpd_substance_name_misspelling_id);
        end loop;

      -- All successful; commit!
        log_info('NULLIFY_SUB_MISSPELLING',
                 'Nullified Substance Misspelling (p_Term='
                 || p_term
                 || ', p_User='
                 || p_user
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

        commit;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end nullify_sub_misspelling;

   -- Wrapper without User ID
    procedure nullify_sub_misspelling (
        p_term in varchar2
    ) is
    begin
        nullify_sub_misspelling(
            p_term => p_term,
            p_user => null
        );
    end nullify_sub_misspelling;

   -- *** DENULLIFY SUBSTANCE MISSPELLING

    procedure denullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number,
        p_user                        in varchar2
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number;
    begin
        log_debug('DENULLIFY_SUB_MISSPELLING',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User='
                  || p_user);

      -- Mark Misspelling as denullified
        update mpd_substance_name_misspelling
        set
            nullified_date = null,
            last_modified_date = v_new_ts
        where
                mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id
            and nullified_date is not null;

        v_count := sql%rowcount;
        log_info('DENULLIFY_SUB_MISSPELLING',
                 'Denullified Substance Misspelling (p_MPD_Sub_Name_Misspelling_ID='
                 || to_char(p_mpd_sub_name_misspelling_id)
                 || '), Updated '
                 || to_char(v_count)
                 || ' rows!');

      -- Call knock-on events (recoding of ICSRs having same term)
        event_management.sub_misspelling_denullified(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);

      -- All successful; commit!
        commit;
    exception
        when others then
         -- Log Error
            log_error('DENULLIFY_SUB_MISSPELLING',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware - called by Apex!
         --RAISE;      
    end denullify_sub_misspelling;

   -- Wrapper without User ID
    procedure denullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        denullify_sub_misspelling(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user                        => null
        );
    end denullify_sub_misspelling;

   -- *************************************************** Device Misspellings ***************************************************

   -- TO DO

   -- *************************************************** Unspecific Terms ***************************************************

   -- *** CREATE UNSPECIFIC TERM ***

    procedure create_unspecific_term (
        p_unspecific_term in varchar2,
        p_org_id          in number,
        p_user_id         in varchar2,
        p_mpd_message_id  in number
    ) is

        v_pk          number;
        v_term        varchar2(2000 char) := upper(trim(p_unspecific_term));
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('CREATE_UNSPECIFIC_TERM',
                  'BEGIN p_Unspecific_Term='
                  || to_char(p_unspecific_term)
                  || ', p_Org_ID='
                  || to_char(p_org_id)
                  || ', p_User_ID='
                  || to_char(p_user_id)
                  || ', p_MPD_Message_ID='
                  || to_char(p_mpd_message_id));

      -- Check if term exists already
        begin
            select
                mpd_pi_inspecific_term_id
            into v_pk
            from
                mpd_pi_inspecific_term
            where
                inspecific_term = v_term;

        exception
            when others then
                null;
        end;

        if v_pk is not null then
         -- Update existing
            update mpd_pi_inspecific_term
            set
                owner_org_id = p_org_id,
                created_by = p_user_id,
                nullified_date = null,
                nullified_by = null,
                last_modified_date = v_change_date
            where
                mpd_pi_inspecific_term_id = v_pk;

        else
         -- Insert new
            v_pk := seq_mpd_pi_inspecific_term_pk.nextval;
            insert into mpd_pi_inspecific_term tgt (
                tgt.mpd_pi_inspecific_term_id,
                tgt.inspecific_term,
                tgt.owner_org_id,
                tgt.created_by,
                tgt.created_date,
                tgt.last_modified_date
            ) values ( v_pk,
                       v_term,
                       p_org_id,
                       p_user_id,
                       v_change_date,
                       v_change_date );

        end if;

      -- Trigger the Event
        event_management.unspecific_term_created(
            p_unspecific_term_id => v_pk,
            p_user_id            => p_user_id,
            p_mpd_message_id     => null
        );

        commit;
    exception
        when others then
         -- Log Error
            log_error('CREATE_UNSPECIFIC_TERM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end create_unspecific_term;

--   -- Wrapper for old name
--   PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_Org_ID IN NUMBER, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      CREATE_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term, p_Org_ID => p_Org_ID, p_User_ID => p_User_ID);
--   END CREATE_INSPECIFIC_TERM;

   -- Wrapper without Org
--   PROCEDURE CREATE_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      CREATE_UNSPECIFIC_TERM (p_Unspecific_Term => p_Unspecific_Term, p_Org_ID => NULL, p_User_ID => NULL);   -- Calling main;  extra params needed
--   END CREATE_UNSPECIFIC_TERM;

--   -- Wrapper without Org for old name
--   PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      CREATE_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term, p_User_ID => p_User_ID);
--   END CREATE_INSPECIFIC_TERM;

   -- Wrapper without Org + User ID
--   PROCEDURE CREATE_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2) IS
--   BEGIN
--      CREATE_UNSPECIFIC_TERM (p_Unspecific_Term => p_Unspecific_Term, p_Org_ID => NULL, p_User_ID => NULL);   -- Calling main;  extra params needed
--   END CREATE_UNSPECIFIC_TERM;

--   -- Wrapper without Org + User ID for old name
--   PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      CREATE_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term);
--   END CREATE_INSPECIFIC_TERM;

   -- *** NULLIFY UNSPECIFIC TERM ***

   -- Main for term as NUMBER
   -- Used by Apex Halo 5
    procedure nullify_unspecific_term (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
        v_change_date timestamp := current_timestamp;
    begin
        log_debug('NULLIFY_UNSPECIFIC_TERM', 'BEGIN p_Unspecific_Term_ID='
                                             || p_unspecific_term_id
                                             || ', p_User_ID='
                                             || p_user_id);

      -- Mark Misspelling as nullified
        update mpd_pi_inspecific_term
        set
            nullified_date = v_change_date,
            nullified_by = p_user_id,
            last_modified_date = v_change_date
        where
                mpd_pi_inspecific_term_id = p_unspecific_term_id
            and nullified_date is null;

      -- Trigger the Event
        event_management.unspecific_term_nullified(
            p_unspecific_term_id => p_unspecific_term_id,
            p_user_id            => p_user_id,
            p_mpd_message_id     => p_mpd_message_id
        );

        commit;
    end nullify_unspecific_term;

--   -- Wrapper for old name
--   PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID => p_Inspecific_Term_ID, p_User_ID => p_User_ID);
--   END NULLIFY_INSPECIFIC_TERM;

--   -- Wrapper without User ID
--   PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID => p_Unspecific_Term_ID, p_User_ID => NULL);   -- Calling main;  extra params needed
--   END NULLIFY_UNSPECIFIC_TERM;

--   -- Wrapper without User ID for old name
--   PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      -- Call new name, same params
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END NULLIFY_INSPECIFIC_TERM;

   -- Main for term as VARCHAR2
--   PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2) IS
--
--      v_change_date   TIMESTAMP := CURRENT_TIMESTAMP;
--
--   BEGIN
--
--      -- Mark Misspelling as nullified
--      UPDATE MPD_PI_INSPECIFIC_TERM TGT SET
--         NULLIFIED_DATE = CURRENT_TIMESTAMP,
--         NULLIFIED_BY = p_User_ID,
--         LAST_MODIFIED_DATE = v_change_date
--      WHERE UPPER(INSPECIFIC_TERM) = UPPER(p_Unspecific_Term)
--      AND   NULLIFIED_DATE IS NULL;
--
--   END NULLIFY_UNSPECIFIC_TERM;

--   -- Wrapper for old name
--   PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term, p_User_ID => p_User_ID);
--   END NULLIFY_INSPECIFIC_TERM;

   -- Wrapper without User ID
--   PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2) IS
--   BEGIN
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term => p_Unspecific_Term, p_User_ID => NULL);   -- Calling main;  extra params needed
--   END NULLIFY_UNSPECIFIC_TERM;

--   -- Wrapper without User ID for old name
--   PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2) IS
--   BEGIN
--      -- Call new name, same params
--      NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term);
--   END NULLIFY_INSPECIFIC_TERM;

   -- *** DENULLIFY UNSPECIFIC TERM ***

   -- Main with Term as NUMBER
   -- Used by Apex Halo 5
    procedure denullify_unspecific_term (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('DENULLIFY_UNSPECIFIC_TERM', 'BEGIN p_Unspecific_Term_ID=' || p_unspecific_term_id);

      -- Mark Misspelling as nullified
        update mpd_pi_inspecific_term
        set
            nullified_date = null,
            nullified_by = null,
            last_modified_date = current_timestamp
        where
                mpd_pi_inspecific_term_id = p_unspecific_term_id
            and nullified_date is not null;

      -- Trigger the Event
        event_management.unspecific_term_denullified(
            p_unspecific_term_id => p_unspecific_term_id,
            p_user_id            => p_user_id,
            p_mpd_message_id     => p_mpd_message_id
        );

        commit;
    end denullify_unspecific_term;

--   -- Wrapper for old name
--   PROCEDURE DENULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      -- Call new name, same params
--      DENULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END DENULLIFY_INSPECIFIC_TERM;

--   -- Main for term as VARCHAR2
--   PROCEDURE DENULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2) IS
--
--   BEGIN
--      LOG_DEBUG ('DENULLIFY_UNSPECIFIC_TERM', 'BEGIN p_Unspecific_Term=' || p_Unspecific_Term);
--
--      -- Mark Misspelling as nullified
--      UPDATE MPD_PI_INSPECIFIC_TERM SET
--         NULLIFIED_DATE = NULL,
--         NULLIFIED_BY = NULL,
--         LAST_MODIFIED_DATE = CURRENT_TIMESTAMP
--      WHERE INSPECIFIC_TERM = p_Unspecific_Term
--      AND   NULLIFIED_DATE IS NOT NULL;
--
--   END DENULLIFY_UNSPECIFIC_TERM;

--   -- Wrapper for old name
--   PROCEDURE DENULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2) IS
--   BEGIN
--      DENULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term => p_Inspecific_Term);
--   END DENULLIFY_INSPECIFIC_TERM;

   -- *** JOB SCHEDULE STUFF ***

    procedure delete_job_schedule is
    begin
        log_debug('JOB_SCHEDULE', 'Calling HALO_DB_UTIL.JOB_SCHEDULE with "'
                                  || k_delete_job_name
                                  || '" and "'
                                  || k_delete_job_str
                                  || '"...');

        halo_db_util.job_schedule(k_delete_job_name, k_delete_job_str, 'PLSQL_BLOCK');
    end delete_job_schedule;

    procedure start_scheduled_delete_job is
    begin
        log_debug('START_SCHEDULED_JOB', 'Calling HALO_DB_UTIL.START_SCHEDULED_JOB...');
        halo_db_util.start_scheduled_job(k_delete_job_name);
    end start_scheduled_delete_job;

    procedure stop_scheduled_delete_job is
    begin
        halo_db_util.stop_scheduled_job(k_delete_job_name);
    end stop_scheduled_delete_job;

    procedure delete_all_background is
    begin
        log_debug('DELETE_ALL_BACKGROUND', 'Calling DELETE_JOB_SCHEDULE...');
        delete_job_schedule;
        log_debug('DELETE_ALL_BACKGROUND', 'Calling START_SCHEDULED_DELETE_JOB...');
        start_scheduled_delete_job;
    end delete_all_background;

end product_management;
/

