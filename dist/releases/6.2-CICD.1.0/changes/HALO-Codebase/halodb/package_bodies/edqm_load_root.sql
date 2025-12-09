-- liquibase formatted sql
-- changeset HALODB:1764246615869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\edqm_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/edqm_load_root.sql:null:6ce252b599b115f2abae650e7bef9ba7f2778bdd:create

create or replace package body halodb.edqm_load_root is

/******************************************************************************
   NAME:       EDQM_LOAD_ROOT
   PURPOSE:    Import EDQM Dictionary (Admin Routes + Pharm Forms) from load tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2023/12/22  VK         5. Created from EDQM_LOAD legacy package for 5.0. Added entity_ids as required and made it compatible with the multitenant environments.
   1.3        2023/01/27  lomaxd     4. Added missing set of OWNER_ORG_ID + LAST_MODIFIED_DATE.
   1.2        2022/09/12  lomaxd     3. Code tidy.  Removed schema prefix from queries.
   1.1        2022/06/29  lomaxd     2. Changed table name _LOAD to a suffix.  Corrected 'PHF' prefix on Admin Route Halo Code.s
   1.0        2022/06/24  lomaxd     1. Created this package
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

    procedure fetch_admin_route is
    begin
        null;
    end fetch_admin_route;

    procedure clean_load is
        v_count number;
    begin
        log_debug('CLEAN_LOAD', 'BEGIN');

      -- Set the entity ID if unset
        update edqm_adm_load tgt
        set
            tgt.entity_id = prohalo_root.k_root_entity_id;

        update edqm_phf_load tgt
        set
            tgt.entity_id = prohalo_root.k_root_entity_id;

      -- Clean Admin Route
        log_debug('CLEAN_LOAD', 'Cleaning EDQM_ROA_LOAD...');
        update edqm_adm_load tgt
        set
            tgt.expanded_code = trim(tgt.expanded_code),
            tgt.status = trim(tgt.status),
            tgt.term = trim(tgt.term),
            tgt.domain = trim(tgt.domain)
        where
            tgt.expanded_code <> trim(tgt.expanded_code)
            or tgt.status <> trim(tgt.status)
            or tgt.term <> trim(tgt.term)
            or tgt.domain <> trim(tgt.domain);

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_LOAD',
                 'Cleaning EDQM_ROA_LOAD...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Pharm Form
        log_debug('CLEAN_LOAD', 'Cleaning EDQM_PHF_LOAD...');
        update edqm_phf_load tgt
        set
            tgt.expanded_code = trim(tgt.expanded_code),
            tgt.status = trim(tgt.status),
            tgt.term = trim(tgt.term),
            tgt.domain = trim(tgt.domain)
        where
            tgt.expanded_code <> trim(tgt.expanded_code)
            or tgt.status <> trim(tgt.status)
            or tgt.term <> trim(tgt.term)
            or tgt.domain <> trim(tgt.domain);

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_LOAD',
                 'Cleaning EDQM_PHF_LOAD...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('CLEAN_LOAD', 'END');
    exception
        when others then
         -- Log Error
            log_error('CLEAN_LOAD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clean_load;

    procedure disable_constraints is
    begin
      -- References to dictionary need to be disabled
        log_debug('DISABLE_CONSTRAINTS', 'Disabling constraints...');
        halo_db_util.disable_tbl_constraints('EDQM_ADM_LOAD', false);
        halo_db_util.disable_tbl_constraints('EDQM_PHF_LOAD', false);
        log_info('DISABLE_CONSTRAINTS', 'Disabling constraints...   ...done!');
    end disable_constraints;

    procedure enable_constraints is
    begin
      -- Reenable constraints if possible
        log_debug('ENABLE_CONSTRAINTS', 'Enabling constraints...');
        halo_db_util.enable_tbl_constraints('EDQM_ADM_LOAD', false);
        halo_db_util.enable_tbl_constraints('EDQM_PHF_LOAD', false);
        log_info('ENABLE_CONSTRAINTS', 'Enabling constraints...   ...done!');
    end enable_constraints;

    procedure truncate_all is
    begin
        disable_constraints;
        log_debug('TRUNCATE_ALL', 'Truncating all tables...');

      -- Truncate Load tables
        halo_db_util.truncate_and_analyze('EDQM_ADM_LOAD');
        halo_db_util.truncate_and_analyze('EDQM_PHF_LOAD');

      -- Truncate Live tables
        halo_db_util.truncate_and_analyze('MPD_ST_ADMIN_ROUTE');
        halo_db_util.truncate_and_analyze('MPD_ST_PHARM_FORM');
        log_info('TRUNCATE_ALL', 'Truncating all tables...   ...done!');
        enable_constraints;
    end truncate_all;

    procedure do_no_idx_all is
    begin
        log_debug('DO_ALL_INDEXES', 'Dropping Constraints...');
        halo_db_util.drop_tbl_constraints('EDQM_ADM_LOAD');
        halo_db_util.drop_tbl_constraints('EDQM_PHF_LOAD');
        log_info('DO_ALL_INDEXES', 'Dropping Constraints...   ...done!');
        log_debug('DO_ALL_INDEXES', 'Dropping Indexes...');
        halo_db_util.drop_tbl_indexes('EDQM_ADM_LOAD');
        halo_db_util.drop_tbl_indexes('EDQM_PHF_LOAD');
        log_info('DO_ALL_INDEXES', 'Dropping Indexes...   ...done!');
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
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_LK_IMDRF_MAP_FDA_IMDRF_FDA_CODE_ID ON IMDRF_MAP_FDA TGT (IMDRF_CODE, FDA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_LK_IMDRF_MAP_FDA_FDA_CODE_ID ON IMDRF_MAP_FDA TGT (FDA_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_LK_IMDRF_MAP_FDA_NCIT_CODE_ID ON IMDRF_MAP_FDA TGT (NCIT_CODE, ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_ALL_INDEXES', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_LK_IMDRF_MAP_FDA_ENTITY_ID ON IMDRF_MAP_FDA TGT (ENTITY_ID) LOGGING TABLESPACE USERS'
        );
        log_info('DO_ALL_INDEXES', 'Creating Indexes...   ...done!');

      -- Reenable constraints if possible
        enable_constraints;

      -- Analyze
        halo_db_util.analyze_table('EDQM_ADM_LOAD');
        halo_db_util.analyze_table('EDQM_PHF_LOAD');

      -- Reenable Triggers?
        halo_db_util.enable_tbl_triggers('EDQM_ADM_LOAD');
        halo_db_util.enable_tbl_triggers('EDQM_PHF_LOAD');
    end do_all_indexes;

   -- Import from EDQM_ADM_LOAD to MPD_ST_ADMIN_ROUTE table
    function import_admin_route (
        p_tenant_id in number
    ) return varchar2 is
        v_count number;
    begin
        log_debug('IMPORT_ADMIN_ROUTE', 'BEGIN');

      -- ===================== ADMIN ROUTE =====================

        halo_db_util.disable_tbl_triggers('MPD_ST_ADMIN_ROUTE');
        halo_db_util.enable_sequence_cache('SEQ_MPD_ST_ADMIN_ROUTE_PK');

      -- Savepoint in case of problem
        savepoint pre_import_admin_route;

      -- Load EDQM terms which do not exist by code
        log_debug('IMPORT_ADMIN_ROUTE', 'Loading EDQM terms into MPD_ST_ADMIN_ROUTE which do not exist by code...');
        insert into mpd_st_admin_route tgt (
            tgt.mpd_st_admin_route_id,
            tgt.mpd_st_source_id,
            tgt.term_type_id,
            tgt.halo_code,
            tgt.admin_route_name,
            tgt.owner_org_id,
            tgt.comment_admroute,
            tgt.created_date,
            tgt.created_by,
            tgt.sender_local_code,
            tgt.last_modified_date,
            tgt.entity_id
        )
            select /*+ ORDERED FULL(E) */
                halo.seq_mpd_st_admin_route_pk.nextval                                   mpd_st_admin_route_id,
                (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )                                                                        mpd_st_source_id,
                3                                                                        term_type_id,
                'ADM'
                || trim(to_char(halo.seq_mpd_st_admin_route_pk.nextval))                 halo_code,
                e.term                                                                   admin_route_name,
                1                                                                        owner_org_id,
                'Loaded from EDQM on ' || to_char(current_date, 'RRRR/MM/DD HH24:MI:SS') comment_admroute,
                current_timestamp                                                        created_date,
                'MIGRATION'                                                              created_by,
                e.expanded_code                                                          sender_local_code,
                current_timestamp                                                        last_modified_date,
                entity_id                                                                entity_id
            from
                edqm_adm_load e
            where
                upper(domain) like '%HUMAN%'
                and upper(status) = 'CURRENT'
                and not exists (
         -- Does not exists with Source=EDQM, same Code, same entity
                    select
                        1
                    from
                        mpd_st_admin_route lk
                    where
                            lk.mpd_st_source_id = (
                                select
                                    src.mpd_st_source_id
                                from
                                    mpd_st_source src
                                where
                                    src.sender_local_code = 'EDQM'
                            )
                        and lk.sender_local_code = e.expanded_code
                        and lk.replaced_date is null
                        and lk.nullified_date is null
                        and lk.entity_id = e.entity_id
                );

        v_count := sql%rowcount;
        log_info('IMPORT_ADMIN_ROUTE',
                 'Loading EDQM terms into MPD_ST_ADMIN_ROUTE which do not exist by code...   ...inserted '
                 || to_char(v_count)
                 || ' records!');

      -- Mark as nullified terms which no longer exist by code, and therefore need nullifying
        log_debug('IMPORT_ADMIN_ROUTE', 'Nullifying terms (in MPD_ST_ADMIN_ROUTE) which no longer exist (by code)...');
        update mpd_st_admin_route tgt
        set
            tgt.nullified_date = current_timestamp,
            tgt.nullified_by = 'EDQM',
            tgt.last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id = (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.replaced_date is null
            and tgt.nullified_date is null
            and not exists (
         -- Does not exist with Source=EDQM, same Code
                select
                    1
                from
                    edqm_adm_load l
                where
                        tgt.sender_local_code = l.expanded_code
                    and tgt.entity_id = l.entity_id
            );

        v_count := sql%rowcount;
        log_info('IMPORT_ADMIN_ROUTE',
                 'Nullifying terms (in MPD_ST_ADMIN_ROUTE) which no longer exist (by code)...   ...updated '
                 || to_char(v_count)
                 || ' records!');

      -- Mark as replaced terms which exist by code already, but need updating because the new name is different
        log_debug('IMPORT_ADMIN_ROUTE', 'Replacing terms (in MPD_ST_ADMIN_ROUTE) which are superseded...');
        update mpd_st_admin_route tgt
        set
            tgt.replaced_date = current_timestamp,
            tgt.replaced_by = 'EDQM',
            tgt.last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id = (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.replaced_date is null
            and tgt.nullified_date is null
            and exists (
         -- Exists with Source=EDQM, same Code, different Term
                select
                    1
                from
                    edqm_adm_load l
                where
                        tgt.sender_local_code = l.expanded_code
                    and tgt.admin_route_name <> l.term
                    and tgt.entity_id = l.entity_id
            );

        v_count := sql%rowcount;
        log_info('IMPORT_ADMIN_ROUTE',
                 'Replacing terms (in MPD_ST_ADMIN_ROUTE) which are superseded...   ...updated '
                 || to_char(v_count)
                 || ' records!');

      -- Load EDQM terms which exist by code, whose name has changed
        log_debug('IMPORT_ADMIN_ROUTE', 'Loading superseded terms into MPD_ST_ADMIN_ROUTE...');
        insert into mpd_st_admin_route tgt (
            tgt.mpd_st_admin_route_id,
            tgt.mpd_st_source_id,
            tgt.term_type_id,
            tgt.halo_code,
            tgt.admin_route_name,
            tgt.owner_org_id,
            tgt.comment_admroute,
            tgt.created_date,
            tgt.created_by,
            tgt.sender_local_code,
            tgt.last_modified_date,
            tgt.entity_id
        )
            select
                halo.seq_mpd_st_admin_route_pk.nextval                                   mpd_st_admin_route_id,
                (
                    select
                        mpd_st_source_id
                    from
                        mpd_st_source
                    where
                        upper(source_name) like '%EDQM%'
                )                                                                        mpd_st_source_id,
                3                                                                        term_type_id,
                'ADM'
                || trim(to_char(halo.seq_mpd_st_admin_route_pk.nextval))                 halo_code,
                e.term                                                                   admin_route_name,
                1                                                                        owner_org_id,
                'Loaded from EDQM on ' || to_char(current_date, 'RRRR/MM/DD HH24:MI:SS') comment_admroute,
                current_timestamp                                                        created_date,
                'EDQM'                                                                   created_by,
                e.expanded_code                                                          sender_local_code,
                current_timestamp                                                        last_modified_date,
                entity_id                                                                entity_id
            from
                edqm_adm_load e
            where
                upper(domain) like '%HUMAN%'
                and upper(status) = 'CURRENT'
                and exists (
         -- Exists with Source=EDQM, same Code, different Term
                    select
                        1
                    from
                        mpd_st_admin_route lk
                    where
                            lk.mpd_st_source_id = (
                                select
                                    src.mpd_st_source_id
                                from
                                    mpd_st_source src
                                where
                                    src.sender_local_code = 'EDQM'
                            )
                        and lk.sender_local_code = e.expanded_code
                        and lk.admin_route_name <> e.term
                        and lk.replaced_date is not null   -- Marked as replaced in prior step
                        and lk.nullified_date is null
                        and lk.entity_id = e.entity_id
                );

        v_count := sql%rowcount;
        log_info('IMPORT_ADMIN_ROUTE',
                 'Loading superseded terms into MPD_ST_ADMIN_ROUTE...   ...inserted '
                 || to_char(v_count)
                 || ' records!');

      -- Set Standard Term parent
        log_debug('IMPORT_ADMIN_ROUTE', 'Setting EDQM-Parent reference on other terms in MPD_ST_ADMIN_ROUTE...');
        update mpd_st_admin_route tgt
        set
            tgt.parent_st_admin_route_id = (
                select
                    mpd_st_admin_route_id
                from
                    mpd_st_admin_route lk
                where
                        lk.mpd_st_source_id = (
                            select
                                src.mpd_st_source_id
                            from
                                mpd_st_source src
                            where
                                src.sender_local_code = 'EDQM'
                        )
                    and upper(lk.admin_route_name) = upper(tgt.admin_route_name)
                    and nvl(lk.term_type_id, 3) = 3
                    and lk.replaced_date is null
                    and lk.nullified_date is null
                    and lk.entity_id = tgt.entity_id
            ),
            last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id <> (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.term_type_id = 3
            and tgt.parent_st_admin_route_id is null
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        v_count := sql%rowcount;
        log_info('IMPORT_ADMIN_ROUTE',
                 'Setting EDQM-Parent reference on other terms in MPD_ST_ADMIN_ROUTE...   ...updated '
                 || to_char(v_count)
                 || ' records!');
        halo_db_util.enable_tbl_triggers('MPD_ST_ADMIN_ROUTE');
        halo_db_util.disable_sequence_cache('SEQ_MPD_ST_ADMIN_ROUTE_PK');
        halo_db_util.analyze_table('MPD_ST_ADMIN_ROUTE');

      -- All done OK!
        commit;
        return 'Success!';
        log_debug('IMPORT_ADMIN_ROUTE', 'END');
    exception
        when others then
         -- Log Error
            rollback to import_admin_route;
            log_error('IMPORT_ADMIN_ROUTE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_admin_route;

   -- Import from EDQM_ADM_LOAD to MPD_ST_ADMIN_ROUTE table
    function import_pharm_form (
        p_tenant_id in number
    ) return varchar2 is
        v_count number;
    begin
        log_debug('IMPORT_PHARM_FORM', 'BEGIN');

      -- ===================== PHARM FORM =====================

        halo_db_util.enable_sequence_cache('SEQ_MPD_ST_PHARM_FORM_PK');
        halo_db_util.disable_tbl_triggers('MPD_ST_PHARM_FORM');

      -- Savepoint in case of problem
        savepoint pre_import_pharm_form;

      -- Load EDQM terms which do not exist by code
        log_debug('IMPORT_PHARM_FORM', 'Loading EDQM terms into MPD_ST_PHARM_FORM which do not exist by code...');
        insert into mpd_st_pharm_form tgt (
            tgt.mpd_st_pharm_form_id,
            tgt.mpd_st_source_id,
            tgt.term_type_id,
            tgt.halo_code,
            tgt.pharm_form_name,
            tgt.owner_org_id,
            tgt.comment_pharmform,
            tgt.created_date,
            tgt.created_by,
            tgt.sender_local_code,
            tgt.last_modified_date,
            tgt.entity_id
        )
            select /*+ ORDERED FULL(E) */
                halo.seq_mpd_st_pharm_form_pk.nextval                                    mpd_st_pharm_form_id,
                (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )                                                                        mpd_st_source_id,
                3                                                                        term_type_id,
                'PHF'
                || trim(to_char(halo.seq_mpd_st_pharm_form_pk.nextval))                  halo_code,
                e.term                                                                   pharm_form_name,
                1                                                                        owner_org_id,
                'Loaded from EDQM on ' || to_char(current_date, 'RRRR/MM/DD HH24:MI:SS') comment_admroute,
                current_timestamp                                                        created_date,
                'MIGRATION'                                                              created_by,
                e.expanded_code                                                          sender_local_code,
                current_timestamp                                                        last_modified_date,
                entity_id                                                                entity_id
            from
                edqm_phf_load e
            where
                upper(domain) like '%HUMAN%'
                and upper(status) = 'CURRENT'
                and not exists (
         -- Does not exists with Source=EDQM, same Code
                    select
                        1
                    from
                        mpd_st_pharm_form lk
                    where
                            lk.mpd_st_source_id = (
                                select
                                    src.mpd_st_source_id
                                from
                                    mpd_st_source src
                                where
                                    src.sender_local_code = 'EDQM'
                            )
                        and lk.sender_local_code = e.expanded_code
                        and lk.replaced_date is null
                        and lk.nullified_date is null
                        and lk.entity_id = e.entity_id
                );

        v_count := sql%rowcount;
        log_info('IMPORT_PHARM_FORM',
                 'Loading EDQM terms into MPD_ST_PHARM_FORM which do not exist by code...   ...inserted '
                 || to_char(v_count)
                 || ' records!');

      -- Mark as nullified terms which no longer exist by code, and therefore need nullifying
        log_debug('IMPORT_PHARM_FORM', 'Nullifying terms (in MPD_ST_PHARM_FORM) which no longer exist (by code)...');
        update mpd_st_pharm_form tgt
        set
            tgt.nullified_date = current_timestamp,
            tgt.nullified_by = 'EDQM',
            tgt.last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id = (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.replaced_date is null
            and tgt.nullified_date is null
            and not exists (
         -- Does not exist with Source=EDQM, same Code
                select
                    1
                from
                    edqm_phf_load l
                where
                        tgt.sender_local_code = l.expanded_code
                    and tgt.entity_id = l.entity_id
            );

        v_count := sql%rowcount;
        log_info('IMPORT_PHARM_FORM',
                 'Nullifying terms (in MPD_ST_PHARM_FORM) which no longer exist (by code)...   ...updated '
                 || to_char(v_count)
                 || ' records!');

      -- Mark as replaced terms which exist by code already, but need updating because the new name is different
        log_debug('IMPORT_PHARM_FORM', 'Replacing terms (in MPD_ST_PHARM_FORM) which are superseded...');
        update mpd_st_pharm_form tgt
        set
            tgt.replaced_date = current_timestamp,
            tgt.replaced_by = 'EDQM',
            tgt.last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id = (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.replaced_date is null
            and tgt.nullified_date is null
            and exists (
         -- Exists with Source=EDQM, same Code, different Term
                select
                    1
                from
                    edqm_phf_load l
                where
                        tgt.sender_local_code = l.expanded_code
                    and tgt.pharm_form_name <> l.term
                    and tgt.entity_id = l.entity_id
            );

        v_count := sql%rowcount;
        log_info('IMPORT_PHARM_FORM',
                 'Replacing terms (in MPD_ST_PHARM_FORM) which are superseded...   ...updated '
                 || to_char(v_count)
                 || ' records!');

      -- Load EDQM terms which exist by code, whose name has changed
        log_debug('IMPORT_PHARM_FORM', 'Loading superseded terms into MPD_ST_PHARM_FORM...');
        insert into mpd_st_pharm_form tgt (
            tgt.mpd_st_pharm_form_id,
            tgt.mpd_st_source_id,
            tgt.term_type_id,
            tgt.halo_code,
            tgt.pharm_form_name,
            tgt.owner_org_id,
            tgt.comment_pharmform,
            tgt.created_date,
            tgt.created_by,
            tgt.sender_local_code,
            tgt.last_modified_date,
            tgt.entity_id
        )
            select
                halo.seq_mpd_st_pharm_form_pk.nextval                                    mpd_st_pharm_form_id,
                (
                    select
                        mpd_st_source_id
                    from
                        mpd_st_source
                    where
                        upper(source_name) like '%EDQM%'
                )                                                                        mpd_st_source_id,
                3                                                                        term_type_id,
                'PHF'
                || trim(to_char(halo.seq_mpd_st_pharm_form_pk.nextval))                  halo_code,
                e.term                                                                   pharm_form_name,
                1                                                                        owner_org_id,
                'Loaded from EDQM on ' || to_char(current_date, 'RRRR/MM/DD HH24:MI:SS') comment_admroute,
                current_timestamp                                                        created_date,
                'EDQM'                                                                   created_by,
                e.expanded_code                                                          sender_local_code,
                current_timestamp                                                        last_modified_date,
                entity_id                                                                entity_id
            from
                edqm_phf_load e
            where
                upper(domain) like '%HUMAN%'
                and upper(status) = 'CURRENT'
                and exists (
         -- Exists with Source=EDQM, same Code, different Term
                    select
                        1
                    from
                        mpd_st_pharm_form lk
                    where
                            lk.mpd_st_source_id = (
                                select
                                    src.mpd_st_source_id
                                from
                                    mpd_st_source src
                                where
                                    src.sender_local_code = 'EDQM'
                            )
                        and lk.sender_local_code = e.expanded_code
                        and lk.pharm_form_name <> e.term
                        and lk.replaced_date is not null   -- Marked as replaced in prior step
                        and lk.nullified_date is null
                        and lk.entity_id = e.entity_id
                );

        v_count := sql%rowcount;
        log_info('IMPORT_PHARM_FORM',
                 'Loading superseded terms into MPD_ST_PHARM_FORM...   ...inserted '
                 || to_char(v_count)
                 || ' records!');

      -- Set Standard Term parent
        log_debug('IMPORT_PHARM_FORM', 'Setting EDQM-Parent reference on other terms in MPD_ST_PHARM_FORM...');
        update mpd_st_pharm_form tgt
        set
            tgt.parent_st_pharm_form_id = (
                select
                    mpd_st_pharm_form_id
                from
                    mpd_st_pharm_form lk
                where
                        lk.mpd_st_source_id = (
                            select
                                src.mpd_st_source_id
                            from
                                mpd_st_source src
                            where
                                src.sender_local_code = 'EDQM'
                        )
                    and upper(lk.pharm_form_name) = upper(tgt.pharm_form_name)
                    and nvl(lk.term_type_id, 3) = 3
                    and lk.replaced_date is null
                    and lk.nullified_date is null
                    and lk.entity_id = tgt.entity_id
            ),
            last_modified_date = current_timestamp
        where
                tgt.mpd_st_source_id <> (
                    select
                        src.mpd_st_source_id
                    from
                        mpd_st_source src
                    where
                        src.sender_local_code = 'EDQM'
                )
            and tgt.term_type_id = 3
            and tgt.parent_st_pharm_form_id is null
            and tgt.replaced_date is null
            and tgt.nullified_date is null;

        v_count := sql%rowcount;
        log_info('IMPORT_PHARM_FORM',
                 'Setting EDQM-Parent reference on other terms in MPD_ST_PHARM_FORM...   ...updated '
                 || to_char(v_count)
                 || ' records!');
        halo_db_util.enable_tbl_triggers('MPD_ST_PHARM_FORM');
        halo_db_util.disable_sequence_cache('SEQ_MPD_ST_PHARM_FORM_PK');
        halo_db_util.analyze_table('MPD_ST_PHARM_FORM');

      -- All done OK!
        commit;
        return 'Success!';
        log_debug('IMPORT_PHARM_FORM', 'END');
    exception
        when others then
         -- Log Error
            rollback to import_pharm_form;
            log_error('IMPORT_PHARM_FORM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_pharm_form;

   -- *************************************************** DELETE_LOADED ***************************************************

    procedure delete_loaded_from_edqm_terms (
        p_start_time in timestamp
    ) is
        v_rows_affected number;
    begin
        log_debug('DELETE_LOADED_FROM_EDQM_TERMS', 'BEGIN');

      -- Delete loaded records
        log_debug('DELETE_LOADED_FROM_EDQM_TERMS', 'Deleting terms from EDQM_ADM_LOAD which have been loaded into MPD_ST_ADMIN_ROUTE...'
        );
        delete from edqm_adm_load l
        where
            exists (
                select
                    1
                from
                    mpd_st_admin_route t
                where
                        t.sender_local_code = l.expanded_code
                    and t.entity_id = l.entity_id
                    and t.nullified_date is null
                    and t.last_modified_date >= p_start_time
            );

        v_rows_affected := sql%rowcount;
        log_info('DELETE_LOADED_FROM_EDQM_TERMS',
                 'Deleting terms from EDQM_ADM_LOAD which have been loaded into MPD_ST_ADMIN_ROUTE...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from EDQM_LOAD.');

      -- Done!
        commit;
        log_debug('DELETE_LOADED_FROM_EDQM_TERMS', 'END');
    exception
        when others then
         -- Log Error
            log_error('DELETE_LOADED_FROM_EDQM_TERMS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end delete_loaded_from_edqm_terms;

    procedure do_all is
        v_result varchar2(2000 char);
    begin
        log_debug('DO_ALL', 'BEGIN');
        halo_db_util.force_parallel;
        clean_load;

      -- Add Source for EDQM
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
            last_modified_date,
            entity_id
        )
            select
                halo.seq_mpd_st_source_pk.nextval                                         mpd_st_source_id,
                'European Directorate for the Quality of Medicines and healthcare (EDQM)' source_name,
                'SRC' || halo.seq_mpd_st_source_pk.nextval                                halo_code,
                1                                                                         owner_org_id,
                'European Directorate for the Quality of Medicines and healthcare (EDQM)' comment_source,
                current_timestamp                                                         created_date,
                'MIGRATION'                                                               created_by,
                0                                                                         deprecated_flag,
                'EDQM'                                                                    sender_local_code,
                current_timestamp                                                         last_modified_date,
                prohalo_root.k_root_entity_id                                             entity_id
            from
                dual
            where
                not exists (
                    select
                        1
                    from
                        mpd_st_source src
                    where
                            src.sender_local_code = 'EDQM'
                        and src.entity_id = prohalo_root.k_root_entity_id
                );

        commit;

      -- Import from EDQM_*_LOAD to MPD_ST_* tables
        v_result := import_admin_route(p_tenant_id => prohalo_root.k_root_entity_id);
        v_result := v_result
                    || import_pharm_form(p_tenant_id => prohalo_root.k_root_entity_id);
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

   -- *************************************************** IMPORT FROM JSON TO LOAD TABLE ***************************************************

   -- Load EDQM Terms JSON into EDQM_ADM_LOAD
    function load_admin_route (
        p_edqm_json in clob,
        p_tenant_id in number
    ) return varchar2 is
        v_rows_affected number := 0;
        v_result        varchar2(2000 char);
    begin
        log_debug('LOAD_ADMIN_ROUTE', 'BEGIN');

      -- Roll back to here in case of an error
        savepoint sp_load_adm;

      -- Delete any records in the load table (for this Tenant)
        log_debug('LOAD_ADMIN_ROUTE', 'Clearing EDQM_ADM_LOAD...');
        delete from edqm_adm_load tgt
        where
            tgt.entity_id = p_tenant_id;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_ADMIN_ROUTE',
                 'Clearing EDQM_ADM_LOAD...   ...Deleted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows from EDQM_ADM_LOAD (may be rolled back if load fails).');

      -- Copy from JSON to Load table
        log_debug('LOAD_ADMIN_ROUTE', 'Parsing EDQM Terms JSON from JSON into EDQM_ADM_LOAD...');
        insert into edqm_adm_load tgt (
            tgt.expanded_code,
            tgt.status,
            tgt.term,
            tgt.domain,
            tgt.entity_id
        )
            select distinct
                src.term_code   as expanded_code,
                src.term_status as status,
                src.term_name   as term,
                src.term_domain as domain,
                p_tenant_id     as entity_id
            from
                (
                    select
                        trim(j.term_code)   as term_code,
                        trim(j.term_status) as term_status,
                        trim(j.term_name)   as term_name,
                        trim(j.term_domain) as term_domain
                    from
                            json_table ( p_edqm_json, '$.content[*]' null on error
                                columns (
                                    seq_num1 for ordinality,
                                    term_code varchar2 path '$.code',
                                    term_status varchar2 path '$.status',
                                    term_name varchar2 path '$.english',
                                    term_domain varchar2 path '$.domain'
                                )
                            )
                        j
                ) src
            where
                src.term_code is not null;

        v_rows_affected := sql%rowcount;
        log_info('LOAD_ADMIN_ROUTE',
                 'Parsing EDQM Terms JSON from JSON into EDQM_ADM_LOAD...   ...Inserted '
                 || halo_db_util.format_number(v_rows_affected)
                 || ' rows into EDQM_ADM_LOAD (may be rolled back if load fails).');

      -- Return positive Ack!
        v_result := 'Successfully imported '
                    || halo_db_util.format_number(v_rows_affected)
                    || ' rows, into EDQM_ADM_LOAD.';
        log_info('LOAD_ADMIN_ROUTE', v_result);
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            rollback to sp_load_adm;
            log_error('LOAD_ADMIN_ROUTE', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end load_admin_route;

   -- *************************************************** REST API ENTRY POINTS ***************************************************

   -- API entry point
   -- Depends on IMPORT_ADM + LOAD_EDQM_TERMS
    function api_import_adm (
        p_edqm_json in clob
    ) return clob is

        v_start_time    timestamp := current_timestamp;
        v_tenant_id     number;
        v_result_import varchar2(2000 char);
        v_result        varchar2(2000 char);
    begin
        log_debug('API_IMPORT_ADM', 'BEGIN');

      -- Get the Tenant from the API Call
        v_tenant_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            prohalo_root.k_default_entity_id
        );

      -- Load from JSON
        log_debug('API_IMPORT_ADM', 'Loading from JSON...');
        v_result := load_admin_route(
            p_edqm_json => p_edqm_json,
            p_tenant_id => v_tenant_id
        );
        log_info('API_IMPORT_ADM', 'Loading from JSON...   ...done!');

      -- Import JSON
        log_debug('API_IMPORT_ADM', 'Importing...');
        v_result_import := v_result_import
                           || '  '
                           || import_admin_route(v_tenant_id);
        log_info('API_IMPORT_ADM', 'Importing...   ...done!');

      -- Update dictionary version
        global_root_config.set_value(
            p_parameter   => 'Dictionaries',
            p_key         => 'EDQM version',
            p_value       => 'Loaded ' || to_char(current_timestamp, 'RRRR-MM-DD'),
            p_description => 'Current version of EDQM',
            p_visible     => 1,
            p_entity_id   => v_tenant_id
        );

      -- Delete from load table
        log_debug('API_IMPORT_ADM', 'Cleaning load table...');
        delete_loaded_from_edqm_terms(v_start_time);
        log_info('API_IMPORT_ADM', 'Cleaning load table...   ...done!');

      -- Build Acknowledgement message
        commit;
        v_result := 'Success.  ' || v_result_import;
        log_info('API_IMPORT_ADM', v_result);
        log_debug('API_IMPORT_ADM', 'END');

      -- Return CLOB for API
        return v_result;
    exception
        when others then
         -- Log Error
            v_result := sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            log_error('API_IMPORT_ADM', 'Unhandled exception: ' || v_result);

         -- Raise the exception to make the caller aware
            raise;
    end api_import_adm;

end edqm_load_root;
/

