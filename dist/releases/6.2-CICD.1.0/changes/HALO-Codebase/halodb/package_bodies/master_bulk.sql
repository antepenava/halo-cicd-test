-- liquibase formatted sql
-- changeset HALODB:1764246653901 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\master_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/master_bulk.sql:null:52f51e9972381eb9ca2d9b4d6752ad511d0b3b75:create

create or replace package body halodb.master_bulk is
/******************************************************************************
   NAME:       MASTER_BULK
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024-02-18  lomaxd     1. Created this package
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

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- *************************************************** MAIN CODE ***************************************************

    procedure clean_revisions is
        v_fixed_rows number;
    begin
        log_debug('CLEAN_REVISIONS', 'BEGIN');

      -- Disable triggers
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');
        savepoint sp_clean_revisions;

      -- Fix inconsistent CURRENT_REVISION flags
        log_debug('CLEAN_REVISIONS', 'Cleaning/resetting CURRENT_REVISION flag...');
        merge into gom_process_master tgt
        using (
            select
                gpm.master_id,
                gpm.revision,
                row_number()
                over(partition by gpm.master_id
                     order by
                         gpm.revision desc
                ) rn
            from
                     gom_process_master gpm
                join (
                    select
                        gpm2.master_id
                    from
                        gom_process_master gpm2
                    where
                        ( master_coreprocess, master_wf_id ) in ( ( halo.master.k_cp_entities_id, halo.master.k_wf_org_int_id ),        -- Organisations (Internal)
                         ( halo.master.k_cp_entities_id, halo.master.k_wf_org_ext_id ),        -- Organisations (External)
                          ( halo.master.k_cp_products_id, halo.master.k_wf_mp_id ),             -- Medicinal Products
                           ( halo.master.k_cp_products_id, halo.master.k_wf_mp_who_id ),         -- Medicinal Products (WHODD)
                           ( halo.master.k_cp_products_id,
                                                                                                                                halo.master.k_wf_mp_license_id
                                                                                                                                ),     -- Product Licenses
                                                                                                                                 ( halo.master.k_cp_products_id
                                                                                                                                , halo.master.k_wf_mp_grp_id
                                                                                                                                ),         -- Product Families
                                                                                                                                 ( halo.master.k_cp_products_id
                                                                                                                                , halo.master.k_wf_sbg_id
                                                                                                                                ),            -- Substance Groups
                          ( halo.master.k_cp_products_id, halo.master.k_wf_mp_pp_id ),          -- Pharmaceutical Product Details
                           ( halo.master.k_cp_products_id, halo.master.k_wf_sig_id ),            -- Scientific Ingredient Groups (Manual SPs)
                           ( halo.master.k_cp_products_id,
                                                                                                                                  halo.master.k_wf_devices_id
                                                                                                                                  )         -- Devices
                                                                                                                                   )
                    group by
                        gpm2.master_id,
                        gpm2.current_revision
                    having
                        count(1) > 1
                ) gpm2 on gpm.master_id = gpm2.master_id
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.current_revision = (
            case rn
                when 1 then
                    1
                else
                    0
            end
        )
        where
            tgt.current_revision <> (
                case rn
                    when 1 then
                        1
                    else
                        0
                end
            );

        v_fixed_rows := sql%rowcount;
        commit;
        log_info('CLEAN_REVISIONS',
                 'Cleaning/resetting CURRENT_REVISION flag... fixed '
                 || to_char(v_fixed_rows)
                 || ' rows');

      -- Update any NULL MASTER_DEACTIVATED flags to 0 (better for indexing)
        log_debug('CLEAN_REVISIONS', 'Setting MASTER_DEACTIVATED flag from NULL to 0...');
        update gom_process_master tgt
        set
            tgt.master_deactivated = 0
        where
            tgt.master_deactivated is null;

        v_fixed_rows := sql%rowcount;
        commit;
        log_info('CLEAN_REVISIONS',
                 'Setting MASTER_DEACTIVATED flag from NULL to 0... updated '
                 || to_char(v_fixed_rows)
                 || ' rows');

      -- Enable triggers
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');
        log_debug('CLEAN_REVISIONS', 'END');
    exception
        when others then
         -- Log Error
            rollback to sp_clean_revisions;
            log_error('CLEAN_REVISIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end clean_revisions;

    procedure do_noidx_goe is
    begin
        log_debug('DO_NOIDX_GOE', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GOM_ORGENTITIES');

      -- Disable Constraints
        halo_db_util.disable_tbl_constraints('GOM_ORGENTITIES', true);

      -- Drop all Indexes
        halo_db_util.drop_tbl_indexes('GOM_ORGENTITIES');
        log_debug('DO_NOIDX_GOE', 'END');
    end do_noidx_goe;

    procedure do_idx_goe is
    begin
        log_debug('DO_IDX_GOE', 'BEGIN');

      -- Unlock stats
        halo_db_util.unlock_stats('GOM_ORGENTITIES');

      -- Recreate Indexes
        log_debug('DO_IDX_GOE', 'Recreating all Indexes from GOM_PROCESS_MASTER...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GOE_PK ON GOM_ORGENTITIES TGT (ORGENTITIES_ID, REVISION) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GOE_ID_R_CV ON GOM_ORGENTITIES TGT (ORGENTITIES_ID, REVISION, CURRENT_REVISION) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_ID_CV ON GOM_ORGENTITIES TGT (ORGENTITIES_ID, CURRENT_REVISION) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_CV ON GOM_ORGENTITIES TGT (CURRENT_REVISION) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_ID ON GOM_ORGENTITIES TGT (ORGENTITIES_ID) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_NAME ON GOM_ORGENTITIES TGT (SUBSTR(ORGENTITIES_NAME, 1, 1500)) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_NAME_U ON GOM_ORGENTITIES TGT (UPPER(SUBSTR(ORGENTITIES_NAME, 1, 1500))) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_NAME_C ON GOM_ORGENTITIES TGT (SUBSTR(ORGENTITIES_NAME_CLEANED, 1, 1500)) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_NAME_C_U ON GOM_ORGENTITIES TGT (UPPER(SUBSTR(ORGENTITIES_NAME_CLEANED, 1, 1500))) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_SRC ON GOM_ORGENTITIES TGT (MPD_ST_SOURCE_ID) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GOE',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GOE_LAST_MODIFIED_DATE ON GOM_ORGENTITIES TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE USERS'
        );

        log_info('DO_IDX_GPM', 'Recreating all Indexes from GOM_PROCESS_MASTER...   ...done!');

      -- Recreate PK Constraint using index
        log_debug('DO_IDX_GOE', 'Recreating domain Indexes from GOM_PROCESS_MASTER...');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_GOE', 'ALTER TABLE GOM_ORGENTITIES ADD CONSTRAINT GOM_ORGENTITIES_PK PRIMARY KEY (ORGENTITIES_ID, REVISION) USING INDEX IDX_GOE_PK ENABLE NOVALIDATE;'
        );
        log_info('DO_IDX_GPM', 'Recreating domain Indexes from GOM_PROCESS_MASTER...   ...done!');
        halo_db_util.enable_tbl_constraints('GOM_ORGENTITIES', false);

      -- Reenable Triggers
        halo_db_util.enable_tbl_triggers('GOM_ORGENTITIES');

      -- Analyze table
        halo_db_util.analyze_table('GOM_ORGENTITIES', 100);
        halo_db_util.lock_stats('GOM_ORGENTITIES');
        log_debug('DO_IDX_GOE', 'END');
    end do_idx_goe;

    procedure do_noidx_gpm is
    begin
        log_debug('DO_NOIDX_GPM', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');

      -- Disable Constraints
        halo_db_util.disable_tbl_constraints('GOM_PROCESS_MASTER', true);

      -- Drop all Indexes
        halo_db_util.drop_tbl_indexes('GOM_PROCESS_MASTER');
        log_debug('DO_NOIDX_GPM', 'END');
    end do_noidx_gpm;

    procedure do_idx_gpm is
    begin
        log_debug('DO_IDX_GPM', 'BEGIN');

      -- Unlock stats
        halo_db_util.unlock_stats('GOM_PROCESS_MASTER');

      -- Recreate Indexes
        log_debug('DO_IDX_GPM', 'Recreating all Indexes from GOM_PROCESS_MASTER...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GPM_PK ON GOM_PROCESS_MASTER TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GPM_MR_CV ON GOM_PROCESS_MASTER TGT (MASTER_ID, REVISION, CURRENT_REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_CV ON GOM_PROCESS_MASTER TGT (MASTER_ID, CURRENT_REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_ID ON GOM_PROCESS_MASTER TGT (MASTER_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_ENTITY_WF_ID ON GOM_PROCESS_MASTER TGT (ENTITY_ID, MASTER_WF_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_ORG_ID ON GOM_PROCESS_MASTER TGT (MASTER_ORGENTITY_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_PRD_ID ON GOM_PROCESS_MASTER TGT (MASTER_PRODUCT_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_ORG_DEST_ID ON GOM_PROCESS_MASTER TGT (MASTER_ORGENTITY_DEST_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_WF_ID ON GOM_PROCESS_MASTER TGT (MASTER_WF_ID) LOGGING TABLESPACE USERS'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_COREPROCESS ON GOM_PROCESS_MASTER TGT (MASTER_COREPROCESS) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_TYPE_ID ON GOM_PROCESS_MASTER TGT (MASTER_TYPE) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_PARENT_ID ON GOM_PROCESS_MASTER TGT (MASTER_PARENT_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_CURRENT_REV ON GOM_PROCESS_MASTER TGT (CURRENT_REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_ENTITY_ID ON GOM_PROCESS_MASTER TGT (ENTITY_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_UID ON GOM_PROCESS_MASTER TGT (MASTER_USER_ID) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_DEACTIVATED ON GOM_PROCESS_MASTER TGT (MASTER_DEACTIVATED) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_NVL_WF ON GOM_PROCESS_MASTER TGT (NVL("MASTER_WF_ID",1)) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_APP_REV ON GOM_PROCESS_MASTER TGT (MASTER_APPROVED_REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_CREATETIME ON GOM_PROCESS_MASTER TGT (MASTER_CREATETIME) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_MASTER_LASTCHANGED ON GOM_PROCESS_MASTER TGT (MASTER_LASTCHANGED) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_SOURCE_ID ON GOM_PROCESS_MASTER TGT (SOURCE_SYSTEM_REF) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_WF_ID ON GOM_PROCESS_MASTER TGT (NVL("MASTER_WF_ID",0)) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_TITLE ON GOM_PROCESS_MASTER TGT (SUBSTR(MASTER_TITLE, 1, 1500)) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_TITLE_U ON GOM_PROCESS_MASTER TGT (SUBSTR(UPPER(MASTER_TITLE), 1, 1500)) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_DESCRIPTION ON GOM_PROCESS_MASTER TGT (SUBSTR(MASTER_DESCRIPTION, 1, 1500)) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_DESCRIPTION_U ON GOM_PROCESS_MASTER TGT (UPPER(SUBSTR(MASTER_DESCRIPTION, 1, 1500))) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GPM_LAST_MODIFIED_DATE ON GOM_PROCESS_MASTER TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE USERS;'
        );

        log_info('DO_IDX_GPM', 'Recreating all Indexes from GOM_PROCESS_MASTER...   ...done!');

      -- Recreate Domain/Context indexes
        log_debug('DO_IDX_GPM', 'Recreating domain Indexes from GOM_PROCESS_MASTER...');
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_GPM_TITLE ON GOM_PROCESS_MASTER TGT (MASTER_TITLE) INDEXTYPE IS CTXSYS.CONTEXT;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'DO_IDX_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX CIDX_GPM_DESCRIPTION ON GOM_PROCESS_MASTER TGT (MASTER_DESCRIPTION) INDEXTYPE IS CTXSYS.CONTEXT;'
        );

        log_info('DO_IDX_GPM', 'Recreating domain Indexes from GOM_PROCESS_MASTER...   ...done!');

      -- Recreate PK Constraint using index
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_GPM', 'ALTER TABLE GOM_PROCESS_MASTER ADD CONSTRAINT GOM_PROCESS_MASTER_PK PRIMARY KEY (MASTER_ID, REVISION) USING INDEX IDX_GPM_PK ENABLE NOVALIDATE;'
        );

      -- Recreate other Constraints
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX_GPM', 'ALTER TABLE GOM_PROCESS_MASTER ADD CONSTRAINT GOM_PROCESS_MASTER_LAST_MODIFIED_DATE_NN CHECK (LAST_MODIFIED_DATE IS NOT NULL) ENABLE NOVALIDATE;'
        );
        halo_db_util.enable_tbl_constraints('GOM_PROCESS_MASTER', false);

      -- Reenable Triggers
        halo_db_util.enable_tbl_triggers('GOM_PROCESS_MASTER');

      -- Analyze table
        halo_db_util.analyze_table('GOM_PROCESS_MASTER', 100);
        halo_db_util.lock_stats('GOM_PROCESS_MASTER');
        log_debug('DO_IDX_GPM', 'END');
    end do_idx_gpm;

    procedure do_all_indexes is
    begin
        log_debug('DO_ALL_INDEXES', 'BEGIN');
        do_idx_gpm;
        do_idx_goe;
        log_debug('DO_ALL_INDEXES', 'END');
    end do_all_indexes;

    procedure repair_dup_gpm is
        v_count number;
    begin
        log_debug('REPAIR_DUP_GPM', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GOM_ORGENTITIES');
        halo_db_util.disable_tbl_triggers('GOM_PROCESS_MASTER');

      -- Disable Constraints
        halo_db_util.disable_tbl_constraints('GOM_ORGENTITIES', true);
        halo_db_util.disable_tbl_constraints('GOM_PROCESS_MASTER', true);

      -- ************* REPAIR duplicate nullified GOM_ORGENTITIES records *************

      -- Delete duplicate nullified GOM_PROCESS_MASTER records
        log_debug('REPAIR_DUP_GPM', 'Deleting duplicate records in GOM_ORGENTITIES which are nullified in GOM_PROCESS_MASTER...');
        delete gom_orgentities tgt -- GOM_ORGENTITIES does not have MASTER_DEACTIVATED
        where
            exists (
                select
                    1
                from
                         gom_orgentities goe
                    join gom_process_master gpm on goe.orgentities_id = gpm.master_id
                                                   and goe.revision = gpm.revision
                where
                        goe.orgentities_id = tgt.orgentities_id
                    and goe.revision = tgt.revision
                    and gpm.master_deactivated = 1
                group by
                    goe.orgentities_id,
                    goe.revision
                having count(1) > 1   -- Duplicates by MASTER_ID + REVISION
                       and sum(nvl(gpm.master_deactivated, 0)) < count(1)   -- Where some are nullified
            );

        v_count := sql%rowcount;
        commit;
        log_info('REPAIR_DUP_GPM',
                 'Deleting duplicate records in GOM_ORGENTITIES which are nullified in GOM_PROCESS_MASTER...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- Reassign CURRENT_REVISION flag
        log_debug('REPAIR_DUP_GPM', 'Recalculating CURRENT_REVISION flag for GOM_ORGENTITIES...');
        merge into gom_orgentities tgt
        using (
            select
                goe.rowid rid,
                case row_number()
                     over(partition by goe.orgentities_id
                          order by
                              goe.revision desc,
                              nvl(gpm.master_deactivated, 0)
                )
                    when 1 then
                        1
                    else
                        null
                end       current_revision
            from
                     gom_orgentities goe
                join gom_process_master gpm on goe.orgentities_id = gpm.master_id
                                               and goe.revision = gpm.revision
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.current_revision = src.current_revision;

        v_count := sql%rowcount;
        commit;
        log_info('REPAIR_DUP_GPM',
                 'Recalculating CURRENT_REVISION flag for GOM_ORGENTITIES...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- ************* REPAIR duplicate nullified GOM_PROCESS_MASTER records *************

      -- Delete duplicate nullified GOM_PROCESS_MASTER records
        log_debug('REPAIR_DUP_GPM', 'Deleting duplicate records in GOM_PROCESS_MASTER which are nullified...');
        delete gom_process_master tgt
        where
                tgt.master_deactivated = 1
            and exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                        gpm.master_id = tgt.master_id
                    and gpm.revision = tgt.revision
                group by
                    gpm.master_id,
                    gpm.revision
                having count(1) > 1   -- Duplicates by MASTER_ID + REVISION
                       and sum(nvl(gpm.master_deactivated, 0)) < count(1)   -- Where some are nullified
            );

        v_count := sql%rowcount;
        commit;
        log_info('REPAIR_DUP_GPM',
                 'Deleting duplicate records in GOM_PROCESS_MASTER which are nullified...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- Reassign CURRENT_REVISION flag
        log_debug('REPAIR_DUP_GPM', 'Recalculating CURRENT_REVISION flag for GOM_PROCESS_MASTER...');
        merge into gom_process_master tgt
        using (
            select
                rowid rid,
                case row_number()
                     over(partition by gpm.master_id
                          order by
                              gpm.revision desc,
                              nvl(master_deactivated, 0)
                )
                    when 1 then
                        1
                    else
                        null
                end   current_revision
            from
                gom_process_master gpm
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.current_revision = src.current_revision;

        v_count := sql%rowcount;
        commit;
        log_info('REPAIR_DUP_GPM',
                 'Recalculating CURRENT_REVISION flag for GOM_PROCESS_MASTER...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- Drop old indexes for recreation
        do_noidx_gpm;
        do_noidx_goe;

      -- Recreate Indexes, Reenable Constraints, Triggers
        do_idx_gpm;
        do_idx_goe;
        log_debug('REPAIR_DUP_GPM', 'END');
    end repair_dup_gpm;

    procedure do_all is
    begin
        log_debug('DO_ALL', 'BEGIN');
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

end master_bulk;
/

