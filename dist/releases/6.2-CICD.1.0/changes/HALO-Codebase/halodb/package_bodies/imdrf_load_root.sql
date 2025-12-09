-- liquibase formatted sql
-- changeset HALODB:1764246653337 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\imdrf_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/imdrf_load_root.sql:null:93bb8950b42f4693fd11b1769fab278ac03dab58:create

create or replace package body halodb.imdrf_load_root is
/******************************************************************************
   NAME:       IMDRF_LOAD_ROOT
   PURPOSE:    Import IMDRF Dictionary
   AUTHOR:     David Lomax
   DESCRIPTION:

      JSON -> IMDRF_LOAD --> IMDRF
      IMDRF_MAP_FDA_LOAD --> IMDRF_MAP_FDA
      IMDRF_MAP_MEDDRA_LOAD --> IMDRF_MAP_MEDDRA
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.41       2025/03/25  lomaxd     11. HLP-12834: Added delete from *_LOAD tables where loaded.  Minor tweaks.
   2.4        2025/03/13  lomaxd     10. HLP-12805: Append to DELETE_LOGs all rows from tables Truncated.
   2.3        2024/09/02  lomaxd     9. HLP-9732: Added dictionary count checks.
   2.2        2024/06/26  lomaxd     8. Generate email summary / load validation report.
   2.1        2024/05/13  lomaxd     7. Added GENERATE_FULL.
   2.01       2024/05/10  lomaxd     6. Fix index management.
   2.0        2024/05/02  lomaxd     5. Refactored, tidied, clarified and optimised.
   1.4        2024/03/07  lomaxd     4. Added set version upon load.
   1.3        2024/02/20  lomaxd     3. Fixes for Level and parent calculation upon import; fixed missing Tenant ID in MERGE ON clause.
   1.2        2024/01/30  lomaxd     3. Updated for ProHalo + Novartis.
   1.1        2023/05/24  lomaxd     2. Added import of FDA + MedDRA code mappings.  Added logging throughout.
   1.0        2022/07/13  lomaxd     1. Created this package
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

    procedure clean_load_imdrf is
        v_rows_affected number;
    begin

      -- Set ENTITY_ID on all records in IMDRF_LOAD where blank
        log_debug('CLEAN_LOAD_IMDRF', 'Set ENTITY_ID on all records in IMDRF_LOAD where blank...');
        update imdrf_load tgt
        set
            tgt.entity_id = prohalo_root.k_default_entity_id
        where
            tgt.entity_id is null;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CLEAN_LOAD_IMDRF',
                 'Set ENTITY_ID on all records in IMDRF_LOAD where blank...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Clean the load table
        log_debug('CLEAN_LOAD_IMDRF', 'Cleaning records IMDRF_LOAD...');
        update imdrf_load tgt
        set
            tgt.annex = trim(tgt.annex),
            tgt.term = trim(tgt.term),
            tgt.code = upper(trim(tgt.code)),
            tgt.parent_code = upper(trim(tgt.parent_code)),
            tgt.code_level = tgt.code_level,
            tgt.definition = trim(tgt.definition),
            tgt.non_imdrf_term = trim(tgt.non_imdrf_term),
            tgt.primary_category = trim(tgt.primary_category),
            tgt.secondary_category = trim(tgt.secondary_category),
            tgt.status = trim(tgt.status),
            tgt.status_desc = trim(tgt.status_desc);

        v_rows_affected := sql%rowcount;
        commit;
        log_info('CLEAN_LOAD_IMDRF',
                 'Cleaning records IMDRF_LOAD...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');
    end clean_load_imdrf;

   -- Fix variable case of IMDRF documents
    function clean_tags (
        p_json_text in clob
    ) return clob is
        v_result clob;
    begin
        log_debug('CLEAN_TAGS', 'Cleaning tags in JSON...');
        v_result := p_json_text;
        v_result := regexp_replace(v_result, '"Code"\s*:', '"code":');
        v_result := regexp_replace(v_result, '"CODE"\s*:', '"code":');
        v_result := regexp_replace(v_result, '"Term"\s*:', '"term":');
        v_result := regexp_replace(v_result, '"TERM"\s*:', '"term":');
        v_result := regexp_replace(v_result, '"Definition"\s*:', '"definition":');
        v_result := regexp_replace(v_result, '"DEFINITION"\s*:', '"definition":');
        v_result := regexp_replace(v_result, '"non-imdrf code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-imdrf code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-imdrf Code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-imdrf Code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-IMDRF code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-IMDRF code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-IMDRF Code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"non-IMDRF Code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-imdrf code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-imdrf code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-imdrf Code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-imdrf Code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-IMDRF code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-IMDRF code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-IMDRF Code/term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-IMDRF Code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"Non-IMDRF Code/Term"\s*:', '"nonIMDRFcodeorterm":');
        v_result := regexp_replace(v_result, '"primary category"\s*:', '"primarycategory":');
        v_result := regexp_replace(v_result, '"primary Category"\s*:', '"primarycategory":');
        v_result := regexp_replace(v_result, '"Primary category"\s*:', '"primarycategory":');
        v_result := regexp_replace(v_result, '"Primary Category"\s*:', '"primarycategory":');
        v_result := regexp_replace(v_result, '"secondary category"\s*:', '"secondarycategory":');
        v_result := regexp_replace(v_result, '"secondary Category"\s*:', '"secondarycategory":');
        v_result := regexp_replace(v_result, '"Secondary category"\s*:', '"secondarycategory":');
        v_result := regexp_replace(v_result, '"Secondary Category"\s*:', '"secondarycategory":');
        v_result := regexp_replace(v_result, '"Status"\s*:', '"status":');
        v_result := regexp_replace(v_result, '"STATUS"\s*:', '"status":');
        v_result := regexp_replace(v_result, '"status description"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"status Description"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"Status description"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"Status Description"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"statusDescription"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"Statusdescription"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"StatusDescription"\s*:', '"statusdescription":');
        v_result := regexp_replace(v_result, '"Codehierarchy"\s*:', '"codehierarchy":');
        v_result := regexp_replace(v_result, '"codeHierarchy"\s*:', '"codehierarchy":');
        v_result := regexp_replace(v_result, '"CodeHierarchy"\s*:', '"codehierarchy":');
        v_result := regexp_replace(v_result, '"CODEHIERARCHY"\s*:', '"codehierarchy":');
        log_debug('CLEAN_TAGS', 'Cleaning tags in JSON...   ...done!');
        return v_result;
    end clean_tags;

    procedure disable_constraints is
    begin
      -- References to dictionary need to be disabled
        log_debug('DISABLE_CONSTRAINTS', 'Disabling constraints...');
        halo_db_util.disable_tbl_constraints('IMDRF', false);
        halo_db_util.disable_tbl_constraints('IMDRF_MAP_FDA', false);
        halo_db_util.disable_tbl_constraints('IMDRF_MAP_MEDDRA', false);
        log_info('DISABLE_CONSTRAINTS', 'Disabling constraints...   ...done!');
    end disable_constraints;

    procedure enable_constraints is
    begin
      -- Reenable constraints if possible
        log_debug('ENABLE_CONSTRAINTS', 'Enabling constraints...');
        halo_db_util.enable_tbl_constraints('IMDRF', false);
        halo_db_util.enable_tbl_constraints('IMDRF_MAP_FDA', false);
        halo_db_util.enable_tbl_constraints('IMDRF_MAP_MEDDRA', false);
        log_info('ENABLE_CONSTRAINTS', 'Enabling constraints...   ...done!');
    end enable_constraints;

    procedure truncate_load_tables is
    begin
        log_debug('TRUNCATE_LOAD_TABLES', 'Truncating all LOAD tables...');

      -- Truncate Load tables
        halo_db_util.truncate_and_analyze('IMDRF_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('IMDRF_MAP_FDA_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('IMDRF_MAP_MEDDRA_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        log_info('TRUNCATE_LOAD_TABLES', 'Truncating all LOAD tables...   ...done!');
    end truncate_load_tables;

    procedure truncate_live_tables is

        v_deleted_by varchar2(100 char) := 'TRUNCATE_LIVE_TABLES';
        v_session_id varchar2(100 char) := dbms_session.unique_session_id;
        v_ts         timestamp := current_timestamp;
    begin
        log_debug('TRUNCATE_LIVE_TABLES', 'Truncating all tables...');
        disable_constraints;

      -- Enable cache on sequences
        halo.halo_db_util.enable_sequences_cache(p_seq_name_pattern => 'SEQ_IMDRF_%_DELETE_LOG_PK');

      -- Delete logs for ETL/DWH: IMDRF
        insert /*+ APPEND */ into imdrf_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.imdrf_id
        )
            select
                halo.seq_imdrf_delete_log_pk.nextval as pk,
                src.rowid                            as deleted_rowid,
                v_deleted_by                         as deleted_by,
                v_session_id                         as session_id,
                v_ts                                 as deleted_timestamp,
                src.entity_id,
                src.imdrf_id
            from
                imdrf src;

        commit;

      -- Delete logs for ETL/DWH: IMDRF_MAP_FDA
        insert /*+ APPEND */ into imdrf_map_fda_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.imdrf_map_fda_id
        )
            select
                halo.seq_imdrf_map_fda_delete_log_pk.nextval as pk,
                src.rowid                                    as deleted_rowid,
                v_deleted_by                                 as deleted_by,
                v_session_id                                 as session_id,
                v_ts                                         as deleted_timestamp,
                src.entity_id,
                src.imdrf_map_fda_id
            from
                imdrf_map_fda src;

        commit;

      -- Delete logs for ETL/DWH: IMDRF_MAP_MEDDRA
        insert /*+ APPEND */ into imdrf_map_meddra_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.imdrf_map_meddra_id
        )
            select
                halo.seq_imdrf_map_meddra_delete_log_pk.nextval as pk,
                src.rowid                                       as deleted_rowid,
                v_deleted_by                                    as deleted_by,
                v_session_id                                    as session_id,
                v_ts                                            as deleted_timestamp,
                src.entity_id,
                src.imdrf_map_meddra_id
            from
                imdrf_map_meddra src;

        commit;

      -- Disable cache on sequences
        halo.halo_db_util.disable_sequences_cache(p_seq_name_pattern => 'SEQ_IMDRF_%_DELETE_LOG_PK');

      -- Really truncate

      -- Truncate Live tables
        halo_db_util.truncate_and_analyze('IMDRF',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('IMDRF_MAP_FDA',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('IMDRF_MAP_MEDDRA',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        enable_constraints;
        log_info('TRUNCATE_LIVE_TABLES', 'Truncating all tables...   ...done!');
    end truncate_live_tables;

    procedure truncate_all is
    begin
        disable_constraints;
        log_debug('TRUNCATE_ALL', 'Truncating all tables...');
        truncate_load_tables;
        truncate_live_tables;
        log_info('TRUNCATE_ALL', 'Truncating all tables...   ...done!');
        enable_constraints;
    end truncate_all;

    procedure do_no_idx_all is
    begin
      --LOG_DEBUG ('DO_NO_IDX_ALL', 'Dropping Constraints...');
      --HALO_DB_UTIL.DROP_TBL_CONSTRAINTS ('IMDRF');
      --HALO_DB_UTIL.DROP_TBL_CONSTRAINTS ('IMDRF_MAP_FDA');
      --HALO_DB_UTIL.DROP_TBL_CONSTRAINTS ('IMDRF_MAP_MEDDRA');
      --LOG_INFO ('DO_NO_IDX_ALL', 'Dropping Constraints...   ...done!');

        log_debug('DO_NO_IDX_ALL', 'Dropping Indexes...');
        halo_db_util.drop_tbl_indexes('IMDRF');
        halo_db_util.drop_tbl_indexes('IMDRF_MAP_FDA');
        halo_db_util.drop_tbl_indexes('IMDRF_MAP_MEDDRA');
        log_info('DO_NO_IDX_ALL', 'Dropping Indexes...   ...done!');
    end do_no_idx_all;

    procedure do_all_indexes is
    begin
        log_debug('DO_ALL_INDEXES', 'Creating Indexes...');

      -- IMDRF
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_PK_IMDRF ON IMDRF TGT (ENTITY_ID, CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_FDA_CODE ON IMDRF TGT (ENTITY_ID, FDA_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_NCIT_CODE ON IMDRF TGT (ENTITY_ID, NCIT_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MEDDRA_CODE ON IMDRF TGT (ENTITY_ID, MEDDRA_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_ANNEX ON IMDRF TGT (ENTITY_ID, ANNEX) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_CODE_LEVEL ON IMDRF TGT (ENTITY_ID, CODE_LEVEL) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_PARENT_CODE ON IMDRF TGT (ENTITY_ID, PARENT_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_TERM ON IMDRF TGT (ENTITY_ID, TERM) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_STATUS ON IMDRF TGT (ENTITY_ID, STATUS) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_ENTITY_ID ON IMDRF TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE IMDRF ADD (CONSTRAINT PK_IMDRF PRIMARY KEY (ENTITY_ID, CODE) USING INDEX IDX_PK_IMDRF ENABLE VALIDATE)'
        );

      -- IMDRF_MAP_FDA
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_FDA_IMDRF_FDA_CODE_ID ON IMDRF_MAP_FDA TGT (IMDRF_CODE, FDA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_FDA_FDA_CODE_ID ON IMDRF_MAP_FDA TGT (FDA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_FDA_NCIT_CODE_ID ON IMDRF_MAP_FDA TGT (NCIT_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_FDA_ENTITY_ID ON IMDRF_MAP_FDA TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );

      -- IMDRF_MAP_MEDDRA
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_MEDDRA_IMDRF_MEDDRA ON IMDRF_MAP_MEDDRA TGT (IMDRF_CODE, MEDDRA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_MEDDRA_IMDRF_ID ON IMDRF_MAP_MEDDRA TGT (IMDRF_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_MEDDRA_MEDDRA_ID ON IMDRF_MAP_MEDDRA TGT (MEDDRA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_IMDRF_MAP_MEDDRA_ENTITY_ID ON IMDRF_MAP_MEDDRA TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        log_info('DO_ALL_INDEXES', 'Creating Indexes...   ...done!');

      -- Reenable constraints if possible
        enable_constraints;

      -- Analyze
        halo_db_util.analyze_table('IMDRF');
        halo_db_util.analyze_table('IMDRF_MAP_FDA');
        halo_db_util.analyze_table('IMDRF_MAP_MEDDRA');

      -- Reenable Triggers?
        halo_db_util.enable_tbl_triggers('IMDRF');
        halo_db_util.enable_tbl_triggers('IMDRF_MAP_FDA');
        halo_db_util.enable_tbl_triggers('IMDRF_MAP_MEDDRA');
    end do_all_indexes;

   -- *************************************************** IMPORT FROM JSON TO LOAD TABLE ***************************************************

   -- Load IMDRF JSON into IMDRF_LOAD
    function import_imdrf (
        p_json_text in clob,
        p_tenant_id in number
    ) return varchar2 is
        v_input         clob;
        v_ts            timestamp := current_timestamp;
        v_result        varchar2(2000 char);
        v_rows_affected number;
    begin
        log_debug('IMPORT_IMDRF', 'BEGIN');

      -- Clean the Input
        v_input := clean_tags(p_json_text => p_json_text);

      -- Roll back to here in case of an error
        savepoint sp_import_imdrf;

      -- Add the root Annex
        log_debug('IMPORT_IMDRF', 'Adding records to represent the root level (Annex) into IMDRF_LOAD...');
        merge into imdrf_load tgt
        using (
            select
                'A'         annex,
                'Annex A'   term,
                'A'         code,
                0           code_level,
                'A'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'B'         annex,
                'Annex B'   term,
                'B'         code,
                0           code_level,
                'B'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'C'         annex,
                'Annex C'   term,
                'C'         code,
                0           code_level,
                'C'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'D'         annex,
                'Annex D'   term,
                'D'         code,
                0           code_level,
                'D'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'E'         annex,
                'Annex E'   term,
                'E'         code,
                0           code_level,
                'E'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'F'         annex,
                'Annex F'   term,
                'F'         code,
                0           code_level,
                'F'         definition,
                p_tenant_id as entity_id
            from
                dual
            union all
            select
                'G'         annex,
                'Annex G'   term,
                'G'         code,
                0           code_level,
                'G'         definition,
                p_tenant_id as entity_id
            from
                dual
        ) src on ( ( src.code = tgt.code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.annex = src.annex,
            tgt.term = src.term,
            tgt.code_level = src.code_level,
            tgt.definition = src.definition,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.annex,
            tgt.term,
            tgt.code,
            tgt.code_level,
            tgt.definition,
            tgt.created_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.annex,
              src.term,
              src.code,
              src.code_level,
              src.definition,
              v_ts,
              src.entity_id,
              v_ts );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('IMPORT_IMDRF',
                 'Adding records to represent the root level (Annex) into IMDRF_LOAD...  ...'
                 || to_char(v_rows_affected)
                 || ' records merged!');

      -- Analyze target table
        halo_db_util.analyze_table('IMDRF_LOAD');

      -- Loop through IMDRF records
        log_debug('IMPORT_IMDRF', 'Parsing through new IMDRF records...');
        v_rows_affected := 0;
        for c_rec in (
            select distinct
                j.seq_num1                 seq_num1,
                upper(trim(j.code))        code,
                trim(j.term)               term,
                trim(j.definition)         definition,
                trim(j.non_imdrf_term)     non_imdrf_term,
                trim(j.primary_category)   primary_category,
                trim(j.secondary_category) secondary_category,
                trim(j.status)             status,
                trim(status_desc)          status_desc,
                rtrim(
                    ltrim(
                        upper(trim(j.code_hierarchy)),
                        '|'
                    ),
                    '|'
                )                          code_hierarchy
            from
                    json_table ( v_input, '$[*]'
                        columns (
                            seq_num1 for ordinality,
                            code varchar2 path '$."code"',
                            term varchar2 path '$."term"',
                            definition varchar2 path '$."definition"',
                            non_imdrf_term varchar2 path '$."nonIMDRFcodeorterm"',
                            primary_category varchar2 path '$."primarycategory"',
                            secondary_category varchar2 path '$."secondarycategory"',
                            status varchar2 path '$."status"',
                            status_desc varchar2 path '$."statusdescription"',
                            code_hierarchy varchar2 path '$."codehierarchy"'
                        )
                    )
                j
        ) loop
            if c_rec.code is not null then

            --Annex, Level, Length
            --A	1	3
            --A	2	5
            --A	3	7
            --B	1	3
            --C	1	3
            --C	2	5
            --C	3	7
            --D	1	3
            --D	2	5
            --E	1	3
            --E	2	5
            --E	3	7
            --F	1	3
            --F	2	5
            --F	3	7
            --G	1	3
            --G	2	6
            --G	3	8

            -- Insert IMDRF record
            --LOG_DEBUG ('IMPORT_IMDRF', 'Inserting new IMDRF having code=' || c_rec.CODE || ', having definition=' || c_rec.DEFINITION);       
                merge into imdrf_load tgt
                using (
                    select
                        substr(c_rec.code, 1, 1) annex,
                        c_rec.term               term,
                        c_rec.code               code,
                  --REGEXP_SUBSTR(c_rec.CODE_HIERARCHY, '([^\|]+)\|[^\|]+$', 1, 1, NULL, 1)   PARENT_CODE,
                        case substr(c_rec.code, 1, 1)
                            when 'G' then
                                    case length(c_rec.code)
                                        when 3 then
                                            substr(c_rec.code, 1, 1)
                                        when 6 then
                                            substr(c_rec.code, 1, 3)
                                        when 8 then
                                            substr(c_rec.code, 1, 6)
                                        else
                                            null
                                    end
                            else
                                case length(c_rec.code)
                                        when 3 then
                                            substr(c_rec.code, 1, 1)
                                        when 5 then
                                            substr(c_rec.code, 1, 3)
                                        when 7 then
                                            substr(c_rec.code, 1, 5)
                                        else
                                            null
                                end
                        end                      as parent_code,
                        case substr(c_rec.code, 1, 1)
                            when 'G' then
                                decode(
                                    length(c_rec.code),
                                    1,
                                    0,
                                    3,
                                    1,
                                    6,
                                    2,
                                    8,
                                    3,
                                    null
                                )
                            else
                                decode(
                                    length(c_rec.code),
                                    1,
                                    0,
                                    3,
                                    1,
                                    5,
                                    2,
                                    7,
                                    3,
                                    null
                                )
                        end                      code_level,
                        c_rec.definition         definition,
                        c_rec.non_imdrf_term     non_imdrf_term,
                        c_rec.primary_category   primary_category,
                        c_rec.secondary_category secondary_category,
                        c_rec.status             status,
                        c_rec.status_desc        status_desc,
                        v_ts                     created_date,
                        v_ts                     modified_date,
                        v_ts                     last_modified_date,
                        p_tenant_id              entity_id
                    from
                        dual
                ) src on ( ( src.code = tgt.code )
                           and ( src.entity_id = tgt.entity_id ) )
                when matched then update
                set tgt.annex = src.annex,
                    tgt.term = src.term,
                    tgt.parent_code = src.parent_code,
                    tgt.code_level = src.code_level,
                    tgt.definition = src.definition,
                    tgt.non_imdrf_term = src.non_imdrf_term,
                    tgt.status = src.status,
                    tgt.status_desc = src.status_desc,
                    tgt.primary_category = src.primary_category,
                    tgt.secondary_category = src.secondary_category,
                    tgt.modified_date = src.modified_date,
                    tgt.last_modified_date = src.last_modified_date,
                    tgt.nullified_date = null   -- Denullify
                when not matched then
                insert (
                    tgt.annex,
                    tgt.term,
                    tgt.code,
                    tgt.parent_code,
                    tgt.code_level,
                    tgt.definition,
                    tgt.non_imdrf_term,
                    tgt.status,
                    tgt.status_desc,
                    tgt.primary_category,
                    tgt.secondary_category,
                    tgt.created_date,
                    tgt.last_modified_date,
                    tgt.entity_id )
                values
                    ( src.annex,
                      src.term,
                      src.code,
                      src.parent_code,
                      src.code_level,
                      src.definition,
                      src.non_imdrf_term,
                      src.status,
                      src.status_desc,
                      src.primary_category,
                      src.secondary_category,
                      src.created_date,
                      src.last_modified_date,
                      src.entity_id );

                v_rows_affected := v_rows_affected + sql%rowcount;
               --LOG_INFO ('IMPORT_IMDRF', 'Inserting new IMDRF having code=' || c_rec.CODE || ', having definition=' || c_rec.DEFINITION);
            end if;
        end loop;

        commit;
        log_info('IMPORT_IMDRF', 'Parsing through new IMDRF records...   ...complete.');

      -- Return positive Ack!
        v_result := 'Successfully imported '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows, into IMDRF_LOAD.';
        log_info('IMPORT_IMDRF', v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_import_imdrf;
            log_error('IMPORT_IMDRF', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end import_imdrf;

   -- *************************************************** LOAD FROM LOAD TABLE TO LIVE TABLE ***************************************************

    function load_imdrf_terms (
        p_tenant_id in number
    ) return varchar2 is

        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_success_rows  number := 0;
        v_result        varchar2(4000 char);
    begin
        log_debug('LOAD_IMDRF_TERMS', 'BEGIN');

      -- Analyze source table
        halo_db_util.analyze_table('IMDRF_LOAD');
      
      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('IMDRF');
      
      -- Roll back to here in case of error
        savepoint sp_load_imdrf_terms;

      -- Nullify all of the current IMDRF Terms
      -- N.B. NULLIFIED_DATE = Deleted from GMDN.  If present in their data, it will be reinstated.
      -- N.B. DEPRECATED_FLAG = Obseleted in their data.  We don't keep their Obseleted Date.
        log_debug('LOAD_IMDRF_TERMS', 'Nullifying all of the current IMDRF Terms in IMDRF...');
        update imdrf tgt
        set
            tgt.nullified_date = v_ts,
            tgt.last_modified_date = v_ts
        where
            tgt.nullified_date is null
            and ( tgt.entity_id, tgt.annex ) in (
         -- Only those in the same Annex(es) as are being loaded.  Because they are loaded one at a time.
                select distinct
                    entity_id, annex
                from
                    imdrf_load i
                where
                    i.nullified_date is null
                    and i.code_level > 0
                    and i.entity_id = p_tenant_id
            );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_IMDRF_TERMS',
                 'Nullifying all of the current IMDRF Terms in IMDRF...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Merge from Load table to final table
        log_debug('LOAD_IMDRF_TERMS', 'Merging records from IMDRF_LOAD into IMDRF...');
        merge into imdrf tgt
        using (
            select
                src2.code,
                src2.annex,
                src2.term,
                src2.parent_code,
                src2.code_level,
                src2.definition,
                src2.non_imdrf_term,
                src2.primary_category,
                src2.secondary_category,
                src2.status,
                src2.status_desc,
                src2.entity_id
            from
                (
            -- Make separate dedup
                    select
                        code,
               --ROW_NUMBER() OVER (PARTITION BY CODE ORDER BY ANNEX NULLS LAST, TERM_L3 NULLS LAST, TERM_L2 NULLS LAST, TERM_L1 NULLS LAST, DEFINITION NULLS LAST, STATUS NULLS LAST, STATUS_DESC NULLS LAST) RN,   -- Deduplicate
                        row_number()
                        over(partition by entity_id, code
                             order by
                                 annex nulls last, definition nulls last, status nulls last, status_desc nulls last
                        ) rn,   -- Deduplicate
                        annex,
                        term,
                        parent_code,
                        code_level,
                        definition,
                        non_imdrf_term,
                        primary_category,
                        secondary_category,
                        status,
                        status_desc,
                        entity_id
                    from
                        imdrf_load l
                    where
                            l.entity_id = p_tenant_id
                        and l.nullified_date is null
                ) src2
            where
                src2.rn = 1
        ) src on ( ( src.code = tgt.code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.annex = src.annex,
            tgt.term = src.term,
            tgt.parent_code = src.parent_code,
            tgt.code_level = src.code_level,
            tgt.definition = src.definition,
            tgt.non_imdrf_term = src.non_imdrf_term,
            tgt.primary_category = src.primary_category,
            tgt.secondary_category = src.secondary_category,
            tgt.status = src.status,
            tgt.status_desc = src.status_desc,
            tgt.created_date = v_ts,
            tgt.modified_date = v_ts,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.code,
            tgt.annex,
            tgt.term,
            tgt.parent_code,
            tgt.code_level,
            tgt.definition,
            tgt.non_imdrf_term,
            tgt.primary_category,
            tgt.secondary_category,
            tgt.status,
            tgt.status_desc,
            tgt.created_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.code,
              src.annex,
              src.term,
              src.parent_code,
              src.code_level,
              src.definition,
              src.non_imdrf_term,
              src.primary_category,
              src.secondary_category,
              src.status,
              src.status_desc,
              v_ts,
              src.entity_id,
              v_ts );

        v_success_rows := sql%rowcount;
        log_info('LOAD_IMDRF_TERMS',
                 'Merging records from IMDRF_LOAD into IMDRF...  ...'
                 || to_char(v_success_rows)
                 || ' records merged!');

      -- Set code level for Annex G terms
        log_debug('LOAD_IMDRF_TERMS', 'Setting CODE_LEVEL for Annex G codes, based on length of the IMDRF Code...');
        update imdrf tgt
        set
            tgt.code_level = decode(
                length(code),
                1,
                0,
                3,
                1,
                6,
                2,
                8,
                3,
                null
            )
        where
            annex = 'G';

        v_rows_affected := sql%rowcount;
        log_info('LOAD_IMDRF_TERMS',
                 'Setting CODE_LEVEL for Annex G codes, based on length of the IMDRF Code...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Set code level for other Annexes
        log_debug('LOAD_IMDRF_TERMS', 'Setting CODE_LEVEL for other Annex codes, based on length of the IMDRF Code...');
        update imdrf tgt
        set
            tgt.code_level = decode(
                length(code),
                1,
                0,
                3,
                1,
                5,
                2,
                7,
                3,
                null
            )
        where
            nvl(annex, 'ZZZ') <> 'G';

        v_rows_affected := sql%rowcount;
        log_info('LOAD_IMDRF_TERMS',
                 'Setting CODE_LEVEL for other Annex codes, based on length of the IMDRF Code...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Set PARENT_CODE - Generic version
        log_debug('LOAD_IMDRF_TERMS', 'Setting PARENT_CODE generically...');
        update imdrf tgt
        set
            tgt.parent_code = (
                select
                    p.code
                from
                    imdrf p
                where
                    tgt.code like p.code || '%'
                    and tgt.code_level = p.code_level + 1
                    and p.entity_id = tgt.entity_id
            );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_IMDRF_TERMS',
                 'Setting PARENT_CODE generically...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');
        commit;

      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('IMDRF', false);
        halo_db_util.enable_tbl_triggers('IMDRF');

      -- Analyze target table
        halo_db_util.analyze_table('IMDRF');
        log_info('LOAD_IMDRF_TERMS', 'Load into IMDRF successful!');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_success_rows)
                    || ' IMDRF rows!';
        return v_result;
        log_debug('LOAD_IMDRF_TERMS', 'END');
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_imdrf_terms;
            log_error('LOAD_IMDRF_TERMS', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('IMDRF', false);
            halo_db_util.enable_tbl_triggers('IMDRF');

         -- Raise the exception to make the caller aware
            raise;
    end load_imdrf_terms;

    function load_map_fda (
        p_tenant_id in number
    ) return varchar2 is

        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_success_rows  number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('LOAD_MAP_FDA', 'BEGIN');
        savepoint sp_load_map_fda;

      -- Set ENTITY_ID on all records in IMDRF_MAP_FDA where blank
        log_debug('LOAD_MAP_FDA', 'Marking FDA mappings in IMDRF_MAP_FDA as nullified...');
        update imdrf_map_fda_load tgt
        set
            tgt.entity_id = nvl(prohalo_root.k_default_entity_id, p_tenant_id)
         --TGT.LAST_MODIFIED_DATE = v_ts
        where
            tgt.entity_id is null;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Marking FDA mappings in IMDRF_MAP_FDA as nullified...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Mark all records in IMDRF_MAP_FDA as nullified
        log_debug('LOAD_MAP_FDA', 'Marking FDA mappings in IMDRF_MAP_FDA as nullified...');
        update imdrf_map_fda tgt
        set
            tgt.nullified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Marking FDA mappings in IMDRF_MAP_FDA as nullified...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- IMDRF_MAP_FDA_LOAD to IMDRF_MAP_FDA
        log_debug('LOAD_MAP_FDA', 'Copying FDA mappings from IMDRF_MAP_FDA_LOAD to IMDRF_MAP_FDA...');
        merge into imdrf_map_fda tgt
        using (
            select
                imdrf_code,
                fda_code,
                ncit_code,
                entity_id
            from
                (
                    select
                        imdrf_code,
                        fda_code,
                        ncit_code,
                        entity_id,
                        row_number()
                        over(partition by entity_id,
                                          imdrf_code
                             order by
                                 nvl2(fda_code, 1, 0) desc,
                                 nvl2(ncit_code, 1, 0) desc
                        ) rn
                    from
                        imdrf_map_fda_load l
                ) sl
            where
                sl.rn = 1
        ) src on ( ( src.imdrf_code = tgt.imdrf_code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.fda_code = src.fda_code,
            tgt.ncit_code = src.ncit_code,
            tgt.modified_date = v_ts,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.imdrf_code,
            tgt.fda_code,
            tgt.ncit_code,
            tgt.created_date,
            tgt.last_modified_date,
            tgt.entity_id )
        values
            ( src.imdrf_code,
              src.fda_code,
              src.ncit_code,
              v_ts,
              v_ts,
              src.entity_id );

        v_success_rows := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Copying FDA mappings from IMDRF_MAP_FDA_LOAD to IMDRF_MAP_FDA...  ...'
                 || to_char(v_success_rows)
                 || ' records updated!');

      -- Analyze target table
        halo_db_util.analyze_table('IMDRF_MAP_FDA');
        log_info('LOAD_MAP_FDA', 'Load into IMDRF_MAP_FDA successful!');

      -- Copy IMDRF_MAP_FDA to IMDRF
        log_debug('LOAD_MAP_FDA', 'Merging FDA mappings from IMDRF_MAP_FDA into IMDRF...');
        merge into imdrf tgt
        using (
            select distinct
                m.imdrf_code,
                m.fda_code,
                m.ncit_code,
                m.entity_id
            from
                imdrf_map_fda m
            where
                m.nullified_date is null
        ) src on ( ( src.imdrf_code = tgt.code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.fda_code = src.fda_code,
            tgt.ncit_code = src.ncit_code,
            tgt.last_modified_date = v_ts;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Merging FDA mappings from IMDRF_MAP_FDA into IMDRF...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Delete loaded records from IMDRF_MAP_FDA_LOAD
        log_debug('LOAD_MAP_FDA', 'Delete loaded records from IMDRF_MAP_FDA_LOAD...');
        delete from imdrf_map_fda_load tgt
        where
            exists (
                select
                    1
                from
                    imdrf_map_fda m
                where
                        nvl(m.imdrf_code, 'ZZZ') = nvl(tgt.imdrf_code, 'ZZZ')
                    and nvl(m.fda_code, -1) = nvl(tgt.fda_code, -1)
                    and nvl(m.ncit_code, 'ZZZ') = nvl(tgt.ncit_code, 'ZZZ')
                    and nvl(m.entity_id, 1) = nvl(tgt.entity_id, 1)
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Delete loaded records from IMDRF_MAP_FDA_LOAD...  ...'
                 || to_char(v_rows_affected)
                 || ' records deleted!');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_success_rows)
                    || ' Map IMDRF-FDD rows!';
        return v_result;
        log_debug('LOAD_MAP_FDA', 'END');
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_map_fda;
            log_error('LOAD_MAP_FDA', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('IMDRF_MAP_FDA', false);
            halo_db_util.enable_tbl_triggers('IMDRF_MAP_FDA');

         -- Raise the exception to make the caller aware
            raise;
    end load_map_fda;

    function load_map_meddra (
        p_tenant_id in number
    ) return varchar2 is

        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_success_rows  number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('LOAD_MAP_MEDDRA', 'BEGIN');
        savepoint sp_load_map_meddra;

      -- Set ENTITY_ID on all records in IMDRF_MAP_FDA where blank
        log_debug('LOAD_MAP_MEDDRA', 'Marking FDA mappings in IMDRF_MAP_MEDDRA_LOAD as nullified...');
        update imdrf_map_meddra_load tgt
        set
            tgt.entity_id = prohalo_root.k_default_entity_id
         --TGT.LAST_MODIFIED_DATE = v_ts
        where
            tgt.entity_id is null;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_MEDDRA',
                 'Marking FDA mappings in IMDRF_MAP_FDA as nullified...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Mark all records in IMDRF_MAP_MEDDRA as nullified
        log_debug('LOAD_MAP_MEDDRA', 'Marking MedDRA mappings in IMDRF_MAP_MEDDRA as nullified...');
        update imdrf_map_meddra tgt
        set
            tgt.nullified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_MEDDRA',
                 'Marking MedDRA mappings in IMDRF_MAP_MEDDRA as nullified...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- IMDRF_MAP_MEDDRA_LOAD to IMDRF_MAP_MEDDRA
        log_debug('LOAD_MAP_MEDDRA', 'Copying MedDRA mappings from IMDRF_MAP_MEDDRA_LOAD to IMDRF_MAP_MEDDRA...');
        merge into imdrf_map_meddra tgt
        using (
            select
                imdrf_code,
                meddra_code,
                entity_id
            from
                (
                    select
                        imdrf_code,
                        meddra_code,
                        entity_id,
                        row_number()
                        over(partition by entity_id,
                                          imdrf_code
                             order by
                                 nvl2(meddra_code, 1, 0) desc
                        ) rn
                    from
                        imdrf_map_meddra_load l
                ) sl
            where
                sl.rn = 1
        ) src on ( ( src.imdrf_code = tgt.imdrf_code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.meddra_code = src.meddra_code,
            tgt.modified_date = v_ts,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.imdrf_code,
            tgt.meddra_code,
            tgt.created_date,
            tgt.last_modified_date,
            tgt.entity_id )
        values
            ( src.imdrf_code,
              src.meddra_code,
              v_ts,
              v_ts,
              src.entity_id );

        v_success_rows := sql%rowcount;
        commit;
        log_info('LOAD_MAP_MEDDRA',
                 'Copying MedDRA mappings from IMDRF_MAP_MEDDRA_LOAD to IMDRF_MAP_MEDDRA...  ...'
                 || to_char(v_success_rows)
                 || ' records updated!');

      -- Analyze target table
        halo_db_util.analyze_table('IMDRF_MAP_MEDDRA');
      
      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('IMDRF_MAP_MEDDRA', false);
        halo_db_util.enable_tbl_triggers('IMDRF_MAP_MEDDRA');
        log_info('LOAD_MAP_MEDDRA', 'Load into IMDRF_MAP_MEDDRA successful!');

      -- Copy IMDRF_MAP_MEDDRA to IMDRF
        log_debug('LOAD_MAP_MEDDRA', 'Merging MedDRA mappings from IMDRF_MAP_MEDDRA into IMDRF...');
        merge into imdrf tgt
        using (
            select distinct
                m.imdrf_code,
                m.meddra_code,
                m.entity_id
            from
                imdrf_map_meddra m
            where
                m.nullified_date is null
        ) src on ( ( src.imdrf_code = tgt.code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.meddra_code = src.meddra_code,
            tgt.last_modified_date = v_ts;

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_MEDDRA',
                 'Merging MedDRA mappings from IMDRF_MAP_MEDDRA into IMDRF...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Delete loaded records from IMDRF_MAP_MEDDRA_LOAD
        log_debug('LOAD_MAP_FDA', 'Delete loaded records from IMDRF_MAP_MEDDRA_LOAD...');
        delete from imdrf_map_meddra_load tgt
        where
            exists (
                select
                    1
                from
                    imdrf_map_meddra m
                where
                        nvl(m.imdrf_code, 'ZZZ') = nvl(tgt.imdrf_code, 'ZZZ')
                    and nvl(m.meddra_code, -1) = nvl(tgt.meddra_code, -1)
                    and nvl(m.entity_id, 1) = nvl(tgt.entity_id, 1)
            );

        v_rows_affected := sql%rowcount;
        commit;
        log_info('LOAD_MAP_FDA',
                 'Delete loaded records from IMDRF_MAP_MEDDRA_LOADF...  ...'
                 || to_char(v_rows_affected)
                 || ' records deleted!');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_success_rows)
                    || ' Map IMDRF-MedDRA rows.';
        return v_result;
        log_debug('LOAD_MAP_MEDDRA', 'END');
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_map_meddra;
            log_error('LOAD_MAP_MEDDRA', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('IMDRF_MAP_MEDDRA', false);
            halo_db_util.enable_tbl_triggers('IMDRF_MAP_MEDDRA');

         -- Raise the exception to make the caller aware
            raise;
    end load_map_meddra;

   -- *************************************************** DELETE_LOADED_FROM_LOAD ***************************************************

    procedure delete_loaded_from_imdrf_terms (
        p_start_time in timestamp
    ) is
        v_rows_affected number;
    begin
        log_debug('DELETE_LOADED_FROM_IMDRF_TERMS', 'BEGIN');

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_IMDRF_TERMS', 'Deleting terms from IMDRF_LOAD which have been loaded into IMDRF...');
        delete from imdrf_load l
        where
            exists (
                select
                    1
                from
                    imdrf t
                where
                        t.code = l.code
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_IMDRF_TERMS',
                 'Deleting terms from IMDRF_LOAD which have been loaded into IMDRF...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from IMDRF_LOAD.');

      -- Done!
        commit;
        log_debug('DELETE_LOADED_FROM_IMDRF_TERMS', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_IMDRF_TERMS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end delete_loaded_from_imdrf_terms;

    procedure generate_full is
        v_rows_affected number;
    begin
        log_debug('GENERATE_FULL', 'BEGIN');

      -- Delete all records from IMDRF_FULL
        log_debug('GENERATE_FULL', 'Deleting all records from IMDRF_FULL...');
        delete from imdrf_full tgt;

        v_rows_affected := sql%rowcount;
        log_info('GENERATE_FULL',
                 'Deleting all records from IMDRF_FULL...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from IMDRF_LOAD.');
        log_debug('GENERATE_FULL', 'Rebuilding IMDRF_FULL from IMDRF...');
        insert into imdrf_full tgt
            select
                i0.annex,
                i0.code                                                                                                                     as
                l0_code,
                i0.code_level                                                                                                               as
                l0_code_level,
                i0.term                                                                                                                     as
                l0_term,
                i0.definition                                                                                                               as
                l0_definition,
                i0.non_imdrf_term                                                                                                           as
                l0_non_imdrf_term,
                i0.status                                                                                                                   as
                l0_status,
                i0.status_desc                                                                                                              as
                l0_status_desc,
                i0.primary_category                                                                                                         as
                l0_pri_cat,
                i0.secondary_category                                                                                                       as
                l0_sec_cat,
                i0.fda_code                                                                                                                 as
                l0_fda_code,
                i0.ncit_code                                                                                                                as
                l0_ncit_code,
                i0.meddra_code                                                                                                              as
                l0_meddra_code,
                i1.code                                                                                                                     as
                l1_code,
                i1.code_level                                                                                                               as
                l1_code_level,
                i1.term                                                                                                                     as
                l1_term,
                i1.definition                                                                                                               as
                l1_definition,
                i1.non_imdrf_term                                                                                                           as
                l1_non_imdrf_term,
                i1.status                                                                                                                   as
                l1_status,
                i1.status_desc                                                                                                              as
                l1_status_desc,
                i1.primary_category                                                                                                         as
                l1_pri_cat,
                i1.secondary_category                                                                                                       as
                l1_sec_cat,
                i1.fda_code                                                                                                                 as
                l1_fda_code,
                i1.ncit_code                                                                                                                as
                l1_ncit_code,
                i1.meddra_code                                                                                                              as
                l1_meddra_code,
                i2.code                                                                                                                     as
                l2_code,
                i2.code_level                                                                                                               as
                l2_code_level,
                i2.term                                                                                                                     as
                l2_term,
                i2.definition                                                                                                               as
                l2_definition,
                i2.non_imdrf_term                                                                                                           as
                l2_non_imdrf_term,
                i2.status                                                                                                                   as
                l2_status,
                i2.status_desc                                                                                                              as
                l2_status_desc,
                i2.primary_category                                                                                                         as
                l2_pri_cat,
                i2.secondary_category                                                                                                       as
                l2_sec_cat,
                i2.fda_code                                                                                                                 as
                l2_fda_code,
                i2.ncit_code                                                                                                                as
                l2_ncit_code,
                i2.meddra_code                                                                                                              as
                l2_meddra_code,
                i3.code                                                                                                                     as
                l3_code,
                i3.code_level                                                                                                               as
                l3_code_level,
                i3.term                                                                                                                     as
                l3_term,
                i3.definition                                                                                                               as
                l3_definition,
                i3.non_imdrf_term                                                                                                           as
                l3_non_imdrf_term,
                i3.status                                                                                                                   as
                l3_status,
                i3.status_desc                                                                                                              as
                l3_status_desc,
                i3.primary_category                                                                                                         as
                l3_pri_cat,
                i3.secondary_category                                                                                                       as
                l3_sec_cat,
                i3.fda_code                                                                                                                 as
                l3_fda_code,
                i3.ncit_code                                                                                                                as
                l3_ncit_code,
                i3.meddra_code                                                                                                              as
                l3_meddra_code,
                i4.code                                                                                                                     as
                l4_code,
                i4.code_level                                                                                                               as
                l4_code_level,
                i4.term                                                                                                                     as
                l4_term,
                i4.definition                                                                                                               as
                l4_definition,
                i4.non_imdrf_term                                                                                                           as
                l4_non_imdrf_term,
                i4.status                                                                                                                   as
                l4_status,
                i4.status_desc                                                                                                              as
                l4_status_desc,
                i4.primary_category                                                                                                         as
                l4_pri_cat,
                i4.secondary_category                                                                                                       as
                l4_sec_cat,
                i4.fda_code                                                                                                                 as
                l4_fda_code,
                i4.ncit_code                                                                                                                as
                l4_ncit_code,
                i4.meddra_code                                                                                                              as
                l4_meddra_code,
         --PATH
                coalesce(i4.created_date, i3.created_date, i2.created_date, i1.created_date, i0.created_date)                               as
                created_date,
                coalesce(i4.modified_date, i3.modified_date, i2.modified_date, i1.modified_date, i0.modified_date)                          as
                modified_date,
                coalesce(i4.nullified_date, i3.nullified_date, i2.nullified_date, i1.nullified_date, i0.nullified_date)                     as
                nullified_date,
                coalesce(i4.last_modified_date, i3.last_modified_date, i2.last_modified_date, i1.last_modified_date, i0.last_modified_date
                ) as last_modified_date,
                i0.entity_id
            from
                     imdrf i0
                join imdrf i1 on i0.annex = i1.annex
                                 and i0.code = i1.parent_code
                                 and i1.code_level = 1
                                 and i1.nullified_date is null
                                 and i0.entity_id = i1.entity_id
                left join imdrf i2 on i1.annex = i2.annex
                                      and i1.code = i2.parent_code
                                      and i2.code_level = 2
                                      and i2.nullified_date is null
                                      and i1.entity_id = i2.entity_id
                left join imdrf i3 on i2.annex = i3.annex
                                      and i2.code = i3.parent_code
                                      and i3.code_level = 3
                                      and i3.nullified_date is null
                                      and i2.entity_id = i3.entity_id
                left join imdrf i4 on i3.annex = i4.annex
                                      and i3.code = i4.parent_code
                                      and i4.code_level = 4
                                      and i4.nullified_date is null
                                      and i3.entity_id = i4.entity_id
            where
                    i0.code_level = 0
                and i0.nullified_date is null;

        v_rows_affected := sql%rowcount;
        log_info('GENERATE_FULL',
                 'Rebuilding IMDRF_FULL from IMDRF...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from IMDRF_LOAD.');

      -- All done!
        commit;
        log_debug('GENERATE_FULL', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_FULL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end generate_full;

   -- *************************************************** REST API ENTRY POINTS ***************************************************

   -- API entry point
    function api_import_imdrf (
        p_json_text in clob
    ) return clob is
        v_start_time timestamp := current_timestamp;
        v_input_doc  clob;
        v_result     varchar2(2000 char);
        v_tenant_id  number;
    begin
        log_debug('API_IMPORT_IMDRF', 'BEGIN');

      -- Get the Tenant from the API Call
        v_tenant_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            prohalo_root.k_default_entity_id
        );

      -- Clean/fix bad IMDRF tags
        log_debug('API_IMPORT_IMDRF', 'Fixing JSON...');
        v_input_doc := clean_tags(p_json_text => p_json_text);
        log_info('API_IMPORT_IMDRF', 'Fixing JSON...   ...done!');

      -- Import JSON
        log_debug('API_IMPORT_IMDRF', 'Importing...');
        v_result := import_imdrf(
            p_json_text => v_input_doc,
            p_tenant_id => v_tenant_id
        );
        log_info('API_IMPORT_IMDRF', 'Importing...   ...done!');

      -- Load
        log_debug('API_IMPORT_IMDRF', 'Loading...');
        v_result := load_imdrf_terms(p_tenant_id => v_tenant_id);
        v_result := v_result
                    || '  '
                    || load_map_fda(p_tenant_id => v_tenant_id);
        v_result := v_result
                    || '  '
                    || load_map_meddra(p_tenant_id => v_tenant_id);
        log_info('API_IMPORT_IMDRF', 'Loading...   ...done!');

      -- Update dictionary version
        global_root_config.set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'IMDRF version',
            p_value       => 'Loaded ' || to_char(current_timestamp, 'RRRR-MM-DD'),
            p_description => 'Current version of IMDRF',
            p_visible     => 1,
            p_entity_id   => v_tenant_id
        );

      -- Delete from load table
        log_debug('API_IMPORT_IMDRF', 'Cleaning load table...');
        delete_loaded_from_imdrf_terms(v_start_time);
        log_info('API_IMPORT_IMDRF', 'Cleaning load table...   ...done!');

      -- Build full flat
        generate_full;
      
      -- Build Acknowledgement message
        commit;
        v_result := 'Success.  ' || v_result;
        log_info('API_IMPORT_IMDRF', v_result);
        log_debug('API_IMPORT_IMDRF', 'END');

      -- Return positive Ack!
        return v_result;
    exception
        when others then
         -- Log Unexpected error
            v_result := 'Unhandled exception: '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            log_error('API_IMPORT_IMDRF', v_result);

         -- Return negative ack
            return v_result;
    end api_import_imdrf;

   -- Retrieve from the web
    function download (
        p_url in varchar2
    ) return clob is
        v_doc clob;
    begin
      -- Download and import Annex A
        log_info('DOWNLOAD', 'Downloading document from URL: ' || p_url);
        v_doc := halo_db_util.get_clob_from_url(p_url);
        log_info('DOWNLOAD',
                 'Downloaded document OK.  Size is: ' || length(v_doc));
        return v_doc;
    exception
        when others then
         -- Log Unexpected error
            log_error('DOWNLOAD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end download;

    procedure do_count_report is
    begin
        log_debug('DO_COUNT_REPORT', 'BEGIN');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT ANNEX, COUNT(1) '
                                          || 'FROM   IMDRF L '
                                          || 'GROUP BY ANNEX '
                                          || 'ORDER BY ANNEX;');

        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT ANNEX, COUNT(1) '
                                          || 'FROM   IMDRF_FULL L '
                                          || 'GROUP BY ANNEX '
                                          || 'ORDER BY ANNEX DESC;');

        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   IMDRF_MAP_FDA L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   IMDRF_MAP_MEDDRA L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   IMDRF_X_COLLECTION L;');
    end do_count_report;

    procedure save_count (
        p_version in varchar2,
        p_table   in varchar2,
        p_count   in number
    ) is
    begin
        if p_count is not null then
            delete from gom_lv tgt
            where
                    tgt.lv_charval1 = k_refid_dic_system
                and tgt.lv_refid = k_refid_dic_counts
                and tgt.lv_charval2 = p_version
                and tgt.lv_charval4 = p_table;

            insert into gom_lv tgt (
                lv_id,
                lv_lastchanged,
                lv_refid,
                lv_numval1,
                lv_charval1,
                lv_charval2,
                lv_createtime,
                lv_charval4,
                lv_is_factory,
                last_modified_date,
                entity_id,
                entity_specific,
                enviroment_specific,
                block_distribution
            ) values ( halo.gom_lv_seq.nextval,
                       current_timestamp,
                       k_refid_dic_counts,
                       p_count,
                       k_refid_dic_system,
                       p_version,
                       current_timestamp,
                       p_table,
                       1,
                       current_timestamp,
                       k_default_entity_id,
                       0,
                       0,
                       0 );

            commit;
            log_debug('SAVE_COUNT',
                      'Count saved for Table='
                      || p_table
                      || ', Version='
                      || p_version
                      || ' (count was '
                      || halo_db_util.format_number(p_count)
                      || ')');

        else
            log_debug('SAVE_COUNT', 'Count NOT saved for Table='
                                    || p_table
                                    || ', Version='
                                    || p_version
                                    || ' (count was NULL)');
        end if;
    exception
        when others then
            log_error('SAVE_COUNT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end save_count;

    procedure capture_counts is

        type t_cnt_rec is record (
            entity_id number
        );
        c_comb    sys_refcursor;
        v_cnt_rec t_cnt_rec;
        v_sql     varchar2(2000 char);
        v_count   number;
    begin
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                t.table_name like 'IMDRF%'
                and t.table_name not like 'ZZ%'
                and t.table_name not like '%BAK'
                and t.table_name not like '%$%'
                and t.table_name not like '%_LOAD'
                and t.table_name not like '%_DELETE_LOG'
                and t.table_name not in ( 'IMDRF_FULL' )
                and exists (
                    select
                        1
                    from
                        all_tab_cols c
                    where
                            c.table_name = t.table_name
                        and c.column_name = 'ENTITY_ID'
                )
            order by
                t.table_name
        ) loop
            log_debug('CAPTURE_COUNTS', 'Processing counts for table: '
                                        || c_tbl.table_name
                                        || '...');
            open c_comb for 'SELECT DISTINCT ENTITY_ID '
                            || 'FROM   '
                            || c_tbl.table_name
                            || ' '
                            || 'ORDER BY ENTITY_ID';

         -- Get count
            loop
                fetch c_comb into v_cnt_rec;
                exit when c_comb%notfound;
                log_debug('CAPTURE_COUNTS', 'Processing counts for table: '
                                            || c_tbl.table_name
                                            || ', Entity ID: '
                                            || v_cnt_rec.entity_id
                                            || '...');

                begin
                    v_sql := 'SELECT COUNT(1) FROM '
                             || c_tbl.table_name
                             || ' WHERE ENTITY_ID = :1 AND ENTITY_ID = :2';
                    execute immediate ( v_sql )
                    into v_count
                        using v_cnt_rec.entity_id, k_default_entity_id;
                    save_count(
                        p_version => v_cnt_rec.entity_id,
                        p_table   => c_tbl.table_name,
                        p_count   => v_count
                    );

                exception
                    when others then
                        log_error('CAPTURE_COUNTS',
                                  'Unexpected error running count SQL: "'
                                  || v_sql
                                  || '", exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end loop;

        end loop;
    exception
        when others then
            log_error('CAPTURE_COUNTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end capture_counts;

    procedure export_counts is
    begin
        for c_rec in (
            select
                *
            from
                gom_lv lk
            where
                    lk.lv_refid = 911
                and lk.lv_charval1 = k_refid_dic_system   -- Dictionary
                and lk.entity_id = k_default_entity_id
            order by
                lk.lv_charval2,   -- Version
                lk.lv_charval4    -- Table
        ) loop
            dbms_output.put_line('INSERT INTO HALODB.GOM_LV (LV_ID, LV_LASTCHANGED, LV_REFID, LV_NUMVAL1, LV_CHARVAL1, LV_CHARVAL2, LV_CREATETIME, LV_CHARVAL4, LV_IS_FACTORY, LAST_MODIFIED_DATE, ENTITY_ID, ENTITY_SPECIFIC, ENVIROMENT_SPECIFIC, BLOCK_DISTRIBUTION)'
            );
            dbms_output.put_line('VALUES (HALO.GOM_LV_SEQ.nextVal, CURRENT_TIMESTAMP, '
                                 || to_char(k_refid_dic_counts)
                                 || ', '
                                 || to_char(c_rec.lv_numval1)
                                 || ', '''
                                 || c_rec.lv_charval1
                                 || ''', '''
                                 || c_rec.lv_charval2
                                 || ''', CURRENT_TIMESTAMP, '''
                                 || c_rec.lv_charval4
                                 || ''', '
                                 || c_rec.lv_is_factory
                                 || ', CURRENT_TIMESTAMP, '
                                 || to_char(k_default_entity_id)
                                 || ', '
                                 || c_rec.entity_specific
                                 || ', '
                                 || c_rec.enviroment_specific
                                 || ', '
                                 || c_rec.block_distribution || ');');

        end loop;
    end export_counts;

    function validate_counts return clob is

        type t_tenant_rec is record (
            entity_id number
        );
        type t_cnt_rec is record (
                table_name   varchar2(500 char),
                cnt_expected number,
                cnt_actual   number
        );
        c_tenant     sys_refcursor;
        c_comb       sys_refcursor;
        v_tenant_rec t_tenant_rec;
        v_cnt_rec    t_cnt_rec;
        v_sql        varchar2(2000 char);
        v_count      number := 0;
        v_result     clob;
    begin
      -- Append reports
        v_result := '';
        v_result := v_result
                    || '<h1>Post-run IMDRF table count discrepancies</h1>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || '<table>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || '   <tr><td>Entity</td><td>Table Name</td><td>Count Expected</td><td>Count Actual</td><td>Difference</td></tr>'
                    || chr(13)
                    || chr(10);

      -- Loop through all IMDRF tables of interest
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                t.table_name like 'IMDRF%'
                and t.table_name not like 'ZZ%'
                and t.table_name not like '%BAK'
                and t.table_name not like '%$%'
                and t.table_name not like '%_LOAD'
                and t.table_name not like '%_DELETE_LOG'
                and t.table_name not in ( 'IMDRF_FULL' )
                and exists (
                    select
                        1
                    from
                        all_tab_cols c
                    where
                            c.table_name = t.table_name
                        and c.column_name = 'ENTITY_ID'
                )
                and exists (
                    select
                        1
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = k_refid_dic_counts
                        and lk.lv_charval4 = t.table_name
                )
            order by
                t.table_name
        ) loop
         -- Loop through Tenants (all should be checked against the same count library)
            open c_tenant for 'SELECT DISTINCT ENTITY_ID FROM '
                              || c_tbl.table_name
                              || ' ORDER BY ENTITY_ID';

            loop
                fetch c_tenant into v_tenant_rec;
                exit when c_tenant%notfound;
                log_debug('VALIDATE_COUNTS',
                          'Processing counts for table: '
                          || c_tbl.table_name
                          || ', under Tenant ID: '
                          || to_char(v_tenant_rec.entity_id)
                          || '...');

            -- Loop through available known counts, for this Tenant
                v_sql := 'SELECT LK.LV_CHARVAL4 AS TABLE_NAME, LK.LV_NUMVAL1 AS CNT_EXPECTED, '
                         || '       (SELECT COUNT(1) FROM '
                         || c_tbl.table_name
                         || ' T WHERE T.ENTITY_ID = '
                         || v_tenant_rec.entity_id
                         || ' AND LK.LV_CHARVAL4 = '''
                         || c_tbl.table_name
                         || ''') AS CNT_ACTUAL '
                         || 'FROM   GOM_LV LK '
                         || 'WHERE  LK.LV_REFID = '
                         || k_refid_dic_counts
                         || ' '
                         || 'AND    LK.LV_CHARVAL4 = '''
                         || c_tbl.table_name
                         || ''' '
                         || 'AND    LK.LV_NUMVAL1 > 0 '
                         || 'ORDER BY LK.LV_CHARVAL4, LK.LV_CHARVAL2';

                open c_comb for v_sql;

                loop
                    fetch c_comb into v_cnt_rec;
                    exit when c_comb%notfound;
                    if
                        ( v_cnt_rec.cnt_expected <> v_cnt_rec.cnt_actual )
                        and ( v_cnt_rec.cnt_expected > 0 )
                        and ( v_cnt_rec.cnt_actual > 0 )
                    then
                        log_warn('VALIDATE_COUNTS', 'Discrepancy in expected counts for Table: '
                                                    || c_tbl.table_name
                                                    || ', Tenant ID: '
                                                    || v_tenant_rec.entity_id);

                        v_count := v_count + 1;
                        v_result := v_result
                                    || '   <tr>'
                                    || '<td>'
                                    || v_tenant_rec.entity_id
                                    || '</td>'
                                    || '<td>'
                                    || c_tbl.table_name
                                    || '</td>'
                                    || '<td>'
                                    || halo_db_util.format_number(v_cnt_rec.cnt_expected)
                                    || '</td>'
                                    || '<td>'
                                    || halo_db_util.format_number(v_cnt_rec.cnt_expected)
                                    || '</td>'
                                    || '<td>'
                                    || halo_db_util.format_number(v_cnt_rec.cnt_actual)
                                    || '</td>'
                                    || '<td>'
                                    || halo_db_util.format_number(v_cnt_rec.cnt_actual - v_cnt_rec.cnt_expected)
                                    || '</td>'
                                    || '</tr>'
                                    || chr(13)
                                    || chr(10);

                    end if;

                end loop;

            end loop;

        end loop;

      -- Return finished report if descrepancies found; otherwise nout
        if v_count > 0 then
            v_result := v_result
                        || '</table>'
                        || chr(13)
                        || chr(10);
        else
            v_result := '';
            v_result := v_result
                        || '<h1>Post-run IMDRF table count discrepancies</h1>'
                        || chr(13)
                        || chr(10);

            v_result := v_result || '<p>No count discrepancies found</p>';
        end if;

        return v_result;
    exception
        when others then
            log_debug('VALIDATE_COUNTS', 'Discrepancy count SQL: ' || v_sql);
            log_error('VALIDATE_COUNTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return '<h2>Error whilst generating discrepancy report</h2>';
    end validate_counts;

    function get_summary_report return clob is
        v_result clob;
    begin

      -- Append version
        v_result := v_result
                    || '<h1>IMDRF load</h1>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || '<h2>IMDRF version: '
                    || halodb.global_root_config.get_value('Dictionaries', 'IMDRF version', k_default_entity_id)
                    || '</h2>'
                    || chr(13)
                    || chr(10);

      -- Append reports
        v_result := v_result
                    || '<h1>Post-run IMDRF* table counts</h1>'
                    || chr(13)
                    || chr(10);

      -- IMDRF counts
        v_result := v_result
                    || '<h2>IMDRF counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, ANNEX, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   IMDRF
      GROUP BY ENTITY_ID, ANNEX
      ORDER BY ENTITY_ID, ANNEX
      ');

      -- IMDRF_MAP_FDA counts
        v_result := v_result
                    || '<h2>IMDRF_MAP_FDA counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   IMDRF_MAP_FDA
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- IMDRF_MAP_MEDDRA counts
        v_result := v_result
                    || '<h2>IMDRF_MAP_MEDDRA counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   IMDRF_MAP_MEDDRA
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- IMDRF_X_COLLECTION counts
        v_result := v_result
                    || '<h2>IMDRF_X_COLLECTION counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, IMDRF_L1_CODE, COUNT(1)
      FROM   IMDRF_X_COLLECTION
      GROUP BY ENTITY_ID, IMDRF_L1_CODE
      ORDER BY ENTITY_ID, IMDRF_L1_CODE
      ');

      -- IMDRF_FULL counts
        v_result := v_result
                    || '<h2>IMDRF_FULL counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, ANNEX, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   IMDRF_FULL
      GROUP BY ENTITY_ID, ANNEX
      ORDER BY ENTITY_ID, ANNEX
      ');
        return v_result;
    exception
        when others then
            log_error('GET_SUMMARY_REPORT',
                      'Error sending email: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_summary_report;

    function get_peek_report return clob is
        v_result   clob;
        v_num_rows number := 10;
      --v_max_chars  NUMBER := 100;
    begin

      -- Append reports
        v_result := v_result
                    || '<h1>Post-run IMDRF* table peek / previews</h1>'
                    || chr(13)
                    || chr(10);

      -- IMDRF
        v_result := v_result
                    || '<h2>IMDRF</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, SRC.ANNEX, SRC.CODE, SRC.PARENT_CODE, SRC.CODE_LEVEL, SRC.TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.DEFINITION, 100) AS DEFINITION,
                   SRC.NON_IMDRF_TERM, SRC.STATUS, SRC.STATUS_DESC, SRC.PRIMARY_CATEGORY, SRC.SECONDARY_CATEGORY, TO_CHAR(SRC.FDA_CODE) AS FDA_CODE, TO_CHAR(SRC.NCIT_CODE) AS NCIT_CODE, TO_CHAR(SRC.MEDDRA_CODE) AS MEDDRA_CODE,
                   SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID, SRC.ANNEX ORDER BY SRC.CODE, SRC.CODE_LEVEL) AS RN 
            FROM   IMDRF SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID, SRC.ANNEX
      ');

      -- IMDRF_MAP_FDA
        v_result := v_result
                    || '<h2>IMDRF_MAP_FDA</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, SRC.IMDRF_CODE, TO_CHAR(SRC.FDA_CODE) AS FDA_CODE, SRC.NCIT_CODE, SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID ORDER BY SRC.IMDRF_CODE) AS RN 
            FROM   IMDRF_MAP_FDA SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');

      -- IMDRF_MAP_MEDDRA
        v_result := v_result
                    || '<h2>IMDRF_MAP_MEDDRA</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, SRC.IMDRF_CODE, TO_CHAR(SRC.MEDDRA_CODE) AS MEDDRA_CODE, SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID ORDER BY SRC.IMDRF_CODE) AS RN 
            FROM   IMDRF_MAP_MEDDRA SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');

      -- IMDRF_X_COLLECTION
        v_result := v_result
                    || '<h2>IMDRF_X_COLLECTION</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, TO_CHAR(SRC.COLLECTION_ID) AS COLLECTION_ID, TO_CHAR(SRC.COLLECTION_REVISION) AS COLLECTION_REVISION, SRC.IMDRF_L1_CODE, SRC.IMDRF_L2_CODE, SRC.IMDRF_L3_CODE, SRC.IMDRF_L1_NAME, SRC.IMDRF_L2_NAME, SRC.IMDRF_L3_NAME, SRC.LAST_MODIFIED_DATE, SRC.SELECTION_TYPE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID ORDER BY SRC.COLLECTION_ID, SRC.COLLECTION_REVISION) AS RN 
            FROM   IMDRF_X_COLLECTION SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');

      -- IMDRF_FULL
      /*
      v_result := v_result || '<h2>IMDRF_FULL</h2>' || chr(13) || chr(10);
      v_result := v_result || HALO_DB_UTIL.BUILD_HTML_TABLE (p_SQL => '
         SELECT SRC.ANNEX,
                SRC.L0_CODE, SRC.L0_CODE_LEVEL, SRC.L0_TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.L0_DEFINITION, 100) AS L0_DEFINITION, SRC.L0_NON_IMDRF_TERM, SRC.L0_STATUS, SRC.L0_STATUS_DESC, SRC.L0_PRI_CAT, SRC.L0_SEC_CAT, TO_CHAR(SRC.L0_FDA_CODE) AS FDA_CODE, SRC.L0_NCIT_CODE, TO_CHAR(SRC.L0_MEDDRA_CODE) AS MEDDRA_CODE,
                SRC.L1_CODE, SRC.L1_CODE_LEVEL, SRC.L1_TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.L1_DEFINITION, 100) AS L1_DEFINITION, SRC.L1_NON_IMDRF_TERM, SRC.L1_STATUS, SRC.L1_STATUS_DESC, SRC.L1_PRI_CAT, SRC.L1_SEC_CAT, TO_CHAR(SRC.L1_FDA_CODE) AS FDA_CODE, SRC.L1_NCIT_CODE, TO_CHAR(SRC.L1_MEDDRA_CODE) AS MEDDRA_CODE,
                SRC.L2_CODE, SRC.L2_CODE_LEVEL, SRC.L2_TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.L2_DEFINITION, 100) AS L2_DEFINITION, SRC.L2_NON_IMDRF_TERM, SRC.L2_STATUS, SRC.L2_STATUS_DESC, SRC.L2_PRI_CAT, SRC.L2_SEC_CAT, TO_CHAR(SRC.L2_FDA_CODE) AS FDA_CODE, SRC.L2_NCIT_CODE, TO_CHAR(SRC.L2_MEDDRA_CODE) AS MEDDRA_CODE,
                SRC.L3_CODE, SRC.L3_CODE_LEVEL, SRC.L3_TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.L3_DEFINITION, 100) AS L3_DEFINITION, SRC.L3_NON_IMDRF_TERM, SRC.L3_STATUS, SRC.L3_STATUS_DESC, SRC.L3_PRI_CAT, SRC.L3_SEC_CAT, TO_CHAR(SRC.L3_FDA_CODE) AS FDA_CODE, SRC.L3_NCIT_CODE, TO_CHAR(SRC.L3_MEDDRA_CODE) AS MEDDRA_CODE,
                SRC.L4_CODE, SRC.L4_CODE_LEVEL, SRC.L4_TERM, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.L4_DEFINITION, 100) AS L4_DEFINITION, SRC.L4_NON_IMDRF_TERM, SRC.L4_STATUS, SRC.L4_STATUS_DESC, SRC.L4_PRI_CAT, SRC.L4_SEC_CAT, TO_CHAR(SRC.L4_FDA_CODE) AS FDA_CODE, SRC.L4_NCIT_CODE, TO_CHAR(SRC.L4_MEDDRA_CODE) AS MEDDRA_CODE,
                SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE
         FROM
         (
            SELECT SRC.*,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID, SRC.ANNEX ORDER BY SRC.L0_CODE, SRC.L1_CODE, SRC.L2_CODE, SRC.L3_CODE, SRC.L4_CODE) AS RN 
            FROM   IMDRF_FULL SRC
         ) SRC
         WHERE RN <= ' || v_num_rows || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');
      */
        return v_result;
    exception
        when others then
            log_error('GET_PEEK_REPORT',
                      'Error sending email: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_peek_report;

    procedure do_summary_mail (
        p_start_date in timestamp,
        p_end_date   in timestamp,
        p_succeeded  in number,
        p_run_type   in varchar2
    ) is
        v_bgcolor   varchar2(50 char);
        v_email_log clob;
        v_count     number;
    begin
      -- Initialize
        log_debug('DO_SUMMARY_MAIL',
                  'BEGIN p_start_date='
                  || p_start_date
                  || ', p_end_date='
                  || p_end_date
                  || ', p_Succeeded='
                  || to_char(p_succeeded));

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
                and log_level >= decode(p_succeeded, 1, halo_db_logger.k_ll_info, halo_db_logger.k_ll_debug)   -- Info level only if succeeded!
                and log_text not like '%$%'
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

      -- Append the table volumes text as a HTML table
        v_email_log := v_email_log
                       || '<p>&nbsp;</p>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '<p>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '<table>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '<tr><td><b>Load table name</b></td><td><b>Number of records</b></td><td><b>Target/Live table name</b></td><td><b>Number of records</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_tbl in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                table_name
            from
                user_tables t
            where
                t.table_name like 'IMDRF%'
                and t.table_name not like '%_LOAD'
                and t.table_name not like '%BAK%'
            order by
                t.table_name
        ) loop
            v_email_log := v_email_log || '<tr>';

         -- Load table
            if halo_db_util.table_exists(c_tbl.table_name || '_LOAD') then
                v_count := halo_db_util.select_scalar_num_no_err_f(
                    p_modulename  => k_module_name,
                    p_packagename => k_package_name,
                    p_procname    => 'DO_SUMMARY_MAIL',
                    p_cmd         => 'SELECT COUNT(1) FROM '
                             || c_tbl.table_name
                             || '_LOAD'
                );

            else
                v_count := null;
            end if;

            v_email_log := v_email_log
                           || '<td>'
                           || c_tbl.table_name
                           || '_LOAD</td>'
                           || '<td>'
                           || halo_db_util.format_number(v_count)
                           || '</td>';

         -- Target/Live table
            if halo_db_util.table_exists(c_tbl.table_name) then
                v_count := halo_db_util.select_scalar_num_no_err_f(
                    p_modulename  => k_module_name,
                    p_packagename => k_package_name,
                    p_procname    => 'DO_SUMMARY_MAIL',
                    p_cmd         => 'SELECT COUNT(1) FROM '
                             || c_tbl.table_name
                             || ''
                );
            else
                v_count := null;
            end if;

            v_email_log := v_email_log
                           || '<td>'
                           || c_tbl.table_name
                           || '</td>'
                           || '<td>'
                           || halo_db_util.format_number(v_count)
                           || '</td>';

            v_email_log := v_email_log
                           || '</tr>'
                           || chr(10)
                           || chr(13);

        end loop;

        v_email_log := v_email_log
                       || '</table>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log || '<p>';

      -- Append reports
        v_email_log := v_email_log || '<p/>';
        v_email_log := v_email_log
                       || '<h1>Check queries</h1>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log || '<p/>';
        v_email_log := v_email_log || validate_counts;
        v_email_log := v_email_log || '<p/>';
        v_email_log := v_email_log || get_summary_report;
        v_email_log := v_email_log || '<p/>';
        v_email_log := v_email_log || get_peek_report;
        v_email_log := v_email_log || '<p/>';

      -- Finally send the email with the right subject
        if p_succeeded = 1 then
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'IMDRF Load succeeded', v_email_log, NULL, NULL, NULL, GLOBAL_ROOT_CONFIG.k_SMTP_SERVER, k_SMTP_PORT);
         --HALO_MAIL_PROXY.SEND_MAIL@HALO_OLTP (p_to       => k_EMAIL_RECIPIENT,
         --                                     p_from     => k_EMAIL_SENDER,         
         --                                     p_subject  => 'IMDRF Load succeeded',
         --                                     p_text_msg => dbms_lob.substr(v_email_log, 32000, 1)
         --                                    );
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'IMDRF Load succeeded',
                p_text_msg => v_email_log
            );
        else
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'IMDRF Load FAILED', v_email_log, NULL, NULL, NULL, GLOBAL_ROOT_CONFIG.k_SMTP_SERVER, k_SMTP_PORT);
         --HALO_MAIL_PROXY.SEND_MAIL@HALO_OLTP (p_to       => k_EMAIL_RECIPIENT,
         --                                     p_from     => k_EMAIL_SENDER,         
         --                                     p_subject  => 'IMDRF Load FAILED',
         --                                     p_text_msg => dbms_lob.substr(v_email_log, 32000, 1)
         --                                    );
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'IMDRF Load FAILED',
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

    procedure do_summary_mail is
    begin
        do_summary_mail(
            p_start_date => trunc(current_timestamp) - 10,
            p_end_date   => current_timestamp,
            p_succeeded  => 1,
            p_run_type   => null
        );
    end do_summary_mail;

    procedure do_all is

        v_start_time timestamp := current_timestamp;
        v_url        varchar2(255 char);
        v_input_doc  clob;
        v_result     varchar2(4000 char);
    begin
        log_debug('DO_ALL', 'BEGIN');

      -- Drop Indexes
        log_debug('DO_ALL', 'Dropping Indexes...');
        do_no_idx_all;
        log_info('DO_ALL', 'Dropping Indexes...   ...done!');

      -- Download all 7 Annexes
        for v_annex in 1..7 loop
         -- Assign URL
            v_url :=
                case v_annex
                    when 1 then
                        k_url_annex_a
                    when 2 then
                        k_url_annex_b
                    when 3 then
                        k_url_annex_c
                    when 4 then
                        k_url_annex_d
                    when 5 then
                        k_url_annex_e
                    when 6 then
                        k_url_annex_f
                    when 7 then
                        k_url_annex_g
                end;

         -- Get from web
            if k_download_directly then
                log_debug('DO_ALL', 'Calling DOWNLOAD to get IMDRF JSON from web (from URL: '
                                    || v_url
                                    || ')...');
                v_input_doc := download(v_url);
                log_info('DO_ALL', 'Calling DOWNLOAD to get IMDRF JSON from web (from URL: '
                                   || v_url
                                   || ')...   ...success.');
            end if;

            if v_input_doc is not null then

            -- Clean the Input
                v_input_doc := clean_tags(p_json_text => v_input_doc);

            -- Import JSON
                log_debug('DO_ALL', 'Importing...');
                v_result := import_imdrf(
                    p_json_text => v_input_doc,
                    p_tenant_id => prohalo_root.k_default_entity_id
                );
                log_info('DO_ALL', 'Importing...   ...done!');
            else

            -- No file downloaded!
                log_warn('DO_ALL', 'IMDRF File not downloaded: ' || v_url);
            end if;
         
         -- Success
            log_info('DO_ALL',
                     'IMDRF Annex '
                     || chr(v_annex + 64)
                     || ' loaded successfully.');
        end loop;

      -- Clean load table
        clean_load_imdrf;

      -- Load
        log_debug('DO_ALL', 'Loading...');
      --v_result := LOAD_IMDRF_TERMS (p_Tenant_ID => PROHALO_ROOT.k_DEFAULT_ENTITY_ID);   -- Not necessary - would have been processed via API - running this nullifies all records
        v_result := load_map_fda(p_tenant_id => prohalo_root.k_default_entity_id);
        v_result := load_map_meddra(p_tenant_id => prohalo_root.k_default_entity_id);
        log_info('DO_ALL', 'Loading...   ...done!');

      -- Recreate Indexes
        log_debug('DO_ALL', 'Recreating Indexes...');
        do_all_indexes;
        log_info('DO_ALL', 'Recreating Indexes...   ...done!');

      -- Delete from load table
        delete_loaded_from_imdrf_terms(v_start_time);

      -- Build full flat
        generate_full;

      -- Build Acknowledgement message
        v_result := 'IMDRF loaded successfully.';
        log_info('DO_ALL', v_result);
        global_root_config.set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'IMDRF version',
            p_value       => 'Loaded ' || to_char(current_timestamp, 'RRRR-MM-DD'),
            p_description => 'Current version of IMDRF',
            p_visible     => 1,
            p_entity_id   => prohalo_root.k_default_entity_id
        );

        do_summary_mail;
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

         -- Make the caller aware
            raise;
    end do_all;

    procedure do_all_special is
    begin
        do_summary_mail;
    end do_all_special;

end imdrf_load_root;
/

