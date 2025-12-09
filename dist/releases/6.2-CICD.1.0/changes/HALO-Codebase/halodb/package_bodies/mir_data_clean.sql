-- liquibase formatted sql
-- changeset HALODB:1764246683550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\mir_data_clean.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/mir_data_clean.sql:null:f10e272916d4e1d1daf6f8242968542294ab0b24:create

create or replace package body halodb.mir_data_clean as
/******************************************************************************
   NAME:       MIR_DATA_CLEAN
   PURPOSE:    Cleanout Device Cases (MIR, FSCA, PSR, SAE, Trend)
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

    procedure truncate_all_bulk is
        v_rowcount number;
    begin
        log_debug('TRUNCATE_ALL_BULK', 'BEGIN');

      -- Disable triggers first to avoid any cascades
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT');

      -- GOM_PROCESS_MASTER
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                        gpm.master_id = a.master_id
                    and gpm.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_MASTER_METADATA
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_MASTER_METADATA...');
        delete from gom_master_metadata gmm
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                        gmm.master_id = a.master_id
                    and gmm.master_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_MASTER_METADATA...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_LINKED_RECORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER_LINKED_RECORDS...');
        delete from gom_process_master_linked_records tgt
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_PROCESS_MASTER_LINKED_RECORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_X_KEYWORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER_X_KEYWORDS...');
        delete from gom_process_master_x_keywords tgt
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                    tgt.master_id = a.master_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_PROCESS_MASTER_X_KEYWORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- MIR_INCIDENT
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_INCIDENT...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_INCIDENT',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_ADMIN_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_ADMIN_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_EUDAMED_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_NCA_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_NCA_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_EUDAMED_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR_ID',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PMCFPMPF_ID',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_ADMIN_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_CLINICAL_EVENT_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_CLINICAL_EVENT_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CLINICAL_EVENT_INFO_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CLINICAL_EVENT_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_DEVICE_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_DEVICE_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO_DISTRIB',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO_GMDN_CTS',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_DISTRIB_COUNTRY',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_CLASS_IVDR',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_CLASS_MDR',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_NB_CERT_NUM',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_NB_ID_NUM',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_MFR_INVESTIGATION group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_MFR_INVESTIGATION group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_INV_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_INVESTIGATION',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SIMILAR_INCIDENTS',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SIMILAR_INCIDENTS_PERIOD',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_PATIENT_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_PATIENT_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PATIENT_INFO_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PATIENT_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_TREND',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_PSR group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_PSR group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR_PARTICIPATING_COUNTRY',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR',
            p_purge        => true,
            p_drop_storage => true
        );

      -- PSR_BATCH group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating PSR_BATCH group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'PSR_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'PSR_APPROVAL',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_SAE group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_SAE group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SAE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'SAE_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

      -- Other kinds
        log_debug('TRUNCATE_ALL_BULK', 'Truncating other kinds of Device Incident tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'TREND_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_REPORTER_DETAILS group of tables
      -- N.B. Also used by PSR/SAE/Trend, etc.
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_REPORTER_DETAILS group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CONTACT_INFO_REPORTER',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_INITIAL_REPORTER_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_REPORTER_DETAILS',
            p_purge        => true,
            p_drop_storage => true
        );

      -- Enable triggers
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        log_debug('TRUNCATE_ALL_BULK', 'END');
    end truncate_all_bulk;

end mir_data_clean;
/

