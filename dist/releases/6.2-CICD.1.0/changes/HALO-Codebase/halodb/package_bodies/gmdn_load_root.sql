-- liquibase formatted sql
-- changeset HALODB:1764325041052 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\gmdn_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/gmdn_load_root.sql:null:39beeef09916425821305663e2a59d5fd6826b22:create

create or replace package body halodb.gmdn_load_root is
/******************************************************************************
   NAME:       GMDN_LOAD_ROOT
   PURPOSE:    Import GMDN Dictionary from published XMLs via APIs
   AUTHOR:     David Lomax
   DESCRIPTION:

      1. GMDN Terms XML into GMDN_TERM_LOAD --> GMDN_TERM
      2. GMDN Explorer XML CT nodes into GMDN_EXP_NODE_LOAD --> GMDN_CT
      3. GMDN Explorer XML CT nodes into GMDN_EXP_NODE_TERM_LOAD --> GMDN_CT_X_TERM
      4. GMDN Explorer XML CT nodes into GMDN_EXP_NODE_LOAD --> GMDN_CT_HIERARCHY

   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.4        2025/10/29  lomaxd     9. Added Halo GMDN Explorer XML Generation for XQueries.
   3.31       2025/07/17  lomaxd     8. Cleaned up DH work!
   3.3        2025/06/27  DH         7. Backported CUST-1455
   3.2        2025/03/13  lomaxd     6. Fixed population of DELETE_LOG tables in TRUNCATE_ALL.
   3.1        2024/09/02  lomaxd     5. HLP-9732: Added dictionary count checks.
   3.0        2024/05/02  lomaxd     4. Refactored, tidied, clarified and optimised.
   2.1        2022/07/23  lomaxd     3. Eliminate temporary table.  Changed to pass XML around.
   2.0        2022/06/06  lomaxd     2. Added Import functions and revamped for new APIs!
   1.0        2021/11/15  lomaxd     1. Created this package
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

    procedure clean_load_gmdn is
        v_rows_affected number;
    begin

      -- Set ENTITY_ID on all records in IMDRF_LOAD where blank
        log_debug('CLEAN_LOAD_GMDN', 'Set ENTITY_ID on all records in GMDN_TERM_LOAD where blank...');
        update gmdn_term_load tgt
        set
            tgt.entity_id = prohalo_root.k_default_entity_id
        where
            tgt.entity_id is null;

        v_rows_affected := sql%rowcount;
        log_info('CLEAN_LOAD_GMDN',
                 'Set ENTITY_ID on all records in GMDN_TERM_LOAD where blank...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Clean the load table
        log_debug('CLEAN_LOAD_GMDN', 'Cleaning records GMDN_TERM_LOAD...');
        update gmdn_term_load tgt
        set
            tgt.term_name = trim(tgt.term_name),
            tgt.term_definition = trim(tgt.term_definition),
            tgt.term_status = trim(tgt.term_status),
            tgt.term_is_ivd = trim(tgt.term_is_ivd);

        v_rows_affected := sql%rowcount;
        log_info('CLEAN_LOAD_GMDN',
                 'Cleaning records GMDN_TERM_LOAD...  ...'
                 || halo_db_util.format_number(v_rows_affected)
                 || ' records updated!');
    end clean_load_gmdn;

    procedure disable_constraints is
    begin
      -- References to dictionary need to be disabled
        log_debug('DISABLE_CONSTRAINTS', 'Disabling constraints...');
        halo_db_util.disable_tbl_constraints('GMDN_EXP_NODE_LOAD', false);
        halo_db_util.disable_tbl_constraints('GMDN_TERM', false);
        halo_db_util.disable_tbl_constraints('GMDN_CT', false);
        halo_db_util.disable_tbl_constraints('GMDN_CT_X_TERM', false);
        halo_db_util.disable_tbl_constraints('GMDN_X_COLLECTION', false);
        log_info('DISABLE_CONSTRAINTS', 'Disabling constraints...   ...done!');
    end disable_constraints;

    procedure enable_constraints is
    begin
      -- Reenable constraints if possible
        log_debug('ENABLE_CONSTRAINTS', 'Enabling constraints...');
        halo_db_util.enable_tbl_constraints('GMDN_EXP_NODE_LOAD', false);
        halo_db_util.enable_tbl_constraints('GMDN_TERM', false);
        halo_db_util.enable_tbl_constraints('GMDN_CT', false);
        halo_db_util.enable_tbl_constraints('GMDN_CT_X_TERM', false);
        halo_db_util.enable_tbl_constraints('GMDN_X_COLLECTION', false);
        log_info('ENABLE_CONSTRAINTS', 'Enabling constraints...   ...done!');
    end enable_constraints;

    procedure truncate_all is

        v_session_id varchar2(60 char) := userenv('SESSIONID');
        v_deleted_by varchar2(60 char) := 'TRUNCATE_ALL';
        v_ts         timestamp := current_timestamp;
    begin
        disable_constraints;
        log_debug('TRUNCATE_ALL', 'Truncating all tables...');

      -- Enable cache on sequences
        halo.halo_db_util.enable_sequences_cache(p_seq_name_pattern => 'SEQ_GMDN_%_DELETE_LOG_PK');

      -- Delete logs for ETL/DWH: GMDN_CT_X_TERM
        insert /*+ APPEND */ into gmdn_ct_x_term_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.gmdn_ct_x_term_id
        )
            select
                halo.seq_gmdn_ct_x_term_delete_log_pk.nextval as pk,
                src.rowid                                     as deleted_rowid,
                v_deleted_by                                  as deleted_by,
                v_session_id                                  as session_id,
                v_ts                                          as deleted_timestamp,
                src.entity_id,
                src.gmdn_ct_x_term_id
            from
                gmdn_ct_x_term src;

      -- Delete logs for ETL/DWH: GMDN_CT
        insert /*+ APPEND */ into gmdn_ct_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.gmdn_ct_id
        )
            select
                halo.seq_gmdn_ct_delete_log_pk.nextval as pk,
                src.rowid                              as deleted_rowid,
                v_deleted_by                           as deleted_by,
                v_session_id                           as session_id,
                v_ts                                   as deleted_timestamp,
                src.entity_id,
                src.gmdn_ct_id
            from
                gmdn_ct src;

      -- Delete logs for ETL/DWH: GMDN_TERM
        insert /*+ APPEND */ into gmdn_term_delete_log tgt (
            tgt.pk,
            tgt.deleted_rowid,
            tgt.deleted_by,
            tgt.session_id,
            tgt.deleted_timestamp,
            tgt.entity_id,
            tgt.gmdn_term_id
        )
            select
                halo.seq_gmdn_term_delete_log_pk.nextval as pk,
                src.rowid                                as deleted_rowid,
                v_deleted_by                             as deleted_by,
                v_session_id                             as session_id,
                v_ts                                     as deleted_timestamp,
                src.entity_id,
                src.gmdn_term_id
            from
                gmdn_term src;

      -- Disable cache on sequences
        halo.halo_db_util.disable_sequences_cache(p_seq_name_pattern => 'SEQ_GMDN_%_DELETE_LOG_PK');

      -- Really truncate

      -- Truncate load tables
        halo_db_util.truncate_and_analyze('GMDN_TERM_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('GMDN_EXP_NODE_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('GMDN_EXP_NODE_TERM_LOAD',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

      -- Truncate live tables (dictionary tables only)
        halo_db_util.truncate_and_analyze('GMDN_CT_X_TERM',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('GMDN_CT',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

        halo_db_util.truncate_and_analyze('GMDN_TERM',
                                          p_purge            => true,
                                          p_drop_storage     => true,
                                          p_raise_exceptions => false);

      -- Dont truncate user tables:
      -- GMDN_X_COLLECTION
      -- GMDNCT_X_COLLECTION
      -- GMDN_COLLECTION_X_COLLECTION
        log_info('TRUNCATE_ALL', 'Truncating all tables...   ...done!');
        enable_constraints;
    end truncate_all;

    procedure do_all_indexes is
    begin
      -- Reenable constraints if possible
        enable_constraints;
        log_debug('DO_ALL_INDEXES', 'Creating Indexes...');

      -- GMDN_EXP_NODE_LOAD
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_EXP_NODE_LOAD_ENTITY_ID ON GMDN_EXP_NODE_LOAD TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );

      -- GMDN_TERM
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX PK_GMDN_CODE ON GMDN_TERM TGT (GMDN_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_NAME ON GMDN_TERM TGT (GMDN_NAME) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_TERM_ENTITY_ID ON GMDN_TERM TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_TERM ADD (CONSTRAINT PK_GMDN_CODE PRIMARY KEY (GMDN_CODE) USING INDEX PK_GMDN_CODE ENABLE VALIDATE)'
        );

      -- GMDN_CT
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX PK_GMDN_CT_CODE ON GMDN_CT TGT (GMDN_CT_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_CT_ENTITY_ID ON GMDN_CT TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_CT_NAME ON GMDN_CT TGT (GMDN_CT_NAME) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_CT ADD (CONSTRAINT PK_GMDN_CT_CODE PRIMARY KEY (GMDN_CT_CODE) USING INDEX PK_GMDN_CT_CODE ENABLE VALIDATE)'
        );

      -- GMDN_CT_X_TERM
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX PK_GMDN_CT_X_TERM ON GMDN_CT_X_TERM TGT (GMDN_CT_CODE, GMDN_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_CT_X_TERM_ENTITY_ID ON GMDN_CT_X_TERM TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_CT_X_TERM ADD (CONSTRAINT PK_GMDN_CT_X_TERM PRIMARY KEY (GMDN_CT_CODE, GMDN_CODE) USING INDEX PK_GMDN_CT_X_TERM ENABLE VALIDATE)'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_CT_X_TERM ADD (CONSTRAINT REF_GMDN_CT_X_TERM_GMDN_TERM_FK FOREIGN KEY (GMDN_CODE) REFERENCES GMDN_TERM (GMDN_CODE) ENABLE VALIDATE)'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_CT_X_TERM ADD (CONSTRAINT REF_GMDN_CT_X_TERM_GMDN_CT_CODE_FK FOREIGN KEY (GMDN_CT_CODE) REFERENCES GMDN_CT (GMDN_CT_CODE) ENABLE VALIDATE)'
        );

      -- GMDN_X_COLLECTION
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX PK_GMDN_X_COLLECTION ON GMDN_X_COLLECTION TGT (COLLECTION_ID, COLLECTION_REVISION, GMDN_CODE) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_GMDN_X_COLLECTION_ENTITY_ID ON GMDN_X_COLLECTION TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_X_COLLECTION ADD (CONSTRAINT PK_GMDN_X_COLLECTION PRIMARY KEY (COLLECTION_ID, COLLECTION_REVISION, GMDN_CODE) USING INDEX PK_GMDN_X_COLLECTION ENABLE VALIDATE)'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'ALTER TABLE GMDN_X_COLLECTION ADD (CONSTRAINT REF_GMDN_X_COL_GMDN_TERM_FK FOREIGN KEY (GMDN_CODE) REFERENCES GMDN_TERM (GMDN_CODE) ENABLE VALIDATE)'
        );
        log_info('DO_ALL_INDEXES', 'Creating Indexes...   ...done!');
        enable_constraints;

      -- Reenable Triggers?
        halo_db_util.enable_tbl_triggers('GMDN_EXP_NODE_LOAD');
        halo_db_util.enable_tbl_triggers('GMDN_TERM');
        halo_db_util.enable_tbl_triggers('GMDN_CT');
        halo_db_util.enable_tbl_triggers('GMDN_CT_X_TERM');
        halo_db_util.enable_tbl_triggers('GMDN_X_COLLECTION');
    end do_all_indexes;

   -- *************************************************** IMPORT FROM XML TO LOAD TABLE ***************************************************

   -- Load GMDN Terms XML into GMDN_TERM_LOAD
    function import_gmdn_terms (
        p_gmdn_xml  in xmltype,
        p_tenant_id in number
    ) return varchar2 is
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('IMPORT_GMDN_TERMS', 'BEGIN');

      -- Roll back to here in case of an error
        savepoint sp_import_gmdn_terms;

      -- Delete any records in the load table (for this Tenant)
        log_debug('IMPORT_GMDN_TERMS', 'Clearing GMDN_TERM_LOAD...');
        delete from gmdn_term_load tgt
        where
            tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('IMPORT_GMDN_TERMS',
                 'Clearing GMDN_TERM_LOAD...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_TERM_LOAD (may be rolled back if load fails).');

      -- Copy from XML to Load table
        log_debug('IMPORT_GMDN_TERMS', 'Parsing GMDN Terms XML from XML into GMDN_TERM_LOAD...');
        insert into gmdn_term_load tgt (
            tgt.term_code,
            tgt.term_name,
            tgt.term_definition,
            tgt.term_status,
            tgt.term_is_ivd,
            tgt.created_date,
            tgt.modified_date,
            tgt.obsoleted_date,
            tgt.entity_id
        )
            select distinct
                src.term_code,
                src.term_name,
                src.term_definition,
                src.term_status,
                src.term_is_ivd,
                src.created_date,
                src.modified_date,
                src.obsoleted_date,
                src.entity_id
            from
                (
                    select
                        trim(xt.term_code)       as term_code,
                        trim(xt.term_name)       as term_name,
                        trim(xt.term_definition) as term_definition,
                        trim(xt.term_status)     as term_status,
                        trim(xt.term_is_ivd)     as term_is_ivd,
                        trim(xt.created_date)    as created_date,
                        trim(xt.modified_date)   as modified_date,
                        trim(xt.obsoleted_date)  as obsoleted_date,
                        p_tenant_id              as entity_id
                    from
                        xmltable ( '/gmdn/term'
                                passing p_gmdn_xml
                            columns
                                term_code varchar2(10 char) path 'termCode',         -- 5
                                term_name varchar2(200 char) path 'termName',         -- 120
                                term_definition varchar2(2000 char) path 'termDefinition',   -- 700
                                term_status varchar2(10 char) path 'termStatus',       -- 8
                                term_is_ivd varchar2(10 char) path 'termIsIVD',        -- 7
                                created_date varchar2(20 char) path 'createdDate',      -- 10
                                modified_date varchar2(20 char) path 'modifiedDate',     -- 10
                                obsoleted_date varchar2(20 char) path 'obsoletedDate'     -- 10
                        ) xt
                ) src
            where
                src.term_code is not null;

        v_rows_affected := sql%rowcount;
        log_info('IMPORT_GMDN_TERMS',
                 'Parsing GMDN Terms XML from XML into GMDN_TERM_LOAD...   ...Inserted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows into GMDN_TERM_LOAD (may be rolled back if load fails).');

      -- Return positive Ack!
        v_result := 'Successfully imported '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows, into GMDN_TERM_LOAD.';
        log_info('IMPORT_GMDN_TERMS', v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_import_gmdn_terms;
            log_error('IMPORT_GMDN_TERMS', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end import_gmdn_terms;

   -- Load GMDN Explorer XML CT nodes into GMDN_EXP_NODE_LOAD
    function import_gmdn_explorer (
        p_gmdn_exp_xml in xmltype,
        p_tenant_id    in number
    ) return varchar2 is
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('IMPORT_GMDN_EXPLORER', 'BEGIN');  -- PK=' || to_char(p_Tmp_Rec_PK));

      -- Roll back to here in case of error
        savepoint sp_import_gmdn_explorer;

      -- Delete any records in the load table (for this Tenant)
        log_debug('IMPORT_GMDN_EXPLORER', 'Clearing GMDN_EXP_NODE_LOAD...');
        delete from gmdn_exp_node_load tgt
        where
            tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('IMPORT_GMDN_EXPLORER',
                 'Clearing GMDN_EXP_NODE_LOAD...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_EXP_NODE_LOAD (may be rolled back if load fails).');

      -- *** PARENT LEVEL ***

      -- Copy from XML to Load table - Parent nodes
        log_debug('IMPORT_GMDN_EXPLORER', 'Parsing GMDN Explorer (1/2) from XML into GMDN_EXP_NODE_LOAD...');
        insert into gmdn_exp_node_load tgt (
            tgt.gmdn_id,
            tgt.gmdn_path,
            tgt.gmdn_code,
            tgt.gmdn_name,
            tgt.gmdn_definition,
            tgt.entity_id
        )
            select distinct
                gmdn_id,
                gmdn_path,
                gmdn_code,
                gmdn_name,
                gmdn_definition,
                entity_id
            from
                (
                    select
                        xt.gmdn_id               as gmdn_id,
                        trim(xt.gmdn_path)       as gmdn_path,
                        trim(xt.gmdn_code)       as gmdn_code,
                        trim(xt.gmdn_name)       as gmdn_name,
                        trim(xt.gmdn_definition) as gmdn_definition,
                        p_tenant_id              as entity_id
                    from
                        xmltable ( '/gmdn/node'
                                passing p_gmdn_exp_xml
                            columns
                                gmdn_id number path 'id',          -- 5
                                gmdn_path varchar2(200 char) path 'path',        -- 47
                                gmdn_code varchar2(60 char) path 'code',        -- 6
                                gmdn_name varchar2(200 char) path 'name',        -- 78
                                gmdn_definition varchar2(2000 char) path 'definition'   -- 300
                        ) xt
                ) src
            where
                gmdn_id is not null
                and gmdn_code is not null;

        v_rows_affected := sql%rowcount;
        log_info('IMPORT_GMDN_EXPLORER',
                 'Parsing GMDN Explorer (1/2) from XML into GMDN_EXP_NODE_LOAD...   ...Inserted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows into GMDN_EXP_NODE_LOAD (may be rolled back if load fails).');

      -- Interim result
        v_result := 'Successfully imported '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' GMDN CT rows into GMDN_EXP_NODE_LOAD.';

      -- *** CHILD LEVEL ***

      -- Copy from XML to Load table - Child nodes
        log_debug('IMPORT_GMDN_EXPLORER', 'Parsing GMDN Explorer (2/2) from XML into GMDN_EXP_NODE_TERM_LOAD...');
        halo_db_util.disable_tbl_triggers('GMDN_EXP_NODE_TERM_LOAD');
        halo_db_util.disable_tbl_constraints('GMDN_EXP_NODE_TERM_LOAD', true);
        insert into gmdn_exp_node_term_load tgt (
            tgt.ct_code,
            tgt.term_code
        )
            select distinct
                src.ct_code,
                src.term_code
            from
                (
                    select
                        trim(xt2.ct_code)   as ct_code,
                        trim(xt2.term_code) as term_code
                    from
                        xmltable ( '/gmdn'
                                passing p_gmdn_exp_xml
                            columns
                                ct_node xmltype path 'node'
                        ) xt1,
                        xmltable ( 'node/termCode'
                                passing xt1.ct_node
                            columns
                                ct_code varchar2(60 char) path './../code',
                                term_code number path '.'
                        ) xt2
                ) src
            where
                src.ct_code is not null
                and src.term_code is not null;

        v_rows_affected := sql%rowcount;
        log_info('IMPORT_GMDN_EXPLORER',
                 'Parsing GMDN Explorer (2/2) from XML into GMDN_EXP_NODE_TERM_LOAD...   ...Inserted '
                 || to_char(v_rows_affected)
                 || ' rows into GMDN_EXP_NODE_LOAD (may be rolled back if load fails).');
        halo_db_util.enable_tbl_constraints('GMDN_EXP_NODE_TERM_LOAD', false);
        halo_db_util.enable_tbl_triggers('GMDN_EXP_NODE_TERM_LOAD');

      -- Return positive Ack!
        v_result := v_result
                    || '  Successfully imported '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' GMDN CT rows into GMDN_EXP_NODE_TERM_LOAD.';

        log_info('IMPORT_GMDN_EXPLORER', v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_import_gmdn_explorer;
            log_error('IMPORT_GMDN_EXPLORER', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end import_gmdn_explorer;

   -- *************************************************** LOAD FROM LOAD TABLE TO LIVE TABLE ***************************************************

   -- Load from GMDN_TERM_LOAD into GMDN_TERM
    function load_gmdn_terms (
        p_tenant_id in number
    ) return varchar2 is
        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('LOAD_GMDN_TERMS', 'BEGIN');
      
      -- Analyze source table
        halo_db_util.analyze_table('GMDN_TERM_LOAD');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GMDN_TERM');

      -- Roll back to here in case of error
        savepoint sp_load_gmdn_terms;

      -- Nullify all of the current GMDN Terms
      -- N.B. NULLIFIED_DATE = Deleted from GMDN.  If present in their data, it will be reinstated.
      -- N.B. DEPRECATED_FLAG = Obseleted in their data.  We don't keep their Obseleted Date.
        log_debug('LOAD_GMDN_TERMS', 'Nullifying all of the current GMDN Terms in GMDN_TERM...');
        update gmdn_term tgt
        set
            tgt.nullified_date = v_ts,
            tgt.last_modified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_TERMS',
                 'Nullifying all of the current GMDN Terms in GMDN_TERM...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows (may be rolled back if load fails).');

      -- Merge from Load table to final table
        log_debug('LOAD_GMDN_TERMS', 'Merging (1/4) GMDN Terms  from GMDN_TERM_LOAD into GMDN_TERM...');
        merge into gmdn_term tgt
        using (
            select
                t.term_code                            as gmdn_code,
                trim(t.term_name)                      as gmdn_name,
                trim(t.term_definition)                as gmdn_definition,
                decode(
                    upper(trim(t.term_is_ivd)),
                    'IVD',
                    1,
                    'NON-IVD',
                    0,
                    null
                )                                      as gmdn_term_is_ivd,
                case
                    when upper(trim(t.term_status)) = 'OBSOLETE' then
                        1
                    else
                        0
                end                                    as deprecated_flag,
                to_date(t.created_date, 'RRRR-MM-DD')  as created_date,
                to_date(t.modified_date, 'RRRR-MM-DD') as modified_date,  
            --TO_DATE(T.OBSOLETED_DATE, 'RRRR-MM-DD')   AS NULLIFIED_DATE   -- Nullified for us means not in the new GMDN Terms XML
                t.entity_id                            as entity_id
            from
                gmdn_term_load t
            where
                t.entity_id = p_tenant_id
        ) src on ( ( src.gmdn_code = tgt.gmdn_code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.gmdn_name = src.gmdn_name,
            tgt.gmdn_definition = src.gmdn_definition,
            tgt.gmdn_term_is_ivd = src.gmdn_term_is_ivd,
            tgt.deprecated_flag = src.deprecated_flag,
            tgt.created_date = src.created_date,
            tgt.modified_date = src.modified_date,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.gmdn_code,
            tgt.gmdn_name,
            tgt.gmdn_definition,
            tgt.gmdn_term_is_ivd,
            tgt.deprecated_flag,
            tgt.created_date,
            tgt.modified_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.gmdn_code,
              src.gmdn_name,
              src.gmdn_definition,
              src.gmdn_term_is_ivd,
              src.deprecated_flag,
              src.created_date,
              src.modified_date,
              src.entity_id,
              v_ts );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_TERMS',
                 'Merging (1/4) GMDN Terms from GMDN_TERM_LOAD into GMDN_TERM...   Merged '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows.');

      -- Analyze target table
        halo_db_util.analyze_table('GMDN_TERM');

      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('GMDN_TERM', false);
        halo_db_util.enable_tbl_triggers('GMDN_TERM');
        log_info('LOAD_GMDN_TERMS', 'Load into GMDN_TERM successful!');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows!';
        return v_result;
        log_debug('LOAD_GMDN_TERMS', 'END');
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_gmdn_terms;
            log_error('LOAD_GMDN_TERMS', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('GMDN_TERM', false);
            halo_db_util.enable_tbl_triggers('GMDN_TERM');

         -- Raise the exception to make the caller aware
            raise;
    end load_gmdn_terms;

   -- Depends on IMPORT_GMDN_EXPLORER
   -- Load from GMDN_EXP_NODE_LOAD, into GMDN_CT
    function load_gmdn_cts (
        p_tenant_id    in number,
        p_gmdn_exp_xml in xmltype
    ) return varchar2 is
        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
      -- Analyze source table
        halo_db_util.analyze_table('GMDN_EXP_NODE_LOAD');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GMDN_CT');
      
      -- CUST-1455: Copy from XML to Load table
        log_info('LOAD_GMDN_CTS', 'Parsing GMDN Explorer (1/3) into GMDN_EXP_NODE_LOAD...');
        insert /*+ APPEND */ into gmdn_exp_node_load tgt (
            tgt.gmdn_id,
            tgt.gmdn_path,
            tgt.gmdn_code,
            tgt.gmdn_name,
            tgt.gmdn_definition
        )
            select
         --PK, FILENAME,
                gmdn_id,
                trim(gmdn_path)       gmdn_path,
                trim(gmdn_code)       gmdn_code,
                trim(gmdn_name)       gmdn_name,
                trim(gmdn_definition) gmdn_definition
         --GMDN_TERM_CODE 
            from
                xmltable ( '/gmdn/category'
                        passing p_gmdn_exp_xml
                    columns
                        gmdn_id number path 'nodeID',          -- 5
                        gmdn_path varchar2(200 char) path 'path',        -- 47
                        gmdn_code varchar2(60 char) path 'categoryCode',        -- 6
                        gmdn_name varchar2(200 char) path 'name',        -- 78
                        gmdn_definition varchar2(2000 char) path 'definition'   -- 300
                      --GMDN_TERM_CODE    VARCHAR2 (60 CHAR)     PATH 'termCode'
                ) xt;

        commit;

      -- Disable referential integrity constraint temporarily on GMDN_CT_X_TERM pointing to GMDN_CT
        halo_db_util.exec_no_err('REFERENTIALS', 'GMDN', 'LOAD_GMDN_CTS', 'ALTER TABLE GMDN_CT_X_TERM DISABLE CONSTRAINT REF_GMDN_CT_X_TERM_GMDN_CT_CODE_FK'
        );
      -- Roll back to here in case of error
        savepoint sp_load_gmdn_cts;

      -- Mark all current GMDN CTs as Nullified - to be denullified if recreated
        log_debug('LOAD_GMDN_CTS', 'Marking as nullified all terms in GMDN_CT...');
        update gmdn_ct tgt
        set
            tgt.nullified_date = v_ts,
            tgt.last_modified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CTS',
                 'Marking as nullified all terms in GMDN_CT...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows in GMDN_CT (may be rolled back if load fails).');

      -- Merge from Load table to final table
        log_debug('LOAD_GMDN_CTS', 'Merging (2/4) all terms from GMDN_EXP_NODE_LOAD to GMDN_CT...');
        merge into gmdn_ct tgt
        using (
            select
                gmdn_ct_code,
                gmdn_ct_name,
                gmdn_ct_definition,
                p_tenant_id as entity_id
            from
                (
            -- TODO: Move to separate dedup procedure
                    select
                        gmdn_code       as gmdn_ct_code,
                        gmdn_name       as gmdn_ct_name,
                        gmdn_definition as gmdn_ct_definition,
                        row_number()
                        over(partition by gmdn_code
                             order by
                                 length(gmdn_name) desc,
                                 gmdn_name,
                                 gmdn_id
                        )               rn
                    from
                        gmdn_exp_node_load l
                    where
                        gmdn_code is not null
                ) src2
            where
                rn = 1
        ) src on ( ( src.gmdn_ct_code = tgt.gmdn_ct_code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.gmdn_ct_name = src.gmdn_ct_name,
            tgt.gmdn_ct_definition = src.gmdn_ct_definition,
            tgt.modified_date = v_ts,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.gmdn_ct_code,
            tgt.gmdn_ct_name,
            tgt.gmdn_ct_definition,
            tgt.created_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.gmdn_ct_code,
              src.gmdn_ct_name,
              src.gmdn_ct_definition,
              v_ts,
              src.entity_id,
              v_ts );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CTS',
                 'Merging (2/4) all terms from GMDN_EXP_NODE_LOAD to GMDN_CT...   ...Merged '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows.');

      -- Analyze target table OK
        halo_db_util.analyze_table('GMDN_CT');

      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('GMDN_CT', false);
        halo_db_util.enable_tbl_triggers('GMDN_CT');
        log_info('LOAD_GMDN_CTS',
                 'Load into GMDN_CT successful!  Merged '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows!');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' CT rows into GMDN_CT';
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_gmdn_cts;
            log_error('LOAD_GMDN_CTS', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('GMDN_CT', false);
            halo_db_util.enable_tbl_triggers('GMDN_CT');

         -- Raise the exception to make the caller aware
            raise;
    end load_gmdn_cts;
   
   -- Depends on IMPORT_GMDN_EXPLORER
   -- Load from GMDN_EXP_NODE_TERM_LOAD, into GMDN_CT_X_TERM
    function load_gmdn_ct_members (
        p_tenant_id    in number,
        p_gmdn_exp_xml in xmltype
    ) return varchar2 is
        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
      -- Analyze target table
        halo_db_util.analyze_table('GMDN_EXP_NODE_TERM_LOAD');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GMDN_CT_X_TERM');
      
      -- CUST-1455: Copy from XML to Load table
        log_info('LOAD_GMDN_CT_MEMBERS', 'Parsing GMDN Explorer (2/3) XML into GMDN_EXP_NODE_TERM_LOAD...');
        insert  /*+ APPEND */ into gmdn_exp_node_term_load (
            ct_code,
            term_code
        )
            select
                trim(ct_code)   ct_code,
                trim(term_code) term_code
            from
                xmltable ( '/gmdn/categoryTermLink'
                        passing p_gmdn_exp_xml
                    columns
                        ct_code varchar2(60 char) path 'categoryCode',
                        term_code number path 'termCode'
                );

        commit;
      -- Roll back to here in case of error
        savepoint sp_load_gmdn_ct_members;

      -- Mark all current GMDN term code members of CTs as Nullified - to be denullified if recreated
        log_debug('LOAD_GMDN_CT_MEMBERS', 'Marking as nullified all terms in GMDN_CT_X_TERM...');
        update gmdn_ct_x_term tgt
        set
            tgt.nullified_date = v_ts,
            tgt.last_modified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CT_MEMBERS',
                 'Marking as nullified all terms in GMDN_CT_X_TERM...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows in GMDN_CT_X_TERM (may be rolled back if load fails).');

      -- Merge from Load table to final table
        log_debug('LOAD_GMDN_CT_MEMBERS', 'Merging (3/4) all terms from GMDN_EXP_NODE_TERM_LOAD to GMDN_CT_X_TERM...');
        merge into gmdn_ct_x_term tgt
        using (
            select distinct -- TODO: Move to separate dedup procedure
                src.ct_code   as gmdn_ct_code,
                src.term_code as gmdn_code,
                p_tenant_id   as entity_id
            from
                gmdn_exp_node_term_load src
            where
                src.ct_code is not null
                and src.term_code is not null
        ) src on ( ( src.gmdn_ct_code = tgt.gmdn_ct_code )
                   and ( src.gmdn_code = tgt.gmdn_code )
                   and ( src.entity_id = tgt.entity_id ) )
        when matched then update
        set tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.gmdn_ct_code,
            tgt.gmdn_code,
            tgt.created_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.gmdn_ct_code,
              src.gmdn_code,
              v_ts,
              src.entity_id,
              v_ts );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CT_MEMBERS',
                 'Merging (3/4) all terms from GMDN_EXP_NODE_TERM_LOAD to GMDN_CT_X_TERM...   ...Merged '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows.');

      -- Analyze target table
        halo_db_util.analyze_table('GMDN_CT_X_TERM');

      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('GMDN_CT_X_TERM', false);
        halo_db_util.enable_tbl_triggers('GMDN_CT_X_TERM');
        log_info('LOAD_GMDN_CT_MEMBERS', 'Completed successfully.');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows into GMDN_CT_X_TERM';
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_gmdn_ct_members;
            log_error('LOAD_GMDN_CT_MEMBERS', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('GMDN_CT_X_TERM', false);
            halo_db_util.enable_tbl_triggers('GMDN_CT_X_TERM');

         -- Return negative result
            v_result := 'ERROR: ' || v_result;
            return v_result;
    end load_gmdn_ct_members;

   -- Load GMDN explorer nodes from GMDN_EXP_NODE_LOAD, into GMDN_CT_HIERARCHY.
   -- Depends on IMPORT_GMDN_EXPLORER
   -- Used by API_IMPORT_GMDN_EXPLORER
    function load_gmdn_ct_hierarchy (
        p_tenant_id in number
    ) return varchar2 is
        v_ts            timestamp := current_timestamp;
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('LOAD_GMDN_CT_HIERARCHY', 'BEGIN');

      -- Analyze source table
        halo_db_util.analyze_table('GMDN_EXP_NODE_LOAD');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers('GMDN_CT_HIERARCHY');

      -- Roll back to here in case of error
        savepoint sp_load_gmdn_ct_hierarchy;

      -- Mark all current records as Nullified - to be denullified if recreated
        log_debug('LOAD_GMDN_CT_HIERARCHY', 'Marking as nullified all terms in GMDN_CT_HIERARCHY...');
        update gmdn_ct_hierarchy tgt
        set
            tgt.nullified_date = v_ts,
            tgt.last_modified_date = v_ts
        where
            tgt.nullified_date is null
            and tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CT_HIERARCHY',
                 'Marking as nullified all terms in GMDN_CT_HIERARCHY...   ...Updated '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows in GMDN_CT_HIERARCHY (may be rolled back if load fails).');

      -- Merge from Load table to final table
        log_debug('LOAD_GMDN_CT_HIERARCHY', 'Merging (4/4) all terms from GMDN_EXP_NODE_LOAD to GMDN_CT_HIERARCHY...');
        merge into gmdn_ct_hierarchy tgt
        using (
            select
                src2.gmdn_id         as gmdn_id,
                src2.gmdn_ct_code    as gmdn_ct_code,
                src2.gmdn_parent_id  as gmdn_parent_id,
                src2.gmdn_level      as gmdn_level,
                src2.gmdn_name       as gmdn_name,
                src2.gmdn_definition as gmdn_definition,
                p_tenant_id          as entity_id
            from
                (
                    select
                        gmdn_id         as gmdn_id,
                        gmdn_code       as gmdn_ct_code,
                        null            as gmdn_parent_id,
                        1               as gmdn_level,
                        gmdn_name       as gmdn_name,
                        gmdn_definition as gmdn_definition
                    from
                        gmdn_exp_node_load l
                    where
                        regexp_count('/' || trim(both '/' from gmdn_path),
                                     '\/') = 1
                    union  -- Also deduplicates
                    select
                        gmdn_id                               as gmdn_id,
                        gmdn_code                             as gmdn_ct_code,
                        regexp_substr('/' || trim(both '/' from gmdn_path),
                                      '(\d+)',
                                      1,
                                      regexp_count('/' || trim(both '/' from gmdn_path),
                                                   '\/') - 1) gmdn_parent_id,
                        regexp_count('/' || trim(both '/' from gmdn_path),
                                     '/')                     gmdn_level,
                        gmdn_name                             as gmdn_name,
                        gmdn_definition                       as gmdn_definition
                    from
                        gmdn_exp_node_load l
                    where
                        regexp_count('/' || trim(both '/' from gmdn_path),
                                     '\/') > 1
                ) src2
            where
                src2.gmdn_id is not null
                and src2.gmdn_ct_code is not null
        ) src on ( ( src.gmdn_id = tgt.gmdn_id )
                   and ( src.entity_id = src.entity_id ) )
        when matched then update
        set tgt.gmdn_ct_code = src.gmdn_ct_code,
            tgt.gmdn_parent_id = src.gmdn_parent_id,
            tgt.gmdn_level = src.gmdn_level,
            tgt.gmdn_name = src.gmdn_name,
            tgt.gmdn_definition = src.gmdn_definition,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts
        when not matched then
        insert (
            tgt.gmdn_id,
            tgt.gmdn_ct_code,
            tgt.gmdn_parent_id,
            tgt.gmdn_level,
            tgt.gmdn_name,
            tgt.gmdn_definition,
            tgt.created_date,
            tgt.entity_id,
            tgt.last_modified_date )
        values
            ( src.gmdn_id,
              src.gmdn_ct_code,
              src.gmdn_parent_id,
              src.gmdn_level,
              src.gmdn_name,
              src.gmdn_definition,
              v_ts,
              src.entity_id,
              v_ts );

        v_rows_affected := sql%rowcount;
        log_info('LOAD_GMDN_CT_HIERARCHY',
                 'Merging (4/4) all terms from GMDN_EXP_NODE_LOAD to GMDN_CT_HIERARCHY...   ...Merged '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows.');

      -- Analyze target table OK
        halo_db_util.analyze_table('GMDN_CT_HIERARCHY');

      -- Enable Constraints and Triggers
        halo_db_util.enable_tbl_constraints('GMDN_CT_HIERARCHY', false);
        halo_db_util.enable_tbl_triggers('GMDN_CT_HIERARCHY');
        log_info('LOAD_GMDN_CT_HIERARCHY', 'Completed successfully.');

      -- Return positive Ack!
        v_result := 'Successfully loaded '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows into GMDN_CT_HIERARCHY';
        return v_result;
        log_debug('LOAD_GMDN_CT_HIERARCHY', 'END');
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_gmdn_ct_hierarchy;
            log_error('LOAD_GMDN_CT_HIERARCHY', 'Unhandled exception: ' || v_result);
            halo_db_util.enable_tbl_constraints('GMDN_CT_HIERARCHY', false);
            halo_db_util.enable_tbl_triggers('GMDN_CT_HIERARCHY');

         -- Raise the exception to make the caller aware
            raise;
    end load_gmdn_ct_hierarchy;

   -- *************************************************** DELETE_LOADED_FROM_LOAD ***************************************************

    procedure delete_loaded_from_gmdn_terms (
        p_start_time in timestamp
    ) is
        v_rows_affected number;
    begin

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_GMDN_TERMS', 'Deleting (1/4) terms from GMDN_TERM_LOAD which have been loaded into GMDN_TERM...'
        );
        delete from gmdn_term_load l
        where
            exists (
                select
                    1
                from
                    gmdn_term t
                where
                        t.gmdn_code = l.term_code
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_GMDN_TERMS',
                 'Deleting (1/4) terms from GMDN_TERM_LOAD which have been loaded into GMDN_TERM...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_TERM_LOAD.');
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_GMDN_TERMS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end delete_loaded_from_gmdn_terms;

    procedure delete_loaded_from_gmdn_exp_node_load (
        p_start_time in timestamp
    ) is
        v_rows_affected number;
    begin

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_GMDN_EXP_NODE_LOAD', 'Deleting (2/4) terms from GMDN_EXP_NODE_LOAD which have been loaded into GMDN_CT...'
        );
        delete from gmdn_exp_node_load l
        where
            exists (
                select
                    1
                from
                    gmdn_ct t
                where
                        t.gmdn_ct_code = l.gmdn_code
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_GMDN_EXP_NODE_LOAD',
                 'Deleting (2/4) terms from GMDN_EXP_NODE_LOAD which have been loaded into GMDN_CT...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_EXP_NODE_LOAD.');

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_GMDN_EXP_NODE_LOAD', 'Deleting (3/4) terms from GMDN_EXP_NODE_LOAD which have been loaded into GMDN_CT_HIERARCHY (may be zero)...'
        );
        delete from gmdn_exp_node_load l
        where
            exists (
                select
                    1
                from
                    gmdn_ct_hierarchy t
                where
                        t.gmdn_id = l.gmdn_id
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_GMDN_EXP_NODE_LOAD',
                 'Deleting (3/4) terms from GMDN_EXP_NODE_LOAD which have been loaded into GMDN_CT_HIERARCHY (may be zero)...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_EXP_NODE_LOAD.');
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_GMDN_EXP_NODE_LOAD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end delete_loaded_from_gmdn_exp_node_load;

    procedure delete_loaded_from_gmdn_exp_node_term_load (
        p_start_time in timestamp
    ) is
        v_rows_affected number;
    begin

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_GMDN_EXP_NODE_TERM_LOAD', 'Deleting (4/4) terms from GMDN_EXP_NODE_TERM_LOAD which have been loaded into GMDN_CT_X_TERM...'
        );
        delete from gmdn_exp_node_term_load l
        where
            exists (
                select
                    1
                from
                    gmdn_ct_x_term t
                where
                        t.gmdn_ct_code = l.ct_code
                    and t.gmdn_code = l.term_code
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_GMDN_EXP_NODE_TERM_LOAD',
                 'Deleting (4/4) terms from GMDN_EXP_NODE_TERM_LOAD which have been loaded into GMDN_CT_X_TERM...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from GMDN_EXP_NODE_TERM_LOAD.');
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_GMDN_EXP_NODE_TERM_LOAD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end delete_loaded_from_gmdn_exp_node_term_load;

    function generate_gmdn_ct_hierarchy_xml (
        p_gmdn_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        select
            xmlagg(xmlelement(
                gmdn,
                   xmlelement(
                    gmdn_id,
                    h.gmdn_id
                ),
                   xmlelement(
                    gmdn_parent_id,
                    h.gmdn_parent_id
                ),
                   xmlelement(
                    gmdn_name,
                    h.gmdn_name
                ),
                   xmlelement(
                    gmdn_level,
                    h.gmdn_level
                ),
                   xmlelement(
                    gmdn_ct_code,
                    h.gmdn_ct_code
                ),
                   xmlelement(
                    gmdn_codes,
                   (
                        select
                            xmlagg(xmlelement(
                                gmdn_code,
                                gmdn_code
                            ))
                        from
                            halo.gmdn_ct_x_term x
                        where
                                x.gmdn_ct_code = h.gmdn_ct_code
                            and x.nullified_date is null
                    )
                ),
                   xmlelement(
                    gmdn_children,
                   generate_gmdn_ct_hierarchy_xml(p_gmdn_id => h.gmdn_id)
                )
            ))
        into v_result
        from
            halo.gmdn_ct_hierarchy h
        where
            h.nullified_date is null
            and nvl(h.gmdn_parent_id, -1) = nvl(p_gmdn_id, -1);

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_GMDN_EXP_NODE_TERM_LOAD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end;   

   -- *************************************************** REST API ENTRY POINTS ***************************************************

   -- API entry point
   -- Depends on IMPORT_GMDN_TERMS + LOAD_GMDN_TERMS
    function api_import_gmdn_terms (
        p_gmdn_xml in clob
    ) return clob is

        v_start_time    timestamp := current_timestamp;
        v_tenant_id     number;
        v_gmdn_xml      xmltype;
        v_result_import varchar2(2000 char);
        v_result        varchar2(2000 char);
    begin
        log_debug('API_IMPORT_GMDN_TERMS', 'BEGIN');

      -- Get the Tenant from the API Call
        v_tenant_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            prohalo_root.k_default_entity_id
        );

      -- Convert CLOB to XML
        log_debug('API_IMPORT_GMDN_TERMS', 'Parsing XML...');
        v_gmdn_xml := xmltype(p_gmdn_xml);
        log_info('API_IMPORT_GMDN_TERMS', 'Parsing XML...   ...done!');

      -- Import XML
        log_debug('API_IMPORT_GMDN_TERMS', 'Importing...');
        v_result_import := import_gmdn_terms(v_gmdn_xml, v_tenant_id);
        log_info('API_IMPORT_GMDN_TERMS', 'Importing...   ...done!');

      -- Load
        log_debug('API_IMPORT_GMDN_TERMS', 'Loading...');
        v_result := v_result_import
                    || '  '
                    || load_gmdn_terms(v_tenant_id);
        log_info('API_IMPORT_GMDN_TERMS', 'Loading...   ...done!');

      -- Update dictionary version
        global_root_config.set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'GMDN version',
            p_value       => 'Loaded ' || to_char(current_timestamp, 'RRRR-MM-DD'),
            p_description => 'Current version of GMDN',
            p_visible     => 1,
            p_entity_id   => v_tenant_id
        );

      -- Delete from load table
        log_debug('API_IMPORT_GMDN_TERMS', 'Cleaning load table...');
        delete_loaded_from_gmdn_terms(v_start_time);
        log_info('API_IMPORT_GMDN_TERMS', 'Cleaning load table...   ...done!');

      -- Build Acknowledgement message
        commit;
        v_result := 'Success.  ' || v_result_import;
        log_info('API_IMPORT_GMDN_TERMS', v_result);
        log_debug('API_IMPORT_GMDN_TERMS', 'END');

      -- Return CLOB for API
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            log_error('API_IMPORT_GMDN_TERMS', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end api_import_gmdn_terms;

   -- API entry point
    function api_import_gmdn_explorer (
        p_gmdn_exp_xml in clob
    ) return clob is

        v_start_time    timestamp := current_timestamp;
        v_tenant_id     number;
      --v_description     VARCHAR2(2000 CHAR) := 'GMDN Explorer received via API on ' || TO_DATE(CURRENT_DATE, 'RRRR/MM/DD HH24:MI:SS');
        v_gmdn_exp_xml  xmltype;
        v_halo_xml      xmltype;
        v_result_import varchar2(2000 char);
        v_result_cts    varchar2(2000 char);
        v_result_ctms   varchar2(2000 char);
        v_result_cth    varchar2(2000 char);
        v_result        varchar2(4000 char);
    begin
        log_debug('API_IMPORT_GMDN_EXPLORER', 'BEGIN');

      -- Get the Tenant from the API Call
        v_tenant_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            prohalo_root.k_default_entity_id
        );

      -- Convert to XMLType
        v_gmdn_exp_xml := xmltype(p_gmdn_exp_xml);

      -- Import JSON
        log_debug('API_IMPORT_GMDN_EXPLORER', 'Importing...');
        v_result := import_gmdn_explorer(
            p_gmdn_exp_xml => v_gmdn_exp_xml,
            p_tenant_id    => v_tenant_id
        );
        halo_db_util.analyze_table('GMDN_EXP_NODE_TERM_LOAD');  -- Shared for 3 loads below
        log_info('API_IMPORT_GMDN_EXPLORER', 'Importing...   ...done!');
      -- TODO: CLEAN_LOAD_GMDN_EXPLORER;

      -- Load
        log_debug('API_IMPORT_GMDN_EXPLORER', 'Loading...');
        v_result_cts := load_gmdn_cts(v_tenant_id, v_gmdn_exp_xml);
        v_result_ctms := load_gmdn_ct_members(v_tenant_id, v_gmdn_exp_xml);
        v_result_cth := load_gmdn_ct_hierarchy(v_tenant_id);
        log_info('API_IMPORT_GMDN_EXPLORER', 'Loading...   ...done!');

      -- Generate Halo GMDN Explorer for XPath Queries
        select
            xmlelement(
                gmdn_explorer,
                generate_gmdn_ct_hierarchy_xml(p_gmdn_id => null)
            )
        into v_halo_xml
        from
            dual;
      
      -- Save Halo GMDN Explorer XML in config for XPath Queries
      -- TODO

      -- Delete from load table
        log_debug('API_IMPORT_GMDN_EXPLORER', 'Cleaning load table...');
        delete_loaded_from_gmdn_exp_node_load(v_start_time);
        delete_loaded_from_gmdn_exp_node_term_load(v_start_time);
        log_info('API_IMPORT_GMDN_EXPLORER', 'Cleaning load table...   ...done!');

      -- Build Acknowledgement message
        commit;
        v_result := 'Success.  '
                    || v_result_import
                    || '  '
                    || v_result_cts
                    || ', '
                    || v_result_ctms
                    || ', '
                    || v_result_cth;

        log_info('API_IMPORT_GMDN_EXPLORER', v_result);
        log_debug('API_IMPORT_GMDN_EXPLORER', 'END');

      -- Return positive Ack!
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := 'Unhandled exception: '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            log_error('API_IMPORT_GMDN_EXPLORER', v_result);

         -- Return negative ack
            return v_result;
    end api_import_gmdn_explorer;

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
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDNCT_X_COLLECTION L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_COLLECTION_X_COLLECTION L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_CT L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_CT_HIERARCHY L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_CT_X_TERM L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_EXP_NODE_LOAD L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_TERM L;');
        halo_db_util.print_query(p_sql => ''
                                          || 'SELECT COUNT(1) '
                                          || 'FROM   GMDN_X_COLLECTION L;');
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
                t.table_name like 'GMDN%'
                and t.table_name not like 'ZZ%'
                and t.table_name not like '%BAK'
                and t.table_name not like '%$%'
                and t.table_name not like '%_LOAD'
                and t.table_name not like '%_DELETE_LOG'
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
                    || '<h1>Post-run GMDN table count discrepancies</h1>'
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

      -- Loop through all GMDN tables of interest
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                t.table_name like 'GMDN%'
                and t.table_name not like 'ZZ%'
                and t.table_name not like '%BAK'
                and t.table_name not like '%$%'
                and t.table_name not like '%_LOAD'
                and t.table_name not like '%_DELETE_LOG'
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
                        || '<h1>Post-run GMDN table count discrepancies</h1>'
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
                    || '<h1>GMDN load</h1>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || '<h2>GMDN version: '
                    || halodb.global_root_config.get_value('Dictionaries', 'GMDN version', k_default_entity_id)
                    || '</h2>'
                    || chr(13)
                    || chr(10);

      -- Append reports
        v_result := v_result
                    || '<h1>Post-run GMDN* table counts</h1>'
                    || chr(13)
                    || chr(10);

      -- GMDN_EXP_NODE_LOAD counts
        v_result := v_result
                    || '<h2>GMDN_EXP_NODE_LOAD counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, COUNT(1) AS COUNT_ALL
      FROM   GMDN_EXP_NODE_LOAD
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- GMDN_TERM counts
        v_result := v_result
                    || '<h2>GMDN_TERM counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   GMDN_TERM
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- GMDN_CT counts
        v_result := v_result
                    || '<h2>GMDN_CT counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   GMDN_CT
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- GMDN_CT_HIERARCHY counts
        v_result := v_result
                    || '<h2>GMDN_CT_HIERARCHY counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, COUNT(1)
      FROM   GMDN_CT_HIERARCHY
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- GMDN_CT_X_TERM counts
        v_result := v_result
                    || '<h2>GMDN_CT_X_TERM counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, SUM(CASE WHEN NULLIFIED_DATE IS NOT NULL THEN 1 ELSE 0 END) AS COUNT_NULLIFIED, COUNT(1) AS COUNT_ALL
      FROM   GMDN_CT_X_TERM
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
      ');

      -- GMDN_X_COLLECTION counts
        v_result := v_result
                    || '<h2>GMDN_X_COLLECTION counts</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
      SELECT ENTITY_ID, COUNT(1) AS COUNT_ALL
      FROM   GMDN_X_COLLECTION
      GROUP BY ENTITY_ID
      ORDER BY ENTITY_ID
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
                    || '<h1>Post-run GMDN* table peek / previews</h1>'
                    || chr(13)
                    || chr(10);

      -- GMDN_TERM
        v_result := v_result
                    || '<h2>GMDN_TERM</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, SRC.GMDN_CODE, SRC.GMDN_NAME, SRC.GMDN_TERM_IS_IVD, HALO_DB_UTIL.SUPERTRIM_ELIPSIS(SRC.GMDN_DEFINITION, 100) AS GMDN_DEFINITION,
                   SRC.DEPRECATED_FLAG, SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID ORDER BY SRC.GMDN_CODE) AS RN 
            FROM   GMDN_TERM SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');

      -- GMDN_CT
        v_result := v_result
                    || '<h2>GMDN_CT</h2>'
                    || chr(13)
                    || chr(10);

        v_result := v_result
                    || halo_db_util.build_html_table(p_sql => '
         SELECT *
         FROM
         (
            SELECT SRC.ENTITY_ID, SRC.GMDN_CT_CODE, SRC.GMDN_CT_NAME, SRC.GMDN_CT_DEFINITION, SRC.CREATED_DATE, SRC.MODIFIED_DATE, SRC.NULLIFIED_DATE, SRC.LAST_MODIFIED_DATE,
                   ROW_NUMBER() OVER (PARTITION BY SRC.ENTITY_ID ORDER BY SRC.GMDN_CT_CODE) AS RN 
            FROM   GMDN_CT SRC
         ) SRC
         WHERE RN <= '
                                                              || v_num_rows
                                                              || '
         --AND ROWNUM <= 10
         ORDER BY SRC.RN, SRC.ENTITY_ID
      ');

      -- TODO - THE OTHERS!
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
                t.table_name like 'GMDN%'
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
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'GMDN Load succeeded', v_email_log, NULL, NULL, NULL, GLOBAL_ROOT_CONFIG.k_SMTP_SERVER, k_SMTP_PORT);
         --HALO_MAIL_PROXY.SEND_MAIL@HALO_OLTP (p_to       => k_EMAIL_RECIPIENT,
         --                                     p_from     => k_EMAIL_SENDER,         
         --                                     p_subject  => 'GMDN Load succeeded',
         --                                     p_text_msg => dbms_lob.substr(v_email_log, 32000, 1)
         --                                    );
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'GMDN Load succeeded',
                p_text_msg => v_email_log
            );
        else
         --HALO_DB_UTIL.SEND_MAIL (k_EMAIL_RECIPIENT, k_EMAIL_SENDER, 'GMDN Load FAILED', v_email_log, NULL, NULL, NULL, GLOBAL_ROOT_CONFIG.k_SMTP_SERVER, k_SMTP_PORT);
         --HALO_MAIL_PROXY.SEND_MAIL@HALO_OLTP (p_to       => k_EMAIL_RECIPIENT,
         --                                     p_from     => k_EMAIL_SENDER,         
         --                                     p_subject  => 'GMDN Load FAILED',
         --                                     p_text_msg => dbms_lob.substr(v_email_log, 32000, 1)
         --                                    );
            halo_mail.send_mail(
                p_to       => k_email_recipient,
                p_from     => k_email_sender,
                p_subject  => 'GMDN Load FAILED',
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
        v_start_time    timestamp := current_timestamp;
        v_gmdn          xmltype;
        v_gmdn_explorer xmltype;
        v_result        varchar2(4000 char);
    begin
        log_debug('DO_ALL', 'BEGIN');

      -- Get from web
        log_debug('DO_ALL', 'Downloading GMDN JSON files from web...');
        v_gmdn := xmltype(download(k_url_gmdn_terms));
        v_gmdn_explorer := xmltype(download(k_url_gmdn_explorer));
        log_info('DO_ALL', 'Downloading GMDN JSON files from web...   ...success.');

      -- *** GMDN Explorer ***

      -- Import JSON
        log_debug('DO_ALL', 'Importing...');
      --FUNCTION IMPORT_GMDN_TERMS (p_GMDN_XML IN XMLTYPE, p_Tenant_ID IN NUMBER) RETURN VARCHAR2 IS
        v_result := import_gmdn_terms(
            p_gmdn_xml  => v_gmdn,
            p_tenant_id => prohalo_root.k_default_entity_id
        );
        clean_load_gmdn;
        log_info('DO_ALL', 'Importing...   ...done!');

      -- Load
        log_debug('DO_ALL', 'Loading...');
        v_result := load_gmdn_terms(p_tenant_id => prohalo_root.k_default_entity_id);
        log_info('DO_ALL', 'Loading...   ...done!');

      -- Delete from load table
        delete_loaded_from_gmdn_terms(v_start_time);

      -- Success
        log_info('DO_ALL', 'GMDN Terms loaded successfully.');

      -- *** GMDN Explorer ***

      -- Import JSON
        log_debug('DO_ALL', 'Importing...');
        v_result := import_gmdn_explorer(
            p_gmdn_exp_xml => v_gmdn_explorer,
            p_tenant_id    => prohalo_root.k_default_entity_id
        );
      --CLEAN_LOAD_GMDN_EXPLORER;
        halo_db_util.analyze_table('GMDN_EXP_NODE_TERM_LOAD');  -- Shared for 3 loads below
        log_info('DO_ALL', 'Importing...   ...done!');

      -- Load
        log_debug('DO_ALL', 'Loading...');
        v_result := v_result
                    || '  '
                    || load_gmdn_cts(prohalo_root.k_default_entity_id, v_gmdn);
        v_result := v_result
                    || '  '
                    || load_gmdn_ct_members(prohalo_root.k_default_entity_id, v_gmdn);
        v_result := v_result
                    || '  '
                    || load_gmdn_ct_hierarchy(prohalo_root.k_default_entity_id);
        log_info('DO_ALL', 'Loading...   ...done!');

      -- Delete from load table
        delete_loaded_from_gmdn_exp_node_load(v_start_time);
        delete_loaded_from_gmdn_exp_node_term_load(v_start_time);

      -- Success
        log_info('DO_ALL', 'GMDN Explorer loaded successfully.');
        global_root_config.set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'GMDN version',
            p_value       => 'Loaded ' || to_char(current_timestamp, 'RRRR-MM-DD'),
            p_description => 'Current version of GMDN',
            p_visible     => 1,
            p_entity_id   => prohalo_root.k_default_entity_id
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

         -- Make the caller aware
            raise;
    end do_all;

   -- -- CUST-1455?: API
    function api_import_gmdn_links (
        p_gmdn_links_xml in clob
    ) return clob is

        v_gmdn_links_xml xmltype;
        v_result_ctms    varchar2(2000 char);
        v_result_cth     varchar2(2000 char);
        v_err_msg        varchar2(2000 char);
        v_ack_xml        xmltype;
        v_tenant_id      number;
    begin
        log_debug('IMPORT_GMDN_LINKS', 'BEGIN');
        v_tenant_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            prohalo_root.k_default_entity_id
        );

      -- Convert to XMLType
        v_gmdn_links_xml := xmltype(p_gmdn_links_xml);

      -- Process
        log_info('IMPORT_GMDN_LINKS', 'Processing...');
        v_result_ctms := load_gmdn_ct_members(v_tenant_id, v_gmdn_links_xml);
        v_result_cth := load_gmdn_ct_hierarchy(v_tenant_id);

      -- Build Ack
        select
            xmlelement(
                "result",
                xmlelement(
                    "status",
                    'Success'
                ),
                xmlelement(
                    "GMDN CT Members",
                    v_result_ctms
                ),
                xmlelement(
                    "GMDN CT Hierarchy",
                    v_result_cth
                )
            )
        into v_ack_xml
        from
            dual;

        log_debug('IMPORT_GMDN_LINKS', 'END');

      -- Return CLOB for API
        return v_ack_xml.getclobval;
    exception
        when others then
         -- Log Error
            v_err_msg := sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

            log_error('IMPORT_GMDN_LINKS', 'Unhandled exception: ' || v_err_msg);

         -- Return negative ack
            return '<result><status>ERROR: '
                   || 'Unhandled exception: '
                   || v_err_msg
                   || '</status></result>';
    end api_import_gmdn_links;

end gmdn_load_root;
/

