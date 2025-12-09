-- liquibase formatted sql
-- changeset HALODB:1764246651230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\icsr_data_clean.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/icsr_data_clean.sql:null:0e7aa9edbee68808a7af36fd1a91f44ae1ee747f:create

create or replace package body halodb.icsr_data_clean as
/******************************************************************************
   NAME:       ICSR_DATA_CLEAN
   PURPOSE:    Cleanout ICSRs
   AUTHOR:     Jens Doanth

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/02/07  JD         1. Created this package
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

    procedure truncate_all_bulk is
        v_delete_ts timestamp;
        v_rowcount  number;
    begin
        log_debug('TRUNCATE_ALL_BULK', 'BEGIN');

      -- Disable triggers first to avoid any cascades
        log_debug('TRUNCATE_ALL_BULK', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_WF_TASK_INSTANCE');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT');
        v_delete_ts := current_timestamp;

      -- Delete from core tables

      -- GOM_PROCESS_MASTER directly related to ICSRs
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER whose parent is an ICSR
        log_debug('TRUNCATE_ALL_BULK', 'Deleting Correspondence records which are parents of ICSR records from GOM_PROCESS_MASTER...'
        );
        delete from gom_process_master tgt
        where
                master_coreprocess = 1
            and not exists (
         /* Parent is no longer present */
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_parent_id
            )
            and exists (
         /* Correspondence */
                select
                    1
                from
                    gom_wf wf
                where
                        wf.wf_type = 2
                    and tgt.master_wf_id = wf.wf_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted Correspondence records which are parents of ICSR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_DELETE_LOG...');
        delete from gom_process_master_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_CHILD
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_CHILD...');
        delete from gom_process_child tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        a.master_id = tgt.child_id
                    and a.revision = tgt.child_revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_CHILD...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_CHILD_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_CHILD_DELETE_LOG...');
        delete from gom_process_child_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_child gpc
                where
                    gpc.rowid = tgt.rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_CHILD_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_LINKED_RECORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS...');
        delete from gom_process_master_linked_records tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG...');
        delete from gom_process_master_linked_records_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master_linked_records gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_X_TERRITORY
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_TERRITORY...');
        delete from gom_process_master_x_territory tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.gxt_master_id = a.master_id
                    and tgt.gxt_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_TERRITORY...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG...');
        delete from gom_process_master_x_territory_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master_x_territory gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_X_KEYWORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_KEYWORDS...');
        delete from gom_process_master_x_keywords tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                    tgt.master_id = a.master_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_KEYWORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_MASTER_METADATA
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_MASTER_METADATA...');
        delete from gom_master_metadata tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.master_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_MASTER_METADATA...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_MASTER_METADATA_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_MASTER_METADATA_DELETE_LOG...');
        delete from gom_master_metadata_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_master_metadata gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_MASTER_METADATA_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_WF_TASK_INSTANCE
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_WF_TASK_INSTANCE...');
        delete from gom_wf_task_instance tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.wf_task_processrecordid = a.master_id
                    and tgt.process_record_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_WF_TASK_INSTANCE...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_AUDIT_CHARS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_AUDIT_CHARS...');
        delete from gom_audit_chars tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.process_record_id = a.master_id
                    and tgt.record_version = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_AUDIT_CHARS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_TEMP_AUDIT
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_TEMP_AUDIT...');
        delete from gom_process_master_temp_audit tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_TEMP_AUDIT...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- Truncate tables
        log_debug('TRUNCATE_ALL_BULK', 'Truncating ICSR Tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BFDA_B_4_K_20',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BFDA_B_4_K_20_FDA_19_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ACK_IMP_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_10_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_6_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_9_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_2_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_5_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_10_7_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_10_8_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_7_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_8_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_9_2_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_9_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_E',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_E_MIG_GTT',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_F_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_10_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_2_3_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_7_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_9_I',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H_3_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H_5_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ICSR_JSON_IMPORT_LOG',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ICSR_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

      -- Analyze Tables
        log_debug('TRUNCATE_ALL_BULK', 'Analyzing Tables...');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER');
        halo_db_util.analyze_table('GOM_PROCESS_CHILD');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.analyze_table('GOM_MASTER_METADATA');
        halo_db_util.analyze_table('GOM_WF_TASK_INSTANCE');
        halo_db_util.analyze_table('GOM_AUDIT_CHARS');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_TEMP_AUDIT');

      -- Enable triggers
        log_debug('TRUNCATE_ALL_BULK', 'Enabling Triggers...');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_WF_TASK_INSTANCE');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');

      -- Delete coding maps not required

        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_8_R)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_d_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_8_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_10_8_R)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_d_10_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_10_8_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K_2_3_R)...');
        delete map_icsr_substance_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k_2_3_r s
                where
                    s.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K_2_3_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- Defrag 
      --HALO_DB_UTIL.DEFRAG_TBL ('GOM_PROCESS_MASTER');

        log_debug('TRUNCATE_ALL_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('TRUNCATE_ALL_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         -- Make the caller aware
            raise;
    end truncate_all_bulk;

end icsr_data_clean;
/

