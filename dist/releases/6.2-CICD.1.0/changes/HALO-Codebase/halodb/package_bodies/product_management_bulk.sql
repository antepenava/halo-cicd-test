-- liquibase formatted sql
-- changeset HALODB:1764325156819 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\product_management_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/product_management_bulk.sql:null:d451bc2c57cbb2cc255a70f7f98fe358222973c0:create

create or replace package body halodb.product_management_bulk is
/******************************************************************************
   NAME:       PRODUCT_MANAGEMENT_BULK
   PURPOSE:    Management of entities in the Medicinal Product Dictionary.
               Provide services implementation, and Execute actions for events.
               Some actions are delegated - see HALO.MPD_PI_SP.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   5.0        2024/05/13  lomaxd     56. Improved DELETE_PHARM_FORMS (remove FK references).  Changed Source sub-queries to EXISTS.
   4.9        2024/04/09  lomaxd     55. Eliminated INPUT_KEY.  HLP-8669: Rework long string indexes to use SUBSTR to avoid Key too long error.
   4.8        2024/02/27  lomaxd     54. Added DO_CIDX_MPD_SUBSTANCE, DO_CIDX_MPD_SUBSTANCE_NAME, DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING.
   4.7        2024/02/20  lomaxd     53. Lots of minor fixes to index creation, and missing PKs.  Also standard Job scheduling procs.
   4.62       2024/02/18  lomaxd     52. Drop indexes on MPD_PI prior to delete.
   4.61       2023/12/20  lomaxd     51. Use Constant for Product Type.
   4.6        2023/11/29  lomaxd     50. Added public procedure DO_IDX_MPD_MP_MPID.
   4.5        2023/11/16  lomaxd     49. Added ALIGN_SEQs for all MPD tables (moved from MPD_PI_SP_BULK).
   4.4        2023/09/26  lomaxd     48. New package instance PRODUCT_MANAGEMENT_BULK for just cross-entity operations like TRUNCATE all.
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

    procedure align_seqs is
    begin
        log_debug('ALIGN_SEQS', 'BEGIN');

      -- Source data
        log_debug('ALIGN_SEQS', 'Aligning Sequences for source data...');
        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'GOM_PROCESS_MASTER',
            p_column_name    => 'MASTER_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'GOM_PROCESS_MASTER_SEQ'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MESSAGE_RESULT',
            p_column_name    => 'MPD_MESSAGE_RESULT_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MESSAGE_RESULT_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MESSAGE',
            p_column_name    => 'MPD_MESSAGE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MESSAGE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SCI_ING_GRP_ING',
            p_column_name    => 'MPD_SCI_ING_GRP_ING_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SCI_ING_GRP_ING_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SCI_ING_GRP',
            p_column_name    => 'MPD_SCI_ING_GRP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SCI_ING_GRP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_column_name    => 'MPD_SUBSTANCE_GROUP_SUBSTANCE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SUBSTANCE_GROUP_SUBSTANCE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_GROUP',
            p_column_name    => 'MPD_SUBSTANCE_GROUP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SUBSTANCE_GROUP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_NAME',
            p_column_name    => 'MPD_SUBSTANCE_NAME_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SUBSTANCE_NAME_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_SUBID',
            p_column_name    => 'MPD_SUBSTANCE_SUBID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SUBSTANCE_SUBID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_ING',
            p_column_name    => 'MPD_MP_PP_ING_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PP_ING_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE',
            p_column_name    => 'MPD_SUBSTANCE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_SUBSTANCE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PREV_DEV_PRD',
            p_column_name    => 'MPD_MP_PREV_DEV_PRD_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PREV_DEV_PRD_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_ATC',
            p_column_name    => 'MPD_MP_ATC_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_ATC_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_IND',
            p_column_name    => 'MPD_MP_IND_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_IND_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_MPID',
            p_column_name    => 'MPD_MP_MPID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_MPID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_NAME',
            p_column_name    => 'MPD_MP_NAME_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_NAME_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PACKAGE',
            p_column_name    => 'MPD_MP_PACKAGE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PACKAGE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_PHPID',
            p_column_name    => 'MPD_MP_PP_PHPID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PP_PHPID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_ROA',
            p_column_name    => 'MPD_MP_PP_ROA_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PP_ROA_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP',
            p_column_name    => 'MPD_MP_PP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP',
            p_column_name    => 'MPD_MP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_LICENSE',
            p_column_name    => 'MPD_MP_LICENSE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_LICENSE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_GROUP',
            p_column_name    => 'MPD_MP_GROUP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'SEQ_MPD_MP_GROUP_PK'
        );

        log_info('ALIGN_SEQS', 'Aligning Sequences for source data...   ...done!');
        log_debug('ALIGN_SEQS', 'END');
    end align_seqs;

    procedure clear_refs_medicines is
        v_count number;
    begin
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references...');
        log_debug('CLEAR_REFS_MEDICINES', 'Uncoding all Substances/Drugs/Devices...');
        icsr_coding_bulk.uncode_map_substance;
        icsr_coding_bulk.uncode_map_drug;
        log_info('CLEAR_REFS_MEDICINES', 'Uncoding all Substances/Drugs/Devices...   ...done!');

      --   MPD_SP
      --
      --   MPD_PI
      --   MPD_SCI_ING_GRP
      --   MPD_SP
      --   MPD_SP_ING
      --   MPD_SP_LINK_MP_PP
      --   MPD_SP_LINK_PI
      --   MPD_SUBSTANCE

      -- Clear PK forward-references: MPD_SP_ID

      -- Clear MPD_PI.MPD_SP_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_PI.MPD_SP_ID to MPD_SP...');
        update /*+ FULL(TGT) */ mpd_pi tgt
        set
            tgt.mpd_sp_id = null
        where
            tgt.mpd_sp_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_PI.MPD_SP_ID to MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_SCI_ING_GRP.MPD_SP_ID
        log_debug('MPD_SCI_ING_GRP', 'Clearing references from MPD_SCI_ING_GRP.MPD_SP_ID to MPD_SP...');
        update /*+ FULL(TGT) */ mpd_sci_ing_grp tgt
        set
            tgt.mpd_sp_id = null
        where
            tgt.mpd_sp_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_SCI_ING_GRP.MPD_SP_ID to MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_SUBSTANCE.MPD_SP_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_SP_ID to MPD_SP...');
        update /*+ FULL(TGT) */ mpd_substance tgt
        set
            tgt.mpd_sp_id = null
        where
            tgt.mpd_sp_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_SUBSTANCE.MPD_SP_ID to MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      --   MPD_PI
      --
      --   MAP_REPORTED_DEVICE
      --   MAP_REPORTED_TERM
      --   MPD_DEVICE
      --   MPD_MP
      --   MPD_MP_GROUP
      --   MPD_MP_PP
      --   MPD_PI
      --   MPD_PI_LINK_DEVICE
      --   MPD_PI_LINK_MP
      --   MPD_SCI_ING_GRP
      --   MPD_SP
      --   MPD_SP_LINK_PI
      --   MPD_SUBSTANCE

      -- Clear PK forward-references: MPD_PI_ID

      -- Clear MAP_REPORTED_TERM.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ map_reported_term tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_MP.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_mp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_MP_GROUP.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_mp_group tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_MP_PP.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_mp_pp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_SCI_ING_GRP.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_sci_ing_grp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_SP.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_sp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear MPD_SUBSTANCE.MPD_PI_ID
        log_debug('CLEAR_REFS_MEDICINES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for all but Devices...');
        update /*+ FULL(TGT) */ mpd_substance tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and not exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_MEDICINES',
                 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for all but Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_info('CLEAR_REFS_MEDICINES', 'Clearing references...   ...done!');
    exception
        when others then
         -- Log Error
            log_error('CLEAR_REFS_MEDICINES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clear_refs_medicines;

    procedure clear_refs_devices is
        v_count number;
    begin
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references...');
        log_debug('CLEAR_REFS_DEVICES', 'Uncoding all Substances/Drugs/Devices...');
        mir_coding_bulk.uncode_devices;
        log_info('CLEAR_REFS_DEVICES', 'Uncoding all Substances/Drugs/Devices...   ...done!');

      --   MPD_PI
      --
      --   MAP_REPORTED_DEVICE
      --   MAP_REPORTED_TERM
      --   MPD_DEVICE
      --   MPD_MP
      --   MPD_MP_GROUP
      --   MPD_MP_PP
      --   MPD_PI
      --   MPD_PI_LINK_DEVICE
      --   MPD_PI_LINK_MP
      --   MPD_SCI_ING_GRP
      --   MPD_SP
      --   MPD_SP_LINK_PI
      --   MPD_SUBSTANCE

      -- Clear PK forward-references: MPD_PI_ID

      -- Clear Device PI references in MAP_REPORTED_TERM
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ map_reported_term tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MAP_REPORTED_TERM.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear Device PI references in MPD_MP
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_mp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_MP.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear Device PI references in MPD_MP_GROUP
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_mp_group tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_MP_GROUP.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear Device PI references in MPD_MP_PP
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_mp_pp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_MP_PP.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear Device PI references in MPD_SCI_ING_GRP
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_sci_ing_grp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_SCI_ING_GRP.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear Device PI references in MPD_SP
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_sp tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_SP.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
         

      -- Clear Device PI references in MPD_SUBSTANCE
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_substance tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null
            and exists (
                select
                    1
                from
                    mpd_pi pi
                where
                        pi.mpd_pi_id = tgt.mpd_pi_id
                    and ( ( pi.product_type_id = halo.mpd_pi_sp.k_product_type_device_id )
                          or ( pi.name_variation_type_id >= halo.mpd_pi_sp.k_pi_nvt_dev_pn_id ) )
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_SUBSTANCE.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');

      -- Clear PK forward-references: MPD_PI_ID
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MPD_DEVICE.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ mpd_device tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MPD_DEVICE.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CLEAR_REFS_DEVICES', 'Clearing references from MAP_REPORTED_DEVICE.MPD_PI_ID to MPD_PI for Devices...');
        update /*+ FULL(TGT) */ map_reported_device tgt
        set
            mpd_pi_id = null
        where
            tgt.mpd_pi_id is not null;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAR_REFS_DEVICES',
                 'Clearing references from MAP_REPORTED_DEVICE.MPD_PI_ID to MPD_PI for Devices...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_info('CLEAR_REFS_DEVICES', 'Clearing references...   ...done!');
    exception
        when others then
         -- Log Error
            log_error('CLEAR_REFS_DEVICES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clear_refs_devices;

    procedure clear_refs_all is
    begin
        log_debug('CLEAR_REFS_ALL', 'Clearing references...');
        clear_refs_medicines;
        clear_refs_devices;
        log_info('CLEAR_REFS_ALL', 'Clearing references...   ...done!');
    exception
        when others then
         -- Log Error
            log_error('CLEAR_REFS_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clear_refs_all;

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
            and tgt.master_coreprocess in ( halo.master.k_cp_entities_id, halo.master.k_cp_products_id );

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

    procedure do_cidx_mpd_substance is
        v_count number := 0;
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE', 'BEGIN');

      -- Unlock all stats on MPD_SUBSTANCE
        halo_db_util.unlock_stats('MPD_SUBSTANCE');

      -- *** DOMAIN INDEXES *** - Build or Refresh

      -- Create context index for SUBSTANCE_NAME to search inside string
        log_debug('DO_CIDX_MPD_SUBSTANCE', 'Creating Domain/Text Indexes on MPD_SUBSTANCE.SUBSTANCE_NAME (may take a long time)...');
        v_count := halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_CIDX_MPD_SUBSTANCE', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_PRN ON MPD_SUBSTANCE TGT (SUBSTANCE_PREFERRED_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        );

      -- Already existed?  HALO_DB_UTIL.EXEC_NO_ERR_F returns -1 if error creating index [because it already exists]
        if v_count > -1 then
         -- Just refresh the index
            do_idx_mpd_substance_pn_ctx_refresh;
            do_idx_mpd_substance_pn_ctx_optimize;
        end if;
        log_info('DO_CIDX_MPD_SUBSTANCE', 'Creating Domain/Text Indexes on MPD_SUBSTANCE (may take a long time)...   ...done!');
        log_debug('DO_CIDX_MPD_SUBSTANCE', 'END');
    end do_cidx_mpd_substance;

    procedure do_idx_mpd_substance is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_PK ON MPD_SUBSTANCE TGT (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE ADD CONSTRAINT MPD_SUBSTANCE_PK PRIMARY KEY (MPD_SUBSTANCE_ID) USING INDEX IDX_MPD_SUBSTANCE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE MODIFY CONSTRAINT MPD_SUBSTANCE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE MODIFY CONSTRAINT MPD_SUBSTANCE_PK VALIDATE'
        );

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
        log_debug('DO_IDX_MPD_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE...');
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

        log_info('DO_IDX_MPD_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE...   ...done!');

      -- Do Domain/Context Indexes
        do_cidx_mpd_substance;

      -- Analyze Table
        halo_db_util.analyze_table('MPD_SUBSTANCE', 100);
        log_debug('DO_IDX_MPD_SUBSTANCE', 'END');
    end do_idx_mpd_substance;

    procedure do_idx_mpd_substance_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_SUBSTANCE_DELETE_LOG
        log_debug('DO_IDX_MPD_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_SUBSTANCE_DELETE_LOG', 'END');
    end do_idx_mpd_substance_delete_log;

    procedure do_idx_mpd_substance_subid is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_SUBID_PK ON MPD_SUBSTANCE_SUBID TGT (MPD_SUBSTANCE_SUBID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_SUBID ADD CONSTRAINT MPD_SUBSTANCE_SUBID_PK PRIMARY KEY (MPD_SUBSTANCE_SUBID_ID) USING INDEX IDX_MPD_SUBSTANCE_SUBID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_SUBID MODIFY CONSTRAINT MPD_SUBSTANCE_SUBID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_SUBID MODIFY CONSTRAINT MPD_SUBSTANCE_SUBID_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID', 'Creating indexes on MPD_SUBSTANCE_SUBID...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_SUBID_UNQ ON MPD_SUBSTANCE_SUBID TGT (MPD_SUBSTANCE_ID, PUBLIC_SUBID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_MPD_ST_SOURCE_ID ON MPD_SUBSTANCE_SUBID TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_MPD_SUBSTANCE_ID ON MPD_SUBSTANCE_SUBID TGT (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID ON MPD_SUBSTANCE_SUBID TGT (PUBLIC_SUBID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_SOURCE_KEY ON MPD_SUBSTANCE_SUBID TGT (MPD_ST_SOURCE_ID, SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_SUBID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUBSTANCE_SUBID_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_SUBID TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_SUBID', 'Creating indexes on MPD_SUBSTANCE_SUBID...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_SUBID');
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID', 'END');
    end do_idx_mpd_substance_subid;

    procedure do_idx_mpd_substance_subid_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG', 'BEGIN');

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
        log_debug('DO_IDX_MPD_SUBSTANCE_SUBID_DELETE_LOG', 'END');
    end do_idx_mpd_substance_subid_delete_log;

    procedure do_cidx_mpd_substance_name is
        v_count number := 0;
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME', 'BEGIN');

      -- Unlock all stats on MPD_SUBSTANCE_NAME
        halo_db_util.unlock_stats('MPD_SUBSTANCE_NAME');

      -- *** DOMAIN INDEXES *** - Build or Refresh

      -- Create context index for SUBSTANCE_NAME to search inside string
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME', 'Creating Domain/Text Indexes on MPD_SUBSTANCE_NAME.SUBSTANCE_NAME (may take a long time)...'
        );
        v_count := halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_CIDX_MPD_SUBSTANCE_NAME', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_NAME ON MPD_SUBSTANCE_NAME TGT (SUBSTANCE_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        );

      -- Already existed?  HALO_DB_UTIL.EXEC_NO_ERR_F returns -1 if error creating index [because it already exists]
        if v_count > -1 then
         -- Just refresh the index
            do_idx_mpd_substance_name_ctx_refresh;
            do_idx_mpd_substance_name_ctx_optimize;
        end if;
        log_info('DO_CIDX_MPD_SUBSTANCE_NAME', 'Creating Domain/Text Indexes on MPD_SUBSTANCE_NAME (may take a long time)...   ...done!'
        );
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME', 'END');
    end do_cidx_mpd_substance_name;

    procedure do_idx_mpd_substance_name is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_NAME_PK ON MPD_SUBSTANCE_NAME TGT (MPD_SUBSTANCE_NAME_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME ADD CONSTRAINT MPD_SUBSTANCE_NAME_PK PRIMARY KEY (MPD_SUBSTANCE_NAME_ID) USING INDEX IDX_MPD_SUBSTANCE_NAME_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME MODIFY CONSTRAINT MPD_SUBSTANCE_NAME_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME MODIFY CONSTRAINT MPD_SUBSTANCE_NAME_PK VALIDATE'
        );
      
      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME', 'Creating indexes on MPD_SUBSTANCE_NAME...');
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

        log_info('DO_IDX_MPD_SUBSTANCE_NAME', 'Creating indexes on MPD_SUBSTANCE_NAME...   ...done!');

      -- Do Domain/Context Indexes
        do_cidx_mpd_substance_name;

      -- Analyze Table
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME', 100);
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME', 'END');
    end do_idx_mpd_substance_name;

    procedure do_idx_mpd_substance_name_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_SUBSTANCE_NAME_DELETE_LOG
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME_DELETE_LOG');
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_DELETE_LOG', 'END');
    end do_idx_mpd_substance_name_delete_log;

    procedure do_cidx_mpd_substance_name_misspelling is
        v_count number := 0;
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'BEGIN');

      -- Unlock all stats on MPD_SUBSTANCE_NAME_MISSPELLING
        halo_db_util.unlock_stats('MPD_SUBSTANCE_NAME_MISSPELLING');

      -- *** DOMAIN INDEXES *** - Build or Refresh

      -- Create context index for SUBSTANCE_NAME to search inside string
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'Creating Domain/Text Indexes on MPD_SUBSTANCE_NAME_MISSPELLING.SUBSTANCE_NAME (may take a long time)...'
        );
        v_count := halo_db_util.exec_no_err_f(k_module_name, k_package_name, 'DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_MPD_SUBSTANCE_NAME_MISSPELLING ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (SUBSTANCE_NAME) INDEXTYPE IS CTXSYS.CONTEXT'
        );

      -- Already existed?  HALO_DB_UTIL.EXEC_NO_ERR_F returns -1 if error creating index [because it already exists]
        if v_count > -1 then
         -- Just refresh the index
            do_idx_mpd_substance_name_misspelling_ctx_refresh;
            do_idx_mpd_substance_name_misspelling_ctx_optimize;
        end if;
        log_info('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'Creating Domain/Text Indexes on MPD_SUBSTANCE_NAME_MISSPELLING (may take a long time)...   ...done!'
        );
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'END');
    end do_cidx_mpd_substance_name_misspelling;

    procedure do_idx_mpd_substance_name_misspelling is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_PK ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MPD_SUBSTANCE_NAME_MISSPELLING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME_MISSPELLING ADD CONSTRAINT MPD_SUBSTANCE_NAME_MISSPELLING_PK PRIMARY KEY (MPD_SUBSTANCE_NAME_MISSPELLING_ID) USING INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME_MISSPELLING MODIFY CONSTRAINT MPD_SUBSTANCE_NAME_MISSPELLING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_NAME_MISSPELLING MODIFY CONSTRAINT MPD_SUBSTANCE_NAME_MISSPELLING_PK VALIDATE'
        );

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
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_NAME_MISSPELLING_UNQ ON MPD_SUBSTANCE_NAME_MISSPELLING TGT (MISSPELLING_NAME, MPD_SOURCE_ID, NULLIFIED_DATE) LOGGING PARALLEL TABLESPACE TS_HALO_MPD'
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

        log_info('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'Creating indexes on DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING...   ...done!');

      -- Do Domain/Context Indexes
        do_cidx_mpd_substance_name_misspelling;

      -- Analyze Table
        halo_db_util.analyze_table('MPD_SUBSTANCE_NAME_MISSPELLING', 100);
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'END');
    end do_idx_mpd_substance_name_misspelling;

    procedure do_idx_mpd_substance_name_misspelling_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG...'
        );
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
        log_debug('DO_IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG', 'END');
    end do_idx_mpd_substance_name_misspelling_delete_log;

    procedure do_idx_mpd_mp is
    begin
        log_debug('DO_IDX_MPD_MP', 'BEGIN');

      -- Create Constraints:  Surrogate PK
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
            p_cmd         => 'ALTER TABLE MPD_MP ADD CONSTRAINT MPD_MP_PK PRIMARY KEY (MPD_MP_ID) USING INDEX IDX_MPD_MP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'ALTER TABLE MPD_MP MODIFY CONSTRAINT MPD_MP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'ALTER TABLE MPD_MP MODIFY CONSTRAINT MPD_MP_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_MP', 'Creating indexes on MPD_MP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MR_AK ON MPD_MP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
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
        log_debug('DO_IDX_MPD_MP', 'END');
    end do_idx_mpd_mp;

    procedure do_idx_mpd_mp_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_DELETE_LOG', 'BEGIN');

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
        log_debug('DO_IDX_MPD_MP_DELETE_LOG', 'END');
    end do_idx_mpd_mp_delete_log;

    procedure do_idx_mpd_license is
    begin
        log_debug('DO_IDX_MPD_LICENSE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_PK ON MPD_MP_LICENSE TGT (MPD_MP_LICENSE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'ALTER TABLE MPD_MP_LICENSE ADD CONSTRAINT MPD_MP_LICENSE_PK PRIMARY KEY (MPD_MP_LICENSE_ID) USING INDEX IDX_MPD_MP_LICENSE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'ALTER TABLE MPD_MP_LICENSE MODIFY CONSTRAINT MPD_MP_LICENSE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'ALTER TABLE MPD_MP_LICENSE MODIFY CONSTRAINT MPD_MP_LICENSE_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_LICENSE', 'Creating indexes on MPD_MP_LICENSE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_PK ON MPD_MP_LICENSE TGT (MPD_MP_LICENSE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_MR_AK ON MPD_MP_LICENSE TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_HALO_CODE ON MPD_MP_LICENSE TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_AUTH_NUM_COUNTRY ON MPD_MP_LICENSE TGT (AUTH_NUM, AUTH_COUNTRY_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_SOURCE_ID ON MPD_MP_LICENSE TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_LICENSE_LAST_MODIFIED_DATE ON MPD_MP_LICENSE TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_LICENSE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX MPD_MP_LICENSE_WHODRUG_MPID ON MPD_MP_LICENSE TGT (WHODRUG_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_LICENSE', 'Creating indexes on MPD_MP_LICENSE...   ...done!');
        halo_db_util.analyze_table('MPD_MP_LICENSE');
        log_debug('DO_IDX_MPD_LICENSE', 'END');
    end do_idx_mpd_license;

    procedure do_idx_mpd_license_delete_log is
    begin
        log_debug('DO_IDX_MPD_LICENSE_DELETE_LOG', 'BEGIN');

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
        log_debug('DO_IDX_MPD_LICENSE_DELETE_LOG', 'END');
    end do_idx_mpd_license_delete_log;

    procedure do_idx_mpd_mp_group is
    begin
        log_debug('DO_IDX_MPD_MP_GROUP', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_GROUP_PK ON MPD_MP_GROUP TGT (MPD_MP_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'ALTER TABLE MPD_MP_GROUP ADD CONSTRAINT MPD_MP_GROUP_PK PRIMARY KEY (MPD_MP_GROUP_ID) USING INDEX IDX_MPD_MP_GROUP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'ALTER TABLE MPD_MP_GROUP MODIFY CONSTRAINT MPD_MP_GROUP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'ALTER TABLE MPD_MP_GROUP MODIFY CONSTRAINT MPD_MP_GROUP_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_GROUP', 'Creating indexes on MPD_MP_GROUP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_GRP_MR_AK ON MPD_MP_GROUP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_MASTER_ID ON MPD_MP_GROUP TGT (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_HALO_CODE ON MPD_MP_GROUP TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_SOURCE_ID ON MPD_MP_GROUP TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_GROUP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_GRP_LAST_MODIFIED_DATE ON MPD_MP_GROUP TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_GROUP', 'Creating indexes on MPD_MP_GROUP...   ...done!');
        halo_db_util.analyze_table('MPD_MP_GROUP');
        log_debug('DO_IDX_MPD_MP_GROUP', 'END');
    end do_idx_mpd_mp_group;

    procedure do_idx_mpd_mp_group_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'BEGIN');

      -- Create indexes
        log_debug('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'Creating indexes on MPD_MP_GROUP_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'Creating indexes on MPD_MP_GROUP_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_MP_GROUP_DELETE_LOG');
        log_debug('DO_IDX_MPD_MP_GROUP_DELETE_LOG', 'END');
    end do_idx_mpd_mp_group_delete_log;

    procedure do_idx_mpd_sci_ing_grp is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_PK ON MPD_SCI_ING_GRP TGT (MPD_SCI_ING_GRP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP ADD CONSTRAINT MPD_SCI_ING_GRP_PK PRIMARY KEY (MPD_SCI_ING_GRP_ID) USING INDEX IDX_MPD_SCI_ING_GRP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP MODIFY CONSTRAINT MPD_SCI_ING_GRP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP MODIFY CONSTRAINT MPD_SCI_ING_GRP_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_SCI_ING_GRP', 'Creating indexes on MPD_SCI_ING_GRP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_MR_AK ON MPD_SCI_ING_GRP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_MASTER_ID ON MPD_SCI_ING_GRP TGT (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SOURCE_ID ON MPD_SCI_ING_GRP TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SLC ON MPD_SCI_ING_GRP TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_LAST_MODIFIED_DATE ON MPD_SCI_ING_GRP TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );
      -- HLP-8669: Classical index can only use first 1500 characters in AWS/RDS - So a unique constraint including SCIENTIFIC_CODE cannot work.
        if k_use_substr_indexes then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
                p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SCI_CODE ON MPD_SCI_ING_GRP TGT (SUBSTR(SCIENTIFIC_CODE, 1, 1500)) LOGGING TABLESPACE TS_HALO_MPD;'
            );
        else
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'DO_IDX_MPD_SCI_ING_GRP',
                p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SCI_CODE ON MPD_SCI_ING_GRP TGT (SCIENTIFIC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
            );
        end if;

        log_info('DO_IDX_MPD_SCI_ING_GRP', 'Creating indexes on MPD_SCI_ING_GRP...   ...done!');
        halo_db_util.analyze_table('MPD_SCI_ING_GRP');
        log_debug('DO_IDX_MPD_SCI_ING_GRP', 'END');
    end do_idx_mpd_sci_ing_grp;

    procedure do_idx_mpd_sci_ing_grp_delete_log is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'BEGIN');

      -- MPD_SCI_ING_GRP_DELETE_LOG
        log_debug('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SCI_ING_GRP_DELETE_LOG');
        log_debug('DO_IDX_MPD_SCI_ING_GRP_DELETE_LOG', 'END');
    end do_idx_mpd_sci_ing_grp_delete_log;

    procedure do_idx_mpd_substance_grp is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_PK ON MPD_SUBSTANCE_GROUP TGT (MPD_SUBSTANCE_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP ADD CONSTRAINT MPD_SUBSTANCE_GROUP_PK PRIMARY KEY (MPD_SUBSTANCE_GROUP_ID) USING INDEX IDX_MPD_SUB_GRP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP MODIFY CONSTRAINT MPD_SUBSTANCE_GROUP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP MODIFY CONSTRAINT MPD_SUBSTANCE_GROUP_PK VALIDATE'
        );

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP', 'Creating indexes on MPD_SUBSTANCE_GROUP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_MR_AK ON MPD_SUBSTANCE_GROUP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_MASTER_ID ON MPD_SUBSTANCE_GROUP TGT (MASTER_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_GROUP TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_BASE_SUB_HALO_CODE ON MPD_SUBSTANCE_GROUP TGT (BASE_SUBSTANCE_HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_HALO_CODE ON MPD_SUBSTANCE_GROUP TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_MPD_ST_SOURCE_ID ON MPD_SUBSTANCE_GROUP TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SLC ON MPD_SUBSTANCE_GROUP TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GRP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_TYPE_ID ON MPD_SUBSTANCE_GROUP TGT (SUBSTANCE_GROUP_TYPE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_GRP', 'Creating indexes on MPD_SUBSTANCE_GROUP...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP');
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP', 'END');
    end do_idx_mpd_substance_grp;

    procedure do_idx_mpd_substance_grp_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'BEGIN');

      -- Create indexes
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP_DELETE_LOG');
        log_debug('DO_IDX_MPD_SUBSTANCE_GRP_DELETE_LOG', 'END');
    end do_idx_mpd_substance_grp_delete_log;

    procedure do_idx_mpd_device is
    begin
        log_debug('DO_IDX_MPD_DEVICE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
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
            p_cmd         => 'ALTER TABLE MPD_DEVICE ADD CONSTRAINT MPD_DEVICE_PK PRIMARY KEY (MPD_DEVICE_ID) USING INDEX IDX_MPD_DEVICE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'ALTER TABLE MPD_DEVICE MODIFY CONSTRAINT MPD_DEVICE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'ALTER TABLE MPD_DEVICE MODIFY CONSTRAINT MPD_DEVICE_PK VALIDATE'
        );

      -- Create indexes on MPD_DEVICE
        log_debug('DO_IDX_MPD_DEVICE', 'Creating indexes on MPD_DEVICE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_MR_AK ON MPD_DEVICE TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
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

        log_info('DO_IDX_MPD_DEVICE', 'Creating indexes on MPD_DEVICE...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE');
        log_debug('DO_IDX_MPD_DEVICE', 'END');
    end do_idx_mpd_device;

    procedure do_idx_mpd_device_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_DEVICE_DELETE_LOG
        log_debug('DO_IDX_MPD_DEVICE_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_DEVICE_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE_DELETE_LOG');
        log_debug('DO_IDX_MPD_DEVICE_DELETE_LOG', 'END');
    end do_idx_mpd_device_delete_log;

    procedure do_idx_mpd_device_batch is
    begin
        log_debug('DO_IDX_MPD_DEVICE_BATCH', 'BEGIN');

      -- Create Constraints:  Surrogate PK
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
            p_cmd         => 'ALTER TABLE MPD_DEVICE_BATCH ADD CONSTRAINT MPD_DEVICE_BATCH_PK PRIMARY KEY (MPD_DEVICE_BATCH_ID) USING INDEX IDX_MPD_DEVICE_BATCH_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'ALTER TABLE MPD_DEVICE_BATCH MODIFY CONSTRAINT MPD_DEVICE_BATCH_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_BATCH',
            p_cmd         => 'ALTER TABLE MPD_DEVICE_BATCH MODIFY CONSTRAINT MPD_DEVICE_BATCH_PK VALIDATE'
        );

      -- Create indexes on MPD_DEVICE_BATCH
        log_debug('DO_IDX_MPD_DEVICE_BATCH', 'Creating indexes on MPD_DEVICE_BATCH...');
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

        log_info('DO_IDX_MPD_DEVICE_BATCH', 'Creating indexes on MPD_DEVICE_BATCH...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE_BATCH');
        log_debug('DO_IDX_MPD_DEVICE_BATCH', 'END');
    end do_idx_mpd_device_batch;

    procedure do_idx_mpd_device_batch_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_DEVICE_BATCH_DELETE_LOG
        log_debug('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'Creating indexes on MPD_DEVICE_BATCH_DELETE_LOG...');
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

        log_info('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'Creating indexes on MPD_DEVICE_BATCH_DELETE_LOG...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE_BATCH_DELETE_LOG');
        log_debug('DO_IDX_MPD_DEVICE_BATCH_DELETE_LOG', 'END');
    end do_idx_mpd_device_batch_delete_log;

    procedure do_idx_mpd_device_devid is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DEVID', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_DEVID_PK ON MPD_DEVICE_DEVID TGT (MPD_DEVICE_DEVID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'ALTER TABLE MPD_DEVICE_DEVID ADD CONSTRAINT MPD_DEVICE_DEVID_PK PRIMARY KEY (MPD_DEVICE_DEVID_ID) USING INDEX IDX_MPD_DEVICE_DEVID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'ALTER TABLE MPD_DEVICE_DEVID MODIFY CONSTRAINT MPD_DEVICE_DEVID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'ALTER TABLE MPD_DEVICE_DEVID MODIFY CONSTRAINT MPD_DEVICE_DEVID_PK VALIDATE'
        );

      -- Create indexes on MPD_DEVICE_DEVID
        log_debug('DO_IDX_MPD_DEVICE_DEVID', 'Creating indexes on MPD_DEVICE_DEVID...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_DEVID_SRC_UNQ ON MPD_DEVICE_DEVID TGT (MPD_DEVICE_ID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DEV_NOM_CS ON MPD_DEVICE_DEVID TGT (MPD_DEVICE_ID, DEVICE_NOMENCLATURE_CODE_SYSTEM) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_DEV_NOM_VALUE ON MPD_DEVICE_DEVID TGT (MPD_DEVICE_ID, DEVICE_NOMENCLATURE_VALUE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_LAST_MODIFIED_DATE ON MPD_DEVICE_DEVID TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_MPD_DEVICE_FK ON MPD_DEVICE_DEVID TGT (MPD_DEVICE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_DEVICE_DEVID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_DEVICE_DEVID_VALUE ON MPD_DEVICE_DEVID TGT (DEVICE_NOMENCLATURE_VALUE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_DEVICE_DEVID', 'Creating indexes on MPD_DEVICE_DEVID...   ...done!');
        halo_db_util.analyze_table('MPD_DEVICE_DEVID');
        log_debug('DO_IDX_MPD_DEVICE_DEVID', 'END');
    end do_idx_mpd_device_devid;

    procedure do_idx_mpd_device_devid_delete_log is
    begin
        log_debug('DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_DEVICE_DEVID_DELETE_LOG
        log_debug('DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG', 'Creating indexes on MPD_DEVICE_DEVID_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_DEVICE_DEVID_DELETE_LOG', 'END');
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
        log_debug('DO_ALL_DEVICE_INDEXES', 'END');
    end do_all_device_indexes;

    procedure do_idx_mpd_mp_atc is
    begin
        log_debug('DO_IDX_MPD_MP_ATC', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_ATC_PK ON MPD_MP_ATC TGT (MPD_MP_ATC_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'ALTER TABLE MPD_MP_ATC ADD CONSTRAINT MPD_MP_ATC_PK PRIMARY KEY (MPD_MP_ATC_ID) USING INDEX IDX_MPD_MP_ATC_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'ALTER TABLE MPD_MP_ATC MODIFY CONSTRAINT MPD_MP_ATC_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'ALTER TABLE MPD_MP_ATC MODIFY CONSTRAINT MPD_MP_ATC_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_ATC
        log_debug('DO_IDX_MPD_MP_ATC', 'Creating indexes on MPD_MP_ATC...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_ATC_UNQ ON MPD_MP_ATC TGT (MPD_MP_ID, ATC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_LAST_MODIFIED_DATE ON MPD_MP_ATC TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_ATC_MPD_MP_ID ON MPD_MP_ATC TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_ATC', 'Creating indexes on MPD_MP_ATC...   ...done!');
        halo_db_util.analyze_table('MPD_MP_ATC');
        log_debug('DO_IDX_MPD_MP_ATC', 'END');
    end do_idx_mpd_mp_atc;

    procedure do_idx_mpd_mp_atc_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_ATC_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_ATC_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_ATC_DELETE_LOG', 'Creating indexes on MPD_MP_ATC_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_ATC_DELETE_LOG', 'END');
    end do_idx_mpd_mp_atc_delete_log;

    procedure do_idx_mpd_mp_ind is
    begin
        log_debug('DO_IDX_MPD_MP_IND', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_IND_PK ON MPD_MP_IND TGT (MPD_MP_IND_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'ALTER TABLE MPD_MP_IND ADD CONSTRAINT MPD_MP_IND_PK PRIMARY KEY (MPD_MP_IND_ID) USING INDEX IDX_MPD_MP_IND_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'ALTER TABLE MPD_MP_IND MODIFY CONSTRAINT MPD_MP_IND_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'ALTER TABLE MPD_MP_IND MODIFY CONSTRAINT MPD_MP_IND_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_IND
        log_debug('DO_IDX_MPD_MP_IND', 'Creating indexes on MPD_MP_IND...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_IND ON MPD_MP_IND_UNQ TGT (MPD_MP_ID, MEDDRA_VERSION, MEDDRA_LEVEL, MEDDRA_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_IND',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_IND_LAST_MODIFIED_DATE ON MPD_MP_IND TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_IND', 'Creating indexes on MPD_MP_IND...   ...done!');
        halo_db_util.analyze_table('MPD_MP_IND');
        log_debug('DO_IDX_MPD_MP_IND', 'END');
    end do_idx_mpd_mp_ind;

    procedure do_idx_mpd_mp_ind_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_IND_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_IND_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_IND_DELETE_LOG', 'Creating indexes on MPD_MP_IND_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_IND_DELETE_LOG', 'END');
    end do_idx_mpd_mp_ind_delete_log;

    procedure do_idx_mpd_mp_mpid is
    begin
        log_debug('DO_IDX_MPD_MP_MPID', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        log_debug('DO_IDX_MPD_MP_MPID', 'Creating indexes on MPD_MP_MPID...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MPID_PK ON MPD_MP_MPID TGT (MPD_MP_MPID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'ALTER TABLE MPD_MP_MPID ADD CONSTRAINT MPD_MP_MPID_PK PRIMARY KEY (MPD_MP_MPID_ID) USING INDEX IDX_MPD_MP_MPID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'ALTER TABLE MPD_MP_MPID MODIFY CONSTRAINT MPD_MP_MPID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'ALTER TABLE MPD_MP_MPID MODIFY CONSTRAINT MPD_MP_MPID_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_MPID
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MPID_UNQ ON MPD_MP_MPID TGT (MPD_MP_ID, MPD_ST_SOURCE_ID, PUBLIC_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_LAST_MODIFIED_DATE ON MPD_MP_MPID TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_MPID ON MPD_MP_MPID TGT (PUBLIC_MPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_MP_ID ON MPD_MP_MPID TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_SLC ON MPD_MP_MPID TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_MPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_MPID_SOURCE_ID ON MPD_MP_MPID TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_MPID', 'Creating indexes on MPD_MP_MPID...   ...done!');
        halo_db_util.analyze_table('MPD_MP_MPID');
        log_debug('DO_IDX_MPD_MP_MPID', 'END');
    end do_idx_mpd_mp_mpid;

    procedure do_idx_mpd_mp_mpid_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_MPID_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_MPID_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_MPID_DELETE_LOG', 'Creating indexes on MPD_MP_MPID_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_MPID_DELETE_LOG', 'END');
    end do_idx_mpd_mp_mpid_delete_log;

    procedure do_idx_mpd_mp_name is
    begin
        log_debug('DO_IDX_MPD_MP_NAME', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_NAME_PK ON MPD_MP_NAME TGT (MPD_MP_NAME_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'ALTER TABLE MPD_MP_NAME ADD CONSTRAINT MPD_MP_NAME_PK PRIMARY KEY (MPD_MP_NAME_ID) USING INDEX IDX_MPD_MP_NAME_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'ALTER TABLE MPD_MP_NAME MODIFY CONSTRAINT MPD_MP_NAME_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'ALTER TABLE MPD_MP_NAME MODIFY CONSTRAINT MPD_MP_NAME_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_NAME
        log_debug('DO_IDX_MPD_MP_NAME', 'Creating indexes on MPD_MP_NAME...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_NAME_UNQ ON MPD_MP_NAME TGT (MPD_MP_NAME_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_LAST_MODIFIED_DATE ON MPD_MP_NAME TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_NAME_MPD_MP_ID ON MPD_MP_NAME TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_PNV ON MPD_MP_NAME TGT (NAME_VARIATION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_LANG ON MPD_MP_NAME TGT (LANGUAGE_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_SLC ON MPD_MP_NAME TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_NAME',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_NAME_SOURCE ON MPD_MP_NAME TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_NAME', 'Creating indexes on MPD_MP_NAME...   ...done!');
        halo_db_util.analyze_table('MPD_MP_NAME');
        log_debug('DO_IDX_MPD_MP_NAME', 'END');
    end do_idx_mpd_mp_name;

    procedure do_idx_mpd_mp_name_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_NAME_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_NAME_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_NAME_DELETE_LOG', 'Creating indexes on MPD_MP_NAME_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_NAME_DELETE_LOG', 'END');
    end do_idx_mpd_mp_name_delete_log;

    procedure do_idx_mpd_mp_package is
    begin
        log_debug('DO_IDX_MPD_MP_PACKAGE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PACKAGE_PK ON MPD_MP_PACKAGE TGT (MPD_MP_PACKAGE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'ALTER TABLE MPD_MP_PACKAGE ADD CONSTRAINT MPD_MP_PACKAGE_PK PRIMARY KEY (MPD_MP_PACKAGE_ID) USING INDEX IDX_MPD_MP_PACKAGE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'ALTER TABLE MPD_MP_PACKAGE MODIFY CONSTRAINT MPD_MP_PACKAGE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'ALTER TABLE MPD_MP_PACKAGE MODIFY CONSTRAINT MPD_MP_PACKAGE_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PACKAGE
        log_debug('DO_IDX_MPD_MP_PACKAGE', 'Creating indexes on MPD_MP_PACKAGE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PACKAGE_UNQ ON MPD_MP_PACKAGE TGT (MPD_MP_ID, PACKAGE_DESCRIPTION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_LAST_MODIFIED_DATE ON MPD_MP_PACKAGE TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PACKAGE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PACKAGE_SLC ON MPD_MP_PACKAGE TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PACKAGE', 'Creating indexes on MPD_MP_PACKAGE...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PACKAGE');
        log_debug('DO_IDX_MPD_MP_PACKAGE', 'END');
    end do_idx_mpd_mp_package;

    procedure do_idx_mpd_mp_package_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PACKAGE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PACKAGE_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PACKAGE_DELETE_LOG', 'Creating indexes on MPD_MP_PACKAGE_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PACKAGE_DELETE_LOG', 'END');
    end do_idx_mpd_mp_package_delete_log;

    procedure do_idx_mpd_mp_pp is
    begin
        log_debug('DO_IDX_MPD_MP_PP', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PK ON MPD_MP_PP TGT (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'ALTER TABLE MPD_MP_PP ADD CONSTRAINT MPD_MP_PP_PK PRIMARY KEY (MPD_MP_PP_ID) USING INDEX IDX_MPD_MP_PP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'ALTER TABLE MPD_MP_PP MODIFY CONSTRAINT MPD_MP_PP_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'ALTER TABLE MPD_MP_PP MODIFY CONSTRAINT MPD_MP_PP_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PP
        log_debug('DO_IDX_MPD_MP_PP', 'Creating indexes on MPD_MP_PP...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_HALO_CODE ON MPD_MP_PP TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_MPD_MP_ID_FK ON MPD_MP_PP TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_MPD_ST_MPD_PHARM_FORM_ID_FK ON MPD_MP_PP TGT (MPD_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_SLC ON MPD_MP_PP TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PI_ID ON MPD_MP_PP TGT (MPD_PI_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_LAST_MODIFIED_DATE ON MPD_MP_PP TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP', 'Creating indexes on MPD_MP_PP...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP');
        log_debug('DO_IDX_MPD_MP_PP', 'END');
    end do_idx_mpd_mp_pp;

    procedure do_idx_mpd_mp_pp_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PP_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PP_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PP_DELETE_LOG', 'Creating indexes on MPD_MP_PP_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PP_DELETE_LOG', 'END');
    end do_idx_mpd_mp_pp_delete_log;

    procedure do_idx_mpd_mp_pp_ing is
    begin
        log_debug('DO_IDX_MPD_MP_PP_ING', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_ING_PK ON MPD_MP_PP_ING TGT (MPD_MP_PP_ING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ING ADD CONSTRAINT MPD_MP_PP_ING_PK PRIMARY KEY (MPD_MP_PP_ING_ID) USING INDEX IDX_MPD_MP_PP_ING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ING MODIFY CONSTRAINT MPD_MP_PP_ING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ING MODIFY CONSTRAINT MPD_MP_PP_ING_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PP_ING
        log_debug('DO_IDX_MPD_MP_PP_ING', 'Creating indexes on MPD_MP_PP_ING...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_MPD_MP_PP_ID_FK ON MPD_MP_PP_ING TGT (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_MPD_SUBSTANCE_FK ON MPD_MP_PP_ING TGT (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ID_ING_SHC ON MPD_MP_PP_ING TGT (MPD_MP_PP_ID, HALO_CODE_SUBSTANCE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_SHC ON MPD_MP_PP_ING TGT (HALO_CODE_SUBSTANCE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ING_LAST_MODIFIED_DATE ON MPD_MP_PP_ING TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ING', 'Creating indexes on MPD_MP_PP_ING...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ING');
        log_debug('DO_IDX_MPD_MP_PP_ING', 'END');
    end do_idx_mpd_mp_pp_ing;

    procedure do_idx_mpd_mp_pp_ing_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PP_ING_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PP_ING_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PP_ING_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ING_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PP_ING_DELETE_LOG', 'END');
    end do_idx_mpd_mp_pp_ing_delete_log;

    procedure do_idx_mpd_mp_pp_phpid is
    begin
        log_debug('DO_IDX_MPD_MP_PP_PHPID', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PHPID_PK ON MPD_MP_PP_PHPID TGT (MPD_MP_PP_PHPID_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_PHPID ADD CONSTRAINT MPD_MP_PP_PHPID_PK PRIMARY KEY (MPD_MP_PP_PHPID_ID) USING INDEX IDX_MPD_MP_PP_PHPID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_PHPID MODIFY CONSTRAINT MPD_MP_PP_PHPID_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_PHPID MODIFY CONSTRAINT MPD_MP_PP_PHPID_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PP_PHPID
        log_debug('DO_IDX_MPD_MP_PP_PHPID', 'Creating indexes on MPD_MP_PP_PHPID...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_PHPID_PHPID_UNQ ON MPD_MP_PP_PHPID TGT (MPD_MP_PP_ID, PUBLIC_PHPID, MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_PHPID_LAST_MODIFIED_DATE ON MPD_MP_PP_PHPID TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_MPD_MP_PP_ID ON MPD_MP_PP_PHPID TGT (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_MPD_ST_SOURCE_ID ON MPD_MP_PP_PHPID TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_PUBLIC_PHPIP ON MPD_MP_PP_PHPID TGT (PUBLIC_PHPID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_PHPID',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_PHPID_SOURCE_KEY ON MPD_MP_PP_PHPID TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_PHPID', 'Creating indexes on MPD_MP_PP_PHPID...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_PHPID');
        log_debug('DO_IDX_MPD_MP_PP_PHPID', 'END');
    end do_idx_mpd_mp_pp_phpid;

    procedure do_idx_mpd_mp_pp_phpid_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PP_PHPID_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG', 'Creating indexes on MPD_MP_PP_PHPID_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PP_PHPID_DELETE_LOG', 'END');
    end do_idx_mpd_mp_pp_phpid_delete_log;

    procedure do_idx_mpd_mp_pp_roa is
    begin
        log_debug('DO_IDX_MPD_MP_PP_ROA', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PP_ROA_PK ON MPD_MP_PP_ROA TGT (MPD_MP_PP_ROA_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ROA ADD CONSTRAINT MPD_MP_PP_ROA_PK PRIMARY KEY (MPD_MP_PP_ROA_ID) USING INDEX IDX_MPD_MP_PP_ROA_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ROA MODIFY CONSTRAINT MPD_MP_PP_ROA_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'ALTER TABLE MPD_MP_PP_ROA MODIFY CONSTRAINT MPD_MP_PP_ROA_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PP_ROA
        log_debug('DO_IDX_MPD_MP_PP_ROA', 'Creating indexes on MPD_MP_PP_ROA...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MP_PP_ROA_MPD_MP_PP_ID ON MPD_MP_PP_ROA TGT (MPD_MP_PP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PP_ROA',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PP_ROA_LAST_MODIFIED_DATE ON MPD_MP_PP_ROA TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PP_ROA', 'Creating indexes on MPD_MP_PP_ROA...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PP_ROA');
        log_debug('DO_IDX_MPD_MP_PP_ROA', 'END');
    end do_idx_mpd_mp_pp_roa;

    procedure do_idx_mpd_mp_pp_roa_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PP_ROA_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PP_ROA_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PP_ROA_DELETE_LOG', 'Creating indexes on MPD_MP_PP_ROA_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PP_ROA_DELETE_LOG', 'END');
    end do_idx_mpd_mp_pp_roa_delete_log;

    procedure do_idx_mpd_mp_prev_dev_prd is
    begin
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PREV_DEV_PRD_PK ON MPD_MP_PREV_DEV_PRD TGT (MPD_MP_PREV_DEV_PRD_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'ALTER TABLE MPD_MP_PREV_DEV_PRD ADD CONSTRAINT MPD_MP_PREV_DEV_PRD_PK PRIMARY KEY (MPD_MP_PREV_DEV_PRD_ID) USING INDEX IDX_MPD_MP_PREV_DEV_PRD_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'ALTER TABLE MPD_MP_PREV_DEV_PRD MODIFY CONSTRAINT MPD_MP_PREV_DEV_PRD_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'ALTER TABLE MPD_MP_PREV_DEV_PRD MODIFY CONSTRAINT MPD_MP_PREV_DEV_PRD_PK VALIDATE'
        );

      -- Create indexes on MPD_MP_PREV_DEV_PRD
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD', 'Creating indexes on MPD_MP_PREV_DEV_PRD...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_PREV_DEV_PRD_UNQ ON MPD_MP_PREV_DEV_PRD TGT (MPD_MP_ID, OTHER_MPDID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_MPD_MP_ID_FK ON MPD_MP_PREV_DEV_PRD TGT (MPD_MP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_LAST_MODIFIED_DATE ON MPD_MP_PREV_DEV_PRD TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_MP_PREV_DEV_PRD',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MP_PREV_DEV_PRD_SLC ON MPD_MP_PREV_DEV_PRD TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_MP_PREV_DEV_PRD', 'Creating indexes on MPD_MP_PREV_DEV_PRD...   ...done!');
        halo_db_util.analyze_table('MPD_MP_PREV_DEV_PRD');
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD', 'END');
    end do_idx_mpd_mp_prev_dev_prd;

    procedure do_idx_mpd_mp_prev_dev_prd_delete_log is
    begin
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_MP_PREV_DEV_PRD_DELETE_LOG
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG', 'Creating indexes on MPD_MP_PREV_DEV_PRD_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG', 'END');
    end do_idx_mpd_mp_prev_dev_prd_delete_log;

    procedure do_idx_mpd_pi_unspecific_term is
    begin
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_INSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_INSPECIFIC_TERM_PK ON MPD_PI_INSPECIFIC_TERM TGT (MPD_PI_INSPECIFIC_TERM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_INSPECIFIC_TERM',
            p_cmd         => 'ALTER TABLE MPD_PI_INSPECIFIC_TERM ADD CONSTRAINT MPD_PI_INSPECIFIC_TERM_PK PRIMARY KEY (MPD_PI_INSPECIFIC_TERM_ID) USING INDEX IDX_MPD_PI_INSPECIFIC_TERM_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_INSPECIFIC_TERM',
            p_cmd         => 'ALTER TABLE MPD_PI_INSPECIFIC_TERM MODIFY CONSTRAINT MPD_PI_INSPECIFIC_TERM_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_INSPECIFIC_TERM',
            p_cmd         => 'ALTER TABLE MPD_PI_INSPECIFIC_TERM MODIFY CONSTRAINT MPD_PI_INSPECIFIC_TERM_PK VALIDATE'
        );

      -- Create indexes on MPD_PI_UNSPECIFIC_TERM
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'Creating indexes on MPD_PI_INSPECIFIC_TERM...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_INSPECIFIC_TERM_UNQ ON MPD_PI_INSPECIFIC_TERM TGT (INSPECIFIC_TERM, NULLIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_UNSPECIFIC_TERM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_INSPECIFIC_TERM_LAST_MODIFIED_DATE ON MPD_PI_INSPECIFIC_TERM TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'Creating indexes on MPD_PI_INSPECIFIC_TERM...   ...done!');
        halo_db_util.analyze_table('MPD_PI_INSPECIFIC_TERM');
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM', 'END');
    end do_idx_mpd_pi_unspecific_term;

    procedure do_idx_mpd_pi_unspecific_term_delete_log is
    begin
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_PI_UNSPECIFIC_TERM_DELETE_LOG
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG', 'Creating indexes on MPD_PI_INSPECIFIC_TERM_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_PI_UNSPECIFIC_TERM_DELETE_LOG', 'END');
    end do_idx_mpd_pi_unspecific_term_delete_log;

    procedure do_idx_mpd_pi_misspelling is
    begin
        log_debug('DO_IDX_MPD_PI_MISSPELLING', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_MISSPELLING_PK ON MPD_PI_MISSPELLING TGT (MPD_PI_MISSPELLING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_PI_MISSPELLING ADD CONSTRAINT MPD_PI_MISSPELLING_PK PRIMARY KEY (MPD_PI_MISSPELLING_ID) USING INDEX IDX_MPD_PI_MISSPELLING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_PI_MISSPELLING MODIFY CONSTRAINT MPD_PI_MISSPELLING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'ALTER TABLE MPD_PI_MISSPELLING MODIFY CONSTRAINT MPD_PI_MISSPELLING_PK VALIDATE'
        );

      -- Create indexes on MPD_PI_MISSPELLING
        log_debug('DO_IDX_MPD_PI_MISSPELLING', 'Creating indexes on MPD_PI_MISSPELLING...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_PI_MISSPELLING ON MPD_PI_MISSPELLING_UNQ TGT (MISSPELLING_NAME, NULLIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );   -- MPD_ST_SOURCE_ID?
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_FK_SRC ON MPD_PI_MISSPELLING TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_LAST_MODIFIED_DATE ON MPD_PI_MISSPELLING TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_OWNER ON MPD_PI_MISSPELLING TGT (OWNER_ORG_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_NAME ON MPD_PI_MISSPELLING TGT (MISSPELLING_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_NAME_U ON MPD_PI_MISSPELLING TGT (UPPER(MISSPELLING_NAME)) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_STD_NAME ON MPD_PI_MISSPELLING TGT (STANDARD_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_PI_MISSPELLING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_PI_MISSPELLING_STD_NAME_U ON MPD_PI_MISSPELLING TGT (UPPER(STANDARD_NAME)) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_PI_MISSPELLING', 'Creating indexes on MPD_PI_MISSPELLING...   ...done!');
        halo_db_util.analyze_table('MPD_PI_MISSPELLING');
        log_debug('DO_IDX_MPD_PI_MISSPELLING', 'END');
    end do_idx_mpd_pi_misspelling;

    procedure do_idx_mpd_pi_misspelling_delete_log is
    begin
        log_debug('DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_PI_MISSPELLING_DELETE_LOG
        log_debug('DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG', 'Creating indexes on MPD_PI_MISSPELLING_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_PI_MISSPELLING_DELETE_LOG', 'END');
    end do_idx_mpd_pi_misspelling_delete_log;

    procedure do_idx_mpd_sci_ing_grp_ing is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_ING_PK ON MPD_SCI_ING_GRP_ING TGT (MPD_SCI_ING_GRP_ING_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP_ING ADD CONSTRAINT MPD_SCI_ING_GRP_ING_PK PRIMARY KEY (MPD_SCI_ING_GRP_ING_ID) USING INDEX IDX_MPD_SCI_ING_GRP_ING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP_ING MODIFY CONSTRAINT MPD_SCI_ING_GRP_ING_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'ALTER TABLE MPD_SCI_ING_GRP_ING MODIFY CONSTRAINT MPD_SCI_ING_GRP_ING_PK VALIDATE'
        );

      -- Create indexes on MPD_SCI_ING_GRP_ING
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING', 'Creating indexes on MPD_SCI_ING_GRP_ING...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_ING_MR_AK ON MPD_SCI_ING_GRP_ING TGT (MASTER_ID, REVISION, MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_MR ON MPD_SCI_ING_GRP_ING TGT (MASTER_ID, REVISION) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_MPD_SCI_ING_GRP_FK ON MPD_SCI_ING_GRP_ING TGT (MPD_SCI_ING_GRP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_SUBSTANCE_FK ON MPD_SCI_ING_GRP_ING TGT (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_HALO_CODE ON MPD_SCI_ING_GRP_ING TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SCI_ING_GRP_ING',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SCI_ING_GRP_ING_LAST_MODIFIED_DATE ON MPD_SCI_ING_GRP_ING TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SCI_ING_GRP_ING', 'Creating indexes on MPD_SCI_ING_GRP_ING...   ...done!');
        halo_db_util.analyze_table('MPD_SCI_ING_GRP_ING');
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING', 'END');
    end do_idx_mpd_sci_ing_grp_ing;

    procedure do_idx_mpd_sci_ing_grp_ing_delete_log is
    begin
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_SCI_ING_GRP_ING_DELETE_LOG
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG', 'Creating indexes on MPD_SCI_ING_GRP_ING_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG', 'END');
    end do_idx_mpd_sci_ing_grp_ing_delete_log;

    procedure do_idx_mpd_st_admin_route is
    begin
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_ADMIN_ROUTE_PK ON MPD_ST_ADMIN_ROUTE TGT (MPD_ST_ADMIN_ROUTE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'ALTER TABLE MPD_ST_ADMIN_ROUTE ADD CONSTRAINT MPD_ST_ADMIN_ROUTE_PK PRIMARY KEY (MPD_ST_ADMIN_ROUTE_ID) USING INDEX IDX_MPD_ST_ADMIN_ROUTE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'ALTER TABLE MPD_ST_ADMIN_ROUTE MODIFY CONSTRAINT MPD_ST_ADMIN_ROUTE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'ALTER TABLE MPD_ST_ADMIN_ROUTE MODIFY CONSTRAINT MPD_ST_ADMIN_ROUTE_PK VALIDATE'
        );

      -- Create indexes on MPD_ST_ADMIN_ROUTE
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE', 'Creating indexes on MPD_ST_ADMIN_ROUTE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_HALO_CODE ON MPD_ST_ADMIN_ROUTE TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_NAME ON MPD_ST_ADMIN_ROUTE TGT (ADMIN_ROUTE_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_SOURCE_ID ON MPD_ST_ADMIN_ROUTE TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_SLC ON MPD_ST_ADMIN_ROUTE TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ADMIN_ROUTE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ADMIN_ROUTE_LAST_MODIFIED_DATE ON MPD_ST_ADMIN_ROUTE TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ADMIN_ROUTE', 'Creating indexes on MPD_ST_ADMIN_ROUTE...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ADMIN_ROUTE');
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE', 'END');
    end do_idx_mpd_st_admin_route;

    procedure do_idx_mpd_st_admin_route_delete_log is
    begin
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_ST_ADMIN_ROUTE_DELETE_LOG
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG', 'Creating indexes on MPD_ST_ADMIN_ROUTE_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG', 'END');
    end do_idx_mpd_st_admin_route_delete_log;

    procedure do_idx_mpd_st_atc is
    begin
        log_debug('DO_IDX_MPD_ST_ATC', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_ATC_PK ON MPD_ST_ATC TGT (MPD_ST_ATC_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'ALTER TABLE MPD_ST_ATC ADD CONSTRAINT MPD_ST_ATC_PK PRIMARY KEY (MPD_ST_ATC_ID) USING INDEX IDX_MPD_ST_ATC_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'ALTER TABLE MPD_ST_ATC MODIFY CONSTRAINT MPD_ST_ATC_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'ALTER TABLE MPD_ST_ATC MODIFY CONSTRAINT MPD_ST_ATC_PK VALIDATE'
        );

      -- Create indexes on MPD_ST_ATC
        log_debug('DO_IDX_MPD_ST_ATC', 'Creating indexes on MPD_ST_ATC...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_CODE ON MPD_ST_ATC TGT (ATC_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_CODE_DESC ON MPD_ST_ATC TGT (ATC_CODE_DESC) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_LEVEL ON MPD_ST_ATC TGT (ATC_LEVEL) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_SOURCE_ID ON MPD_ST_ATC TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_SLC ON MPD_ST_ATC TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_ATC',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_ATC_LAST_MODIFIED_DATE ON MPD_ST_ATC TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_ATC', 'Creating indexes on MPD_ST_ATC...   ...done!');
        halo_db_util.analyze_table('MPD_ST_ATC');
        log_debug('DO_IDX_MPD_ST_ATC', 'END');
    end do_idx_mpd_st_atc;

    procedure do_idx_mpd_st_atc_delete_log is
    begin
        log_debug('DO_IDX_MPD_ST_ATC_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_ST_ATC_DELETE_LOG
        log_debug('DO_IDX_MPD_ST_ATC_DELETE_LOG', 'Creating indexes on MPD_ST_ATC_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_ST_ATC_DELETE_LOG', 'END');
    end do_idx_mpd_st_atc_delete_log;

    procedure do_idx_mpd_st_mfl is
    begin
        log_debug('DO_IDX_MPD_ST_MFL', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_MFL_PK ON MPD_ST_MFL TGT (MPD_ST_MFL_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'ALTER TABLE MPD_ST_MFL ADD CONSTRAINT MPD_ST_MFL_PK PRIMARY KEY (MPD_ST_MFL_ID) USING INDEX IDX_MPD_ST_MFL_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'ALTER TABLE MPD_ST_MFL MODIFY CONSTRAINT MPD_ST_MFL_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'ALTER TABLE MPD_ST_MFL MODIFY CONSTRAINT MPD_ST_MFL_PK VALIDATE'
        );

      -- Create indexes on MPD_ST_MFL
        log_debug('DO_IDX_MPD_ST_MFL', 'Creating indexes on MPD_ST_MFL...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_HALO_CODE ON MPD_ST_MFL TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_MFL',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_MFL_LAST_MODIFIED_DATE ON MPD_ST_MFL TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_MFL', 'Creating indexes on MPD_ST_MFL...   ...done!');
        halo_db_util.analyze_table('MPD_ST_MFL');
        log_debug('DO_IDX_MPD_ST_MFL', 'END');
    end do_idx_mpd_st_mfl;

    procedure do_idx_mpd_st_mfl_delete_log is
    begin
        log_debug('DO_IDX_MPD_ST_MFL_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_ST_MFL_DELETE_LOG
        log_debug('DO_IDX_MPD_ST_MFL_DELETE_LOG', 'Creating indexes on MPD_ST_MFL_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_ST_MFL_DELETE_LOG', 'END');
    end do_idx_mpd_st_mfl_delete_log;

    procedure do_idx_mpd_st_pharm_form is
    begin
        log_debug('DO_IDX_MPD_ST_PHARM_FORM', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_PHARM_FORM_PK ON MPD_ST_PHARM_FORM TGT (MPD_ST_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'ALTER TABLE MPD_ST_PHARM_FORM ADD CONSTRAINT MPD_ST_PHARM_FORM_PK PRIMARY KEY (MPD_ST_PHARM_FORM_ID) USING INDEX IDX_MPD_ST_PHARM_FORM_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'ALTER TABLE MPD_ST_PHARM_FORM MODIFY CONSTRAINT MPD_ST_PHARM_FORM_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'ALTER TABLE MPD_ST_PHARM_FORM MODIFY CONSTRAINT MPD_ST_PHARM_FORM_PK VALIDATE'
        );

      -- Create indexes MPD_ST_PHARM_FORM
        log_debug('DO_IDX_MPD_ST_PHARM_FORM', 'Creating indexes on MPD_ST_PHARM_FORM...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_HALO_CODE ON MPD_ST_PHARM_FORM TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_MPD_ST_SOURCE_ID ON MPD_ST_PHARM_FORM TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_SLC ON MPD_ST_PHARM_FORM TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_NAME ON MPD_ST_PHARM_FORM TGT (PHARM_FORM_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_PARENT_ST_PHARM_FORM_ID ON MPD_ST_PHARM_FORM TGT (PARENT_ST_PHARM_FORM_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_PHARM_FORM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_PHARM_FORM_LAST_MODIFIED_DATE ON MPD_ST_PHARM_FORM TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_PHARM_FORM', 'Creating indexes on MPD_ST_PHARM_FORM...   ...done!');
        halo_db_util.analyze_table('MPD_ST_PHARM_FORM');
        log_debug('DO_IDX_MPD_ST_PHARM_FORM', 'END');
    end do_idx_mpd_st_pharm_form;

    procedure do_idx_mpd_st_pharm_form_delete_log is
    begin
        log_debug('DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_ST_PHARM_FORM_DELETE_LOG
        log_debug('DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG', 'Creating indexes on MPD_ST_PHARM_FORM_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_ST_PHARM_FORM_DELETE_LOG', 'END');
    end do_idx_mpd_st_pharm_form_delete_log;

    procedure do_idx_mpd_st_source is
    begin
        log_debug('DO_IDX_MPD_ST_SOURCE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_ST_SOURCE_PK ON MPD_ST_SOURCE TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'ALTER TABLE MPD_ST_SOURCE ADD CONSTRAINT MPD_ST_SOURCE_PK PRIMARY KEY (MPD_ST_SOURCE_ID) USING INDEX IDX_MPD_ST_SOURCE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'ALTER TABLE MPD_ST_SOURCE MODIFY CONSTRAINT MPD_ST_SOURCE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'ALTER TABLE MPD_ST_SOURCE MODIFY CONSTRAINT MPD_ST_SOURCE_PK VALIDATE'
        );

      -- Create indexes on MPD_ST_SOURCE
        log_debug('DO_IDX_MPD_ST_SOURCE', 'Creating indexes on MPD_ST_SOURCE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_NAME ON MPD_ST_SOURCE TGT (SOURCE_NAME) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_HALO_CODE ON MPD_ST_SOURCE TGT (HALO_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_SLC ON MPD_ST_SOURCE TGT (SENDER_LOCAL_CODE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_ST_SOURCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_ST_SOURCE_LAST_MODIFIED_DATE ON MPD_ST_SOURCE TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_ST_SOURCE', 'Creating indexes on MPD_ST_SOURCE...   ...done!');
        halo_db_util.analyze_table('MPD_ST_SOURCE');
        log_debug('DO_IDX_MPD_ST_SOURCE', 'END');
    end do_idx_mpd_st_source;

    procedure do_idx_mpd_st_source_delete_log is
    begin
        log_debug('DO_IDX_MPD_ST_SOURCE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_ST_SOURCE_DELETE_LOG
        log_debug('DO_IDX_MPD_ST_SOURCE_DELETE_LOG', 'Creating indexes on MPD_ST_SOURCE_DELETE_LOG...');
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
        log_debug('DO_IDX_MPD_ST_SOURCE_DELETE_LOG', 'END');
    end do_idx_mpd_st_source_delete_log;

    procedure do_idx_mpd_substance_group_substance is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'BEGIN');

      -- Create Constraints:  Surrogate PK
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUB_GRP_SUB_PK ON MPD_SUBSTANCE_GROUP_SUBSTANCE TGT (MPD_SUBSTANCE_GROUP_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP_SUBSTANCE ADD CONSTRAINT MPD_SUBSTANCE_GROUP_SUBSTANCE_PK PRIMARY KEY (MPD_SUBSTANCE_GROUP_SUBSTANCE_ID) USING INDEX IDX_MPD_SUB_GRP_SUB_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP_SUBSTANCE MODIFY CONSTRAINT MPD_SUBSTANCE_GROUP_SUBSTANCE_PK ENABLE NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'ALTER TABLE MPD_SUBSTANCE_GROUP_SUBSTANCE MODIFY CONSTRAINT MPD_SUBSTANCE_GROUP_SUBSTANCE_PK VALIDATE'
        );

      -- Create indexes MPD_SUBSTANCE_GROUP_SUBSTANCE
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_SUB_FK ON MPD_SUBSTANCE_GROUP_SUBSTANCE TGT (MPD_SUBSTANCE_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_GRP_FK ON MPD_SUBSTANCE_GROUP_SUBSTANCE TGT (SUBSTANCE_GROUP_ID) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_SUB_GRP_SUB_LAST_MODIFIED_DATE ON MPD_SUBSTANCE_GROUP_SUBSTANCE TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE TS_HALO_MPD;'
        );

        log_info('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE...   ...done!');
        halo_db_util.analyze_table('MPD_SUBSTANCE_GROUP_SUBSTANCE');
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE', 'END');
    end do_idx_mpd_substance_group_substance;

    procedure do_idx_mpd_substance_group_substance_delete_log is
    begin
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', 'BEGIN');

      -- Create indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', 'Creating indexes on MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG...'
        );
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
        log_debug('DO_IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', 'END');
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
      -- HLP-8669: Classical index can only use first 1500 characters in AWS/RDS - So a unique constraint including SCIENTIFIC_CODE cannot work.
        if k_use_substr_indexes then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'DO_ALL_INDEXES',
                p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_TEXT ON MPD_MESSAGE_RESULT (SUBSTR(RESULT_TEXT, 1, 1500)) LOGGING TABLESPACE TS_HALO_MPD;'
            );
        else
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'DO_ALL_INDEXES',
                p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_MPD_MSG_RES_RESULT_TEXT ON MPD_MESSAGE_RESULT (RESULT_TEXT) LOGGING TABLESPACE TS_HALO_MPD;'
            );
        end if;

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
            log_warn('ENABLE_ALL_CONSTRAINTS', 'Constraint not enabled: '
                                               || c_cns.constraint_name
                                               || ' for table: '
                                               || c_cns.table_name);

        end loop;

        if v_count > 0 then
            log_warn('ENABLE_ALL_CONSTRAINTS',
                     to_char(v_count)
                     || ' constraints were not enabled');
        else
            log_info('ENABLE_ALL_CONSTRAINTS', 'All MPD constraints enabled OK!');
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
        log_debug('DELETE_MP_GRPS', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Groups in MPD_MP_GROUP...');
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
        log_info('DELETE_MP_GRPS',
                 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS for MP Groups in MPD_MP_GROUP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete GPM records for MP Groups
        log_debug('DELETE_MP_GRPS', 'Deleting MP Group process records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
                gpm.master_coreprocess = halo.master.k_cp_products_id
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
        log_info('DELETE_MP_GRPS',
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

    procedure delete_unspecified_terms (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_UNSPECIFIED_TERMS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- ************************** Delete independent entities with no dependencies **************************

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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_unspecific_id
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
                    exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                    exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = tgt.mpd_st_source_id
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
            log_debug('DELETE_LICENSES', 'Deleting from GOM_PROCESS_MASTER_X_TERRITORY...');
            delete from gom_process_master_x_territory tgt
            where
                exists (
                    select
                        1
                    from
                        gom_process_master gpm
                    where
                            gpm.master_coreprocess = halo.master.k_cp_products_id
                        and gpm.master_wf_id = halo.master.k_wf_mp_license_id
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
                                and exists (
                                    select
                                        1
                                    from
                                        mpd_st_source s
                                    where
                                            s.sender_local_code = p_source_slc
                                        and s.mpd_st_source_id = l.mpd_st_source_id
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
            log_info('DELETE_LICENSES',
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = l.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = l.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = l.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = l.mpd_st_source_id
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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
         --WHERE NAME_VARIATION_TYPE_ID = HALO.MPD_LOOKUPS.k_PI_NVT_LICENSE_ID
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = g.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = g.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = g.mpd_st_source_id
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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                    name_variation_type_id = ( halo.mpd_pi_sp.k_pi_nvt_grp_pgr_id )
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = sig.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = g.mpd_st_source_id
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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                    name_variation_type_id = ( halo.mpd_pi_sp.k_pi_nvt_spn_sig_id )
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = g.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = sg.mpd_st_source_id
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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                    name_variation_type_id = ( halo.mpd_pi_sp.k_pi_nvt_spn_sig_id )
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                    gpm.master_coreprocess = halo.master.k_cp_products_id
                and gpm.master_wf_id = halo.master.k_wf_mp_id
                and gpm.master_type is null
                and exists (
            -- For MP records
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            mp.master_id = gpm.master_id
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                        and exists (
                            select
                                1
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.mpd_st_source_id = mp.mpd_st_source_id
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
                exists (
                    select
                        1
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.mpd_st_source_id = tgt.mpd_st_source_id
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
                    name_variation_type_id = ( halo.mpd_pi_sp.k_pi_nvt_mp_phpid_id )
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
                    name_variation_type_id = ( halo.mpd_pi_sp.k_pi_nvt_mp_mpid_id )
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = s.mpd_st_source_id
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source src
                        where
                                src.sender_local_code = p_source_slc
                            and src.mpd_st_source_id = s.mpd_st_source_id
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source src
                        where
                                src.sender_local_code = p_source_slc
                            and src.mpd_st_source_id = s.mpd_st_source_id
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source src
                        where
                                src.sender_local_code = p_source_slc
                            and src.mpd_st_source_id = s.mpd_st_source_id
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source src
                        where
                                src.sender_local_code = p_source_slc
                            and src.mpd_st_source_id = s.mpd_st_source_id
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
            exists (
                select
                    1
                from
                    mpd_st_source s
                where
                        s.sender_local_code = p_source_slc
                    and s.mpd_st_source_id = tgt.mpd_st_source_id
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
            exists (
                select
                    1
                from
                    mpd_st_source s
                where
                        s.sender_local_code = p_source_slc
                    and s.mpd_st_source_id = tgt.mpd_st_source_id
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
            name_variation_type_id in ( halo.mpd_pi_sp.k_pi_nvt_spn_sub_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_syn_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id
            , halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id )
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
        log_debug('DELETE_SUBSTANCES', 'END');
    end delete_substances;

    procedure delete_admin_routes (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_ADMIN_ROUTES', 'BEGIN');
        log_debug('DELETE_ADMIN_ROUTES', 'Deleting from MPD_MP_PP_ROA...');
        delete from mpd_mp_pp_roa tgt
        where
            exists (
                select
                    1
                from
                    mpd_st_admin_route lk
                where
                    lk.mpd_st_source_id not in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code in ( 'WHO', 'EDQM' )
                    )
                    and lk.mpd_st_admin_route_id = tgt.mpd_st_admin_route_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_ADMIN_ROUTES',
                 'Deleting from MPD_MP_PP_ROA...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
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
        log_debug('DELETE_ADMIN_ROUTES', 'END');
    end delete_admin_routes;

--   PROCEDURE DELETE_ADMIN_ROUTES_FROM_MSGS (p_Source_SLC IN VARCHAR2) IS
--      v_count   NUMBER;
--   BEGIN
--      LOG_DEBUG ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'BEGIN');
--
--      LOG_DEBUG ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'Deleting from MPD_MP_PP_ROA...');
--      DELETE FROM MPD_MP_PP_ROA TGT
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MPD_ST_ADMIN_ROUTE LK
--         WHERE  LK.MPD_ST_SOURCE_ID NOT IN (SELECT S.MPD_ST_SOURCE_ID FROM MPD_ST_SOURCE S WHERE S.SENDER_LOCAL_CODE IN ('WHO', 'EDQM'))
--         AND    LK.MPD_ST_ADMIN_ROUTE_ID = TGT.MPD_ST_ADMIN_ROUTE_ID
--      );
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'Deleting from MPD_MP_PP_ROA...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');
--
--      LOG_DEBUG ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'Deleting from MPD_ST_ADMIN_ROUTE...');
--      DELETE FROM MPD_ST_ADMIN_ROUTE TGT
--      WHERE TGT.MPD_ST_SOURCE_ID NOT IN (SELECT S.MPD_ST_SOURCE_ID FROM MPD_ST_SOURCE S WHERE S.SENDER_LOCAL_CODE IN ('WHO', 'EDQM'));
--      v_count := SQL%ROWCOUNT;
--      COMMIT;
--      LOG_INFO ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'Deleting from MPD_ST_ADMIN_ROUTE...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');
--
--      LOG_DEBUG ('DELETE_ADMIN_ROUTES_FROM_MSGS', 'END');
--   END DELETE_ADMIN_ROUTES_FROM_MSGS;

    procedure delete_pharm_forms (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_PHARM_FORMS', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- TODO: Update MAP_REPORTED_TERM to remove PF=PHFxxxx references in SCIENTIFIC_CODE, and invalidate the coding.

      -- Delete references to Pharm Forms in MPD_SP
        log_debug('DELETE_PHARM_FORMS', 'Deleting references to Pharm Forms in MPD_SP...');
        update mpd_sp tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
            exists (
                select
                    1
                from
                    mpd_st_pharm_form lk
                where
                    lk.mpd_st_source_id not in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code in ( 'WHO', 'EDQM' )
                    )
                    and lk.mpd_st_pharm_form_id = tgt.mpd_st_pharm_form_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PHARM_FORMS',
                 'Deleting references to Pharm Forms in MPD_SP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
      
      -- Delete references to Pharm Forms in MPD_PP
        log_debug('DELETE_PHARM_FORMS', 'Deleting references to Pharm Forms in MPD_PP...');
        update mpd_mp_pp tgt
        set
            tgt.mpd_st_pharm_form_id = null
        where
            exists (
                select
                    1
                from
                    mpd_st_pharm_form lk
                where
                    lk.mpd_st_source_id not in (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                            s.sender_local_code in ( 'WHO', 'EDQM' )
                    )
                    and lk.mpd_st_pharm_form_id = tgt.mpd_st_pharm_form_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_PHARM_FORMS',
                 'Deleting references to Pharm Forms in MPD_PP...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Really delete Pharm Forms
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
        log_debug('DELETE_PHARM_FORMS', 'END');
    end delete_pharm_forms;

    procedure delete_atcs (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_ATCS', 'BEGIN p_Source_SLC=' || p_source_slc);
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
        log_debug('DELETE_ATCS', 'END');
    end delete_atcs;

    procedure delete_mfls (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('DELETE_MFLS', 'BEGIN p_Source_SLC=' || p_source_slc);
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
        log_debug('DELETE_MFLS', 'END');
    end delete_mfls;

    procedure delete_organisations (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin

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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = o.mpd_st_source_id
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
            exists (
                select
                    1
                from
                    mpd_st_source s
                where
                        s.sender_local_code = p_source_slc
                    and s.mpd_st_source_id = o.mpd_st_source_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_MEDICINES',
                 'Deleting from GOM_ORGENTITIES...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');
    end delete_organisations;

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
            tgt.mpd_st_source_id in (
                select
                    mpd_st_source_id
                from
                    mpd_st_source s
                where
                    s.sender_local_code = p_source_slc
            )
            and not exists (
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

      -- If we would truncate tables AND delete all data, then theres no need to delete records
        if not (
            k_truncate_skip_delete
            and k_delete_all_data
        ) then

         -- Delete labelling? / MedDRA Collections?

         -- ************************** Delete independent entities **************************

         -- Delete Unspecific Terms
            if k_delete_unspecific_terms then
                delete_unspecified_terms(p_source_slc => p_source_slc);
            end if;
            delete_misspellings(p_source_slc => p_source_slc);

         -- ************************** Delete on the basis of existence in MPD tables **************************

         -- Delete License Terms
            if k_delete_licenses then
                delete_licenses(p_source_slc => p_source_slc);
            end if;

         -- Delete MP Terms
            if k_delete_mp_groups then
                delete_mp_groups(p_source_slc => p_source_slc);
            end if;

         -- Delete Sci. Ing. Groups Terms
            if k_delete_sci_ing_groups then
                delete_sci_ing_grps(p_source_slc => p_source_slc);
            end if;

         -- Delete Substance Terms
            if k_delete_substance_groups then
                delete_substance_groups(p_source_slc => p_source_slc);
            end if;

         -- Delete MP Terms
            if k_delete_mps then
                delete_mps(p_source_slc => p_source_slc);
            end if;

         -- ************************** Substances + dependencies **************************

         --LOG_DEBUG ('DELETE_MEDICINES', 'Deleting from MPD_SP...');
         --DELETE FROM MPD_SP TGT
         --v_count := SQL%ROWCOUNT;
         --COMMIT;
         --LOG_INFO ('DELETE_MEDICINES', 'Deleting from MPD_SP...   ...' || HALO_DB_UTIL.FORMAT_NUMBER(v_count) || ' rows deleted!');

         -- Necessary to drop all indexes, otherwise delete takes days
            halo_db_util.drop_tbl_indexes(
                p_tablename    => 'MPD_PI',
                p_drop_pk      => true,
                p_raise_errors => false
            );

            log_debug('DELETE_MEDICINES', 'Deleting from MPD_PI...');
            delete /*+ NO_INDEX(TGT) FULL(TGT) */ from mpd_pi tgt
            where
                product_type_id < halo.mpd_lookups.k_product_type_device_id;  -- Medicines, not Devices
            v_count := sql%rowcount;
            commit;
            log_info('DELETE_MEDICINES',
                     'Deleting from MPD_PI...   ...'
                     || halo_db_util.format_number(v_count)
                     || ' rows deleted!');

         -- Delete Substances if enabled only
            if k_delete_substances then
                delete_substances(p_source_slc => p_source_slc);
            end if;

         -- ************************** Standard Terminology **************************

         -- Delete Substances if enabled only
            if k_delete_admin_routes then
                delete_admin_routes(p_source_slc => p_source_slc);
            end if;

         -- Delete Substances if enabled only
            if k_delete_pharm_forms then
                delete_pharm_forms(p_source_slc => p_source_slc);
            end if;

         -- Delete Substances if enabled only
            if k_delete_atcs then
                delete_atcs(p_source_slc => p_source_slc);
            end if;

         -- Delete Substances if enabled only
            if k_delete_mfls then
                delete_mfls(p_source_slc => p_source_slc);
            end if;

         -- ************************** Organizations **************************

         -- Delete Organisations if enabled only
            if k_delete_organisations then
                delete_organisations(p_source_slc => p_source_slc);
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
                                gpm.master_coreprocess = halo.master.k_cp_products_id
                            and gpm.master_wf_id in ( halo.master.k_wf_mp_id, halo.master.k_wf_mp_license_id, halo.master.k_wf_mp_grp_id
                            , halo.master.k_wf_sbg_id, halo.master.k_wf_sig_id )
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
                                gpm.master_coreprocess = halo.master.k_cp_products_id
                            and gpm.master_wf_id in ( halo.master.k_wf_devices_id )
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

      -- Clean GOM_PROCESS_MASTER
        data_cleaning_bulk.clean_gpm;
        data_cleaning_bulk.mpd_data_fixes;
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
        log_debug('DELETE_DEVICES', 'Disabling Constraints...');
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
        log_debug('DELETE_DEVICES', 'Deleting Device Product process records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
                gpm.master_coreprocess = halo.master.k_cp_products_id
            and gpm.master_wf_id = halo.master.k_wf_devices_id
            and exists (
         -- For Device Records
                select
                    1
                from
                    mpd_device d
                where
                        d.master_id = gpm.master_id
                    and exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = d.mpd_st_source_id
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
        log_info('DELETE_DEVICES',
                 'Deleting Device Product process records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE_DEVID
        log_debug('DELETE_DEVICES', 'Deleting Device Product records from MPD_DEVICE_DEVID...');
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = d.mpd_st_source_id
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
        log_info('DELETE_DEVICES',
                 'Deleting Device Product records from MPD_DEVICE_DEVID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE_BATCH
        log_debug('DELETE_DEVICES', 'Deleting Device Product records from MPD_DEVICE_BATCH...');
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
                    and exists (
                        select
                            1
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.mpd_st_source_id = d.mpd_st_source_id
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
        log_info('DELETE_DEVICES',
                 'Deleting Device Product records from MPD_DEVICE_BATCH...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Device records from MPD_DEVICE
        log_debug('DELETE_DEVICES', 'Deleting Device Product records from MPD_DEVICE...');
        delete from mpd_device tgt
        where
            exists (
                select
                    1
                from
                    mpd_st_source s
                where
                        s.sender_local_code = p_source_slc
                    and s.mpd_st_source_id = tgt.mpd_st_source_id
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
        log_info('DELETE_DEVICES',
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
        log_info('DELETE_DEVICES', 'Enabling Constraints...');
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

      -- Clean GOM_PROCESS_MASTER
        data_cleaning_bulk.clean_gpm;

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

    procedure delete_all (
        p_source_slc in varchar2
    ) is
    begin
        log_debug('DELETE_ALL', 'BEGIN p_Source_SLC=' || p_source_slc);

      -- PI Will need to be rebuilt if we delete a large subset!
        if k_truncate_pi_sp then
         -- Truncate the PI
            log_debug('DELETE_ALL', 'Truncate PI/SP');
            mpd_pi_sp_bulk.truncate_all(p_reenable_constraints => false);
        end if;

      -- Drop all Indexes
        if k_delete_medicines
        or k_delete_devices then
            log_debug('DELETE_ALL', 'Drop all Master indexes');
            master_bulk.do_noidx_gpm;
        end if;

      -- Specify SENDER_LOCAL_CODE of Source to be migrated
        if k_delete_medicines then
            log_debug('DELETE_ALL', 'Delete Medicines');
            delete_medicines(p_source_slc => p_source_slc);
        end if;

        if k_delete_devices then
            log_debug('DELETE_ALL', 'Delete Devices');
            delete_devices(p_source_slc => p_source_slc);
        end if;

      -- Delete unlinked records in PI
        log_debug('DELETE_ALL', 'Delete unlinked PI records');
        delete_pi(p_source_slc => p_source_slc);

      -- Delete unlinked records in SP
        log_debug('DELETE_ALL', 'Delete unlinked SP records');
        delete_sp(p_source_slc => p_source_slc);

      -- Delete redundant messages - those for the entities now deleted
        log_debug('DELETE_ALL', 'Delete redundant messages');
        delete_redundant_msgs;

      -- Count after
      --LOG_DEBUG ('DELETE_ALL', 'Count all records');
      --MPD_MIGRATION.COUNT_ALL_RECS;   -- TODO: DL: UNCOMMENT FIX

      -- Align sequences
      --LOG_DEBUG ('DELETE_ALL', 'Align Sequences');
      --MPD_MIGRATION.ALIGN_SEQS;   -- TODO: DL: UNCOMMENT FIX

      -- Recreate indexes
        log_debug('DELETE_ALL', 'Recreate Master Indexes');
        master_bulk.do_idx_gpm;

      -- ************************** FINALIZE: Reenable Constraints and Triggers **************************

      -- Reenable all Constraints
        log_debug('DELETE_ALL', 'Reenable all Constraints');
        enable_all_constraints;

      -- Reenable all Triggers
        log_debug('DELETE_ALL', 'Reenable all Triggers');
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
                halo.seq_mpd_substance_name_misspelling_pk.nextval,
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
                halo.seq_mpd_pi_misspelling_pk.nextval,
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

    procedure do_all is
    begin
        log_debug('DO_ALL', 'BEGIN');

      -- Avoid crash later
        data_cleaning_bulk.recompile_me;

      -- Just do indexes.  If you want to delete things, configure the DO_ALL_SPECIAL below to do what you want.
        do_all_indexes;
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

            raise;
    end do_all;

    procedure do_all_special is
    begin
        log_debug('DO_ALL_SPECIAL', 'BEGIN');

      -- Avoid crash later
        data_cleaning_bulk.recompile_me;

      -- Put what you want it to do in here, so it can be run in the background.  Be careful!
      --PRODUCT_MANAGEMENT_BULK.DELETE_ALL (p_Source_SLC => 'WHODD');
        product_management_bulk.delete_all(p_source_slc => '125255');  -- SRC1511 = 'ARGUS' / SLC = 125255
        do_all_indexes;
        log_debug('DO_ALL_SPECIAL', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_ALL_SPECIAL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end do_all_special;

   -- *** Standard JOB SCHEDULE STUFF ***

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure job_schedule_special is
    begin
        halo_db_util.job_schedule(k_job_name_special, k_job_str_special, 'PLSQL_BLOCK');
    end job_schedule_special;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure start_scheduled_job_special is
    begin
        halo_db_util.start_scheduled_job(k_job_name_special);
    end start_scheduled_job_special;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure stop_scheduled_job_special is
    begin
        halo_db_util.stop_scheduled_job(k_job_name_special);
    end stop_scheduled_job_special;

    procedure do_all_background is
    begin
        log_debug('DO_ALL_BACKGROUND', 'BEGIN');
        job_schedule;
        start_scheduled_job;
        log_debug('DO_ALL_BACKGROUND', 'END');
    end do_all_background;

    procedure do_all_special_background is
    begin
        job_schedule_special;
        start_scheduled_job_special;
    end do_all_special_background;

end product_management_bulk;
/

