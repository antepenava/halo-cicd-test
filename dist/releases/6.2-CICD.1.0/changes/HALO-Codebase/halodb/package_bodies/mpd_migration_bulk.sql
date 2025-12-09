-- liquibase formatted sql
-- changeset HALODB:1764246684394 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\mpd_migration_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/mpd_migration_bulk.sql:null:12bc61def94fc3e48c000bf86914aa3390c16def:create

create or replace package body halodb.mpd_migration_bulk is
/******************************************************************************
   NAME:       MPD_MIGRATION_BULK
   PURPOSE:    Migrate MPD data from legacy tables, and help clean up partially migrated data.  Also, MPD Index consolidation.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.81       2023/11/15  lomaxd     11. Call PRODUCT_MANAGMENT_BULK for CLEAR_REFS_MEDICINES.
   1.8        2023/10/27  lomaxd     10. ProHalo: Moved to HALODB.  Fixed ALIGN_SEQUENCE_VAL call cross-schema.
   1.71       2023/09/27  lomaxd     9. Updated for ProHalo.
   1.6        2023/06/06  lomaxd     8. Added MIGRATE_LICS + MIGRATE_MP_LIC_LINK.  Moved logic for Territories from script into here.
   1.51       2023/05/18  lomaxd     7. Renamed call to UNCODE_MAP_SUBSTANCE + UNCODE_MAP_DRUG.
   1.5        2023/05/10  lomaxd     6. Moved Indexes from here to HALO.PRODUCT_MANAGEMENT package.
   1.4        2023/05/05  lomaxd     5. Updated constants to reference HALO.MASTER package instead.
   1.3        2023/04/20  lomaxd     4. Moved MPD PI/SP indexes to MPD_PI_SP_BULK.
   1.2        2023/04/05  lomaxd     3. Added DO_ALL_INDEXES for MPD Index creation.
   1.1        2023/03/31  lomaxd     2. Migrated product migration code in here from script!
   1.0        2023/03/28  lomaxd     1. Created to reliably delete entities from MPD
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

    procedure align_seqs is
    begin
        log_debug('ALIGN_SEQS', 'Aligning Sequences...');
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
            p_sequence_name  => 'HALO.SEQ_MPD_MESSAGE_RESULT_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MESSAGE',
            p_column_name    => 'MPD_MESSAGE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MESSAGE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_PI_LINK_MP',
            p_column_name    => 'MPD_PI_LINK_MP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_PI_LINK_MP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SP_LINK_PI',
            p_column_name    => 'MPD_SP_LINK_PI_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SP_LINK_PI_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SP_LINK_MP_PP',
            p_column_name    => 'MPD_SP_LINK_MP_PP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SP_LINK_MP_PP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SCI_ING_GRP_ING',
            p_column_name    => 'MPD_SCI_ING_GRP_ING_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SCI_ING_GRP_ING_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SCI_ING_GRP',
            p_column_name    => 'MPD_SCI_ING_GRP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SCI_ING_GRP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_GROUP_SUBSTANCE',
            p_column_name    => 'MPD_SUBSTANCE_GROUP_SUBSTANCE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SUBSTANCE_GROUP_SUBSTANCE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_GROUP',
            p_column_name    => 'MPD_SUBSTANCE_GROUP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SUBSTANCE_GROUP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_NAME',
            p_column_name    => 'MPD_SUBSTANCE_NAME_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SUBSTANCE_NAME_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE_SUBID',
            p_column_name    => 'MPD_SUBSTANCE_SUBID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SUBSTANCE_SUBID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_ING',
            p_column_name    => 'MPD_MP_PP_ING_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PP_ING_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SUBSTANCE',
            p_column_name    => 'MPD_SUBSTANCE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SUBSTANCE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SP_ING',
            p_column_name    => 'MPD_SP_ING_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SP_ING_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_SP',
            p_column_name    => 'MPD_SP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_SP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_PI',
            p_column_name    => 'MPD_PI_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_PI_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PREV_DEV_PRD',
            p_column_name    => 'MPD_MP_PREV_DEV_PRD_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PREV_DEV_PRD_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_ATC',
            p_column_name    => 'MPD_MP_ATC_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_ATC_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_IND',
            p_column_name    => 'MPD_MP_IND_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_IND_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_MPID',
            p_column_name    => 'MPD_MP_MPID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_MPID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_NAME',
            p_column_name    => 'MPD_MP_NAME_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_NAME_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PACKAGE',
            p_column_name    => 'MPD_MP_PACKAGE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PACKAGE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_PHPID',
            p_column_name    => 'MPD_MP_PP_PHPID_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PP_PHPID_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP_ROA',
            p_column_name    => 'MPD_MP_PP_ROA_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PP_ROA_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_PP',
            p_column_name    => 'MPD_MP_PP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP',
            p_column_name    => 'MPD_MP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_LICENSE',
            p_column_name    => 'MPD_MP_LICENSE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_LICENSE_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MP_GROUP',
            p_column_name    => 'MPD_MP_GROUP_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MP_GROUP_PK'
        );

        log_info('ALIGN_SEQS', 'Aligning Sequences...   ...done!');
    end align_seqs;

    procedure clean_logs is
    begin
        log_debug('CLEAN_LOGS', 'Cleaning Logs...');

      -- Truncate main MPD messaging tables
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_RESULT_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_RESULT', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_DELETE_LOG, TRUE, TRUE, FALSE');
        halo_db_util.truncate_and_analyze('MPD_MESSAGE', true, true, false);

      -- Reset Seqs
        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MESSAGE_RESULT',
            p_column_name    => 'MPD_MESSAGE_RESULT_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MESSAGE_RESULT_PK'
        );

        halo_db_util.align_sequence_val(
            p_table_owner    => 'HALODB',
            p_table_name     => 'MPD_MESSAGE',
            p_column_name    => 'MPD_MESSAGE_ID',
            p_sequence_owner => 'HALO',
            p_sequence_name  => 'HALO.SEQ_MPD_MESSAGE_PK'
        );

        log_info('CLEAN_LOGS', 'Cleaning Logs...   ... done!');
    end clean_logs;

    procedure uncode is
    begin
        log_debug('UNCODE', 'Uncoding Substances...');
        icsr_coding_bulk.uncode_map_substance;
        log_debug('UNCODE', 'Uncoding Drugs...');
        icsr_coding_bulk.uncode_map_drug;
    end uncode;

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
        dbms_output.put_line(v_result);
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

    procedure delete_all_old is

      --v_count   NUMBER;
    begin
        log_debug('DELETE_ALL', 'BEGIN');
        clean_logs;
        uncode;
        log_debug('DELETE_ALL', 'Deleting All MPD data...');
        halo_db_util.disable_all_constraints;
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_RESULT_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_RESULT');
        halo_db_util.truncate_and_analyze('MPD_MESSAGE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MESSAGE');
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP');
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_ING');
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_ING_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP');
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_SUBSTANCE');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_NAME');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_NAME_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_SUBID');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_SUBID_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE');
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_ING');
        halo_db_util.truncate_and_analyze('MPD_SP_ING_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP');
        halo_db_util.truncate_and_analyze('MPD_SP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_TMP');
        halo_db_util.truncate_and_analyze('MPD_SP_TMP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_PI_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_PI');
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD');
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_ATC');
        halo_db_util.truncate_and_analyze('MPD_MP_ATC_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_ATTACHMENT');
        halo_db_util.truncate_and_analyze('MPD_MP_ATTACHMENT_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_IND');
        halo_db_util.truncate_and_analyze('MPD_MP_IND_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_MPID');
        halo_db_util.truncate_and_analyze('MPD_MP_MPID_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_MPT');
        halo_db_util.truncate_and_analyze('MPD_MP_MPT_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_NAME');
        halo_db_util.truncate_and_analyze('MPD_MP_NAME_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE');
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP');
        halo_db_util.truncate_and_analyze('MPD_MP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_LICENSE');
        halo_db_util.truncate_and_analyze('MPD_MP_LICENSE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_GROUP');
        halo_db_util.truncate_and_analyze('MPD_MP_GROUP_DELETE_LOG');

      --v_count := SQL%ROWCOUNT;
      --LOG_INFO ('DELETE_ALL', 'Deleting All MPD data...' || v_count || ' records updated!');
      --COMMIT;

        halo_db_util.enable_all_constraints;
        halo_db_util.analyze_tables('MPD_%');
        log_debug('DELETE_ALL', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_all_old;

    procedure analyze_mpd_tbls is
    begin
        log_debug('ANALYZE_MPD_TBLS', 'Analyzing MPD tables...');
        for c_tbl in (
            select
                t.table_name,
                t.tablespace_name,
                t.logging,
                t.num_rows
            from
                user_tables t
            where
                t.table_name like 'MPD_%'
                and t.table_name not like '%DEVICE%'
                and t.num_rows > 0
                and t.last_analyzed < sysdate - 0.01
        ) loop
            halo_db_util.analyze_table(c_tbl.table_name);
        end loop;

        log_info('ANALYZE_MPD_TBLS', 'Analyzing MPD tables...   ...done!');
    end analyze_mpd_tbls;

    procedure delete_all is
    begin
        log_debug('DELETE_ALL', 'BEGIN');
        log_debug('DELETE_ALL', 'Clearing references...');
        product_management_bulk.clear_refs_all;

      -- MP Link tables
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP_DELETE_LOG', true, true, false);

      -- Sci. Ing. Groups?
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_ING', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_ING_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SCI_ING_GRP_DELETE_LOG', true, true, false);

      -- Substances
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_SUBSTANCE', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_GROUP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_NAME', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_NAME_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_SUBID', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_SUBID_DELETE_LOG', true, true, false);

      -- PP/Substance/SP
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SUBSTANCE', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_TMP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_TMP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_ING_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_ING', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_SP', true, true, false);

      -- MP
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_ATC_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_ATC', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_IND_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_IND', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_MPID_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_MPID', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_NAME_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_NAME', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_PP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP', true, true, false);

      -- Licenses
        halo_db_util.truncate_and_analyze('MPD_MP_LICENSE_DELETE_LOG', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_LICENSE', true, true, false);

      -- MP Groups
        halo_db_util.truncate_and_analyze('MPD_MP_GROUP', true, true, false);
        halo_db_util.truncate_and_analyze('MPD_MP_GROUP_DELETE_LOG', true, true, false);

      -- PI
        halo_db_util.truncate_and_analyze('MPD_PI', true, true, false);
        analyze_mpd_tbls;
        halo_db_util.enable_tbls_constraints('MPD_%', false);
        halo_db_util.enable_tbls_triggers('MPD_%');

      --14	Products	721	MPD Medicinal Products
      --14	Products	801	MPD Product Licenses (Authorisations)
      --14	Products	841	MPD Product Brand Group (PBG)
      --14	Products	1821	MPD Substance Groups
      --14	Products	2148	MPD Non-Proprietary Combination Generic (NPCG)
      --14	Products	2187	MPD Substance
      --14	Products	2188	MPD Device Products

      -- Delete Medicinal Products
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_mp_id
            and tgt.last_modified_date < sysdate - 0.1
            and not exists (
                select
                    1
                from
                    mpd_mp mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;

      -- Delete Device Products
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_devices_id  -- 2188
            and not exists (
                select
                    1
                from
                    mpd_device mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;

      -- Delete Sci. Ing. Groups
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_sig_id  -- 2148
            and not exists (
                select
                    1
                from
                    mpd_sci_ing_grp mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;

      -- Delete MP Groups
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_mp_grp_id  -- 841
            and not exists (
                select
                    1
                from
                    mpd_mp_group mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;

      -- Delete Licenses
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_mp_license_id  -- 801
            and not exists (
                select
                    1
                from
                    mpd_mp_license mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;

      -- Delete Substance Groups
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_sbg_id  -- 1821
            and not exists (
                select
                    1
                from
                    mpd_substance_group mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;
        log_debug('DELETE_ALL', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_all;

    procedure delete_mps is
    begin
        log_debug('DELETE_MPS', 'BEGIN');

      -- Clear references
        log_debug('DELETE_MPS', 'Clearing Medicines References...');
        product_management_bulk.clear_refs_medicines;
        log_info('DELETE_MPS', 'Clearing Medicines References...   ...done!');
        log_debug('DELETE_MPS', 'Cleaning Logs...');
        clean_logs;
        log_info('DELETE_MPS', 'Cleaning Logs...   ...done!');

      -- MP Link tables
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP');
        halo_db_util.truncate_and_analyze('MPD_PI_LINK_MP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_PI_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP');
        halo_db_util.truncate_and_analyze('MPD_SP_LINK_MP_PP_DELETE_LOG');

      -- PP/Substance/SP
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ING');
        halo_db_util.truncate_and_analyze('MPD_SP_TMP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_TMP');
        halo_db_util.truncate_and_analyze('MPD_SP_ING_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP_ING');
        halo_db_util.truncate_and_analyze('MPD_SP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_SP');

      -- MP
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PREV_DEV_PRD');
        halo_db_util.truncate_and_analyze('MPD_MP_ATC_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_ATC');
      --HALO_DB_UTIL.TRUNCATE_AND_ANALYZE ('MPD_MP_ATTACHMENT_DELETE_LOG');
      --HALO_DB_UTIL.TRUNCATE_AND_ANALYZE ('MPD_MP_ATTACHMENT');
        halo_db_util.truncate_and_analyze('MPD_MP_IND_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_IND');
        halo_db_util.truncate_and_analyze('MPD_MP_MPID_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_MPID');
      --HALO_DB_UTIL.TRUNCATE_AND_ANALYZE ('MPD_MP_MPT');
      --HALO_DB_UTIL.TRUNCATE_AND_ANALYZE ('MPD_MP_MPT_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_NAME_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_NAME');
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PACKAGE');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_PHPID');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_ROA');
        halo_db_util.truncate_and_analyze('MPD_MP_PP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP_PP');
        halo_db_util.truncate_and_analyze('MPD_MP_DELETE_LOG');
        halo_db_util.truncate_and_analyze('MPD_MP');

      -- PI
        log_debug('DELETE_MPS', 'Cleaning Medicines from PI...');
        delete from mpd_pi pi
        where
                pi.name_variation_type_id >= 10
            and pi.name_variation_type_id < 200;

        commit;
        log_info('DELETE_MPS', 'Cleaning Medicines from PI...   ...done!');

      -- Delete Medicinal Products
        log_debug('DELETE_MPS', 'Cleaning Medicines from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
                tgt.master_coreprocess = halo.master.k_cp_products_id
            and tgt.master_wf_id = halo.master.k_wf_mp_id
            and tgt.last_modified_date < current_date - 7
            and not exists (
                select
                    1
                from
                    mpd_mp mp
                where
                        tgt.master_id = mp.master_id
                    and tgt.revision = mp.revision
            );

        commit;
        log_info('DELETE_MPS', 'Cleaning Medicines from GOM_PROCESS_MASTER...   ...done!');
        log_debug('DELETE_MPS', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_MPS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_mps;

    procedure create_source (
        p_source_slc  in varchar2,
        p_source_name in varchar2
    ) is
        v_count number;
    begin

      -- Add Source for WHODD
        log_debug('CREATE_SOURCE', 'Creating Source for '
                                   || p_source_name
                                   || '...');
        insert into mpd_st_source tgt (
            mpd_st_source_id,
            source_name,
            halo_code,
            owner_org_id,
            comment_source,
            created_date,
            created_by,
            deprecated_flag,
            sender_local_code,
            last_modified_date
        )
            select
                halo.seq_mpd_st_source_pk.nextval          mpd_st_source_id,
                p_source_name                              source_name,
                'SRC' || halo.seq_mpd_st_source_pk.nextval halo_code,
                1                                          owner_org_id,
                p_source_name                              comment_source,
                current_date                               created_date,
                k_package_name                             created_by,
                0                                          deprecated_flag,
                p_source_slc                               sender_local_code,
                current_timestamp                          last_modified_date
            from
                dual
            where
                not exists (
                    select
                        1
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = p_source_slc
                );

        v_count := sql%rowcount;
        log_info('CREATE_SOURCE', 'Creating Source for WHO DD...   '
                                  || v_count
                                  || ' row inserted!');
    end create_source;

    procedure migrate_substances (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_SUBSTANCES', 'BEGIN with p_Source_SLC=' || p_source_slc);

      -- Migrate Substances
        log_debug('MIGRATE_SUBSTANCES', 'Migrating Substances from GOM_LV (LV_REFID = 92) to MPD_SUBSTANCE...');
        insert into mpd_substance tgt (
            mpd_substance_id,
            term_type_id,
            halo_code,
            owner_org_id,
            comment_substance,
            created_date,
            created_by,
            deprecated_flag,
            sender_local_code,
            mpd_st_source_id,
            name_variation_type_id,
            substance_preferred_name
        )
            select
                halo.seq_mpd_substance_pk.nextval                   mpd_substance_id,
                3                                                   term_type_id,
                'SUB'
                || trim(to_char(halo.seq_mpd_substance_pk.currval)) halo_code,
                1                                                   owner_org_id,
                'Migrated from legacy table GOM_LV, LV_REFID = 92'  comment_substance,
                current_timestamp                                   created_date,
                k_package_name                                      created_by,
                0                                                   deprecated_flag,
                src.lv_numval1                                      sender_local_code,
                (
                    select
                        mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                                   mpd_st_source_id,
                (
                    select
                        lk_mpd_name_variation_type_id
                    from
                        vw_lk_mpd_name_variation_type lk
                    where
                        lk.lk_mpd_name_variation_type_code = 'SPN_SUB'
                )                                                   name_variation_type_id,
                src.lv_charval1                                     substance_preferred_name
            from
                gom_lv src
            where
                    src.lv_refid = 92
                and not exists (
                    select
                        1
                    from
                        mpd_substance s
                    where
                            upper(s.substance_preferred_name) = upper(src.lv_charval1)
                        and s.mpd_st_source_id = (
                            select
                                s2.mpd_st_source_id
                            from
                                mpd_st_source s2
                            where
                                    s2.sender_local_code = p_source_slc
                                and s2.replaced_date is null
                                and s2.nullified_date is null
                        )
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_SUBSTANCES', 'Migrating Substances from GOM_LV (LV_REFID = 92) to MPD_SUBSTANCE...   '
                                       || v_count
                                       || ' row(s) inserted!');

      -- Copy Substance Preferred Name from MPD_SUBSTANCE to MPD_SUBSTANCE_NAME, if missing
        log_debug('MIGRATE_SUBSTANCES', 'Copying Substance Preferred Name from MPD_SUBSTANCE to MPD_SUBSTANCE_NAME, if missing...');
        merge into mpd_substance_name tgt
        using (
            select
                s.mpd_substance_id         mpd_substance_id,
                s.mpd_st_source_id         mpd_st_source_id,
                s.substance_preferred_name substance_name,
                1                          substance_name_type_id,
                s.deprecated_flag          deprecated_flag,
                s.sender_local_code        sender_local_code,
                s.last_modified_date       last_modified_date
            from
                mpd_substance s
        ) src on ( ( src.mpd_substance_id = tgt.mpd_substance_id )
                   and ( upper(src.substance_name) = upper(tgt.substance_name) )
                   and ( src.substance_name_type_id = tgt.substance_name_type_id ) )
        when not matched then
        insert (
            tgt.mpd_substance_name_id,
            tgt.mpd_substance_id,
            tgt.mpd_st_source_id,
            tgt.substance_name,
            tgt.substance_name_type_id,
            tgt.deprecated_flag,
            tgt.sender_local_code,
            tgt.last_modified_date )
        values
            ( halo.seq_mpd_substance_name_pk.nextval,
              src.mpd_substance_id,
              src.mpd_st_source_id,
              src.substance_name,
              src.substance_name_type_id,
              src.deprecated_flag,
              src.sender_local_code,
              src.last_modified_date );

        v_count := sql%rowcount;
        log_info('MIGRATE_SUBSTANCES', 'Copying Substance Preferred Name from MPD_SUBSTANCE to MPD_SUBSTANCE_NAME, if missing...   '
                                       || v_count
                                       || ' row(s) inserted!');
        log_debug('MIGRATE_SUBSTANCES', 'END');
    end migrate_substances;

    procedure migrate_pharm_forms (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_PHARM_FORMS', 'BEGIN with p_Source_SLC=' || p_source_slc);

      -- Migrate
        log_debug('MIGRATE_PHARM_FORMS', 'Migrating Pharm Forms from GOM_LV to MPD_ST_PHARM_FORM...');
        insert into mpd_st_pharm_form tgt (
            mpd_st_pharm_form_id,
            term_type_id,
            halo_code,
            owner_org_id,
            comment_pharmform,
            created_date,
            created_by,
            deprecated_flag,
            sender_local_code,
            mpd_st_source_id,
            pharm_form_name
        )
            select
                halo.seq_mpd_st_pharm_form_pk.nextval                        mpd_st_pharm_form_id,
                3                                                            term_type_id,
                'PHF'
                || trim(to_char(halo.seq_mpd_st_pharm_form_pk.nextval))      halo_code,
                src.owner_org_id                                             owner_org_id,
                'Migrated from legacy table GOM_PROCESS_CHILD, PAGE_ID = 31' comment_pharmform,
                current_timestamp                                            created_date,
                k_package_name                                               created_by,
                src.deprecated_flag                                          deprecated_flag,
                src.child_id                                                 sender_local_code,
                (
                    select
                        mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                                            mpd_st_source_id,
                src.pharm_form_name                                          pharm_form_name
            from
                (
                    select
            -- Get distinct Pharm Forms
                        trim(gpc.child_char255_1)           pharm_form_name,
                        nvl(gpm.master_orgentity_id, 1)     owner_org_id,
                        min(gpc.child_id)                   child_id,
                        min(gpc.child_revision)             child_revision,
                        min(nvl(gpm.master_deactivated, 0)) deprecated_flag
                    from
                             gom_process_child gpc
                        join gom_process_master gpm on gpc.child_id = gpm.master_id
                                                       and gpc.child_revision = gpm.revision
                                                       and gpm.master_coreprocess = halo.master.k_cp_products_id
                                                       and gpm.master_wf_id = halo.master.k_wf_mp_id
                    where
                            gpc.page_id = 31
                        and trim(gpc.child_char255_1) is not null
                    group by
                        trim(gpc.child_char255_1),
                        nvl(gpm.master_orgentity_id, 1)
                ) src
            where
                not exists (
                    select
                        1
                    from
                        mpd_st_pharm_form st
                    where
                            upper(st.pharm_form_name) = upper(src.pharm_form_name)
                        and st.mpd_st_source_id = (
                            select
                                mpd_st_source_id
                            from
                                mpd_st_source s
                            where
                                    s.sender_local_code = p_source_slc
                                and s.replaced_date is null
                                and s.nullified_date is null
                        )
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_PHARM_FORMS', 'Copying Substance Preferred Name from MPD_SUBSTANCE to MPD_SUBSTANCE_NAME, if missing...   '
                                        || v_count
                                        || ' row(s) inserted!');
        log_info('MIGRATE_PHARM_FORMS', 'Migrating Pharm Forms from GOM_LV to MPD_ST_PHARM_FORM...   ...done!');
    end migrate_pharm_forms;

    procedure migrate_mps (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_MPS', 'BEGIN with p_Source_SLC=' || p_source_slc);

      -- Migrate
        log_debug('MIGRATE_MPS', 'Migrating MPs from GOM_PROCESS_CHILD to MPD_MP...');
        insert into mpd_mp tgt (
            tgt.mpd_mp_id,
            tgt.master_id,
            tgt.revision,
            tgt.product_type_id,
            tgt.auth_type_id,
            tgt.sender_local_code,
            tgt.product_code,
            tgt.pharm_form_part,
            tgt.mah_org_id,
            tgt.comment_product,
            tgt.product_company_name,
            tgt.mpd_st_source_id
        )
            with prd as (
            -- Get latest version of Products to migrate
                select
                    gpm.master_id,
                    gpm.revision,
                    gpm.master_title,
                    gpm.master_url,
                    gpm.source_system_ref,
                    row_number()
                    over(partition by gpm.master_id
                         order by
                             gpm.revision desc
                    ) rn
                from
                    gom_process_master gpm
                where
                        gpm.master_coreprocess = halo.master.k_cp_products_id
                    and gpm.master_wf_id = halo.master.k_wf_mp_id
                    and gpm.current_revision = 1
            ), phf as (
            -- Get a single Pharmaceutical Form per Medicinal Product
                select
                    pfs.master_id,
                    pfs.revision,
                    min(pfs.pharm_form_name) keep(dense_rank first order by pfs.freq desc, pfs.seq) pharm_form_name
                from
                    (
               -- Find the most common Pharm Form under this product
                        select
                            gpc.child_id                                         master_id,
                            gpc.child_revision                                   revision,
                            trim(gpc.child_char255_1)                            pharm_form_name,
                            count(1)                                             freq,
                            min(nvl(gpc.child_unique_id, gpc.child_sequence_no)) seq
                        from
                                 gom_process_child gpc
                            join gom_process_master gpm on gpc.child_id = gpm.master_id
                                                           and gpc.child_revision = gpm.revision
                                                           and gpm.master_coreprocess = halo.master.k_cp_products_id
                                                           and gpm.master_wf_id = halo.master.k_wf_mp_id
                        where
                                gpc.page_id = 31
                            and gpc.child_char255_1 is not null
                            and gpc.child_current_revision = 1
                        group by
                            gpc.child_id,
                            gpc.child_revision,
                            trim(gpc.child_char255_1)
                    ) pfs
                group by
                    pfs.master_id,
                    pfs.revision
            )
            select
                halo.seq_mpd_mp_pk.nextval                 mpd_mp_id,
                prd.master_id                              master_id,
                prd.revision                               revision,
                1                                          product_type_id,
                3                                          auth_type_id,
                coalesce(prd.source_system_ref,
                         prd.master_url,
                         to_char(prd.master_id))           sender_local_code,
                nvl(prd.master_url, prd.source_system_ref) product_code,
         --PRD.MASTER_TITLE                             FULL_NAME,
                phf.pharm_form_name                        pharm_form_part,   -- Chosen at random from children
                null                                       mah_org_id,   -- Owner is not MAH!   Owner already set on GPM.
                'Migrated from legacy table GOM_PROCESS_MASTER, GPM.MASTER_COREPROCESS = '
                || to_char(halo.master.k_cp_products_id)
                || ' AND MASTER_WF_ID = '
                || to_char(halo.master.k_wf_mp_id)         comment_product,
                p_source_slc                               product_company_name,
                (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                          mpd_st_source_id
            from
                prd
                left join phf on ( ( prd.master_id = phf.master_id )
                                   and ( prd.revision = phf.revision ) )
            where
                    prd.rn = 1
                and not exists (
                    select
                        1
                    from
                        mpd_mp mp
                    where
                            prd.master_id = mp.master_id
                        and prd.revision = mp.revision
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_MPS', 'Migrating MPs from GOM_PROCESS_CHILD to MPD_MP...   '
                                || v_count
                                || ' row(s) inserted!');

      -- ====================================== PHARMACEUTICAL PRODUCTs ======================================
        log_debug('MIGRATE_MPS', 'Migrating PPs from GOM_PROCESS_CHILD to MPD_MP_PP...');

      -- Pharmaceutical products including ingredients and formulation
        insert into mpd_mp_pp tgt (
            tgt.mpd_mp_pp_id,
            tgt.halo_code,
            tgt.mpd_mp_id,
            tgt.mpd_st_pharm_form_id,
            tgt.halo_code_pharm_form,
            tgt.sender_local_code
        )
            select
                halo.seq_mpd_mp_pp_pk.nextval          mpd_mp_pp_id,
                'PHP' || halo.seq_mpd_mp_pp_pk.nextval halo_code,
                src.mpd_mp_id                          mpd_mp_id,
                src.mpd_st_pharm_form_id               mpd_st_pharm_form_id,
                src.halo_code_pharm_form               halo_code_pharm_form,
                src.sender_local_code                  sender_local_code
            from
                (
                    select
                        mp.mpd_mp_id                              mpd_mp_id,
                        pf.mpd_st_pharm_form_id                   mpd_st_pharm_form_id,
                        pf.halo_code                              halo_code_pharm_form,
                        nvl(c.child_unique_id, child_sequence_no) sender_local_code
                    from
                             gom_process_master gpm
                        join gom_process_child c on c.child_id = gpm.master_id
                                                    and c.child_revision = gpm.revision   -- Pharm Form + Substances
                        left join mpd_st_pharm_form pf on ( ( upper(pf.pharm_form_name) = upper(c.child_char255_1) )
                                                            and ( pf.replaced_date is null )
                                                            and ( pf.nullified_date is null ) )
                        join mpd_mp            mp on ( ( mp.master_id = gpm.master_id )
                                            and ( mp.revision = gpm.revision ) )
                    where
                            mp.mpd_st_source_id = (
                                select
                                    mpd_st_source_id
                                from
                                    mpd_st_source s
                                where
                                        s.sender_local_code = p_source_slc
                                    and s.replaced_date is null
                                    and s.nullified_date is null
                            )
                        and gpm.master_wf_id = halo.master.k_wf_mp_id
                        and gpm.current_revision = 1
                        and not exists (
                            select
                                1
                            from
                                     mpd_mp mp
                                join mpd_mp_pp pp on mp.mpd_mp_id = pp.mpd_mp_id
                            where
                                    gpm.master_id = mp.master_id
                                and gpm.revision = mp.revision
                                and nvl(c.child_unique_id, child_sequence_no) = pp.sender_local_code
                        )
                    group by
                        mp.mpd_mp_id,
                        pf.mpd_st_pharm_form_id,
                        pf.halo_code,
                        nvl(c.child_unique_id, child_sequence_no)
                ) src;

        v_count := sql%rowcount;
        log_info('MIGRATE_MPS', 'Migrating PPs from GOM_PROCESS_CHILD to MPD_MP_PP...   '
                                || v_count
                                || ' row(s) inserted!');

      -- ====================================== PHARMACEUTICAL PRODUCT INGREDIENTs ======================================

      -- Add ingredients to Pharmaceutical products
        log_debug('MIGRATE_MPS', 'Migrating PP Ings from GOM_PROCESS_CHILD to MPD_MP_PP_ING...');
        insert into mpd_mp_pp_ing tgt (
            tgt.mpd_mp_pp_ing_id,
            tgt.mpd_mp_pp_id,
            tgt.mpd_substance_id,
            tgt.halo_code_substance,
            tgt.ingredient_role_id,
            tgt.sender_local_code
        )
            select
                halo.seq_mpd_mp_pp_ing_pk.nextval mpd_mp_pp_ing_id,
                mpd_mp_pp_id                      mpd_mp_pp_id,
                s.mpd_substance_id                mpd_substance_id,
                s.halo_code                       halo_code_substance,
                1                                 ingredient_role_id,
                c.child_char4000_1                sender_local_code
            from
                     gom_process_master gpm
                join gom_process_child c on ( ( c.child_id = gpm.master_id )
                                              and ( c.child_revision = gpm.revision ) )
                left join gom_lv            lv_s on ( ( c.child_char4000_1 = to_char(lv_s.lv_numval1) )
                                           and ( lv_s.lv_refid = 92 ) )
                left join mpd_substance     s on ( ( c.child_char4000_1 = s.sender_local_code )
                                               and ( s.replaced_date is null )
                                               and ( s.nullified_date is null ) )
                join mpd_mp            mp on ( ( mp.master_id = gpm.master_id )
                                    and ( mp.revision = gpm.revision ) )
                join mpd_mp_pp         pp on ( ( pp.mpd_mp_id = mp.mpd_mp_id )
                                       and ( pp.sender_local_code = nvl(c.child_unique_id, c.child_sequence_no) ) )
            where
                    mp.mpd_st_source_id = (
                        select
                            s.mpd_st_source_id
                        from
                            mpd_st_source s
                        where
                                s.sender_local_code = p_source_slc
                            and s.replaced_date is null
                            and s.nullified_date is null
                    )
                and s.mpd_st_source_id = (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )
                and gpm.master_wf_id = halo.master.k_wf_mp_id
                and gpm.current_revision = 1
                and not exists (
                    select
                        1
                    from
                             mpd_mp mp
                        join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                        join mpd_mp_pp_ing i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
                    where
                            gpm.master_id = mp.master_id
                        and gpm.revision = mp.revision
                        and c.child_char4000_1 = i.sender_local_code
                        and pp.sender_local_code = nvl(c.child_unique_id, c.child_sequence_no)
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_MPS', 'Migrating PP Ings from GOM_PROCESS_CHILD to MPD_MP_PP_ING...   ...'
                                || v_count
                                || ' row(s) inserted!');
    end migrate_mps;

    procedure migrate_mp_groups (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_MP_GROUPS', 'BEGIN for Source=' || p_source_slc);

      -- Migrate with history
        log_debug('MIGRATE_MP_GROUPS', 'Migrating MP Groups from GOM_PROCESS_MASTER to MPD_MP_GROUP...');
        insert into mpd_mp_group tgt (
            tgt.mpd_mp_group_id,
            tgt.mpd_st_source_id,
            tgt.master_id,
            tgt.revision,
         --TGT.GROUP_NAME,  -- Prior to 4.2
            tgt.product_type_id,
            tgt.name_variation_type_id,
            tgt.sender_local_code,
            tgt.comment_mp_group,
            tgt.last_modified_date
        )
            select
                halo.seq_mpd_mp_group_pk.nextval mpd_mp_group_id,
                (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                mpd_st_source_id,
                gpm.master_id                    master_id,
                gpm.revision                     revision,
         --TRIM(GPM.MASTER_TITLE)        GROUP_NAME,  -- Prior to 4.2
                1                                product_type_id,
                100                              name_variation_type_id,
                upper(trim(gpm.master_url))      sender_local_code,
                gpm.master_description           comment_mp_group,
                gpm.last_modified_date           last_modified_date
            from
                gom_process_master gpm
            where
                    gpm.master_wf_id = halo.master.k_wf_mp_grp_id   --841
                and not exists (
                    select
                        1
                    from
                        mpd_mp_group g
                    where
                            g.master_id = gpm.master_id
                        and g.revision = gpm.revision
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_MP_GROUPS', 'Migrating MP Groups from GOM_PROCESS_MASTER to MPD_MP_GROUP...   ...'
                                      || v_count
                                      || ' row(s) inserted!');
    end migrate_mp_groups;

    procedure migrate_mp_lics (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_MP_LICS', 'BEGIN for Source=' || p_source_slc);

      -- Migrate
      -- Licenses incl. tradename, country and Application number
      -- Include AUTH_COUNTRY_CODE, for Licenses with only 1 Territory
        log_debug('MIGRATE_MP_LICS', 'Migrating MP_LICs from GOM_PROCESS_CHILD to MPD_MP_LICENSE (for 1 Territory)...');
        insert into mpd_mp_license tgt (
            tgt.mpd_mp_license_id,
            tgt.master_id,
            tgt.revision,
            tgt.trade_name,
            tgt.auth_country_code,
            tgt.application_num,
            tgt.mpd_st_source_id,
            tgt.sender_local_code,
            tgt.comment_license
        )
            select
                halo.seq_mpd_mp_license_pk.nextval       mpd_mp_license_id,
                gpm.master_id                            master_id,
                gpm.revision                             revision,
                nvl(gpm.master_title, c.child_char255_1) trade_name,
                (
                    select
                        iso2char
                    from
                        halo.view_territories t
                    where
                        t.territory_id = x.gxt_territory_id
                )                                        auth_country_code,
                c.child_char255_2                        application_num,
                (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                        mpd_st_source_id,
                coalesce(gpm.source_system_ref,
                         gpm.master_url,
                         to_char(gpm.master_id))         as sender_local_code,
                'Migrated from legacy table GOM_PROCESS_MASTER, GPM.MASTER_COREPROCESS = 14 AND MASTER_WF_ID = '
                || to_char(halo.master.k_wf_mp_license_id)
                || ' (for 1 Territory)'                  comment_license
            from
                gom_process_master             gpm
                left join gom_process_master_x_territory x on x.gxt_master_id = gpm.master_id
                                                              and gxt_revision = gpm.revision
                left join gom_process_child              c on c.child_id = gpm.master_id
                                                 and c.child_revision = gpm.revision
            where
                    gpm.master_wf_id = halo.master.k_wf_mp_license_id  --801
                and c.page_id = 34
                and not exists (
         -- Not already migrated to MPD_MP_LICENSE
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = gpm.master_id
                        and l.revision = gpm.revision
                )
                and exists (
         -- 1 Territory
                    select
                        1
                    from
                        gom_process_master_x_territory x
                    where
                            gpm.master_id = x.gxt_master_id
                        and gpm.revision = x.gxt_revision
                    group by
                        x.gxt_master_id,
                        x.gxt_revision
                    having
                        count(1) = 1
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_MP_LICS', 'Migrating MP_LICs from GOM_PROCESS_CHILD to MPD_MP_LICENSE (for 1 Territory)...   '
                                    || v_count
                                    || ' row(s) inserted!');

      -- Licenses incl. tradename, country and Application number
      -- Exclude AUTH_COUNTRY_CODE, for Licenses with >1 Territory
        log_debug('MIGRATE_MP_LICS', 'Migrating MP_LICs from GOM_PROCESS_CHILD to MPD_MP_LICENSE (for >1 Territory)...');
        insert into mpd_mp_license tgt (
            tgt.mpd_mp_license_id,
            tgt.master_id,
            tgt.revision,
            tgt.trade_name,
            tgt.application_num,
            tgt.mpd_st_source_id,
            tgt.sender_local_code,
            tgt.comment_license
        )
            select
                halo.seq_mpd_mp_license_pk.nextval mpd_mp_license_id,
                gpm.master_id                      master_id,
                gpm.revision                       revision,
                c.child_char255_1                  trade_name,
                c.child_char255_2                  application_num,
                (
                    select
                        s.mpd_st_source_id
                    from
                        mpd_st_source s
                    where
                            s.sender_local_code = p_source_slc
                        and s.replaced_date is null
                        and s.nullified_date is null
                )                                  mpd_st_source_id,
                coalesce(gpm.source_system_ref,
                         gpm.master_url,
                         to_char(gpm.master_id))   as sender_local_code,
                'Migrated from legacy table GOM_PROCESS_MASTER, GPM.MASTER_COREPROCESS = 14 AND MASTER_WF_ID = '
                || to_char(halo.master.k_wf_mp_license_id)
                || ' (for >1 Territory)'           comment_license
            from
                gom_process_master gpm
                left join gom_process_child  c on c.child_id = gpm.master_id
                                                 and c.child_revision = gpm.revision
            where
                    gpm.master_wf_id = halo.master.k_wf_mp_license_id  --801
                and c.page_id = 34
                and not exists (
         -- Not already migrated to MPD_MP_LICENSE
                    select
                        1
                    from
                        mpd_mp_license l
                    where
                            l.master_id = gpm.master_id
                        and l.revision = gpm.revision
                )
                and exists (
         -- >1 Territory
                    select
                        1
                    from
                        gom_process_master_x_territory x
                    where
                            gpm.master_id = x.gxt_master_id
                        and gpm.revision = x.gxt_revision
                    group by
                        x.gxt_master_id,
                        x.gxt_revision
                    having
                        count(1) > 1
                );

        v_count := sql%rowcount;
        log_info('MIGRATE_MP_LICS', 'Migrating MP_LICs from GOM_PROCESS_CHILD to MPD_MP_LICENSE (for >1 Territory)...   '
                                    || v_count
                                    || ' row(s) inserted!');
    end migrate_mp_lics;

    procedure migrate_mp_lic_link (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_MP_LIC_LINK', 'BEGIN for Source=' || p_source_slc);
        log_debug('MIGRATE_MP_LIC_LINK', 'Migrating MP:License links from parent reference...');
        merge into gom_process_master_linked_records tgt
        using (
            select
                prod.master_id master_id,
                lic.master_id  linked_master_id,
                4              link_type_id,
                prod.revision  revision,
                'MP:LIC'       reason
            from
                     gom_process_master prod
                join gom_process_master lic on lic.master_parent_id = prod.master_id
            where
                    prod.current_revision = 1
                and prod.master_wf_id = halo.master.k_wf_mp_id  -- 721
                and nvl(prod.master_deactivated, 0) = 0
                and lic.current_revision = 1
                and lic.master_wf_id = halo.master.k_wf_mp_license_id  -- 801
                and nvl(lic.master_deactivated, 0) = 0
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.linked_master_id = tgt.linked_master_id )
                   and ( src.revision = tgt.revision ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.linked_master_id,
            tgt.revision,
            tgt.link_type_id,
            tgt.reason )
        values
            ( halo.gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.linked_master_id,
              src.revision,
              src.link_type_id,
              src.reason );

        v_count := sql%rowcount;
        log_info('MIGRATE_MP_LIC_LINK', 'Migrating MP:License links from parent reference...   '
                                        || v_count
                                        || ' row(s) inserted!');
    end migrate_mp_lic_link;

    procedure migrate_mp_group_link (
        p_source_slc in varchar2
    ) is
        v_count number;
    begin
        log_debug('MIGRATE_MP_GROUP_LINK', 'BEGIN for Source=' || p_source_slc);
        log_debug('MIGRATE_MP_GROUP_LINK', 'Migrating MP:Group links from parent reference...');
        merge into gom_process_master_linked_records tgt
        using (
            select
                fam.master_id  master_id,
                prod.master_id linked_master_id,
                4              link_type_id,
                fam.revision   revision,
                'PBG:MP'       reason
            from
                     gom_process_master fam
                join gom_process_master prod on ( prod.master_parent_id = fam.master_id )
            where
                    fam.current_revision = 1
                and fam.master_wf_id = halo.master.k_wf_mp_grp_id  --841
                and nvl(fam.master_deactivated, 0) = 0
                and prod.current_revision = 1
                and prod.master_wf_id = halo.master.k_wf_mp_id  -- 721
                and nvl(prod.master_deactivated, 0) = 0
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.linked_master_id = tgt.linked_master_id )
                   and ( src.revision = tgt.revision ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.linked_master_id,
            tgt.revision,
            tgt.link_type_id,
            tgt.reason )
        values
            ( halo.gom_process_master_linked_records_seq.nextval,
              src.master_id,
              src.linked_master_id,
              src.revision,
              src.link_type_id,
              src.reason );

        v_count := sql%rowcount;
        log_info('MIGRATE_MP_GROUP_LINK', 'Migrating MP:Group links from parent reference...   '
                                          || v_count
                                          || ' row(s) inserted!');
    end migrate_mp_group_link;

    procedure do_all (
        p_source_slc  in varchar2,
        p_source_name in varchar2
    ) is
    begin
        log_debug('DO_ALL', 'BEGIN');

      -- Disable constraints
        halo_db_util.disable_tbls_constraints('MPD_%', true);
        halo_db_util.disable_tbls_triggers('MPD_%');

      -- Savepoint - roll back to here in case of error
        savepoint pre_migration;

      --DELETE_ALL;
      --DELETE_MPS;

      -- MAIN - Procedure of your choice
        create_source(p_source_slc, p_source_name);
        migrate_substances(p_source_slc);
        migrate_pharm_forms(p_source_slc);
        migrate_mps(p_source_slc);
        migrate_mp_lics(p_source_slc);
        migrate_mp_groups(p_source_slc);
        migrate_mp_lic_link(p_source_slc);
        migrate_mp_group_link(p_source_slc);
        align_seqs;
        data_cleaning_bulk.mpd_data_fixes;
        count_all_recs;
        halo.product_management.do_all_indexes;
      --ProHalo - no can do!
      --MPD_PI_SP_BULK.DO_ALL;
      --ICSR_CODING_BULK.DO_ALL;

      -- Enable constraints
        halo_db_util.rebuild_unusable_indexes;
        halo_db_util.enable_tbls_constraints('MPD_%', false);
        halo_db_util.enable_tbls_triggers('MPD_%');

      -- All good - commit!
        commit;
        log_debug('DO_ALL', 'END');
    exception
        when others then
         -- Log Error
            rollback to pre_migration;
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end do_all;

   -- Overload
    procedure do_all (
        p_source_slc in varchar2
    ) is
    begin
      -- Specify SENDER_LOCAL_CODE of Source to be migrated
        do_all(p_source_slc, p_source_slc);
    end do_all;

   -- Overload
    procedure do_all is
    begin
      -- Specify SENDER_LOCAL_CODE of Source to be migrated
      -- UPDATE THE NAME BELOW!
        do_all('LEO', 'LEO');
    end do_all;

    procedure job_schedule is
    begin
        log_debug('JOB_SCHEDULE', 'Calling HALO_DB_UTIL.JOB_SCHEDULE with "'
                                  || k_job_name
                                  || '" and "'
                                  || k_job_str
                                  || '"...');

        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        log_debug('START_SCHEDULED_JOB', 'Calling HALO_DB_UTIL.START_SCHEDULED_JOB...');
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        log_debug('DO_ALL_BACKGROUND', 'Calling JOB_SCHEDULE...');
        job_schedule;
        log_debug('DO_ALL_BACKGROUND', 'Calling START_SCHEDULED_JOB...');
        start_scheduled_job;
    end do_all_background;

end mpd_migration_bulk;
/

