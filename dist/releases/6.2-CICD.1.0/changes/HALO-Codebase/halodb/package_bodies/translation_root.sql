-- liquibase formatted sql
-- changeset HALODB:1764246780044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\translation_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/translation_root.sql:null:f33d25a798818688fe5fe16f4a7e97957bc15321:create

create or replace package body halodb.translation_root is
/******************************************************************************
   NAME:       TRANSLATION_ROOT
   PURPOSE:    Wrapper for caching translations
               Back end version which generates translations from WHODD + MedDRA.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.1        2025/08/13  lomaxd     2. Added/cleaned indexes to be created.
   1.0        2024/10/25  lomaxd     1. Created this package
******************************************************************************/

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    exception
        when others then
         -- Workaround for persistent error ORA-06508: PL/SQL: could not find program unit being called, when logging called
            if sqlcode = -6508 then
            -- Retry once
                begin
                    halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                             p_text);
                exception
                    when others then
                        null;
                end;

            end if;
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

    procedure log_info_warn (
        p_procname  in varchar2,
        p_logtext   varchar2,
        p_condition in boolean
    ) is
    begin
        if p_condition then
            write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
        else
            write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
        end if;
    end log_info_warn;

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
    end recompile_me;

    procedure dedup is
        v_count number;
    begin
        log_debug('DEDUP', 'Creating temporary index...');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DEDUP', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_TRANSLATIONS_TMP ON TRANSLATIONS (SOURCE_LANG, SOURCE_PHRASE, TARGET_LANG) LOGGING TABLESPACE USERS;'
        );
        log_info('DEDUP', 'Creating temporary index...   ...done!');
        log_debug('DEDUP', 'Deleting duplicate records...');
        delete from translations tgt
        where
            exists (
                select
                    1
                from
                    (
                        select
                            src.rowid rid,
                            row_number()
                            over(partition by src.source_phrase, src.source_lang, src.target_lang
                                 order by
                                     src.rowid
                            )         rn
                        from
                            translations src
                        where
                            exists (
                                select
                                    1
                                from
                                    translations t
                                where
                                        t.source_phrase = src.source_phrase
                                    and t.source_lang = src.source_lang
                                    and t.target_lang = src.target_lang
                                group by
                                    source_phrase,
                                    source_lang,
                                    target_lang
                                having
                                    count(1) > 1
                            )
                    ) t2
                where
                        t2.rid = tgt.rowid
                    and t2.rn > 1
            );

        v_count := sql%rowcount;
        commit;
        log_info('DEDUP',
                 'Deleting duplicate records...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
        log_debug('DEDUP', 'Dropping temporary index...');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'DROP INDEX IDX_TRANSLATIONS_TMP;');
        log_info('DEDUP', 'Dropping temporary index...   ...done!');
    end dedup;

    procedure clean is
        v_count number;
    begin
        log_debug('DEDUP', 'Deleting records where SOURCE_PHRASE IS NULL...');
        delete from translations
        where
            source_phrase is null;

        v_count := sql%rowcount;
        commit;
        log_info('DEDUP',
                 'Deleting records where SOURCE_PHRASE IS NULL...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
        log_debug('DEDUP', 'Deleting records where TARGET_PHRASE IS NULL...');
        delete from translations
        where
            target_phrase is null;

        v_count := sql%rowcount;
        commit;
        log_info('DEDUP',
                 'Deleting records where TARGET_PHRASE IS NULL...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
        log_debug('DEDUP', 'Deleting records where SOURCE_PHRASE=TARGET_PHRASE...');
        delete from translations
        where
            source_phrase = target_phrase;

        v_count := sql%rowcount;
        commit;
        log_info('DEDUP',
                 'Deleting records where SOURCE_PHRASE=TARGET_PHRASE...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    end clean;

    procedure do_no_idx is
    begin
        log_debug('DO_NO_IDX', 'BEGIN');

      -- Unlock stats on all IDF Drug tables
        halo_db_util.unlock_stats('TRANSLATIONS');
        halo_db_util.drop_tbl_indexes('TRANSLATIONS');
        log_debug('DO_NO_IDX', 'END');
    end do_no_idx;

    procedure do_idx is
        v_count number;
    begin
        log_debug('DO_IDX', 'BEGIN');

      -- Unlock stats on all IDF Drug tables
        halo_db_util.unlock_stats('TRANSLATIONS');

      -- Classic Indexes
        log_debug('DO_IDX', 'Creating indexes...');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_TRANSLATIONS_ID ON TRANSLATIONS TGT (TRANSLATIONS_ID) LOGGING TABLESPACE USERS;'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_TRANSLATIONS_L_L_LEN_PHRASE ON TRANSLATIONS TGT (SOURCE_LANG, TARGET_LANG, SOURCE_PHRASE_LEN, SOURCE_PHRASE) LOGGING TABLESPACE USERS;'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_TRANSLATIONS_L_L_ESC ON TRANSLATIONS TGT (SOURCE_LANG, TARGET_LANG, SOURCE_PHRASE_ESC) LOGGING TABLESPACE USERS;'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE IDX_TRANSLATIONS_SRC_PHRASE_L_E ON TRANSLATIONS TGT (SOURCE_PHRASE, SOURCE_LANG, ENTITY_ID) LOGGING TABLESPACE USERS;'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE IDX_TRANSLATIONS_TGT_PHRASE_L_E ON TRANSLATIONS TGT (TARGET_PHRASE, TARGET_LANG, ENTITY_ID) LOGGING TABLESPACE USERS;'
        );
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DO_IDX', 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ INDEX IDX_TRANSLATIONS_ID ON TRANSLATIONS TGT (LAST_MODIFIED_DATE) LOGGING TABLESPACE USERS;'
        );
        log_info('DO_IDX', 'Creating indexes...   ...done!');
      
      -- Analyze tables
        halo_db_util.analyze_table('TRANSLATIONS', 100);

      -- Lock stats on all IDF Drug tables
        halo_db_util.lock_stats('TRANSLATIONS');
        log_debug('DO_IDX', 'END');
    end do_idx;

    procedure load_from_staging is
        v_count number;
        v_ts    timestamp := current_timestamp;
    begin
        log_debug('LOAD_FROM_STAGING', 'Loading from TRANSLATIONS_LOAD...');
        merge into translations tgt
        using (
            select distinct
                upper(source_phrase) as source_phrase,
                upper(source_lang)   as source_lang,
                upper(target_phrase) as target_phrase,
                upper(target_lang)   as target_lang,
                upper(origin)        as origin
            from
                translations_load
        ) src on ( ( src.source_phrase = tgt.source_phrase )
                   and ( src.source_lang = tgt.source_lang )
                   and ( src.target_lang = tgt.target_lang ) )
        when not matched then
        insert (
            tgt.source_phrase,
            tgt.source_lang,
            tgt.target_phrase,
            tgt.target_lang,
            tgt.origin,
            tgt.last_modified_date )
        values
            ( src.source_phrase,
              src.source_lang,
              src.target_phrase,
              src.target_lang,
              src.origin,
              v_ts )
        when matched then update
        set tgt.target_phrase = src.target_phrase,
            tgt.origin = src.origin,
            tgt.nullified_date = null,
            tgt.last_modified_date = v_ts;

        v_count := sql%rowcount;
        commit;
        log_info('LOAD_FROM_STAGING',
                 'Loading from TRANSLATIONS_LOAD...   ...merged in '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    end load_from_staging;

    procedure delete_loaded_from_load is
        v_count number;
    begin
        log_debug('DELETE_LOADED_FROM_LOAD', 'Deleting from TRANSLATIONS_LOAD...');
        delete from translations_load tgt
        where
            exists (
                select
                    1
                from
                    translations src
                where
                        src.source_phrase = tgt.source_phrase
                    and src.source_lang = tgt.source_lang
                    and src.target_lang = tgt.target_lang
            );

        v_count := sql%rowcount;
        commit;
        log_info('DELETE_LOADED_FROM_LOAD',
                 'Deleting from TRANSLATIONS_LOAD...   ...deleted '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    end delete_loaded_from_load;

    procedure generate_from_meddra is
        v_count number;
    begin
        log_debug('GENERATE_FROM_MEDDRA', 'BEGIN');
        for c_comb in (
            select
                src.meddra_version,
                upper(src.language_code) as lang_src,
                upper(tgt.language_code) as lang_tgt
            from
                     meddra_release src
                join meddra_release tgt on src.meddra_version = tgt.meddra_version
            where
                upper(src.language_code) <> upper(tgt.language_code)
            group by
                src.meddra_version,
                upper(src.language_code),
                upper(tgt.language_code)
            order by
                src.meddra_version desc,
                upper(src.language_code),
                upper(tgt.language_code)
        ) loop
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '"...');

         -- Generate from MEDDRA_LOW_LEVEL_TERM
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table MEDDRA_LOW_LEVEL_TERM...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.llt_name)           as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.llt_name))      as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'MEDDRA_LLT'                  as origin
                from
                         meddra_low_level_term src
                    join meddra_low_level_term tgt on src.llt_code = tgt.llt_code
                                                      and src.meddra_version = tgt.meddra_version
                where
                        src.meddra_version = c_comb.meddra_version
                    and upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.llt_name) <> upper(tgt.llt_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.llt_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.llt_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table MEDDRA_LOW_LEVEL_TERM...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

         -- Generate from MEDDRA_PREF_TERM
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table MEDDRA_PREF_TERM...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.pt_name)            as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.pt_name))       as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'MEDDRA_PT'                   as origin
                from
                         meddra_pref_term src
                    join meddra_pref_term tgt on src.pt_code = tgt.pt_code
                                                 and src.meddra_version = tgt.meddra_version
                where
                        src.meddra_version = c_comb.meddra_version
                    and upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.pt_name) <> upper(tgt.pt_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.pt_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.pt_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table MEDDRA_PREF_TERM...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

         -- Generate from MEDDRA_HLT_PREF_TERM
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table MEDDRA_HLT_PREF_TERM...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.hlt_name)           as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.hlt_name))      as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'MEDDRA_HLT'                  as origin
                from
                         meddra_hlt_pref_term src
                    join meddra_hlt_pref_term tgt on src.hlt_code = tgt.hlt_code
                                                     and src.meddra_version = tgt.meddra_version
                where
                        src.meddra_version = c_comb.meddra_version
                    and upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.hlt_name) <> upper(tgt.hlt_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.hlt_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.hlt_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table MEDDRA_HLT_PREF_TERM...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

         -- Generate from MEDDRA_HLGT_PREF_TERM
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table MEDDRA_HLGT_PREF_TERM...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.hlgt_name)          as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.hlgt_name))     as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'MEDDRA_HLGT'                 as origin
                from
                         meddra_hlgt_pref_term src
                    join meddra_hlgt_pref_term tgt on src.hlgt_code = tgt.hlgt_code
                                                      and src.meddra_version = tgt.meddra_version
                where
                        src.meddra_version = c_comb.meddra_version
                    and upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.hlgt_name) <> upper(tgt.hlgt_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.hlgt_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.hlgt_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table MEDDRA_HLGT_PREF_TERM...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

         -- Generate from MEDDRA_SOC_TERM
            log_debug('GENERATE_FROM_MEDDRA',
                      'Processing MedDRA Version "'
                      || to_char(c_comb.meddra_version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table MEDDRA_SOC_TERM...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.soc_name)           as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.soc_name))      as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'MEDDRA_SOC'                  as origin
                from
                         meddra_soc_term src
                    join meddra_soc_term tgt on src.soc_code = tgt.soc_code
                                                and src.meddra_version = tgt.meddra_version
                where
                        src.meddra_version = c_comb.meddra_version
                    and upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.soc_name) <> upper(tgt.soc_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.soc_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.soc_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table MEDDRA_SOC_TERM...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

            log_info('GENERATE_FROM_MEDDRA',
                     'Processing MedDRA Version "'
                     || to_char(c_comb.meddra_version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '"...   ...done!');

        end loop;

        log_debug('GENERATE_FROM_MEDDRA', 'END');
    end generate_from_meddra;

    procedure generate_from_whodd is
        v_count number;
    begin
        log_debug('GENERATE_FROM_WHODD', 'BEGIN');
        for c_comb in (
            select
                src.version,
                upper(src.language_code) as lang_src,
                upper(tgt.language_code) as lang_tgt
            from
                     whodd_c_version src
                join whodd_c_version tgt on src.version = tgt.version
            where
                upper(src.language_code) <> upper(tgt.language_code)
            group by
                src.version,
                upper(src.language_code),
                upper(tgt.language_code)
            order by
                src.version desc,
                upper(src.language_code),
                upper(tgt.language_code)
        ) loop
            log_info('GENERATE_FROM_WHODD',
                     'Processing WHODD Version "'
                     || to_char(c_comb.version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '"...');

         -- Generate from WHODD_C_SUBSTANCE
            log_debug('GENERATE_FROM_WHODD',
                      'Processing WHODD Version "'
                      || to_char(c_comb.version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table WHODD_C_SUBSTANCE...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.substance_name)      as source_phrase,
                    min(upper(src.language_code))  as source_lang,
                    min(upper(tgt.substance_name)) as target_phrase,
                    min(upper(tgt.language_code))  as target_lang,
                    'WHODD_SB'                     as origin
                from
                         whodd_c_substance src
                    join whodd_c_substance tgt on src.substance_id = tgt.substance_id
                where
                        upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.substance_name) <> upper(tgt.substance_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.substance_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.substance_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_WHODD',
                     'Processing WHODD Version "'
                     || to_char(c_comb.version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table WHODD_C_SUBSTANCE...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

         -- Generate from WHODD_C_MED_PROD
            log_debug('GENERATE_FROM_WHODD',
                      'Processing WHODD Version "'
                      || to_char(c_comb.version)
                      || '", from Lang "'
                      || c_comb.lang_src
                      || '" to Lang "'
                      || c_comb.lang_tgt
                      || '", from table WHODD_C_MED_PROD...');

            insert /* APPEND */ into translations (
                source_phrase,
                source_lang,
                target_phrase,
                target_lang,
                origin
            )
                select
                    upper(src.drug_name)          as source_phrase,
                    min(upper(src.language_code)) as source_lang,
                    min(upper(tgt.drug_name))     as target_phrase,
                    min(upper(tgt.language_code)) as target_lang,
                    'WHODD_MP'                    as origin
                from
                         whodd_c_med_prod src
                    join whodd_c_med_prod tgt on src.med_prod_id = tgt.med_prod_id
                where
                        upper(src.language_code) = c_comb.lang_src
                    and upper(tgt.language_code) = c_comb.lang_tgt
                    and upper(src.drug_name) <> upper(tgt.drug_name)
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = upper(src.drug_name)
                            and t.source_lang = upper(src.language_code)
                            and t.target_lang = upper(tgt.language_code)
                    )
                group by
                    upper(src.drug_name)
                having
                    count(1) = 1;

            v_count := sql%rowcount;
            commit;
            log_info('GENERATE_FROM_WHODD',
                     'Processing WHODD Version "'
                     || to_char(c_comb.version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '", from table WHODD_C_MED_PROD...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

            log_info('GENERATE_FROM_WHODD',
                     'Processing WHODD Version "'
                     || to_char(c_comb.version)
                     || '", from Lang "'
                     || c_comb.lang_src
                     || '" to Lang "'
                     || c_comb.lang_tgt
                     || '"...   ...done!');

        end loop;

        log_debug('GENERATE_FROM_WHODD', 'END');
    end generate_from_whodd;

    procedure cross_populate is
        v_count number;
    begin
        log_debug('CROSS_POPULATE', 'BEGIN');
        for c_comb in (
            select distinct
                src.source_lang as lang_src,
                src.target_lang as lang_tgt
            from
                translations src
        ) loop
            log_debug('CROSS_POPULATE', 'Processing reverse for source Lang "'
                                        || c_comb.lang_src
                                        || '", target Lang "'
                                        || c_comb.lang_tgt
                                        || '"...');

            insert /*+ APPEND ENABLE_PARALLEL_DML */ into translations tgt (
                tgt.source_phrase,
                tgt.source_lang,
                tgt.target_phrase,
                tgt.target_lang,
                tgt.origin,
                tgt.last_modified_date
            )
                select distinct
                    src.target_phrase        as source_phrase,
                    src.target_lang          as source_lang,
                    src.source_phrase        as target_phrase,
                    src.source_lang          as target_lang,
                    'REVERSE ' || src.origin as origin,
                    src.last_modified_date   as last_modified_date
                from
                    translations src
                where
                        src.source_lang = c_comb.lang_src
                    and src.target_lang = c_comb.lang_tgt
                    and src.nullified_date is null
                    and src.origin not like 'REVERSE %'
                    and src.origin not like 'MEDDRA%'
                    and src.origin not like 'WHODD%'
                    and src.source_phrase not like '% %'
                    and src.target_phrase not like '% %'
                    and src.source_phrase <> src.target_phrase
                    and not exists (
                        select
                            1
                        from
                            translations t
                        where
                                t.source_phrase = src.target_phrase
                            and t.source_lang = src.target_lang
                            and t.target_phrase = src.source_phrase
                            and t.target_lang = src.source_lang
                    );

            v_count := sql%rowcount;
            commit;
            log_info('CROSS_POPULATE',
                     'Processing reverse for source Lang "'
                     || c_comb.lang_src
                     || '", target Lang "'
                     || c_comb.lang_tgt
                     || '"...   ...appended '
                     || halo_db_util.format_number(v_count)
                     || ' records!');

        end loop;

    end cross_populate;

    procedure adhoc is
        v_count number;
        v_ts    timestamp := current_timestamp;
    begin
/*
      -- Generate from MEDDRA_LOW_LEVEL_TERM
      LOG_DEBUG ('ADHOC', 'Processing table MEDDRA_LOW_LEVEL_TERM...');
      UPDATE TRANSLATIONS TGT SET
         TGT.ORIGIN = 'MEDDRA_LLT',
         TGT.LAST_MODIFIED_DATE = v_ts
      WHERE EXISTS
      (
         SELECT 1
         FROM   MEDDRA_LOW_LEVEL_TERM SRC1
         JOIN   MEDDRA_LOW_LEVEL_TERM SRC2 ON SRC1.LLT_CODE = SRC2.LLT_CODE AND SRC1.MEDDRA_VERSION = SRC2.MEDDRA_VERSION
         WHERE  UPPER(SRC1.LANGUAGE_CODE) = TGT.SOURCE_LANG
         AND    UPPER(SRC1.LLT_NAME)      = TGT.SOURCE_PHRASE
         AND    UPPER(SRC2.LANGUAGE_CODE) = TGT.TARGET_LANG
         AND    UPPER(SRC2.LLT_NAME)      = TGT.TARGET_PHRASE
      );
      v_count := SQL%ROWCOUNT;
      COMMIT;
      LOG_INFO ('ADHOC', 'Processing table MEDDRA_LOW_LEVEL_TERM...   ...updated ' || HALO_DB_UTIL.FORMAT_NUMBER (v_count) || ' records!');

      -- Generate from MEDDRA_PREF_TERM
      LOG_DEBUG ('ADHOC', 'Processing table MEDDRA_PREF_TERM...');
      UPDATE TRANSLATIONS TGT SET
         TGT.ORIGIN = 'MEDDRA_PT',
         TGT.LAST_MODIFIED_DATE = v_ts
      WHERE EXISTS
      (
         SELECT 1
         FROM   MEDDRA_PREF_TERM SRC1
         JOIN   MEDDRA_PREF_TERM SRC2 ON SRC1.PT_CODE = SRC2.PT_CODE AND SRC1.MEDDRA_VERSION = SRC2.MEDDRA_VERSION
         WHERE  UPPER(SRC1.LANGUAGE_CODE) = TGT.SOURCE_LANG
         AND    UPPER(SRC1.PT_NAME)       = TGT.SOURCE_PHRASE
         AND    UPPER(SRC2.LANGUAGE_CODE) = TGT.TARGET_LANG
         AND    UPPER(SRC2.PT_NAME)       = TGT.TARGET_PHRASE
      );
      v_count := SQL%ROWCOUNT;
      COMMIT;
      LOG_INFO ('ADHOC', 'Processing table MEDDRA_PREF_TERM...   ...appended ' || HALO_DB_UTIL.FORMAT_NUMBER (v_count) || ' records!');

      -- Generate from MEDDRA_HLT_PREF_TERM
      LOG_DEBUG ('ADHOC', 'Processing table MEDDRA_HLT_PREF_TERM...');
      UPDATE TRANSLATIONS TGT SET
         TGT.ORIGIN = 'MEDDRA_HLT',
         TGT.LAST_MODIFIED_DATE = v_ts
      WHERE EXISTS
      (
         SELECT 1
         FROM   MEDDRA_HLT_PREF_TERM SRC1
         JOIN   MEDDRA_HLT_PREF_TERM SRC2 ON SRC1.HLT_CODE = SRC2.HLT_CODE AND SRC1.MEDDRA_VERSION = SRC2.MEDDRA_VERSION
         WHERE  UPPER(SRC1.LANGUAGE_CODE) = TGT.SOURCE_LANG
         AND    UPPER(SRC1.HLT_NAME)      = TGT.SOURCE_PHRASE
         AND    UPPER(SRC2.LANGUAGE_CODE) = TGT.TARGET_LANG
         AND    UPPER(SRC2.HLT_NAME)      = TGT.TARGET_PHRASE
      );
      v_count := SQL%ROWCOUNT;
      COMMIT;
      LOG_INFO ('ADHOC', 'Processing table MEDDRA_HLT_PREF_TERM...   ...appended ' || HALO_DB_UTIL.FORMAT_NUMBER (v_count) || ' records!');

      -- Generate from MEDDRA_HLGT_PREF_TERM
      LOG_DEBUG ('ADHOC', 'Processing table MEDDRA_HLGT_PREF_TERM...');
      UPDATE TRANSLATIONS TGT SET
         TGT.ORIGIN = 'MEDDRA_HLGT',
         TGT.LAST_MODIFIED_DATE = v_ts
      WHERE EXISTS
      (
         SELECT 1
         FROM   MEDDRA_HLGT_PREF_TERM SRC1
         JOIN   MEDDRA_HLGT_PREF_TERM SRC2 ON SRC1.HLGT_CODE = SRC2.HLGT_CODE AND SRC1.MEDDRA_VERSION = SRC2.MEDDRA_VERSION
         WHERE  UPPER(SRC1.LANGUAGE_CODE) = TGT.SOURCE_LANG
         AND    UPPER(SRC1.HLGT_NAME)     = TGT.SOURCE_PHRASE
         AND    UPPER(SRC2.LANGUAGE_CODE) = TGT.TARGET_LANG
         AND    UPPER(SRC2.HLGT_NAME)     = TGT.TARGET_PHRASE
      );
      v_count := SQL%ROWCOUNT;
      COMMIT;
      LOG_INFO ('ADHOC', 'Processing table MEDDRA_HLGT_PREF_TERM...   ...appended ' || HALO_DB_UTIL.FORMAT_NUMBER (v_count) || ' records!');

      -- Generate from MEDDRA_SOC_TERM
      LOG_DEBUG ('ADHOC', 'Processing table MEDDRA_SOC_TERM...');
      UPDATE TRANSLATIONS TGT SET
         TGT.ORIGIN = 'MEDDRA_SOC',
         TGT.LAST_MODIFIED_DATE = v_ts
      WHERE EXISTS
      (
         SELECT 1
         FROM   MEDDRA_SOC_TERM SRC1
         JOIN   MEDDRA_SOC_TERM SRC2 ON SRC1.SOC_CODE = SRC2.SOC_CODE AND SRC1.MEDDRA_VERSION = SRC2.MEDDRA_VERSION
         WHERE  UPPER(SRC1.LANGUAGE_CODE) = TGT.SOURCE_LANG
         AND    UPPER(SRC1.SOC_NAME)      = TGT.SOURCE_PHRASE
         AND    UPPER(SRC2.LANGUAGE_CODE) = TGT.TARGET_LANG
         AND    UPPER(SRC2.SOC_NAME)      = TGT.TARGET_PHRASE
      );
      v_count := SQL%ROWCOUNT;
      COMMIT;
      LOG_INFO ('ADHOC', 'Processing table MEDDRA_SOC_TERM...   ...appended ' || HALO_DB_UTIL.FORMAT_NUMBER (v_count) || ' records!');
*/

      -- Generate from WHODD_C_SUBSTANCE
        log_debug('ADHOC', 'Processing table WHODD_C_SUBSTANCE...');
        update translations tgt
        set
            tgt.origin = 'WHODD_SB',
            tgt.last_modified_date = v_ts
        where
            exists (
                select
                    1
                from
                         whodd_c_substance src1
                    join whodd_c_substance src2 on src1.substance_id = src2.substance_id
                where
                        upper(src1.language_code) = tgt.source_lang
                    and upper(src1.substance_name) = tgt.source_phrase
                    and upper(src2.language_code) = tgt.target_lang
                    and upper(src2.substance_name) = tgt.target_phrase
            );

        v_count := sql%rowcount;
        commit;
        log_info('ADHOC',
                 'Processing table WHODD_C_SUBSTANCE...   ...appended '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- Generate from WHODD_C_MED_PROD
        log_debug('ADHOC', 'Processing table WHODD_C_MED_PROD...');
        update translations tgt
        set
            tgt.origin = 'WHODD_MP',
            tgt.last_modified_date = v_ts
        where
            exists (
                select
                    1
                from
                         whodd_c_med_prod src1
                    join whodd_c_med_prod src2 on src1.med_prod_id = src2.med_prod_id
                where
                        upper(src1.language_code) = tgt.source_lang
                    and upper(src1.drug_name) = tgt.source_phrase
                    and upper(src2.language_code) = tgt.target_lang
                    and upper(src2.drug_name) = tgt.target_phrase
            );

        v_count := sql%rowcount;
        commit;
        log_info('ADHOC',
                 'Processing table WHODD_C_MED_PROD...   ...appended '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    end adhoc;

    procedure populate_derived_fields is
        v_count number;
    begin
      -- Generate escaped version of source phrase
        log_debug('DO_IDX', 'Adding escaped version of source phrase...');
        update translations tgt
        set
            tgt.source_phrase_esc = halo_db_util.escape_regex_chars(p_expression => tgt.source_phrase)
        where
            tgt.source_phrase_esc is null
            and tgt.source_phrase is not null;

        v_count := sql%rowcount;
        commit;
        log_info('DO_IDX',
                 'Adding escaped version of source phrase...   ...updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');

      -- Generate length of source phrase
        log_debug('DO_IDX', 'Adding length of source phrase...');
        update translations tgt
        set
            tgt.source_phrase_len = length(tgt.source_phrase)
        where
            tgt.source_phrase_len is null
            and tgt.source_phrase is not null;

        v_count := sql%rowcount;
        commit;
        log_info('DO_IDX',
                 'Adding length of source phrase...   ...updated '
                 || halo_db_util.format_number(v_count)
                 || ' records!');
    end populate_derived_fields;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        log_debug('DO_ALL_BACKGROUND', 'BEGIN');
        job_schedule;
        start_scheduled_job;
        log_debug('DO_ALL_BACKGROUND', 'END');
    end do_all_background;

    procedure do_all is
    begin
        halo_db_util.force_parallel;
        do_no_idx;
        generate_from_meddra;
        generate_from_whodd;
        load_from_staging;
        cross_populate;
        dedup;
        clean;
      --ADHOC;
        populate_derived_fields;
        do_idx;
        delete_loaded_from_load;
    end do_all;

end translation_root;
/

