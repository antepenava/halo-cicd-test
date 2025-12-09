-- liquibase formatted sql
-- changeset HALODB:1764246615002 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\ddl_util.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/ddl_util.sql:null:4394c10e2039f73dfbafae78bccf65f549eb090d:create

create or replace package body halodb.ddl_util as
/******************************************************************************
   NAME:       DDL_UTIL OLTP branch (minor deviation as needed)
   PURPOSE:    Helps track tables, sequences, constraints, indexes.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   3.2   2025/04/08  lomaxd   24. Moved UPDATE_TABLE from HALO_DB_LOGGER to here (UPDATE_LOG_TBL_METADATA) to eliminate dependency on this package.
   3.15  2025/03/06  lomaxd   23. Renamed NAME_MART to TABLE_NAME_MART.  Formatting.
   3.1   2025/01/09  lomaxd   22. Added Virtual Column and Column Data Default detection.
   3.0   2025/01/07  lomaxd   21. Added GENERATE_ETL_DELETE_LOG_INSERTS.
   2.9   2024/12/19  lomaxd   20. Moved GET_DATA_DEFAULT to HALO_DB_UTIL.
   2.8   2024/12/09  lomaxd   19. Key detection overhaul.   
   2.7   2024/12/08  lomaxd   18. Added delete log trigger generation.   
   2.6   2024/12/05  lomaxd   17. Separated out detection of PK columns to DETECT_PKS.
   2.5   2024/10/22  lomaxd   16. Added GENERATE_RECORD_INSERT.
   2.4   2024/09/24  lomaxd   15. Added Generate and compile ETL views.
   2.3   2024/09/19  lomaxd   14. Added GENERATE_ETL_VIEW + GENERATE_ETL_VIEWS.
   2.2   2024/08/21  lomaxd   13. Updated to be shared with Mart.
   2.1   2024/09/04  lomaxd   12. Gather list of pages (New DETECT_PAGES).
   2.0   2024/07/03  lomaxd   11. Added view generation.
   1.9   2024/04/29  lomaxd   10. Improvements to deduplication and detection of Triggers.
   1.8   2024/02/20  lomaxd   9. Fix bug - exclude Views from ALL_TABLES queries.
   1.7   2023/12/21  lomaxd   9. HLP-7540: Use HALO_MAIL in HALODB schema.
   1.6   2023/11/23  lomaxd   8. Exclude more tables from fragmentation list.  Added system configuration list.  Added Halo Context + calling Schema.
   1.51  2023/11/22  lomaxd   7. Added DETECT_PAGES + DETECT_AUDIT_TRIGGERS.
   1.5   2023/10/03  lomaxd   6. ProHalo version.
   1.4   2023/09/13  lomaxd   5. Added Report for BROKEN Scheduled Jobs.
   1.3   2023/08/11  lomaxd   4. Added MOVE_INDEXES_SCHEMA, FIXUP_LAST_MODIFIED_DATE.
   1.2   2023/05/30  lomaxd   3. Added DO_REPORT, MOVE_INDEX_SCHEMA, COMPILE_INVALID_OBJECTS, ENABLE_ALL_CONSTRAINTS, ENABLE_ALL_TRIGGERS, FIXUP
   1.1   2023/05/21  lomaxd   2. Added column level table TABLE_COL_DDL_METADATA 
   1.0   2023/03/25  lomaxd   1. Created this package.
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

    function escape_sql (
        p_input in varchar2
    ) return varchar2 is
    begin
        return replace(
            replace(p_input, '''', ''''''),
            '&',
            ''' || ''&'' || '''
        );
    end escape_sql;

   -- *************************************************** HELPER CODE ***************************************************

    function get_parent_keys (
        p_table_owner in varchar2,
        p_table_name  in varchar2,
        p_prefix      in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_PARENT_KEYS', 'BEGIN p_Table_Owner='
                                     || p_table_owner
                                     || ', p_Table_Name='
                                     || p_table_name);
        select
            trim(rtrim(
                trim(
                    listagg(distinct p_prefix || m.column_name, ', ') within group(
                    order by
                        m.column_id, m.column_name
                    )
                ),
                ','
            ))
        into v_result
        from
            table_col_ddl_metadata m
        where
                m.table_owner = p_table_owner
            and m.table_name = p_table_name
            and m.is_parent_key = 1
            and nvl(m.is_dropped, 0) = 0;

        return v_result;
    exception
        when others then
            log_error('GET_PARENT_KEYS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_parent_keys;

    function get_surrogate_keys (
        p_table_owner in varchar2,
        p_table_name  in varchar2,
        p_prefix      in varchar2
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin
        log_debug('GET_SURROGATE_KEYS', 'BEGIN p_Table_Owner='
                                        || p_table_owner
                                        || ', p_Table_Name='
                                        || p_table_name);
        select
            trim(rtrim(
                trim(
                    listagg(distinct p_prefix || m.column_name, ', ') within group(
                    order by
                        m.column_id, m.column_name
                    )
                ),
                ','
            ))
        into v_result
        from
            table_col_ddl_metadata m
        where
                m.table_owner = p_table_owner
            and m.table_name = p_table_name
            and m.is_surrogate_key = 1
            and nvl(m.is_dropped, 0) = 0;

        return v_result;
    exception
        when others then
            log_error('GET_SURROGATE_KEYS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_surrogate_keys;

   -- *************************************************** MAIN CODE ***************************************************

    procedure dedup is
    begin
        log_debug('DEDUP', 'BEGIN');

      -- Table level

      -- Mark potential duplicates by setting NULLIFIED_DATE
        merge into table_ddl_metadata tgt
        using (
            select
                t.rowid rid,
                row_number()
                over(partition by t.table_owner, t.table_name
                     order by
                         t.nullified_date nulls first, t.is_duplicate nulls first, t.last_analyzed desc, t.rowid
                )       rn
            from
                table_ddl_metadata t
            where
                t.nullified_date is null
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.nullified_date =
            case src.rn
                when 1 then
                    null
                else
                    current_timestamp
            end,
            tgt.is_duplicate =
            case src.rn
                when 1 then
                    null
                else
                    1
            end;

      -- Delete those duplicates
        delete table_ddl_metadata tgt
        where
                nvl(tgt.comments, 'X') = 'DELETE'
            and tgt.is_duplicate = 1;

        commit;

      -- Column level

      -- Mark potential duplicates by setting NULLIFIED_DATE
        merge into table_col_ddl_metadata tgt
        using (
            select
                c.rowid rid,
                row_number()
                over(partition by c.table_owner, c.table_name, c.column_name
                     order by
                         c.nullified_date nulls first, c.is_duplicate nulls first, c.rowid
                )       rn
            from
                table_col_ddl_metadata c
            where
                c.nullified_date is null
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.nullified_date =
            case src.rn
                when 1 then
                    null
                else
                    current_timestamp
            end,
            tgt.is_duplicate =
            case src.rn
                when 1 then
                    null
                else
                    1
            end;

      -- Delete those duplicates
        delete table_col_ddl_metadata tgt
        where
                nvl(tgt.comments, 'X') = 'DELETE'
            and tgt.is_duplicate = 1;

        commit;
        log_debug('DEDUP', 'END');
    end dedup;

    procedure update_status is
    begin
        log_debug('UPDATE_STATUS', 'BEGIN');

      -- Considered flipping the logic here already, but its more complicated

      -- Table name

      -- Assume all tables have been dropped
        update table_ddl_metadata tgt
        set
            tgt.is_dropped = 1
        where
            nvl(tgt.is_dropped, 0) = 0;

      -- Capture Table Level
        update table_ddl_metadata tgt
        set
            tgt.is_dropped = 0
        where
            exists (
                select
                    t.owner as table_owner,
                    t.table_name
                from
                    all_tables t
                where
                        t.owner = tgt.table_owner
                    and t.table_name = tgt.table_name
                    and t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                    and not exists (
            -- Is not a view
                        select
                            1
                        from
                            all_objects o
                        where
                                o.owner = t.owner
                            and o.object_name = t.table_name
                            and o.object_type = 'VIEW'
                    )
--         AND NOT EXISTS
--         (
--            SELECT 1
--            FROM   ALL_SYNONYMS S
--            WHERE  S.OWNER = T.OWNER
--            AND    S.SYNONYM_NAME = T.TABLE_NAME
--         )
            );

      -- Nullify dropped
        update table_col_ddl_metadata tgt
        set
            tgt.nullified_date = nvl(tgt.nullified_date, current_timestamp)
        where
            tgt.is_dropped = 1;

      -- Column level

      -- Assume all columns have been dropped
        update table_col_ddl_metadata tgt
        set
            tgt.is_dropped = 1
        where
            nvl(tgt.is_dropped, 0) = 0;

      -- Capture Column Level
        update table_col_ddl_metadata tgt
        set
            tgt.is_dropped = 0
        where
            exists (
                select
                    c.owner as table_owner,
                    c.table_name,
                    c.column_name
                from
                    all_tab_cols c
                where
                        c.owner = tgt.table_owner
                    and c.table_name = tgt.table_name
                    and c.column_name = tgt.column_name
                    and c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                    and not exists (
            -- Is not a view
                        select
                            1
                        from
                            all_objects o
                        where
                                o.owner = c.owner
                            and o.object_name = c.table_name
                            and o.object_type = 'VIEW'
                    )
--         AND NOT EXISTS
--         (
--            SELECT 1
--            FROM   ALL_SYNONYMS S
--            WHERE  S.OWNER = C.OWNER
--            AND    S.SYNONYM_NAME = C.TABLE_NAME
--         )
            );

      -- Nullify dropped
        update table_col_ddl_metadata tgt
        set
            tgt.nullified_date = nvl(tgt.nullified_date, current_timestamp)
        where
            tgt.is_dropped = 1;

      -- Finalize
        commit;
        log_debug('UPDATE_STATUS', 'END');
    end update_status;

    procedure detect_tbls_cols is
    begin
        log_debug('DETECT_TBLS_COLS', 'BEGIN');

      -- Assume all tables have been dropped
        update table_ddl_metadata tgt
        set
            tgt.is_dropped = 1
        where
            nvl(tgt.is_dropped, 0) = 0;

        commit;

      -- Assume all columns have been dropped
        update table_col_ddl_metadata tgt
        set
            tgt.is_dropped = 1
        where
            nvl(tgt.is_dropped, 0) = 0;

        commit;

      -- Capture Table Level
        merge into table_ddl_metadata tgt
        using (
            select distinct
                tbl.*
            from
                (
                    select
                        t.owner                as table_owner,
                        t.table_name,
                        t.tablespace_name,
                        t.num_rows,
                        t.last_analyzed,
                        t.logging,
                        t.partitioned,
                        nvl2(t.inmemory, 1, 0) as is_in_memory,
                        c.comments  -- DL: Check In-Memory
                    from
                        all_tables       t
                        left join all_tab_comments c on t.owner = c.owner
                                                        and t.table_name = c.table_name
                    where
                        t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                        and c.table_name not like 'ZZ%' escape '\'
                        and c.table_name not like 'WWV%' escape '\'
                        and c.table_name not like '%$%' escape '\'
                        and c.table_name not like 'MV\_%' escape '\'
                        and c.table_name not like '%BAK' escape '\'
                        and c.table_name not like '%BAK2' escape '\'
                        and c.table_name not like '%BACKUP%' escape '\'
                        and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                        and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                        and not exists (
               -- Is not a view
                            select
                                1
                            from
                                all_objects o
                            where
                                    o.owner = t.owner
                                and o.object_name = t.table_name
                                and o.object_type = 'VIEW'
                        )
--            AND NOT EXISTS
--            (
--               SELECT 1
--               FROM   ALL_SYNONYMS S
--               WHERE  S.OWNER = T.OWNER
--               AND    S.SYNONYM_NAME = T.TABLE_NAME
--            )
                ) tbl
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.num_rows = src.num_rows,
            tgt.last_analyzed = src.last_analyzed,
            tgt.logging = src.logging,
            tgt.partitioned = src.partitioned,
            tgt.is_in_memory = src.is_in_memory,
            tgt.comments = nvl(src.comments, tgt.comments),
            tgt.is_dropped = 0
        when not matched then
        insert (
            tgt.table_owner,
            tgt.table_name,
            tgt.num_rows,
            tgt.last_analyzed,
            tgt.logging,
            tgt.partitioned,
            tgt.is_in_memory,
            tgt.comments,
            tgt.is_dropped )
        values
            ( src.table_owner,
              src.table_name,
              src.num_rows,
              src.last_analyzed,
              src.logging,
              src.partitioned,
              src.is_in_memory,
              src.comments,
              0 );

        commit;

      -- Capture Column Level
        merge into table_col_ddl_metadata tgt
        using (
            select distinct
                c.owner      as table_owner,
                c.table_name,
                c.column_name,
                m.column_name_mart,
                c.data_type,
                c.data_length,
                decode(c.nullable, 'Y', 1, 'N', 0,
                       null) as is_nullable,
                c.column_id,
                cc.comments,
                case c.virtual_column
                    when 'YES' then
                        1
                    else
                        0
                end          as is_virtual
            from
                all_tab_cols           c
                left join all_col_comments       cc on c.owner = cc.owner
                                                 and c.table_name = cc.table_name
                                                 and c.column_name = cc.column_name
                left join table_col_ddl_metadata m on c.owner = m.table_owner
                                                      and c.table_name = m.table_name
            where
                c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like '%\_OLD' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name not like 'ZZ%' escape '\'
                and c.column_name not like '%$%' escape '\'
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = c.owner
                        and o.object_name = c.table_name
                        and o.object_type = 'VIEW'
                )
--         AND NOT EXISTS
--         (
--            SELECT 1
--            FROM   ALL_SYNONYMS S
--            WHERE  S.OWNER = C.OWNER
--            AND    S.SYNONYM_NAME = C.TABLE_NAME
--         )
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( src.column_name = tgt.column_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.column_name_mart = src.column_name_mart,
            tgt.data_type = src.data_type,
            tgt.data_length = src.data_length,
            tgt.is_nullable = src.is_nullable,
            tgt.column_id = src.column_id,
            tgt.comments = nvl(src.comments, tgt.comments),
            tgt.is_dropped = 0,
            tgt.is_virtual = src.is_virtual
        when not matched then
        insert (
            tgt.table_owner,
            tgt.table_name,
            tgt.column_name_mart,
            tgt.column_name,
            tgt.data_type,
            tgt.data_length,
            tgt.is_nullable,
            tgt.column_id,
            tgt.comments,
            tgt.is_dropped,
            tgt.is_virtual )
        values
            ( src.table_owner,
              src.table_name,
              src.column_name_mart,
              src.column_name,
              src.data_type,
              src.data_length,
              src.is_nullable,
              src.column_id,
              src.comments,
              0,
              src.is_virtual );

        commit;

      -- GET_COLUMN_DEFAULT (p_Table_Name IN VARCHAR2, p_Column_Name IN VARCHAR2) RETURN VARCHAR2 IS

      -- Capture Column defaults
        update table_col_ddl_metadata tgt
        set
            tgt.default_val = halo_db_util.get_column_default(
                p_table_name  => tgt.table_name,
                p_column_name => tgt.column_name
            )
        where
            tgt.nullified_date is null;

        commit;
        log_debug('DETECT_TBLS_COLS', 'END');
    end detect_tbls_cols;

   -- Depends on PK_COLUMN_NAME
    procedure detect_sequences is
        v_sequence_name varchar2(2000 char);
    begin
        log_debug('DETECT_SEQUENCES', 'BEGIN');

      -- Add Sequences in using table name
        merge into table_ddl_metadata tgt
        using (
            with tbl as (
                select
                    t.owner,
                    t.table_name
                from
                    all_tables t
                where
                    t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                    and not exists (
               -- Is not a view
                        select
                            1
                        from
                            all_objects o
                        where
                                o.owner = t.owner
                            and o.object_name = t.table_name
                            and o.object_type = 'VIEW'
                    )
--            AND NOT EXISTS
--            (
--               SELECT 1
--               FROM   ALL_SYNONYMS S
--               WHERE  S.OWNER = T.OWNER
--               AND    S.SYNONYM_NAME = T.TABLE_NAME
--            )
            ), pks as (
                select
                    c.owner             as table_owner,
                    c.table_name,
                    max(cc.column_name) as pk_column_name,
                    max(c.index_owner)  as index_owner,
                    max(c.index_name)   as index_name
                from
                         all_constraints c
                    join all_cons_columns cc on c.owner = cc.owner
                                                and c.table_name = cc.table_name
                                                and c.constraint_name = cc.constraint_name
                    join tbl on ( ( c.owner = tbl.owner )
                                  and ( c.table_name = tbl.table_name ) )
                where
                    c.constraint_type = 'P'
                group by
                    c.owner,
                    c.table_name,
                    c.constraint_name
                having
                    count(1) = 1
            )
         -- Try combinations with table name
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = tbl.table_name ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'SEQ_' || tbl.table_name ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'SEQ_'
                                                      || tbl.table_name
                                                      || '_PK' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'SEQ_'
                                                      || tbl.table_name
                                                      || '_ID' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'PK_' || tbl.table_name ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'PK_'
                                                      || tbl.table_name
                                                      || '_ID' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'PK_'
                                                      || tbl.table_name
                                                      || '_SEQ' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'ID_' || tbl.table_name ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'ID_'
                                                      || tbl.table_name
                                                      || '_PK' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = 'ID_'
                                                      || tbl.table_name
                                                      || '_SEQ' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = tbl.table_name || '_SEQ' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = tbl.table_name || '_PK' ) )
            union all
            select
                s.sequence_owner as owner,
                s.sequence_name,
                tbl.table_name
            from
                     all_sequences s
                join tbl on ( ( s.sequence_owner = tbl.owner )
                              and ( s.sequence_name = tbl.table_name || '_ID' ) )
        ) src on ( ( src.owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.sequence_name = src.sequence_name,
            tgt.last_modified_date = current_timestamp
        where
            tgt.sequence_name is null;

        commit;

      -- Add Sequences in using PK column name
        merge into table_ddl_metadata tgt
        using (
            with tbl as (
                select
                    t.owner as table_owner,
                    t.table_name
                from
                    all_tables t
                where
                    t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                    and not exists (
               -- Is not a view
                        select
                            1
                        from
                            all_objects o
                        where
                                o.owner = t.owner
                            and o.object_name = t.table_name
                            and o.object_type = 'VIEW'
                    )
--            AND NOT EXISTS
--            (
--               SELECT 1
--               FROM   ALL_SYNONYMS S
--               WHERE  S.OWNER = T.OWNER
--               AND    S.SYNONYM_NAME = T.TABLE_NAME
--            )
            ), pks as (
                select
                    c.owner             as table_owner,
                    c.table_name,
                    max(cc.column_name) as pk_column_name,
                    max(c.index_owner)  as index_owner,
                    max(c.index_name)   as index_name
                from
                         all_constraints c
                    join all_cons_columns cc on c.owner = cc.owner
                                                and c.table_name = cc.table_name
                                                and c.constraint_name = cc.constraint_name
                    join tbl on ( ( c.owner = tbl.table_owner )
                                  and ( c.table_name = tbl.table_name ) )
                where
                    c.constraint_type = 'P'
                group by
                    c.owner,
                    c.table_name,
                    c.constraint_name
                having
                    count(1) = 1
            )
         -- Try combination using PK Column Name
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = pks.pk_column_name ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'SEQ_' || pks.pk_column_name ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'SEQ_'
                                                      || pks.pk_column_name
                                                      || '_PK' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'SEQ_'
                                                      || pks.pk_column_name
                                                      || '_ID' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'PK_' || pks.pk_column_name ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'PK_'
                                                      || pks.pk_column_name
                                                      || '_ID' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'PK_'
                                                      || pks.pk_column_name
                                                      || '_SEQ' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'ID_' || pks.pk_column_name ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'ID_'
                                                      || pks.pk_column_name
                                                      || '_PK' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = 'ID_'
                                                      || pks.pk_column_name
                                                      || '_SEQ' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = pks.pk_column_name || '_SEQ' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = pks.pk_column_name || '_PK' ) )
            union all
            select
                s.sequence_owner,
                s.sequence_name,
                pks.table_owner,
                pks.table_name,
                pks.pk_column_name
            from
                     all_sequences s
                join pks on ( ( s.sequence_owner = pks.table_owner )
                              and ( s.sequence_name = pks.pk_column_name || '_ID' ) )
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.sequence_name = src.sequence_name,
            tgt.last_modified_date = current_timestamp
        where
            tgt.sequence_name is null;

        commit;

      -- Add Sequences to Tables mapping using approximate match, for different Owner (remaining)
        merge into table_ddl_metadata tgt
        using (
            select
                t.tbl_owner,
                t.tbl_name,
                min(s.seq_owner) keep(dense_rank first order by
                    case
                        when t.tbl_owner = s.seq_owner then
                            1
                        else
                            2
                    end
                ) as seq_owner,
                min(s.seq_name) keep(dense_rank first order by
                    case
                        when t.tbl_owner = s.seq_owner then
                            1
                        else
                            2
                    end
                ) as seq_name
            from
                (
                    select
                        s.sequence_owner as seq_owner,
                        s.sequence_name  as seq_name,
                        replace(
                            replace(
                                replace(
                                    replace(s.sequence_name, 'SEQ', ''),
                                    'PK',
                                    ''
                                ),
                                'PK',
                                ''
                            ),
                            '_',
                            ''
                        )                seq_name_stripped
                    from
                        all_sequences s
                    where
                        s.sequence_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                ) s,
                (
                    select
                        t.owner      as tbl_owner,
                        t.table_name as tbl_name,
                        replace(
                            replace(
                                replace(
                                    replace(t.table_name, 'SEQ', ''),
                                    'PK',
                                    ''
                                ),
                                'PK',
                                ''
                            ),
                            '_',
                            ''
                        )            tbl_name_stripped
                    from
                        all_tables t
                    where
                        t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                        and t.table_name not like 'ZZ%' escape '\'
                        and t.table_name not like 'WWV%' escape '\'
                        and t.table_name not like '%$%' escape '\'
                        and t.table_name not like 'MV\_%' escape '\'
                        and t.table_name not like '%BAK' escape '\'
                        and t.table_name not like '%BAK2' escape '\'
                        and t.table_name not like '%BACKUP%' escape '\'
                        and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                        and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                        and not exists (
               -- Is not a view
                            select
                                1
                            from
                                all_objects o
                            where
                                    o.owner = t.owner
                                and o.object_name = t.table_name
                                and o.object_type = 'VIEW'
                        )
--            AND NOT EXISTS
--            (
--               SELECT 1
--               FROM   ALL_SYNONYMS S
--               WHERE  S.OWNER = T.OWNER
--               AND    S.SYNONYM_NAME = T.TABLE_NAME
--            )
                ) t
            where
                s.seq_name_stripped = t.tbl_name_stripped
            group by
                t.tbl_owner,
                t.tbl_name
        ) src on ( ( src.tbl_owner = tgt.table_owner )
                   and ( src.tbl_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.sequence_name = src.seq_name,
            tgt.last_modified_date = current_timestamp
        where
            tgt.sequence_name is null;

        commit;

--      -- Add Sequences in using Mart Name
--      MERGE
--      INTO  TABLE_DDL_METADATA TGT
--      USING
--      (
--         WITH TBL AS
--         (
--            SELECT
--               A.OWNER, A.TABLE_NAME
--            FROM  ALL_TABLES A
--            WHERE A.OWNER = 'HALO'
--         ),
--         PKS AS
--         (
--            SELECT C.OWNER AS TABLE_OWNER, C.TABLE_NAME, MAX(CC.COLUMN_NAME) AS PK_COLUMN_NAME, MAX(C.INDEX_OWNER) AS INDEX_OWNER, MAX(C.INDEX_NAME) AS INDEX_NAME
--            FROM   ALL_CONSTRAINTS C
--            JOIN   ALL_CONS_COLUMNS CC ON C.OWNER = CC.OWNER AND C.TABLE_NAME = CC.TABLE_NAME AND C.CONSTRAINT_NAME = CC.CONSTRAINT_NAME
--            JOIN   TBL ON ((C.OWNER = TBL.OWNER) AND (C.TABLE_NAME = TBL.TABLE_NAME))
--            WHERE  C.CONSTRAINT_TYPE = 'P'
--            GROUP BY C.OWNER, C.TABLE_NAME, C.CONSTRAINT_NAME
--            HAVING COUNT(1) = 1
--         )
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'SEQ_' || TBL.NAME_MART))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'SEQ_' || TBL.NAME_MART || '_PK'))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'SEQ_' || TBL.NAME_MART || '_ID'))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'PK_' || TBL.NAME_MART))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'PK_' || TBL.NAME_MART || '_ID'))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'ID_' || TBL.NAME_MART))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'ID_' || TBL.NAME_MART || '_PK'))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = 'ID_' || TBL.NAME_MART || '_SEQ'))
--         UNION ALL
--         SELECT S.SEQUENCE_OWNER AS OWNER, S.SEQUENCE_NAME, TBL.NAME_MART
--         FROM   ALL_SEQUENCES S
--         JOIN   TBL ON ((S.SEQUENCE_OWNER = TBL.OWNER) AND (S.SEQUENCE_NAME = TBL.NAME_MART || '_SEQ'))
--      ) SRC
--      ON ((SRC.TABLE_OWNER = TGT.TABLE_OWNER) AND (SRC.TABLE_NAME = TGT.TABLE_NAME) AND (TGT.NULLIFIED_DATE IS NULL))
--      WHEN MATCHED THEN
--         UPDATE SET
--            TGT.SEQUENCE_NAME = SRC.SEQUENCE_NAME,
--            TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP
--         WHERE TGT.SEQUENCE_NAME IS NULL;

      -- Smart detect Sequences
        update table_ddl_metadata tgt
        set
            tgt.sequence_name = (
                select
                    s.sequence_name
                from
                    all_sequences s
                where
                        s.sequence_owner = decode(tgt.table_owner, 'HALODB', 'HALO', tgt.table_owner)   -- Allow sequence in HALO, whilst table is in HALODB
                    and s.sequence_name in ( 'SEQ_'
                                             || tgt.table_name
                                             || '_PK', tgt.table_name || '_SEQ' )
            ),
            tgt.last_modified_date = current_timestamp
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.sequence_name is null;

        commit;

      -- Find Sequences in DATA_DEFAULT
        for c_col in (
            select
                t.owner,
                t.table_name,
                c.column_name,
                c.data_type, --C.DATA_DEFAULT
                halo_db_util.get_column_default(t.table_name, c.column_name) as data_default
            from
                     all_tables t
                join all_tab_cols c on t.owner = c.owner
                                       and t.table_name = c.table_name
            where
                    t.owner = 'HALODB'
                and t.table_name like 'GOM\_%' escape '\'
                and t.table_name not like '%\_DELETE\_LOG' escape '\'
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name not in ( 'MASTER_ID', 'REVISION', 'CURRENT_REVISION', 'ENTITY_ID', 'LAST_MODIFIED_DATE',
                                           'DELETED_ROWID', 'DELETED_BY', 'SESSION_ID', 'DELETED_TIMESTAMP' )
                and c.column_name not like '%$%' escape '\'
                and c.column_name not like 'IS\_%' escape '\'
                and c.column_name not like '%\_REVISION' escape '\'
                and c.data_type like 'NUMBER%' escape '\'
                and c.data_default is not null
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = t.owner
                        and o.object_name = t.table_name
                        and o.object_type = 'VIEW'
                )
--         AND NOT EXISTS
--         (
--            SELECT 1
--            FROM   ALL_SYNONYMS S
--            WHERE  S.OWNER = T.OWNER
--            AND    S.SYNONYM_NAME = T.TABLE_NAME
--         )
                and not exists (
                    select
                        1
                    from
                        table_ddl_metadata m
                    where
                            m.table_owner = t.owner
                        and m.table_name = t.table_name
                        and m.sequence_name is null
                )
            order by
                t.owner,
                t.table_name,
                c.column_name
        ) loop
            v_sequence_name := trim(replace(
                upper(c_col.data_default),
                '.nextval',
                ''
            ));

            v_sequence_name := trim(replace('HALO.', ''));
            log_debug('DETECT_SEQUENCES', 'Found sequence name: '
                                          || v_sequence_name
                                          || ' for table: '
                                          || c_col.owner
                                          || '.'
                                          || c_col.table_name);

            update table_ddl_metadata tgt
            set
                tgt.sequence_name = v_sequence_name,
                tgt.last_modified_date = current_timestamp
            where
                    tgt.table_owner = c_col.owner
                and tgt.table_name = c_col.table_name
                and tgt.sequence_name is null;

        end loop;

      -- Check Sequences
        if true then
            update table_ddl_metadata tgt
            set
                tgt.sequence_name = null,
                tgt.last_modified_date = current_timestamp
            where
                tgt.sequence_name is not null
                and tgt.table_owner in ( 'HALO', 'HALODB' )
                and not exists (
                    select
                        1
                    from
                        all_sequences s
                    where
                        s.sequence_owner in ( 'HALO', 'HALODB' )
                        and s.sequence_name = tgt.sequence_name
                );

            commit;
        end if;

        log_debug('DETECT_SEQUENCES', 'END');
    end detect_sequences;

    procedure detect_pks is
    begin
        log_debug('DETECT_PKS', 'BEGIN');

      -- Detect PKs via P Constraints
        merge into table_ddl_metadata tgt
        using (
            with tbl as (
                select
                    t.owner                as table_owner,
                    t.table_name,
                    t.tablespace_name,
                    t.num_rows,
                    t.last_analyzed,
                    t.logging,
                    t.partitioned,
                    nvl2(t.inmemory, 1, 0) as is_in_memory,
                    c.comments  -- DL: Check In-Memory
                from
                    all_tables       t
                    left join all_tab_comments c on t.owner = c.owner
                                                    and t.table_name = c.table_name
                where
                    t.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                    and c.table_name not like 'ZZ%' escape '\'
                    and c.table_name not like 'WWV%' escape '\'
                    and c.table_name not like '%$%' escape '\'
                    and c.table_name not like 'MV\_%' escape '\'
                    and c.table_name not like '%BAK' escape '\'
                    and c.table_name not like '%BAK2' escape '\'
                    and c.table_name not like '%BACKUP%' escape '\'
                    and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                    and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                    and not exists (
               -- Is not a view
                        select
                            1
                        from
                            all_objects o
                        where
                                o.owner = t.owner
                            and o.object_name = t.table_name
                            and o.object_type = 'VIEW'
                    )
--            AND NOT EXISTS
--            (
--               SELECT 1
--               FROM   ALL_SYNONYMS S
--               WHERE  S.OWNER = T.OWNER
--               AND    S.SYNONYM_NAME = T.TABLE_NAME
--            )
            ), pks as (
                select
                    c.owner             as table_owner,
                    c.table_name,
                    max(cc.column_name) as pk_column_name,
                    max(c.index_owner)  as index_owner,
                    max(c.index_name)   as index_name
                from
                         all_constraints c
                    join all_cons_columns cc on c.owner = cc.owner
                                                and c.table_name = cc.table_name
                                                and c.constraint_name = cc.constraint_name
                    join tbl on ( ( c.owner = tbl.table_owner )
                                  and ( c.table_name = tbl.table_name ) )
                where
                    c.constraint_type = 'P'
                group by
                    c.owner,
                    c.table_name,
                    c.constraint_name
                having
                    count(1) = 1
            )
            select distinct
                tbl.*,
                pks.pk_column_name,
                pks.index_name
            from
                tbl
                left join pks on tbl.table_owner = pks.table_owner
                                 and tbl.table_name = pks.table_name
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.pk_column_name = src.pk_column_name
        where
            tgt.pk_column_name is null;

        commit;

      -- Detect PK column by name:  PK
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.column_name = 'PK'
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;

      -- Detect PK column by name:  PK_TABLE_NAME
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.column_name = 'PK_' || tgt.table_name
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;

      -- Detect PK column by name:  ID
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.column_name = 'ID'
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;

      -- Detect PK column by name:  TABLE_NAME_ID
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.column_name = tgt.table_name || '_ID'
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;

      -- Detect PK column by name:  ID_TABLE_NAME
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO_DB_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.column_name = 'ID_' || tgt.table_name
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;

      -- Mark columns as key if specified at table level
        merge into table_col_ddl_metadata tgt
        using (
            select
                m.table_owner,
                m.table_name,
                m.pk_column_name
            from
                table_ddl_metadata m
            where
                m.pk_column_name is not null
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( src.pk_column_name = tgt.column_name ) )
        when matched then update
        set tgt.is_surrogate_key = 1
        where
            tgt.is_surrogate_key is null;

        commit;

      -- Derive table level PK, from Columns
        merge into table_ddl_metadata tgt
        using (
            select
                m.table_owner,
                m.table_name,
                min(m.column_name) as pk_column_name
            from
                table_col_ddl_metadata m
            where
                m.is_surrogate_key = 1
            group by
                m.table_owner,
                m.table_name
            having
                count(1) = 1
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name ) )
        when matched then update
        set tgt.pk_column_name = src.pk_column_name
        where
            src.pk_column_name is null;

        commit;
        log_debug('DETECT_PKS', 'END');
    end detect_pks;

    procedure detect_parent_keys is
    begin
        log_debug('DETECT_PARENT_KEYS', 'BEGIN');

      -- Delete Logs
        update table_col_ddl_metadata tgt
        set
            tgt.is_surrogate_key = 1
        where
            tgt.table_owner in ( 'HALO', 'HALODB', 'HALO_MART' )
            and tgt.table_name not like 'ZZ%' escape '\'
            and tgt.table_name not like 'WWV%' escape '\'
            and tgt.table_name not like '%$%' escape '\'
            and tgt.table_name not like 'MV\_%' escape '\'
            and tgt.table_name not like '%BAK' escape '\'
            and tgt.table_name not like '%BAK2' escape '\'
            and tgt.table_name not like '%BACKUP%' escape '\'
            and tgt.table_name not like 'HALO\_DB\_LOG%' escape '\'
            and tgt.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            and tgt.table_name like '%\_DELETE\_LOG' escape '\'
            and tgt.column_name like '%\_ID' escape '\'
            and tgt.column_name like tgt.table_name || '\_ID' escape '\'
            and tgt.column_name not in ( 'PK', 'DELETED_BY', 'DELETED_TIMESTAMP', 'ENTITY_ID', 'SESSION_ID',
                                         'DELETED_ROWID' )
            and not exists (
                select
                    1
                from
                    table_col_ddl_metadata k
                where
                        k.table_owner = tgt.table_owner
                    and k.table_name = tgt.table_name
                    and k.column_name = tgt.column_name
                    and k.is_surrogate_key = 1
            );

        commit;
        log_debug('DETECT_PARENT_KEYS', 'END');
    end detect_parent_keys;

    procedure detect_main_page is
    begin
        log_debug('DETECT_MAIN_PAGE', 'BEGIN');
        prohalo_root.set_halo_entity_id(1);

      --SELECT PAGE_ID, ITEM_SOURCE
      --FROM   APEX_APPLICATION_PAGE_ITEMS
      --WHERE  PAGE_ID = 215
      --AND    ITEM_SOURCE IS NOT NULL

      -- Main page per table
        merge into table_ddl_metadata tgt
        using (
         -- Get the Page which has the most instances of the Table
            select
                src2.table_owner,
                src2.table_name,
                min(src2.page_id) keep(dense_rank first order by src2.s desc, src2.page_id) as page_id
            from
                (
            -- Get the Table with the most instances per Page
                    select
                        min(src3.table_owner) keep(dense_rank first order by src3.c desc, src3.table_name) as table_owner,
                        min(src3.table_name) keep(dense_rank first order by src3.c desc, src3.table_name)  as table_name,
                        page_id,
                        sum(c)                                                                             as s
                    from
                        (
               -- Get all Columns (derived from items) by Page -=X=- All Tables having those cols, with instance count
                            select
                                c.owner                            as table_owner,
                                replace(c.table_name, 'ZZPH_', '') as table_name,
                                a.page_id                          as page_id,
                                count(1)                           as c
                            from
                                     apex_application_page_items a
                                join all_tab_cols c on a.item_source = c.column_name
                            where
                                    a.application_id = 100
                                and a.display_as != 'Hidden'
               --AND
               --(
               --      (A.PAGE_ID > 239 AND A.PAGE_ID < 250)
               --   OR (A.PAGE_ID > 599 AND A.PAGE_ID < 700)
               --)
                                and c.owner = k_user_name   -- OK
                                and c.table_name not like 'ZZ%' escape '\'
                                and c.table_name not like 'WWV%' escape '\'
                                and c.table_name not like '%$%' escape '\'
                                and c.table_name not like 'MV\_%' escape '\'
                                and c.table_name not like '%BAK' escape '\'
                                and c.table_name not like '%BAK2' escape '\'
                                and c.table_name not like '%BACKUP%' escape '\'
                                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                                and c.column_name not in ( 'SESSION_ID', 'DELETED_ROWID', 'DELETED_BY', 'DELETED_TIMESTAMP', 'LANGUAGE_CODE'
                                ,
                                                           'CREATED_DATE', 'SENDER_LOCAL_CODE', 'PK', 'SEQ_NUM', 'ENTITY_ID',
                                                           'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'ID', 'NULLIFIED_DATE',
                                                           'REPLACED_DATE' )
                                and not exists (
                  -- Is not a view
                                    select
                                        1
                                    from
                                        all_objects o
                                    where
                                            o.owner = c.owner
                                        and o.object_name = c.table_name
                                        and o.object_type = 'VIEW'
                                )
                            group by
                                c.owner,
                                replace(c.table_name, 'ZZPH_', ''),
                                a.page_id
                            order by
                                c.owner,
                                replace(c.table_name, 'ZZPH_', ''),
                                count(1) desc
                        ) src3
                    group by
                        page_id
                ) src2
            group by
                table_owner,
                table_name
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.main_page_num = src.page_id;

        commit;
        log_debug('DETECT_MAIN_PAGE', 'END');
    end detect_main_page;

    procedure detect_pages is
    begin
        log_debug('DETECT_PAGES', 'BEGIN');
        prohalo_root.set_halo_entity_id(1);

      -- Table level
        merge into table_ddl_metadata tgt
        using (
            select
                src2.table_owner,
                src2.table_name,
                listagg(distinct src2.page_id, '; ' on overflow truncate '...') within group(
                order by
                    src2.page_id
                ) as pages
            from
                (
                    select
                        c.owner                            as table_owner,
                        replace(c.table_name, 'ZZPH_', '') as table_name,
                        a.page_id
                    from
                             apex_application_page_items a
                        join all_tab_cols c on a.item_source = c.column_name
                    where
                            a.application_id = 100
                        and a.display_as != 'Hidden'
            --AND
            --(
            --      (A.PAGE_ID > 239 AND A.PAGE_ID < 250)
            --   OR (A.PAGE_ID > 599 AND A.PAGE_ID < 700)
            --)
                        and c.owner = k_user_name   -- OK
                        and c.table_name not like 'ZZ%' escape '\'
                        and c.table_name not like 'WWV%' escape '\'
                        and c.table_name not like '%$%' escape '\'
                        and c.table_name not like 'MV\_%' escape '\'
                        and c.table_name not like '%BAK' escape '\'
                        and c.table_name not like '%BAK2' escape '\'
                        and c.table_name not like '%BACKUP%' escape '\'
                        and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                        and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                        and c.column_name not in ( 'SESSION_ID', 'DELETED_ROWID', 'DELETED_BY', 'DELETED_TIMESTAMP', 'LANGUAGE_CODE',
                                                   'CREATED_DATE', 'SENDER_LOCAL_CODE', 'PK', 'SEQ_NUM', 'ENTITY_ID',
                                                   'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'ID', 'NULLIFIED_DATE',
                                                   'REPLACED_DATE' )
                        and not exists (
               -- Is not a view
                            select
                                1
                            from
                                all_objects o
                            where
                                    o.owner = c.owner
                                and o.object_name = c.table_name
                                and o.object_type = 'VIEW'
                        )
                ) src2
            group by
                src2.table_owner,
                src2.table_name
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.pages = src.pages;

        commit;

      -- Column level
        merge into table_col_ddl_metadata tgt
        using (
            select
                src2.table_owner,
                src2.table_name,
                src2.column_name,
                listagg(distinct src2.page_id, '; ' on overflow truncate '...') within group(
                order by
                    src2.page_id
                ) as pages,
                listagg(distinct src2.item_name, '; ' on overflow truncate '...') within group(
                order by
                    src2.item_name
                ) as items
            from
                (
                    select
                        c.owner as table_owner,
                        c.table_name,
                        c.column_name,
                        a.page_id,
                        a.item_name
                    from
                             apex_application_page_items a
                        join all_tab_cols c on a.item_source = c.column_name
                    where
                            a.application_id = 100
                        and a.display_as != 'Hidden'
            --AND
            --(
            --      (A.PAGE_ID > 239 AND A.PAGE_ID < 250)
            --   OR (A.PAGE_ID > 599 AND A.PAGE_ID < 700)
            --)
                        and c.owner = k_user_name   -- OK
                        and c.table_name not like 'ZZ%' escape '\'
                        and c.table_name not like 'WWV%' escape '\'
                        and c.table_name not like '%$%' escape '\'
                        and c.table_name not like 'MV\_%' escape '\'
                        and c.table_name not like '%BAK' escape '\'
                        and c.table_name not like '%BAK2' escape '\'
                        and c.table_name not like '%BACKUP%' escape '\'
                        and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                        and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                        and c.column_name not in ( 'SESSION_ID', 'DELETED_ROWID', 'DELETED_BY', 'DELETED_TIMESTAMP', 'LANGUAGE_CODE',
                                                   'CREATED_DATE', 'SENDER_LOCAL_CODE', 'PK', 'SEQ_NUM', 'ENTITY_ID',
                                                   'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'ID', 'NULLIFIED_DATE',
                                                   'REPLACED_DATE' )
                        and not exists (
               -- Is not a view  
                            select
                                1
                            from
                                all_objects o
                            where
                                    o.owner = c.owner
                                and o.object_name = c.table_name
                                and o.object_type = 'VIEW'
                        )
                ) src2
            group by
                src2.table_owner,
                src2.table_name,
                src2.column_name
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( src.column_name = tgt.column_name ) )
        when matched then update
        set tgt.pages = src.pages,
            tgt.items = src.items;

        commit;

      -- Column level:  Main page items only
        merge into table_col_ddl_metadata tgt
        using (
            select
                src2.table_owner,
                src2.table_name,
                src2.column_name,
                listagg(distinct src2.item_name, '; ' on overflow truncate '...') within group(
                order by
                    src2.item_name
                ) as main_page_items
            from
                (
                    select
                        c.owner as table_owner,
                        c.table_name,
                        c.column_name,
                        a.page_id,
                        a.item_name
                    from
                             apex_application_page_items a
                        join all_tab_cols       c on a.item_source = c.column_name
                        join table_ddl_metadata t on c.owner = t.table_owner
                                                     and c.table_name = t.table_name
                                                     and t.main_page_num = a.page_id
                    where
                            a.application_id = 100
                        and a.display_as != 'Hidden'
            --AND
            --(
            --      (A.PAGE_ID > 239 AND A.PAGE_ID < 250)
            --   OR (A.PAGE_ID > 599 AND A.PAGE_ID < 700)
            --)
                        and c.owner = k_user_name   -- OK
                        and c.table_name not like 'ZZ%' escape '\'
                        and c.table_name not like 'WWV%' escape '\'
                        and c.table_name not like '%$%' escape '\'
                        and c.table_name not like 'MV\_%' escape '\'
                        and c.table_name not like '%BAK' escape '\'
                        and c.table_name not like '%BAK2' escape '\'
                        and c.table_name not like '%BACKUP%' escape '\'
                        and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                        and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                        and c.column_name not in ( 'SESSION_ID', 'DELETED_ROWID', 'DELETED_BY', 'DELETED_TIMESTAMP', 'LANGUAGE_CODE',
                                                   'CREATED_DATE', 'SENDER_LOCAL_CODE', 'PK', 'SEQ_NUM', 'ENTITY_ID',
                                                   'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'ID', 'NULLIFIED_DATE',
                                                   'REPLACED_DATE' )
                        and not exists (
               -- Is not a view
                            select
                                1
                            from
                                all_objects o
                            where
                                    o.owner = c.owner
                                and o.object_name = c.table_name
                                and o.object_type = 'VIEW'
                        )
                ) src2
            group by
                src2.table_owner,
                src2.table_name,
                src2.column_name
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( src.column_name = tgt.column_name ) )
        when matched then update
        set tgt.main_page_items = src.main_page_items;

        commit;
        log_debug('DETECT_PAGES', 'END');
    end detect_pages;

    procedure detect_audit_triggers is
    begin
        log_debug('DETECT_AUDIT_TRIGGERS', 'BEGIN');

      -- Mark tables having an Audit Trigger
        merge into table_ddl_metadata tgt
        using (
            select
                a.table_owner,
                replace(a.table_name, 'ZZPH_', '') as table_name,
                min(a.trigger_name)                as trigger_name
            from
                all_triggers a
            where
                    a.owner = k_user_name  -- OK
                and a.table_owner = k_user_name   -- OK
                and a.trigger_name like '%AUDIT%' escape '\'
                and a.trigger_name not like '%LAST\_MODIFIED%' escape '\'
                and a.trigger_name not like '%\_SPECIAL' escape '\'
            group by
                a.table_owner,
                replace(a.table_name, 'ZZPH_', '')
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.has_audit_trg = 1,
            tgt.trig_audit_name = nvl(src.trigger_name, tgt.trig_audit_name);

        commit;
        log_debug('DETECT_AUDIT_TRIGGERS', 'END');
    end detect_audit_triggers;

    procedure detect_pk_triggers is
    begin
        log_debug('DETECT_PK_TRIGGERS', 'BEGIN');

      -- Mark tables having a PK Trigger
        merge into table_ddl_metadata tgt
        using (
            select
                t.table_owner,
                replace(t.table_name, 'ZZPH_', '') as table_name,
                min(t.trigger_name)                as trig_pk_name
            from
                all_triggers t
            where
                t.trigger_name like '%PK' escape '\'
                and t.trigger_name not like '%AUDIT%' escape '\'
                and t.trigger_name not like '%LAST\_MODIFIED%' escape '\'
                and t.trigger_name not like '%\_SPECIAL' escape '\'
                and not exists (
                    select
                        1
                    from
                        table_ddl_metadata m
                    where
                        m.trig_pk_name = t.trigger_name
                )
            group by
                t.table_owner,
                replace(t.table_name, 'ZZPH_', '')
            having
                count(1) = 1
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.has_pk_trg = 1,
            tgt.trig_pk_name = src.trig_pk_name
        where
            tgt.trig_pk_name is null;

        commit;
        log_debug('DETECT_PK_TRIGGERS', 'END');
    end detect_pk_triggers;

    procedure detect_last_modified_triggers is
    begin
        log_debug('DETECT_LAST_MODIFIED_TRIGGERS', 'BEGIN');

      -- Mark tables having a Last Modified Trigger
        merge into table_ddl_metadata tgt
        using (
            select distinct
                table_owner,
                replace(a.table_name, 'ZZPH_', '') as table_name,
                trigger_name
            from
                all_triggers a
            where
                    a.owner = k_user_name   -- OK
                and a.table_owner = k_user_name   -- OK
                and a.trigger_name like '%LAST\_MODIFIED%' escape '\'
                and a.trigger_name not like '%AUDIT%' escape '\'
                and a.trigger_name not like '%\_SPECIAL' escape '\'
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.has_last_mod_trg = 1,
            tgt.trig_last_mod_name = nvl(src.trigger_name, tgt.trig_last_mod_name);

        commit;
        log_debug('DETECT_LAST_MODIFIED_TRIGGERS', 'END');
    end detect_last_modified_triggers;

    procedure detect_delete_log_triggers is
    begin
        log_debug('DETECT_DELETE_LOG_TRIGGERS', 'BEGIN');

      -- Mark Delete Log tables
        merge into table_ddl_metadata tgt
        using (
            select distinct
                a.owner as table_owner,
                a.table_name
            from
                all_tables a
            where
                    a.owner = k_user_name  -- OK
                and a.table_name like '%\_DELETE\_LOG' escape '\'
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.is_delete_log = 1;

        commit;

      -- Mark tables which have a corresponding delete log trigger
        merge into table_ddl_metadata tgt
        using (
            select distinct
                table_owner,
                replace(a.table_name, 'ZZPH_', '') as table_name,
                trigger_name
            from
                all_triggers a
            where
                    a.owner = k_user_name   -- OK
                and a.table_owner = k_user_name   -- OK
                and a.table_name not like '%\_DELETE\_LOG' escape '\'
                and a.trigger_name like '%DELETE%' escape '\'
                and a.trigger_name not like '%\_SPECIAL' escape '\'
                and a.trigger_name not like '%AUDIT%' escape '\'
                and a.trigger_name not like '%LAST\_MODIFIED%' escape '\'
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.has_delete_log_trg = 1;
            --TGT.TRIG_DELETE_LOG_NAME = NVL(SRC.TRIGGER_NAME, TGT.TRIG_DELETE_LOG_NAME);
        commit;
        log_debug('DETECT_DELETE_LOG_TRIGGERS', 'END');
    end detect_delete_log_triggers;

    procedure set_mart_name_maps is
    begin
        log_debug('SET_MART_NAME_MAPS', 'BEGIN');
        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = upper(trim(tgt.table_name));

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = upper(trim(tgt.table_name_mart));

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DOCUMENT'
        where
            tgt.table_name = 'GOM_E2BR3_C_1_6_1_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG'
        where
            tgt.table_name = 'GOM_E2BR3_G_K';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG_ADDITIONAL'
        where
            tgt.table_name = 'GOM_E2BR3_G_K_10_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG_DOSAGE'
        where
            tgt.table_name = 'GOM_E2BR3_G_K_4_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG_EVENT'
        where
            tgt.table_name = 'GOM_E2BR3_G_K_9_I';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG_INDICATION'
        where
            tgt.table_name = 'GOM_E2BR3_G_K_7_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_DRUG_SUBSTANCE'
        where
            tgt.table_name = 'GOM_E2BR3_G_K_2_3_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_EVENT'
        where
            tgt.table_name = 'GOM_E2BR3_E';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_LINKED_REPORT'
        where
            tgt.table_name = 'GOM_E2BR3_C_1_10_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_LITERATURE_REF'
        where
            tgt.table_name = 'GOM_E2BR3_C_4_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_OTHER_CASE_IDENTIFIER'
        where
            tgt.table_name = 'GOM_E2BR3_C_1_9_1_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PARENT_MEDICAL_HIST'
        where
            tgt.table_name = 'GOM_E2BR3_D_10_7_1_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PARENT_PAST_DRUG'
        where
            tgt.table_name = 'GOM_E2BR3_D_10_8_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PATIENT'
        where
            tgt.table_name = 'GOM_E2BR3_D';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PATIENT_AUTOPSY'
        where
            tgt.table_name = 'GOM_E2BR3_D_9_4_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PATIENT_DEATH_CAUSE'
        where
            tgt.table_name = 'GOM_E2BR3_D_9_2_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PATIENT_MEDICAL_HIST'
        where
            tgt.table_name = 'GOM_E2BR3_D_7_1_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PATIENT_PAST_DRUG'
        where
            tgt.table_name = 'GOM_E2BR3_D_8_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_PRIMARY_SOURCE'
        where
            tgt.table_name = 'GOM_E2BR3_C_2_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_REPORTER_COMMENTS'
        where
            tgt.table_name = 'GOM_E2BR3_H_5_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_SAFETY_REPORT'
        where
            tgt.table_name = 'GOM_E2BR3_C';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_SENDER_DIAGNOSIS'
        where
            tgt.table_name = 'GOM_E2BR3_H_3_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_STUDY'
        where
            tgt.table_name = 'GOM_E2BR3_C_5_1_R';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_SUMMARY'
        where
            tgt.table_name = 'GOM_E2BR3_H';

        update table_ddl_metadata tgt
        set
            tgt.table_name_mart = 'ADR_TEST'
        where
            tgt.table_name = 'GOM_E2BR3_F_R';

        commit;
        log_debug('SET_MART_NAME_MAPS', 'END');
    end set_mart_name_maps;

    procedure move_index_schema (
        p_index_name in varchar2,
        p_old_owner  in varchar2,
        p_new_owner  in varchar2
    ) is
        v_ddl clob;
    begin
        log_debug('MOVE_INDEX_SCHEMA', 'BEGIN');
        v_ddl := dbms_metadata.get_ddl(
            object_type => 'INDEX',
            name        => p_index_name,
            schema      => p_old_owner
        );

      -- Drop old
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'MOVE_INDEX_SCHEMA', 'DROP INDEX '
                                                                                     || p_old_owner
                                                                                     || '.'
                                                                                     || p_index_name
                                                                                     || ';');

      -- Recreate under new user
        v_ddl := replace(p_index_name, '"'
                                       || p_old_owner
                                       || '"', '"'
                                               || p_new_owner
                                               || '"');

        log_debug('MOVE_INDEX_SCHEMA', 'END');
    end move_index_schema;

    procedure move_indexes_schema (
        p_old_owner in varchar2,
        p_new_owner in varchar2
    ) is
    begin
        log_debug('MOVE_INDEXES_SCHEMA', 'BEGIN');
        for c_idx in (
            select
                owner,
                index_name,
                table_owner,
                table_name,
                index_type,
                status
            from
                all_indexes i
            where
                ( ( i.owner = nvl(p_old_owner, k_user_name) )
                  or ( i.table_owner = nvl(p_old_owner, k_user_name) ) )
                and i.table_name not in ( 'TOAD_PLAN_TABLE' )
                and i.table_name not like 'ZZ%' escape '\'
                and i.table_name not like 'WWV%' escape '\'
                and i.table_name not like '%$%' escape '\'
                and i.table_name not like 'MV\_%' escape '\'
                and i.table_name not like '%BAK' escape '\'
                and i.table_name not like '%BAK2' escape '\'
                and i.table_name not like '%BACKUP%' escape '\'
                and i.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and i.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6
        ) loop
            if c_idx.owner <> nvl(p_new_owner, c_idx.table_owner) then
                log_info('MOVE_INDEXES_SCHEMA',
                         'Moving Index '
                         || c_idx.index_name
                         || ' from '
                         || c_idx.owner
                         || ' to '
                         || nvl(p_new_owner, c_idx.table_owner));

                move_index_schema(
                    p_index_name => c_idx.index_name,
                    p_old_owner  => nvl(p_old_owner, c_idx.owner),
                    p_new_owner  => nvl(p_new_owner, c_idx.table_owner)
                );

            end if;
        end loop;

        log_debug('MOVE_INDEXES_SCHEMA', 'END');
    end move_indexes_schema;

    procedure compile_invalid_objects is
    begin
        log_debug('COMPILE_INVALID_OBJECTS', 'BEGIN');
        halo_db_util.compile_invalid_objects;
        log_debug('COMPILE_INVALID_OBJECTS', 'END');
    end compile_invalid_objects;

    procedure enable_all_triggers is
    begin
        log_debug('ENABLE_ALL_TRIGGERS', 'BEGIN');
        halo_db_util.enable_all_triggers;
        log_debug('ENABLE_ALL_TRIGGERS', 'END');
    end enable_all_triggers;

    procedure rebuild_unusable_indexes is
    begin
        log_debug('REBUILD_UNUSABLE_INDEXES', 'BEGIN');
        halo_db_util.rebuild_unusable_indexes;
        log_debug('REBUILD_UNUSABLE_INDEXES', 'END');
    end rebuild_unusable_indexes;

    procedure enable_all_constraints is
    begin
        log_debug('ENABLE_ALL_CONSTRAINTS', 'BEGIN');
        halo_db_util.enable_all_constraints;
        log_debug('ENABLE_ALL_CONSTRAINTS', 'END');
    end enable_all_constraints;

    procedure fixup_last_modified_date is
        v_count number;
    begin
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'BEGIN');
        halo_db_util.set_lock_timeout(30);

      -- Add comment for all LAST_MODIFIED_DATE cols
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Adding comment to all LAST_MODIFIED_DATE cols...');
        v_count := 0;
        for c_rec in (
            select
                'COMMENT ON COLUMN '
                || c.owner
                || '.'
                || c.table_name
                || '.'
                || c.column_name
                || ' IS ''Updated timestamp set by trigger upon update of record.  Used for ETL.'';' as squirrel
            from
                all_tab_cols c
            where
                    c.owner = k_user_name   -- OK
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name = 'LAST_MODIFIED_DATE'
                and not exists (
                    select
                        1
                    from
                        all_col_comments cc
                    where
                            cc.owner = c.owner
                        and cc.table_name = c.table_name
                        and cc.column_name = c.column_name
                        and cc.comments is not null
                )
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = c.owner
                        and o.object_name = c.table_name
                        and o.object_type = 'VIEW'
                )
         --ORDER BY C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Adding comment to all LAST_MODIFIED_DATE cols...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Insert a dummy value for LAST_MODIFIED dates which are empty
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Adding dummy value to all LAST_MODIFIED_DATE cols, where it is NULL...');
        v_count := 0;
        for c_rec in (
            select --C.OWNER, C.TABLE_NAME, C.COLUMN_NAME, C.DATA_TYPE, C.DATA_LENGTH, C.COLUMN_ID,
                'UPDATE '
                || c.owner
                || '.'
                || c.table_name
                || ' TGT SET TGT.LAST_MODIFIED_DATE = TO_DATE(''1900-01-01 00:00:00'', ''RRRR-MM-DD HH24:MI:SS'') WHERE TGT.LAST_MODIFIED_DATE IS NULL;'
                as squirrel
            from
                all_constraints c
            where
                c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                and c.constraint_name like '%\_LAST\_MODIFIED\_DATE\_NN' escape '\'
                and c.validated <> 'VALIDATED'
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo_db_util.exec_no_err_commit(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Adding dummy value to all LAST_MODIFIED_DATE cols, where it is NULL...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Create NOT NULL Constraints for all LAST_MODIFIED cols
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Adding NOT NULL constraints to all LAST_MODIFIED_DATE cols...');
        v_count := 0;
        for c_rec in (
            select
                c.owner,
                c.table_name,
                c.column_name,
                c.data_type,
                c.data_length,
                c.column_id,
                'ALTER TABLE '
                || c.owner
                || '.'
                || c.table_name
                || ' ADD CONSTRAINT '
                || c.table_name
                || '_'
                || c.column_name
                || '_NN CHECK ('
                || c.column_name
                || ' IS NOT NULL) ENABLE NOVALIDATE;' as squirrel
            from
                all_tab_cols c
            where
                c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                and c.column_name = 'LAST_MODIFIED_DATE'
                and not exists (
                    select
                        1
                    from
                             all_constraints ac
                        join all_cons_columns acc on ac.owner = acc.owner
                                                     and ac.table_name = acc.table_name
                                                     and ac.constraint_name = acc.constraint_name
                    where
                            c.owner = ac.owner
                        and c.table_name = ac.table_name
                        and ac.search_condition_vc like '%NOT NULL' escape '\'
                        and acc.column_name = c.column_name
                )
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = c.owner
                        and o.object_name = c.table_name
                        and o.object_type = 'VIEW'
                )
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Adding NOT NULL constraints to all LAST_MODIFIED_DATE cols...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Validate above constraints
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Validating NOT NULL constraints for all LAST_MODIFIED_DATE cols...');
        v_count := 0;
        for c_rec in (
            select
                'ALTER TABLE '
                || c.owner
                || '.'
                || c.table_name
                || ' MODIFY CONSTRAINT '
                || c.constraint_name
                || ' VALIDATE;' as squirrel
            from
                all_constraints c
            where
                c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                and c.constraint_name like '%\_LAST\_MODIFIED\_DATE\_NN' escape '\'
                and c.validated <> 'VALIDATED'    
         --ORDER BY C.OWNER, C.TABLE_NAME, C.CONSTRAINT_NAME
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Validating NOT NULL constraints for all LAST_MODIFIED_DATE cols...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Grant on tables having LAST_MODIFIED_DATE
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Granting SELECT on all tables having LAST_MODIFIED_DATE cols, to '
                                              || k_user_name_interface_etl
                                              || '...');
        v_count := 0;
        for c_rec in (
            select --C.OWNER, C.TABLE_NAME, C.COLUMN_NAME, C.DATA_TYPE, C.DATA_LENGTH, C.COLUMN_ID,
                'GRANT SELECT ON '
                || c.owner
                || '.'
                || c.table_name
                || ' TO '
                || k_user_name_interface_etl
                || ';' as squirrel
            from
                all_tab_cols c
            where
                c.owner in ( 'HALO', 'HALODB' )  -- OK NOT HALO_MART
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name = 'LAST_MODIFIED_DATE'
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Granting SELECT on all tables having LAST_MODIFIED_DATE cols, to '
                 || k_user_name_interface_etl
                 || '...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Drop LAST_MODIFIED_DATE Indexes from INSIFEROOT
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Dropping any Indexes on LAST_MODIFIED_DATE cols, which exist in INSIFEROOT...');
        v_count := 0;
        for c_rec in (
            select
                'DROP INDEX '
                || c.owner
                || '.'
                || c.index_name
                || ';' as squirrel
            from
                all_indexes c
            where
                    c.owner = 'INSIFEROOT'
                and c.table_owner = k_user_name
                and c.index_name like '%LAST\_MODIFIED\_DATE' escape '\'
            order by
                c.owner,
                c.table_name,
                c.index_name
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Dropping any Indexes on LAST_MODIFIED_DATE cols, which exist in INSIFEROOT...   ...'
                 || to_char(v_count)
                 || ' comments added!');

      -- Create indexes for all LAST_MODIFIED_DATE cols
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Creating Indexes for all LAST_MODIFIED_DATE cols...');
        v_count := 0;
        for c_rec in (
            select
                'CREATE INDEX '
                || c.owner
                || '.IDX_'
                || c.table_name
                || '_'
                || c.column_name
                || ' ON '
                || c.owner
                || '.'
                || c.table_name
                || ' ('
                || c.column_name
                || ') TABLESPACE USERS;' squirrel
            from
                all_tab_cols c
            where
                c.owner in ( 'HALO', 'HALODB', 'HALO_MART' )
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name = 'LAST_MODIFIED_DATE'
                and not exists (
                    select
                        1
                    from
                             all_indexes i
                        join all_ind_columns ic on ic.table_owner = i.table_owner
                                                   and ic.table_name = i.table_name
                    where
                            i.owner = c.owner
                        and i.table_name = c.table_name
                        and ic.column_name = c.column_name
                )
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = c.owner
                        and o.object_name = c.table_name
                        and o.object_type = 'VIEW'
                )
         --ORDER BY C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Creating Indexes for all LAST_MODIFIED_DATE cols...   ...'
                 || to_char(v_count)
                 || ' comments added!');
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'END');
    end fixup_last_modified_date;

    procedure fixup is
    begin
        log_debug('FIXUP', 'BEGIN');
        compile_invalid_objects;
        rebuild_unusable_indexes;
        enable_all_constraints;
        enable_all_triggers;
        fixup_last_modified_date;
        log_debug('FIXUP', 'END');
    end fixup;

    procedure do_report is
        v_bgcolor   varchar2(50 char) := '#FFFFFF';
        v_email_log clob;
    begin
        log_debug('DO_REPORT', 'BEGIN');

      -- Append the environment info, so we know which environment is sending the email
        v_email_log := '<p>'
                       || chr(13)
                       || chr(10);
        v_email_log := v_email_log
                       || '<pre>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Halo environment Name: '
                       || halo.global_config.get_environment_name
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Halo environment Name by value: '
                       || halo.global_config.get_value(
            p_parameter => 'Core config',
            p_key       => 'Environment Name'
        )
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Halo environment Tier: '
                       || halo.global_config.get_environment_tier
                       || ']'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Halo Context (HALO_ENTITY_ID): '
                       || sys_context('halo_ctx', 'HALO_ENTITY_ID')
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || 'Calling Schema: '
                       || k_user_name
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

      -- ****************** INVALID OBJECTS ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Invalid Objects...');
        v_email_log := v_email_log
                       || '<h2>Invalid Object report</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Object Type</b></td><td><b>Object Name</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                object_type,
                object_name
            from
                all_objects c
            where
                    owner = k_user_name
                and status <> 'VALID'
            order by
                1,
                2,
                3
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.object_type
                           || '</td>'
                           || '<td>'
                           || c_log.object_name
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

      -- ****************** DISABLED / NOT VALIDATED CONSTRAINTS ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Disabled/Not-Validated Constraints...');
        v_email_log := v_email_log
                       || '<h2>Disabled/Invalidated Constraint report</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Table Name</b></td><td><b>Constraint Name</b></td><td><b>Constraint Type</b></td><td><b>Status</b></td><td><b>Validated</b></td><td><b>Index Owner</b></td><td><b>Index Name</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                table_name,
                constraint_name,
                constraint_type,
                status,
                validated,
                index_owner,
                index_name
            from
                all_constraints c
            where
                ( ( owner = k_user_name )
                  or ( index_owner = k_user_name ) )
                and ( ( status <> 'ENABLED' )
                      or ( validated <> 'VALIDATED' ) )
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6,
                7,
                8
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.constraint_name
                           || '</td>'
                           || '<td>'
                           || c_log.constraint_type
                           || '</td>'
                           || '<td>'
                           || c_log.status
                           || '</td>'
                           || '<td>'
                           || c_log.validated
                           || '</td>'
                           || '<td>'
                           || c_log.index_owner
                           || '</td>'
                           || '<td>'
                           || c_log.index_name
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

      -- ****************** DISABLED TRIGGERS ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Disabled Triggers...');
        v_email_log := v_email_log
                       || '<h2>Disabled/Invalidated Trigger report</h2>'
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
                       || '<tr><td><b>Table Owner</b></td><td><b>Table Name</b></td><td><b>Owner</b></td><td><b>Trigger Name</b></td><td><b>Trigger Type</b></td><td><b>Triggering Event</b></td><td><b>Status</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                table_owner,
                table_name,
                owner,
                trigger_name,
                trigger_type,
                triggering_event,
                status
            from
                all_triggers t
            where
                ( ( t.owner = k_user_name )
                  or ( t.table_owner = k_user_name ) )
                and ( t.status <> 'ENABLED' )
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6,
                7
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.table_owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.trigger_name
                           || '</td>'
                           || '<td>'
                           || c_log.trigger_type
                           || '</td>'
                           || '<td>'
                           || c_log.triggering_event
                           || '</td>'
                           || '<td>'
                           || c_log.status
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

      -- ****************** SCHEDULER JOBS (Broken, Failed) ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Broken and Failed Scheduled Jobs...');
        v_email_log := v_email_log
                       || '<h2>Scheduled Jobs broken and failed report</h2>'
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
                       || '<tr><td><b>Job Owner</b></td><td><b>Job Name</b></td><td><b>Job Type</b></td><td><b>Action</b></td><td><b>State</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                job_name,
                job_type,
                job_action,
                state
            from
                all_scheduler_jobs
            where
                    owner = k_user_name
                and state in ( 'BROKEN', 'FAILED' )
            order by
                1,
                2,
                3,
                4
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.job_name
                           || '</td>'
                           || '<td>'
                           || c_log.job_type
                           || '</td>'
                           || '<td>'
                           || c_log.job_action
                           || '</td>'
                           || '<td>'
                           || c_log.state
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

      -- ****************** SCHEDULER JOBS (Disabled) ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Disabled Scheduled Jobs...');
        v_email_log := v_email_log
                       || '<h2>Scheduled Jobs disabled report</h2>'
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
                       || '<tr><td><b>Job Owner</b></td><td><b>Job Name</b></td><td><b>Job Type</b></td><td><b>Action</b></td><td><b>State</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                job_name,
                job_type,
                job_action,
                state
            from
                all_scheduler_jobs
            where
                    owner = k_user_name
                and state = 'DISABLED'
            order by
                1,
                2,
                3,
                4
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.job_name
                           || '</td>'
                           || '<td>'
                           || c_log.job_type
                           || '</td>'
                           || '<td>'
                           || c_log.job_action
                           || '</td>'
                           || '<td>'
                           || c_log.state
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

      -- ****************** INVALID INDEXES ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Invalid Indexes...');
        v_email_log := v_email_log
                       || '<h2>Invalid Index report</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Index Name</b></td><td><b>Table Owner</b></td><td><b>Table Name</b></td><td><b>Index Type</b></td><td><b>Status</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                index_name,
                table_owner,
                table_name,
                index_type,
                status
            from
                all_indexes i
            where
                ( ( i.owner = k_user_name )
                  or ( i.table_owner = k_user_name ) )
                and i.status <> 'VALID'
                and i.table_name not like 'ZZ%' escape '\'
                and i.table_name not like 'WWV%' escape '\'
                and i.table_name not like '%$%' escape '\'
                and i.table_name not like 'MV\_%' escape '\'
                and i.table_name not like '%BAK' escape '\'
                and i.table_name not like '%BAK2' escape '\'
                and i.table_name not like '%BACKUP%' escape '\'
                and i.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and i.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.index_name
                           || '</td>'
                           || '<td>'
                           || c_log.table_owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.index_type
                           || '</td>'
                           || '<td>'
                           || c_log.status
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

      -- ****************** MISMATCHED INDEX OWNER ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Mismatched Index Owners...');
        v_email_log := v_email_log
                       || '<h2>Mismatched Index Owner report</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Index Name</b></td><td><b>Table Owner</b></td><td><b>Table Name</b></td><td><b>Index Type</b></td><td><b>Status</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                index_name,
                table_owner,
                table_name,
                index_type,
                status
            from
                all_indexes i
            where
                ( ( i.owner = k_user_name )
                  or ( i.table_owner = k_user_name ) )
                and i.owner <> i.table_owner
                and i.table_name not like 'ZZ%' escape '\'
                and i.table_name not like 'WWV%' escape '\'
                and i.table_name not like '%$%' escape '\'
                and i.table_name not like 'MV\_%' escape '\'
                and i.table_name not like '%BAK' escape '\'
                and i.table_name not like '%BAK2' escape '\'
                and i.table_name not like '%BACKUP%' escape '\'
                and i.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and i.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.index_name
                           || '</td>'
                           || '<td>'
                           || c_log.table_owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.index_type
                           || '</td>'
                           || '<td>'
                           || c_log.status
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

      -- ****************** FK INDEXES MISSING ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for FK Columns not indexed...');
        v_email_log := v_email_log
                       || '<h2>FK Columns not indexed</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Table Name</b></td><td><b>Column Name</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                c.owner,
                c.table_name,
                c.column_name
         --SELECT 'CREATE INDEX ' || C.OWNER || '.IDX_' || C.TABLE_NAME || '_' || C.COLUMN_NAME || ' ON ' || C.OWNER || '.' || C.TABLE_NAME || ' ('  || C.COLUMN_NAME || ') TABLESPACE USERS;' SQUIRREL 
            from
                all_tab_cols c
            where
                    c.owner = k_user_name
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and exists (
                    select
                        1
                    from
                             all_constraints c2
                        join all_cons_columns cc2 on c2.owner = cc2.owner
                                                     and c2.constraint_name = cc2.constraint_name
                    where
                            c2.owner = c.owner
                        and c2.constraint_type = 'R'
                        and c2.table_name = c.table_name
                        and cc2.column_name = c.column_name
                )
                and not exists (
                    select
                        1
                    from
                             all_indexes i
                        join all_ind_columns ic on ic.table_owner = i.table_owner
                                                   and ic.table_name = i.table_name
                    where
                            i.owner = k_user_name
                        and i.table_name = c.table_name
                        and ic.column_name = c.column_name
                )
            order by
                c.owner,
                c.table_name,
                c.column_name
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.column_name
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

      -- ****************** MISMATCHED TRIGGER OWNER ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Mismatched Trigger Owners...');
        v_email_log := v_email_log
                       || '<h2>Mismatched Trigger Owner report</h2>'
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
                       || '<tr><td><b>Table Owner</b></td><td><b>Table Name</b></td><td><b>Owner</b></td><td><b>Trigger Name</b></td><td><b>Trigger Type</b></td><td><b>Triggering Event</b></td><td><b>Status</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                table_owner,
                table_name,
                owner,
                trigger_name,
                trigger_type,
                triggering_event,
                status
            from
                all_triggers t
            where
                ( ( t.owner = k_user_name )
                  or ( t.table_owner = k_user_name ) )
                and t.owner <> t.table_owner
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                1,
                2,
                3,
                4,
                5,
                6
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.table_owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.trigger_name
                           || '</td>'
                           || '<td>'
                           || c_log.trigger_type
                           || '</td>'
                           || '<td>'
                           || c_log.triggering_event
                           || '</td>'
                           || '<td>'
                           || c_log.status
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

      -- ****************** VARCHAR2 lengths declared in BYTE ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for VARCHAR2 lengths declared in BYTEs...');
        v_email_log := v_email_log
                       || '<h2>VARCHAR2 lengths declared in BYTE</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Table Name</b></td><td><b>Column Name</b></td><td><b>CHAR Used</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                table_name,
                column_name,
                char_used
            from
                all_tab_cols c
            where
                    c.owner = k_user_name
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name not like '%$%'
                and c.char_used <> 'C'
                and c.virtual_column <> 'YES'
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = c.owner
                        and o.object_name = c.table_name
                        and o.object_type = 'VIEW'
                )
            order by
                1,
                2,
                3,
                4
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.column_name
                           || '</td>'
                           || '<td>'
                           || c_log.char_used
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

      -- ****************** IDENTITY COLUMNS ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Identity Columns...');
        v_email_log := v_email_log
                       || '<h2>Identity Columns</h2>'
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
                       || '<tr><td><b>Owner</b></td><td><b>Table Name</b></td><td><b>Column Name</b></td><td><b>Data Type</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                owner,
                table_name,
                column_name,
                data_type
            from
                all_tab_cols c
            where
                    c.owner = k_user_name
                and c.table_name not like 'ZZ%' escape '\'
                and c.table_name not like 'WWV%' escape '\'
                and c.table_name not like '%$%' escape '\'
                and c.table_name not like 'MV\_%' escape '\'
                and c.table_name not like '%BAK' escape '\'
                and c.table_name not like '%BAK2' escape '\'
                and c.table_name not like '%BACKUP%' escape '\'
                and c.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and c.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and c.column_name not like '%$%'
                and c.identity_column = 'YES'
            order by
                1,
                2,
                3,
                4
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || c_log.column_name
                           || '</td>'
                           || '<td>'
                           || c_log.data_type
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

      -- ****************** FRAGMENTATION REPORT ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for Table Fragmentation...');
        v_email_log := v_email_log
                       || '<h2>Table Fragmentation report</h2>'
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
                       || '<tr><td><b>Table Owner</b></td><td><b>Table Name</b></td><td><b>Space Consumed (Mb)</b></td><td><b>Actual Size (Mb)</b></td><td><b>Wasted Space (Mb)</b></td><td><b>Fragmentation</b></td><td><b>Monitoring?</b></td></tr>'
                       || chr(13)
                       || chr(10);

        for c_log in (
            select /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
                t.owner,
                t.table_name,
                round(((blocks * 16 / 1024)), 2)                                                                                                   as
                space_consumed_mb,
                round((t.num_rows * t.avg_row_len / 1024 / 1024), 2)                                                                               as
                actual_size_mb,
                round(((t.blocks * 16 / 1024) -(t.num_rows * t.avg_row_len / 1024 / 1024)), 2)                                                     as
                wasted_space_mb,
                trunc((round(((t.blocks * 16 / 1024) -(t.num_rows * t.avg_row_len / 1024 / 1024)), 2) / round(((t.blocks * 16 / 1024)
                ), 2)) * 100) as fragmentation,
                t.monitoring
            from
                all_tables t
            where
                    t.blocks > 0
                and t.owner = k_user_name
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and not exists (
            -- Is not a view
                    select
                        1
                    from
                        all_objects o
                    where
                            o.owner = t.owner
                        and o.object_name = t.table_name
                        and o.object_type = 'VIEW'
                )
                and round(((blocks * 16 / 1024) -(num_rows * avg_row_len / 1024 / 1024)), 2) > 1
         --AND   T.TABLE_NAME LIKE 'GOM_E2BR3_%'
            order by
                5 desc
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || c_log.owner
                           || '</td>'
                           || '<td>'
                           || c_log.table_name
                           || '</td>'
                           || '<td>'
                           || halo_db_util.format_number(c_log.space_consumed_mb)
                           || '</td>'
                           || '<td>'
                           || halo_db_util.format_number(c_log.actual_size_mb)
                           || '</td>'
                           || '<td>'
                           || halo_db_util.format_number(c_log.wasted_space_mb)
                           || '</td>'
                           || '<td>'
                           || halo_db_util.format_number(c_log.fragmentation)
                           || '</td>'
                           || '<td>'
                           || c_log.monitoring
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

      -- ****************** SYSTEM CONFIGURATION ******************

      -- Append a HTML table
        log_info('DO_REPORT', 'Running report for System Configuration...');
        v_email_log := v_email_log
                       || '<h2>System Configuration</h2>'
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
                       || '<tr>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <td nowrap valign="top"><b>Entity_ID</b></td>'
                       || chr(10)
                       || chr(13);   -- Comment out for Mart
        v_email_log := v_email_log
                       || '   <td><b>Parameter</b></td>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <td><b>Key</b></td>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <td><b>Value</b></td>'
                       || chr(10)
                       || chr(13);

        v_email_log := v_email_log
                       || '   <td><b>Notes</b></td>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <td nowrap valign="top"><b>Created Date</b></td>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '   <td nowrap valign="top"><b>Dated Date</b></td>'
                       || chr(13)
                       || chr(10);

        v_email_log := v_email_log
                       || '</tr>'
                       || chr(10)
                       || chr(13);

        for c_log in (
            select
                lk.entity_id                                        as entity_id,   -- Comment out for Mart
                lk.lv_id                                            as pk,   -- Comment out for Mart
            --LK.GOM_LV_ID AS PK,   -- Comment out for OLTP
                lk.lv_charval1                                      as parameter,
                lk.lv_charval3                                      as key,
                lk.lv_charval2                                      as value,
                lk.lv_charval4                                      as notes,
                to_char(lk.lv_createtime, 'rrrr/mm/dd hh24:mi:ss')  as created_date,
                to_char(lk.lv_lastchanged, 'rrrr/mm/dd hh24:mi:ss') as updated_date
            from
                gom_lv lk
            where
                lk.lv_refid = 45
            order by
                lk.lv_charval1,
                lk.lv_charval3,
                lk.lv_charval2
        ) loop
            v_email_log := v_email_log
                           || '<tr bgcolor='''
                           || v_bgcolor
                           || '''>'
                           || '<td nowrap valign="top">'
                           || to_char(c_log.parameter)
                           || '</td>'
                           || '<td nowrap valign="top">'
                           || to_char(c_log.entity_id)
                           || '</td>'   -- Comment out for Mart
                           || '<td>'
                           || to_char(c_log.key)
                           || '</td>'
                           || '<td>'
                           || to_char(c_log.value)
                           || '</td>'
                           || '<td>'
                           || to_char(c_log.notes)
                           || '</td>'
                           || '<td nowrap valign="top">'
                           || to_char(c_log.created_date)
                           || '</td>'
                           || '<td nowrap valign="top">'
                           || to_char(c_log.updated_date)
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

--      -- ****************** TABLESPACES ******************
--
--      -- Append a HTML table
--      LOG_INFO ('DO_REPORT', 'Running report for TEMP Tablespace(s)...');
--      v_email_log := v_email_log || '<h2>TEMP Tablespace(s)</h2>' || chr(13) || chr(10);
--      v_email_log := v_email_log || '<p>' || chr(13) || chr(10);
--      v_email_log := v_email_log || '<table>' || chr(10) || chr(13);
--      v_email_log := v_email_log || '<tr><td><b>Owner</b></td><td><b>Table Name</b></td><td><b>Column Name</b></td><td><b>Data Type</b></td></tr>' || chr(13) || chr(10);
--      FOR c_log IN
--      (
--         SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024)) TEMP_SIZE_MB
--         FROM DBA_TEMP_FILES
--         GROUP BY TABLESPACE_NAME
--      )
--      LOOP
--         v_email_log := v_email_log
--           || '<tr bgcolor=''' || v_bgcolor || '''>'
--           || '<td nowrap valign="top">' || c_log.OWNER || '</td>'
--           || '<td>' || c_log.TABLE_NAME || '</td>'
--           || '<td>' || c_log.COLUMN_NAME || '</td>'
--           || '<td>' || c_log.DATA_TYPE || '</td>'
--           || '</tr>' || chr(10) || chr(13);
--      END LOOP;
--      v_email_log := v_email_log || '</table>' || chr(10) || chr(13);
--      v_email_log := v_email_log || '<p>';

      -- ****************** FINISHED ******************

      -- Finally send the mail
        log_info('DO_REPORT', 'Sending report by email...');
        halo_mail.send_mail(
            p_to       => k_email_recipient,
            p_from     => k_email_sender,
            p_subject  => 'DDL Report',
            p_text_msg => v_email_log
        );

        log_debug('DO_REPORT', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_REPORT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end do_report;

    procedure update_log_tbl_metadata is

        k_table_name     constant varchar2(60 char) := 'HALO_DB_LOG_TBL';
        k_view_base_name constant varchar2(60 char) := 'VW_HALO_DB_LOG';
    begin
        dbms_output.put_line('Nullifying old log tables in TABLE_DDL_METADATA...');
        update table_ddl_metadata tgt
        set
            tgt.nullified_date = current_timestamp
        where
            tgt.table_name like k_view_base_name || '_%'
            and tgt.table_owner = k_user_name
            and not exists (
                select
                    1
                from
                         user_views v
                    join user_tables t on ( ( replace(t.table_name, k_table_name || '_', k_view_base_name || '_') = v.view_name ) )
                where
                    v.view_name = tgt.table_name
            );

        dbms_output.put_line('Registering new log tables in TABLE_DDL_METADATA...');
        merge into table_ddl_metadata tgt
        using (
            select
                k_user_name                    as table_owner,
                nvl(v.view_name, t.table_name) as table_name,
                'SEQ_HALO_DB_LOG'              as sequence_name,
                'PK'                           as pk_column_name,
                num_rows,
                logging,
                partitioned
            from
                     user_views v
                join user_tables t on ( ( replace(t.table_name, k_table_name || '_', k_view_base_name || '_') = v.view_name ) )
            where
                v.view_name like k_view_base_name || '_%'
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name ) )
        when matched then update
        set tgt.num_rows = src.num_rows,
            tgt.logging = src.logging,
            tgt.partitioned = src.partitioned
        when not matched then
        insert (
            tgt.table_owner,
            tgt.table_name,
            tgt.sequence_name,
            tgt.pk_column_name,
            tgt.num_rows,
            tgt.logging,
            tgt.partitioned )
        values
            ( src.table_owner,
              src.table_name,
              src.sequence_name,
              src.pk_column_name,
              src.num_rows,
              src.logging,
              src.partitioned );

        commit;
    end update_log_tbl_metadata;

    procedure capture is
    begin
        log_debug('CAPTURE', 'BEGIN');
        dedup;
        update_status;
        detect_tbls_cols;
        detect_pks;
        detect_sequences;   -- Depends on PK
        if k_has_apex then
         -- Not in Mart!
            detect_main_page;
            detect_pages;
        end if;
        detect_pk_triggers;
        detect_audit_triggers;
        set_mart_name_maps;
        log_debug('CAPTURE', 'END');
    end capture;

    procedure copy_indexes (
        p_index_from_schema in varchar2,
        p_table_from_schema in varchar2,
        p_index_to_schema   in varchar2,
        p_table_to_schema   in varchar2,
        p_table_pattern     in varchar2
    ) is
    begin
        log_debug('COPY_INDEXES', 'BEGIN');

--      FOR c_idx IN
--      (
--         SELECT
--            'CREATE ' || CASE WHEN I.UNIQUENESS = 'UNIQUE' THEN 'UNIQUE ' ELSE '' END || 'INDEX "' || p_Index_To_Schema || '"."' || I.INDEX_NAME || '" ON "' || p_Table_To_Schema || '"."' || I.TABLE_NAME || '" (' || LISTAGG(IC.COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_POSITION) || ') LOGGING TABLESPACE ' || I.TABLESPACE_NAME || ';' SQUIRREL
--         FROM   ALL_INDEXES@HALO_OLTP I
--         JOIN   ALL_IND_COLUMNS@HALO_OLTP IC ON IC.TABLE_OWNER = I.TABLE_OWNER AND IC.TABLE_NAME = I.TABLE_NAME AND I.INDEX_NAME = IC.INDEX_NAME
--         WHERE  I.OWNER = NVL(p_Index_From_Schema, I.OWNER)
--         AND    I.TABLE_OWNER = NVL(p_Table_From_Schema, I.TABLE_OWNER)
--         AND    I.TABLE_NAME LIKE NVL(p_Table_Pattern, '%')
--         AND    I.TABLE_NAME NOT LIKE '%$%'
--         AND    IC.COLUMN_NAME NOT LIKE 'SYS%'
--         AND    IC.COLUMN_NAME NOT LIKE '%$%'
--         AND NOT EXISTS
--         (
--            SELECT 1
--            FROM   USER_INDEXES L
--            WHERE  L.INDEX_NAME = I.INDEX_NAME
--         )
--         GROUP BY I.OWNER, I.TABLE_OWNER, I.TABLE_NAME, I.INDEX_NAME, I.UNIQUENESS
--         ORDER BY I.TABLE_OWNER, I.TABLE_NAME, I.INDEX_NAME
--      )
--      LOOP
--         HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'COPY_INDEXES', p_Cmd => c_idx.SQUIRREL);
--      END LOOP;

        log_debug('COPY_INDEXES', 'END');
    end copy_indexes;

   -- **** SUCKER! ****

    function get_ddl (
        p_type   in varchar2,
        p_schema in varchar2,
        p_name   in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DDL', 'BEGIN');
        v_result := dbms_metadata.get_ddl(
            object_type => upper(trim(p_type)),
            name        => trim(p_name),
            schema      => trim(p_schema)
        );

        log_debug('GET_DDL', 'END');
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DDL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_ddl;

    function get_remote_ddl (
        p_type   in varchar2,
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_REMOTE_DDL', 'BEGIN');
        execute immediate ( 'SELECT dbms_metadata.get_ddl (object_type => UPPER(TRIM('
                            || p_type
                            || ')), name => TRIM('
                            || p_name
                            || '), schema => TRIM('
                            || p_schema
                            || ')) FROM DUAL@'
                            || trim(p_dblink) || ';' )
        into v_result;

        log_debug('GET_REMOTE_DDL', 'END');
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_REMOTE_DDL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_remote_ddl;

    procedure pull_tables (
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    ) is
        c_tabs       sys_refcursor;
        v_table_name varchar2(2000 char);
        v_ddl        clob;
        v_count      number;
    begin
        log_debug('PULL_TABLES', 'BEGIN');
        if p_schema is not null then
            open c_tabs for 'SELECT T.TABLE_NAME FROM ALL_TABLES@'
                            || trim(p_dblink)
                            || ' T WHERE T.OWNER='
                            || p_schema
                            || ';';

        else
            open c_tabs for 'SELECT T.TABLE_NAME FROM USER_TABLES@'
                            || trim(p_dblink)
                            || ' T;';

        end if;

        loop
            fetch c_tabs into v_table_name;
            exit when c_tabs%notfound;
            select
                count(1)
            into v_count
            from
                user_tables t
            where
                t.table_name = v_table_name;

            if v_count = 0 then
                v_ddl := get_remote_ddl(
                    p_type   => 'TABLE',
                    p_schema => p_schema,
                    p_name   => v_table_name,
                    p_dblink => p_dblink
                );

                halo_db_util.exec_no_err_commit(
                    p_modulename  => k_module_name,
                    p_packagename => k_package_name,
                    p_procname    => 'PULL_TABLES',
                    p_cmd         => v_ddl
                );

            end if;

        end loop;

        close c_tabs;
        log_debug('PULL_TABLES', 'END');
    end pull_tables;

    procedure pull_views (
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    ) is
        c_tabs      sys_refcursor;
        v_view_name varchar2(2000 char);
        v_ddl       clob;
    begin
        log_debug('PULL_VIEWS', 'BEGIN');
        if p_schema is not null then
            open c_tabs for 'SELECT T.OBJECT_NAME AS VIEW_NAME FROM ALL_OBJECTS@'
                            || trim(p_dblink)
                            || ' T WHERE T.OWNER='
                            || p_schema
                            || ' AND T.OBJECT_TYPE=''VIEW'';';

        else
            open c_tabs for 'SELECT T.OBJECT_NAME AS VIEW_NAME FROM USER_OBJECTS@'
                            || trim(p_dblink)
                            || ' T WHERE T.OBJECT_TYPE=''VIEW'';';

        end if;

        loop
            fetch c_tabs into v_view_name;
            exit when c_tabs%notfound;
            v_ddl := get_remote_ddl(
                p_type   => 'VIEW',
                p_schema => p_schema,
                p_name   => v_view_name,
                p_dblink => p_dblink
            );

            v_ddl := regexp_replace(v_ddl, 'CREATE VIEW', 'CREATE OR REPLACE VIEW');
            halo_db_util.exec_no_err_commit(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'PULL_VIEWS',
                p_cmd         => v_ddl
            );

        end loop;

        close c_tabs;
        log_debug('PULL_VIEWS', 'END');
    end pull_views;

    function generate_view (
        p_table_owner in varchar2,
        p_syn_owner   in varchar2,
        p_table       in varchar2
    ) return clob is

      -- Params
        v_table_owner varchar2(2000 char) := upper(trim(p_table_owner));
        v_syn_owner   varchar2(2000 char) := upper(trim(p_syn_owner));

      -- Vars
        v_sql_view    clob;
        v_sql_syn     clob;
        v_sql_grant   clob;
        v_result      clob;
        v_count       number;
        v_entity_col  number;
        v_line        varchar2(4000 char);
    begin
        log_debug('GENERATE_VIEW', 'BEGIN');
        log_info('GENERATE_VIEW', 'Generating View for table: ' || p_table);

      -- Init CLOB
        v_result := '';
        v_sql_view := 'CREATE OR REPLACE FORCE VIEW '
                      || v_table_owner
                      || '.VW_'
                      || p_table
                      || chr(13)
                      || chr(10)
                      || '(';

      -- Append all of the columns
        v_count := 0;
        v_entity_col := 0;
        for c_col in (
            select
                case
                    when c.column_name <> upper(trim(c.column_name)) then
                        '"'
                        || c.column_name
                        || '"'
                    else
                        upper(trim(c.column_name))
                end as field_name
            from
                all_tab_cols c
            where
                    c.owner = v_table_owner
                and c.table_name = p_table
                and nvl(
                    upper(trim(c.hidden_column)),
                    'NO'
                ) <> 'YES'
                and c.column_name not like '%$%' escape '\'
            order by
                decode(c.column_name,
                       'PK',
                       -10,
                       'ID',
                       -9,
                       c.table_name || '_ID',
                       -8,
                       c.table_name || '_PK',
                       -8,
                       'ID_' || c.table_name,
                       -8,
                       'PK_' || c.table_name,
                       -8,
                       c.table_name
                       || '_DELETE_LOG'
                       || '_ID',
                       -7,
                       c.table_name
                       || '_DELETE_LOG'
                       || '_PK',
                       -7,
                       'ID_'
                       || c.table_name
                       || '_DELETE_LOG',
                       -7,
                       'PK_'
                       || c.table_name
                       || '_DELETE_LOG',
                       -7,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_ID',
                       -6,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG'
                       || '_PK',
                       -6,
                       'ID_'
                       || replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG',
                       -6,
                       'PK_'
                       || replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG',
                       -6,
                       'NULLIFIED_DATE',
                       1000,
                       'LAST_MODIFIED_DATE',
                       1001,
                       'ENTITY_ID',
                       1002,
                       c.column_id) asc,
                c.column_name
        ) loop
            v_count := v_count + 1;
            if c_col.field_name = 'ENTITY_ID' then
            -- Redundant in Mart; no ENTITY_ID
                v_entity_col := 1;
            end if;
            if v_count > 1 then
                v_line := ','
                          || chr(13)
                          || chr(10)
                          || '   '
                          || c_col.field_name;
            else
                v_line := chr(13)
                          || chr(10)
                          || '   '
                          || c_col.field_name;
            end if;

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end loop;

        v_line := chr(13)
                  || chr(10)
                  || ') '
                  || chr(13)
                  || chr(10)
                  || 'AS '
                  || chr(13)
                  || chr(10)
                  || 'SELECT ';

        dbms_lob.writeappend(v_sql_view,
                             length(v_line),
                             v_line);

      -- Append all of the columns
        v_count := 0;
        for c_col in (
            select
                case
                    when c.column_name <> upper(trim(c.column_name)) then
                        '"'
                        || c.column_name
                        || '"'
                    else
                        upper(trim(c.column_name))
                end as field_name
            from
                all_tab_cols c
            where
                    c.owner = v_table_owner
                and c.table_name = p_table
                and nvl(
                    upper(trim(c.hidden_column)),
                    'NO'
                ) <> 'YES'
                and c.column_name not like '%$%' escape '\'
            order by
                decode(c.column_name,
                       'PK',
                       -10,
                       'ID',
                       -9,
                       c.table_name || '_ID',
                       -8,
                       c.table_name || '_PK',
                       -8,
                       'ID_' || c.table_name,
                       -8,
                       'PK_' || c.table_name,
                       -8,
                       c.table_name
                       || '_DELETE_LOG'
                       || '_ID',
                       -7,
                       c.table_name
                       || '_DELETE_LOG'
                       || '_PK',
                       -7,
                       'ID_'
                       || c.table_name
                       || '_DELETE_LOG',
                       -7,
                       'PK_'
                       || c.table_name
                       || '_DELETE_LOG',
                       -7,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_ID',
                       -6,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG'
                       || '_PK',
                       -6,
                       'ID_'
                       || replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG',
                       -6,
                       'PK_'
                       || replace(c.table_name, '_DELETE_LOG', '')
                       || '_DELETE_LOG',
                       -6,
                       'NULLIFIED_DATE',
                       1000,
                       'LAST_MODIFIED_DATE',
                       1001,
                       'ENTITY_ID',
                       1002,
                       c.column_id) asc,
                c.column_name
        ) loop
            v_count := v_count + 1;
            if v_count > 1 then
                v_line := ','
                          || chr(13)
                          || chr(10)
                          || '   SRC.'
                          || c_col.field_name;

            else
                v_line := chr(13)
                          || chr(10)
                          || '   SRC.'
                          || c_col.field_name;
            end if;

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end loop;

        v_line := chr(13)
                  || chr(10)
                  || 'FROM   '
                  || v_table_owner
                  || '.'
                  || p_table
                  || ' SRC ';

        if v_entity_col > 0 then
         -- Redundant in Mart; no ENTITY_ID
            v_line := v_line
                      || chr(13)
                      || chr(10)
                      || 'WHERE  SRC.ENTITY_ID = 1 '
                      || chr(13)
                      || chr(10)
                      || 'OR     SRC.ENTITY_ID = SYS_CONTEXT (''halo_ctx'', ''HALO_ENTITY_ID'')'
                      || ';'
                      || chr(13)
                      || chr(10);
        end if;

        dbms_lob.writeappend(v_sql_view,
                             length(v_line),
                             v_line);

      -- Init result as View
        v_result := v_sql_view;

      -- Append trailing / and newline separator between objects
        v_result := concat(v_result,
                           '/'
                           || chr(13)
                           || chr(10)
                           || chr(13)
                           || chr(10));

      -- Grant permissions for HALO to see the view only
        log_info('GENERATE_VIEW', 'Granting privileges on: '
                                  || v_table_owner
                                  || '.VW_'
                                  || p_table);
        v_sql_grant := 'GRANT DELETE, INSERT, SELECT, UPDATE ON '
                       || v_table_owner
                       || '.VW_'
                       || p_table
                       || ' TO '
                       || v_syn_owner
                       || ';'
                       || chr(13)
                       || chr(10);

        dbms_lob.writeappend(v_result,
                             length(v_sql_grant),
                             v_sql_grant);

      -- Grant permissions for INTERFACE_DATAMART to see the view only
        log_info('GENERATE_VIEW', 'Granting privileges on: '
                                  || v_table_owner
                                  || '.VW_'
                                  || p_table);
        v_sql_grant := 'GRANT SELECT ON '
                       || v_table_owner
                       || '.VW_'
                       || p_table
                       || ' TO '
                       || k_user_name_interface_etl
                       || ';'
                       || chr(13)
                       || chr(10)
                       || chr(13)
                       || chr(10);

        dbms_lob.writeappend(v_result,
                             length(v_sql_grant),
                             v_sql_grant);

      -- Create Synonym in HALO, pointing to the view in HALODB
        log_info('GENERATE_VIEW', 'Creating Synonym for view: '
                                  || v_table_owner
                                  || '.VW_'
                                  || p_table);
        v_sql_syn := 'CREATE OR REPLACE SYNONYM '
                     || v_syn_owner
                     || '.'
                     || p_table
                     || ' FOR '
                     || v_table_owner
                     || '.VW_'
                     || p_table
                     || ';'
                     || chr(13)
                     || chr(10)
                     || chr(13)
                     || chr(10);

        dbms_lob.writeappend(v_result,
                             length(v_sql_syn),
                             v_sql_syn);
        return v_result;
        log_debug('GENERATE_VIEW', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_VIEW',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_view;

    function generate_views (
        p_table_owner in varchar2,
        p_syn_owner   in varchar2,
        p_pattern     in varchar2
    ) return clob is

      -- Params
        v_table_owner varchar2(2000 char) := upper(trim(p_table_owner));
        v_syn_owner   varchar2(2000 char) := upper(trim(p_syn_owner));

      -- Vars
        v_sql_view    clob;
        v_result      clob;
    begin
        log_debug('GENERATE_VIEWS', 'BEGIN');

      -- Init clob
        v_result := '-- Generated by DDL_UTIL on '
                    || to_char(current_timestamp, 'rrrr/mm/dd hh24:mi:ss')
                    || chr(13)
                    || chr(10)
                    || chr(13)
                    || chr(10);

        for c_tbl in (
            select
                t.owner,
                t.table_name
            from
                all_tables t
            where
                    t.owner = v_table_owner
                and upper(t.table_name) like upper(trim(nvl(p_pattern, '%')))
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and t.table_name not in ( 'GOM_LV' )  -- Exclusion list!
         -- It might be possible to make a subquery which checks for:
         -- Views which dont exist (easy, done)
         -- Views which are broken (tricky?)
         -- Views which are out of sync / missing columns (complex!)
   --      AND NOT EXISTS
   --      (
   --         -- Not generated (comment this block out to regenerate and replace)
   --         SELECT 1
   --         FROM   ALL_VIEWS V
   --         WHERE  V.OWNER = v_Table_Owner
   --         AND    V.VIEW_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a physical table, or view, in HALO
   --         SELECT 1
   --         FROM   ALL_TABLES T2
   --         WHERE  T2.OWNER = v_Syn_Owner
   --         AND    T2.TABLE_NAME = T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a synonym of the same name as the new view, in HALO
   --         SELECT 1
   --         FROM   ALL_SYNONYMS S
   --         WHERE  S.OWNER = v_Syn_Owner
   --         AND    S.SYNONYM_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND EXISTS
   --      (
   --         -- Table has an ENTITY_ID column
   --         SELECT 1
   --         FROM   ALL_TAB_COLS AC2
   --         WHERE  AC2.OWNER = T.OWNER
   --         AND    AC2.TABLE_NAME = T.TABLE_NAME     
   --         AND    AC2.COLUMN_NAME = 'ENTITY_ID'
   --      )
   --   AND EXISTS
   --   (
   --      SELECT 1
   --      FROM   ALL_VIEWS V
   --      JOIN   ALL_TAB_COLS C ON V.OWNER = C.OWNER AND V.VIEW_NAME = C.TABLE_NAME
   --      WHERE  T.OWNER = V.OWNER
   --      AND    'VW_' || T.TABLE_NAME = V.VIEW_NAME
   --      AND    V.VIEW_NAME LIKE 'VW_%'
   --      AND    C.COLUMN_NAME LIKE '%$%'
   --   )
            group by
                t.owner,
                t.table_name
            order by
                t.owner,
                t.table_name
        ) loop
            v_sql_view := generate_view(v_table_owner, v_syn_owner, c_tbl.table_name);
            dbms_lob.writeappend(v_result,
                                 length(v_sql_view),
                                 v_sql_view);
        end loop;

        return v_result;
        log_debug('GENERATE_VIEWS', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_VIEWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_views;

   -- for ETL
    function generate_delete_log_trg (
        p_table_owner in varchar2,
        p_table       in varchar2
    ) return clob is
        v_sql            clob;
        v_delete_log_fks varchar2(4000 char);
        v_main_table_pks varchar2(4000 char);
    begin
        log_debug('GENERATE_DELETE_LOG_TRG', 'BEGIN');
        log_info('GENERATE_DELETE_LOG_TRG', 'Generating Trigger for table: ' || p_table);
        v_delete_log_fks := get_parent_keys(
            p_table_owner => p_table_owner,
            p_table_name  => p_table || '_DELETE_LOG',
            p_prefix      => ''
        );

        v_main_table_pks := nvl(
            get_surrogate_keys(
                p_table_owner => p_table_owner,
                p_table_name  => p_table,
                p_prefix      => ':OLD.'
            ),
            ':OLD.'
            || p_table
            || '_ID'
        );

        v_sql := '';
        v_sql := v_sql
                 || 'CREATE OR REPLACE TRIGGER '
                 || p_table_owner
                 || '.TRG_'
                 || p_table
                 || '_DELETED '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || 'BEFORE DELETE ON '
                 || p_table_owner
                 || '.'
                 || p_table
                 || ' FOR EACH ROW '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || 'BEGIN '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || '   INSERT INTO '
                 || p_table
                 || '_DELETE_LOG (PK, '
                 || v_delete_log_fks
                 || ', DELETED_ROWID, DELETED_BY, SESSION_ID, DELETED_TIMESTAMP) '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || '   VALUES (HALO.SEQ_'
                 || p_table
                 || '_DELETE_LOG_PK.nextVal, '
                 || v_main_table_pks
                 || ', :OLD.ROWID, v(''APP_USER''), dbms_session.unique_session_id, CURRENT_TIMESTAMP); '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql
                 || 'END; '
                 || chr(13)
                 || chr(10);

        v_sql := v_sql || '/';
        return v_sql;
        log_debug('GENERATE_DELETE_LOG_TRG', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DELETE_LOG_TRG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_delete_log_trg;

    function generate_delete_log_trgs (
        p_table_owner in varchar2,
        p_pattern     in varchar2,
        p_compile     in boolean
    ) return clob is

      -- Params
        v_table_owner varchar2(2000 char) := upper(trim(p_table_owner));

      -- Vars
        v_sql_view    clob;
        v_result      clob;
    begin
        log_debug('GENERATE_DELETE_LOG_TRGS', 'BEGIN');

      -- Init clob
        v_result := '-- Generated by DDL_UTIL on '
                    || to_char(current_timestamp, 'rrrr/mm/dd hh24:mi:ss')
                    || chr(13)
                    || chr(10)
                    || chr(13)
                    || chr(10);

        for c_tbl in (
            select
                t.owner,
                t.table_name
            from
                all_tables t
            where
                    t.owner = v_table_owner
                and upper(t.table_name) like upper(trim(nvl(p_pattern, '%'))) escape '\'
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and t.table_name not in ( 'GOM_LV' )  -- Exclusion list!
            group by
                t.owner,
                t.table_name
            order by
                t.owner,
                t.table_name
        ) loop
            v_sql_view := generate_delete_log_trg(v_table_owner, c_tbl.table_name);
            if p_compile then
                begin
                    execute immediate ( v_sql_view );
                    exit;
                exception
                    when others then
                        log_error('GENERATE_DELETE_LOG_TRGS',
                                  'Error compiling ETL view for table: "'
                                  || v_table_owner
                                  || '.'
                                  || c_tbl.table_name
                                  || '" exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            else
                dbms_lob.writeappend(v_result,
                                     length(v_sql_view),
                                     v_sql_view);
            end if;

        end loop;

        return v_result;
        log_debug('GENERATE_DELETE_LOG_TRGS', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DELETE_LOG_TRGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_delete_log_trgs;

    function generate_delete_log_trgs (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    ) return clob is
    begin
        return generate_delete_log_trgs(
            p_table_owner => p_table_owner,
            p_pattern     => p_pattern,
            p_compile     => false
        );
    end generate_delete_log_trgs;

    function generate_etl_delete_log_inserts (
        p_table_owner in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('ETL_DELETE_LOG_INSERTS', 'BEGIN');
        v_result := '';
        for c_sql in (
            select
                '      INSERT /*+ APPEND FULL(SRC) NO_INDEX */ INTO '
                || t.table_name
                || ' TGT '
                || chr(13)
                || chr(10)
                || '         (TGT.PK, TGT.'
                || replace(t.table_name, '_DELETE_LOG', '')
                || '_ID, TGT.DELETED_BY, TGT.DELETED_ROWID, TGT.DELETED_TIMESTAMP, TGT.SESSION_ID)'
                || chr(13)
                || chr(10)
                || '      SELECT'
                || chr(13)
                || chr(10)
                || '         SRC.PK, SRC.'
                || replace(t.table_name, '_DELETE_LOG', '')
                || '_ID, SRC.DELETED_BY, SRC.DELETED_ROWID, SRC.DELETED_TIMESTAMP, SRC.SESSION_ID'
                || chr(13)
                || chr(10)
                || '      FROM  VW_'
                || t.table_name
                || '@HALO_OLTP SRC'
                || chr(13)
                || chr(10)
                || '      WHERE ((SRC.DELETED_TIMESTAMP < to_date(p_start_date)) OR (SRC.DELETED_TIMESTAMP IS NULL));'
                || chr(13)
                || chr(10)
                || '      COMMIT;'
                || chr(13)
                || chr(10) as squirrel
            from
                user_tables t
            where
                t.table_name like '%\_DELETE\_LOG' escape '\'
            order by
                t.table_name
        ) loop
            v_result := v_result
                        || c_sql.squirrel
                        || chr(13)
                        || chr(10);
        end loop;

        return v_result;
        log_debug('ETL_DELETE_LOG_INSERTS', 'END');
    end generate_etl_delete_log_inserts;

    function generate_etl_view (
        p_table_owner in varchar2,
        p_table       in varchar2
    ) return clob is

      -- Params
        v_table_owner varchar2(2000 char) := upper(trim(p_table_owner));

      -- Vars
        v_sql_view    clob;
        v_result      clob;
        v_count       number;
        v_entity_col  number;
        v_pk_col      varchar2(4000 char);
        v_mart_name   varchar2(4000 char);
        v_line        varchar2(4000 char);
    begin
        log_debug('GENERATE_ETL_VIEW', 'BEGIN');
        log_info('GENERATE_ETL_VIEW', 'Generating View for table: ' || p_table);

      -- Get PK for table
        begin
            select
                t.pk_column_name,
                t.table_name_mart
            into
                v_pk_col,
                v_mart_name
            from
                table_ddl_metadata t
            where
                    t.table_owner = v_table_owner
                and t.table_name = p_table;

        exception
            when others then
                v_pk_col := null;
        end;

      -- Init CLOB
        v_result := '';
        v_sql_view := 'CREATE OR REPLACE FORCE VIEW '
                      || k_user_name_interface_etl
                      || '.VW_'
                      || nvl(v_mart_name, p_table)
                      || chr(13)
                      || chr(10)
                      || '(';

      -- Append all of the columns
        v_count := 0;
        v_entity_col := 0;
        for c_col in (
            select
                case
                    when c.column_name <> upper(trim(c.column_name)) then
                        '"'
                        || c.column_name
                        || '"'
                    else
                        upper(trim(c.column_name))
                end as field_name
            from
                all_tab_cols c
            where
                    c.owner = v_table_owner
                and c.table_name = 'VW_' || p_table
                and nvl(
                    upper(trim(c.hidden_column)),
                    'NO'
                ) <> 'YES'
                and c.column_name not like '%$%' escape '\'
                and c.column_name not like 'ZZ\_%' escape '\'
                and c.column_name not in ( 'ENTITY_ID' )
            order by
                decode(c.column_name,
                       v_pk_col,
                       10,
                       'ID',
                       10,
                       'PK',
                       10,
                       c.table_name || '_ID',
                       10,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_ID',
                       20,
                       'MASTER_ID',
                       30,
                       'REVISION',
                       31,
                       case
                           when regexp_substr(c.column_name, '_ID$') = '_ID' then
                               c.column_name
                       end,
                       25,
                       'SEQ_NUM',
                       50,
                       'SORT_ORDER',
                       60,
                       'LAST_MODIFIED_DATE',
                       9000060,
                       'SOURCE_ROWID',
                       9000070,
                       'ENTITY_ID',
                       9000080,
                       100),
                c.column_name
        ) loop
            v_count := v_count + 1;
            if c_col.field_name = 'ENTITY_ID' then
                v_entity_col := 1;
            end if;
            if v_count > 1 then
                v_line := ',';
            else
                v_line := '';
            end if;

            v_line := v_line
                      || chr(13)
                      || chr(10)
                      || '   '
                      ||
                case c_col.field_name
                    when 'ID' then
                        '"ID"'
                    else
                        c_col.field_name
                end;

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end loop;

        if p_table not like '%\_DELETE\_LOG' escape '\' then
            v_line := ','
                      || chr(13)
                      || chr(10)
                      || '   SOURCE_ROWID';

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end if;

      --   SELECT *
      --   FROM
      --   (
      --      SELECT WF_ID, WF_NAME, WF_CREATETIME, WF_LASTCHANGED, WF_RECORDPREFIX, LAST_MODIFIED_DATE, ENTITY_ID,
      --             ROW_NUMBER() OVER (PARTITION BY WF_ID ORDER BY ENTITY_ID DESC) RN
      --      FROM   GOM_WF
      --      WHERE  WF_ID = 2087
      --      AND    ENTITY_ID IN (1, 3)
      --   )
      --   WHERE RN = 1;

        v_line := chr(13)
                  || chr(10)
                  || ') '
                  || chr(13)
                  || chr(10)
                  || 'AS '
                  || chr(13)
                  || chr(10)
                  || 'SELECT ';

        dbms_lob.writeappend(v_sql_view,
                             length(v_line),
                             v_line);

      -- Append all of the columns
        v_count := 0;
        for c_col in (
            select
                case
                    when c.column_name <> upper(trim(c.column_name)) then
                        '"'
                        || c.column_name
                        || '"'
                    else
                        upper(trim(c.column_name))
                end as field_name
            from
                all_tab_cols c
            where
                    c.owner = v_table_owner
                and c.table_name = 'VW_' || p_table
                and nvl(
                    upper(trim(c.hidden_column)),
                    'NO'
                ) <> 'YES'
                and c.column_name not like '%$%' escape '\'
                and c.column_name not like 'ZZ\_%' escape '\'
                and c.column_name not in ( 'ENTITY_ID' )
            order by
                decode(c.column_name,
                       v_pk_col,
                       10,
                       'ID',
                       10,
                       'PK',
                       10,
                       c.table_name || '_ID',
                       10,
                       replace(c.table_name, '_DELETE_LOG', '')
                       || '_ID',
                       20,
                       'MASTER_ID',
                       30,
                       'REVISION',
                       31,
                       case
                           when regexp_substr(c.column_name, '_ID$') = '_ID' then
                               c.column_name
                       end,
                       25,
                       'SEQ_NUM',
                       50,
                       'SORT_ORDER',
                       60,
                       'LAST_MODIFIED_DATE',
                       9000060,
                       'SOURCE_ROWID',
                       9000070,
                       'ENTITY_ID',
                       9000080,
                       100),
                c.column_name
        ) loop
            v_count := v_count + 1;
            if v_count > 1 then
                v_line := ',';
            else
                v_line := '';
            end if;

            v_line := v_line
                      || chr(13)
                      || chr(10)
                      || '   SRC.'
                      ||
                case c_col.field_name
                    when 'ID' then
                        '"ID"'
                    else
                        c_col.field_name
                end;

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end loop;

        if p_table not like '%\_DELETE\_LOG' escape '\' then
            v_line := ','
                      || chr(13)
                      || chr(10)
                      || '   SRC.ROWID AS SOURCE_ROWID';

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);
        end if;

      -- Add FROM clause
        v_line := chr(13)
                  || chr(10)
                  || 'FROM   '
                  || v_table_owner
                  || '.VW_'
                  || p_table
                  || ' SRC;'
                  || chr(13)
                  || chr(10)
                  || '/'
                  || chr(13)
                  || chr(10);

        dbms_lob.writeappend(v_sql_view,
                             length(v_line),
                             v_line);

      -- Init result as View
        v_result := v_sql_view;

      -- Append trailing / and newline separator between objects
      --v_result := CONCAT(v_result, '/' || CHR(13) || CHR(10));
        v_result := concat(v_result,
                           chr(13)
                           || chr(10));

        return v_result;
        log_debug('GENERATE_ETL_VIEW', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_ETL_VIEW',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_etl_view;

    function generate_etl_views (
        p_table_owner in varchar2,
        p_pattern     in varchar2,
        p_compile     in boolean
    ) return clob is

      -- Params
        v_table_owner varchar2(2000 char) := upper(trim(p_table_owner));

      -- Vars
        v_sql_view    clob;
        v_result      clob;
    begin
        log_debug('GENERATE_ETL_VIEWS', 'BEGIN');

      -- Init clob
        v_result := '-- Generated by DDL_UTIL on '
                    || to_char(current_timestamp, 'rrrr/mm/dd hh24:mi:ss')
                    || chr(13)
                    || chr(10)
                    || chr(13)
                    || chr(10);

        for c_tbl in (
            select
                t.owner,
                t.table_name
            from
                all_tables t
            where
                    t.owner = v_table_owner
                and upper(t.table_name) like upper(trim(nvl(p_pattern, '%')))
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
                and t.table_name not in ( 'GOM_LV' )  -- Exclusion list!
         -- It might be possible to make a subquery which checks for:
         -- Views which dont exist (easy, done)
         -- Views which are broken (tricky?)
         -- Views which are out of sync / missing columns (complex!)
   --      AND NOT EXISTS
   --      (
   --         -- Not generated (comment this block out to regenerate and replace)
   --         SELECT 1
   --         FROM   ALL_VIEWS V
   --         WHERE  V.OWNER = v_Table_Owner
   --         AND    V.VIEW_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a physical table, or view, in HALO
   --         SELECT 1
   --         FROM   ALL_TABLES T2
   --         WHERE  T2.OWNER = v_Syn_Owner
   --         AND    T2.TABLE_NAME = T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a synonym of the same name as the new view, in HALO
   --         SELECT 1
   --         FROM   ALL_SYNONYMS S
   --         WHERE  S.OWNER = v_Syn_Owner
   --         AND    S.SYNONYM_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND EXISTS
   --      (
   --         -- Table has an ENTITY_ID column
   --         SELECT 1
   --         FROM   ALL_TAB_COLS AC2
   --         WHERE  AC2.OWNER = T.OWNER
   --         AND    AC2.TABLE_NAME = T.TABLE_NAME     
   --         AND    AC2.COLUMN_NAME = 'ENTITY_ID'
   --      )
   --   AND EXISTS
   --   (
   --      SELECT 1
   --      FROM   ALL_VIEWS V
   --      JOIN   ALL_TAB_COLS C ON V.OWNER = C.OWNER AND V.VIEW_NAME = C.TABLE_NAME
   --      WHERE  T.OWNER = V.OWNER
   --      AND    'VW_' || T.TABLE_NAME = V.VIEW_NAME
   --      AND    V.VIEW_NAME LIKE 'VW\_%' ESCAPE '\'
   --      AND    C.COLUMN_NAME LIKE '%$%' ESCAPE '\'
   --   )
            group by
                t.owner,
                t.table_name
            order by
                t.owner,
                t.table_name
        ) loop
            v_sql_view := generate_etl_view(v_table_owner, c_tbl.table_name);
            if p_compile then
                begin
                    execute immediate ( v_sql_view );
                    exit;
                exception
                    when others then
                        log_error('GENERATE_ETL_VIEWS',
                                  'Error compiling ETL view for table: "'
                                  || v_table_owner
                                  || '.'
                                  || c_tbl.table_name
                                  || '" exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            else
                dbms_lob.writeappend(v_result,
                                     length(v_sql_view),
                                     v_sql_view);
            end if;

        end loop;

        return v_result;
        log_debug('GENERATE_ETL_VIEWS', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_ETL_VIEWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_etl_views;

    function generate_etl_views (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    ) return clob is
    begin
        return generate_etl_views(
            p_table_owner => p_table_owner,
            p_pattern     => p_pattern,
            p_compile     => false
        );
    end generate_etl_views;

   -- DANGER:  This loses all of the custom decodes, etc.
    procedure generate_etl_views_and_compile (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    ) is
        v_result clob;
    begin
        log_debug('GENERATE_ETL_VIEWS_AND_COMPILE', 'BEGIN');
        v_result := generate_etl_views(
            p_table_owner => p_table_owner,
            p_pattern     => p_pattern,
            p_compile     => true
        );

        log_debug('GENERATE_ETL_VIEWS_AND_COMPILE', 'END');
    end generate_etl_views_and_compile;

    function generate_record_insert (
        p_table_owner in varchar2,
        p_table_name  in varchar2,
        p_rowid       in varchar2,
        p_pk_seq_name in varchar2
    ) return clob is

        v_table_owner varchar2(256 char) := trim(p_table_owner);
        v_table_name  varchar2(256 char) := trim(p_table_name);
        v_rowid       varchar2(50 char) := trim(p_rowid);
        v_pk_col_name varchar2(256 char);
        v_pk_seq_name varchar2(256 char) := trim(p_pk_seq_name);
        v_sql         varchar2(4000 char);
        v_result      clob;
        v_last_nn_col number;
        type t_names is
            table of varchar2(4000 char) index by pls_integer;
        v_col_names   t_names;
        v_col_values  t_names;
        v_col_types   t_names;
    begin
        log_debug('GENERATE_RECORD_INSERT', 'BEGIN');

      -- Get PK column
        if v_pk_seq_name is not null then
            select
                trim(cc.column_name) as col_name
            into v_pk_col_name
            from
                     all_constraints c
                join all_cons_columns cc on c.owner = cc.owner
                                            and c.constraint_name = cc.constraint_name
            where
                    c.owner = 'HALODB'
                and c.table_name = 'GOM_LV'
                and c.constraint_type = 'P';

        end if;

      -- Get Column Names and Types
        select
            trim(cc.column_name) as col_name,
            trim(cc.data_type)   as data_type
        bulk collect
        into
            v_col_names,
            v_col_types
        from
            all_tab_cols cc
        where
                cc.owner = v_table_owner
            and cc.table_name = v_table_name
            and cc.virtual_column = 'NO'
            and cc.column_name not like 'SYS%' escape '\'
        order by
            cc.column_id,
            cc.column_name;

      -- Build a SELECT with all of the column names into an array
        for c_col in v_col_names.first..v_col_names.last loop
            v_sql := 'SELECT ';
            case substr(
                v_col_types(c_col),
                1,
                4
            )
                when 'DATE' then
                    v_sql := v_sql
                             || 'TO_CHAR("'
                             || v_col_names(c_col)
                             || '", ''RRRR/MM/DD HH24:MI:SS'') AS "'
                             || v_col_names(c_col)
                             || '"';
                when 'TIME' then
                    v_sql := v_sql
                             || 'TO_CHAR("'
                             || v_col_names(c_col)
                             || '", ''RRRR/MM/DD HH24:MI:SS'') AS "'
                             || v_col_names(c_col)
                             || '"';
                else
                    v_sql := v_sql
                             || 'TO_CHAR("'
                             || v_col_names(c_col)
                             || '") AS "'
                             || v_col_names(c_col)
                             || '" ';
            end case;

            v_sql := v_sql
                     || ' FROM "'
                     || v_table_name
                     || '" T WHERE T.ROWID = '''
                     || v_rowid
                     || '''';

         -- Execute the SELECT to get the column value into the array
            begin
                log_debug('GENERATE_RECORD_INSERT', 'Executing query: ' || v_sql);
                execute immediate ( v_sql )
                into
                    v_col_values
                (c_col);
                if v_col_values(c_col) is not null then
                    v_last_nn_col := c_col;
                end if;
            exception
                when others then
                    log_error('GENERATE_RECORD_INSERT',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;

        end loop;

      -- Build an INSERT statement, with the column names
        v_result := 'INSERT INTO "'
                    || v_table_owner
                    || '"."'
                    || v_table_name
                    || '" (';
        for c_col in v_col_names.first..v_col_names.last loop
         -- If value IS NOT NULL, or this col has a Sequence assigned, then include
            if ( v_col_values(c_col) is not null )
            or ( v_col_names(c_col) = v_pk_col_name ) then
            -- Append the value
                v_result := v_result
                            || '"'
                            || v_col_names(c_col)
                            || '"';
            -- If not the last column having a value
                if c_col < v_last_nn_col then
               -- Append a comma
                    v_result := v_result || ', ';
                end if;
            end if;
        end loop;

      -- Build an INSERT statement, with the values
        v_result := v_result || ') VALUES (';
        for c_col in v_col_values.first..v_col_values.last loop
         -- If the column is the PK, and we have a Sequence assigned
            if v_col_names(c_col) = v_pk_col_name then
                v_result := v_result
                            || ''
                            || v_pk_seq_name
                            || '.nextVal';
            else
            -- If value IS NOT NULL, include
                if v_col_values(c_col) is not null then
                    case substr(
                        v_col_types(c_col),
                        1,
                        4
                    )
                        when 'DATE' then
                            v_result := v_result
                                        || 'TO_DATE('''
                                        || v_col_values(c_col)
                                        || ''', ''RRRR/MM/DD HH24:MI:SS'')';
                        when 'TIME' then
                            v_result := v_result
                                        || 'TO_TIMESTAMP('''
                                        || v_col_values(c_col)
                                        || ''', ''RRRR/MM/DD HH24:MI:SS'')';
                        when 'NUMB' then
                            v_result := v_result || v_col_values(c_col);
                        else
                            v_result := v_result
                                        || ''''
                                        || escape_sql(v_col_values(c_col))
                                        || '''';
                    end case;

                    if c_col < v_last_nn_col then
                        v_result := v_result || ', ';
                    end if;
                end if;
            end if;
        end loop;

        v_result := v_result || ');';
        return v_result;
        log_debug('GENERATE_RECORD_INSERT', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_RECORD_INSERT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_record_insert;

    function generate_table_inserts (
        p_table_owner     in varchar2,
        p_table_name      in varchar2,
        p_where_clause    in varchar2,
        p_order_by_clause in varchar2,
        p_pk_seq_name     in varchar2
    ) return clob is

        v_table_owner     varchar2(256 char) := trim(p_table_owner);
        v_table_name      varchar2(256 char) := trim(p_table_name);
        v_where_clause    varchar2(256 char) := trim(p_where_clause);
        v_order_by_clause varchar2(256 char) := trim(p_order_by_clause);
        v_sql             varchar2(2000 char);
        v_result          clob;
        c_recs            sys_refcursor;
        type t_rec is record (
            the_rid varchar2(100 char)
        );
        v_rec             t_rec;
    begin
        log_debug('GENERATE_TABLE_INSERTS', 'BEGIN');

      -- Prepare SQL to get all ROWIDs for all records in the table
        v_sql := 'SELECT T.ROWID AS RID '
                 || 'FROM "'
                 || v_table_owner
                 || '"."'
                 || v_table_name
                 || '" T'
                 ||
            case
                when v_where_clause is not null then
                    ' WHERE ' || v_where_clause
            end
                 ||
            case
                when v_order_by_clause is not null then
                    ' ORDER BY ' || v_order_by_clause
            end;

        log_debug('GENERATE_TABLE_INSERTS', 'SQL=' || v_sql);

      -- Open cursor for all records in table
        open c_recs for v_sql;

      -- Read all records
        v_result := '';
        loop
            fetch c_recs into v_rec;
            exit when c_recs%notfound;
         -- Generate INSERT statement for this record, and add to script
            v_result := v_result
                        || generate_record_insert(
                p_table_owner => v_table_owner,
                p_table_name  => v_table_name,
                p_rowid       => v_rec.the_rid,
                p_pk_seq_name => p_pk_seq_name
            )
                        || chr(13)
                        || chr(10);

        end loop;

      -- Close cursor
        close c_recs;

      -- Return result
        return v_result;
        log_debug('GENERATE_TABLE_INSERTS', 'END');
    exception
        when others then
         -- Log Error
            log_error('GENERATE_TABLE_INSERTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_table_inserts;

    procedure setup_directory is
    begin
        execute immediate ( 'CREATE OR REPLACE DIRECTORY DIR_EXPORTS AS ''/home/oracle/dir_exports'';' );
        execute immediate ( 'GRANT ALL ON DIRECTORY DIR_EXPORTS TO HALODB;' );
    end setup_directory;

    procedure export_trg (
        p_pattern in varchar2
    ) is
        fhandle utl_file.file_type;
    begin
        log_debug('EXPORT_TRG', 'BEGIN');
        for c_rec in (
            select
                'TRG_'
                || replace(t.table_name, '_DELETE_LOG', '')
                || '_DELETED.TRG' as trigger_name,
                generate_delete_log_trg(
                    p_table_owner => t.owner,
                    p_table       => replace(t.table_name, '_DELETE_LOG', '')
                )                 as squirrel
            from
                all_tables t
            where
                    t.owner = 'HALODB'
                and t.table_name like p_pattern escape '\'
            order by
                t.table_name
        ) loop
            fhandle := utl_file.fopen('DIR_EXPORTS', c_rec.trigger_name, 'w');
            utl_file.put_line(fhandle, c_rec.squirrel);
            utl_file.fclose(fhandle);
        end loop;

        log_debug('EXPORT_TRG', 'END');
    exception
        when others then
            log_error('EXPORT_TRG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end export_trg;

    procedure export_mt_views (
        p_pattern in varchar2
    ) is
        fhandle utl_file.file_type;
    begin
        log_debug('EXPORT_MT_VIEWS', 'BEGIN');
        for c_rec in (
            select
                'VW_'
                || t.table_name
                || '.FEW' as view_name,
                generate_view(
                    p_table_owner => t.owner,
                    p_syn_owner   => 'HALO',
                    p_table       => t.table_name
                )         as squirrel
            from
                all_tables t
            where
                    t.owner = 'HALODB'
         --AND    T.TABLE_NAME LIKE 'GOM_%' ESCAPE '\'
         --AND    T.TABLE_NAME NOT LIKE 'GOM_E2BR3_%' ESCAPE '\'
                and t.table_name like p_pattern escape '\'
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                t.table_name
        ) loop
            fhandle := utl_file.fopen('DIR_EXPORTS', c_rec.view_name, 'w');
            utl_file.put_line(fhandle, c_rec.squirrel);
            utl_file.fclose(fhandle);
        end loop;

        log_debug('EXPORT_MT_VIEWS', 'END');
    exception
        when others then
            log_error('EXPORT_MT_VIEWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end export_mt_views;

    procedure export_etl_views (
        p_pattern in varchar2
    ) is
        fhandle utl_file.file_type;
    begin
        log_debug('EXPORT_ETL_VIEWS', 'BEGIN');
        for c_rec in (
            select
                'VW_'
                || t.table_name
                || '.FEW' as view_name,
                generate_etl_view(
                    p_table_owner => t.owner,
                    p_table       => t.table_name
                )         as squirrel
            from
                all_tables t
            where
                    t.owner = 'HALODB'
         --AND    T.TABLE_NAME LIKE 'GOM_%' ESCAPE '\'
         --AND    T.TABLE_NAME NOT LIKE 'GOM_E2BR3_%' ESCAPE '\'
                and t.table_name like p_pattern
                and t.table_name not like 'ZZ%' escape '\'
                and t.table_name not like 'WWV%' escape '\'
                and t.table_name not like '%$%' escape '\'
                and t.table_name not like 'MV\_%' escape '\'
                and t.table_name not like '%BAK' escape '\'
                and t.table_name not like '%BAK2' escape '\'
                and t.table_name not like '%BACKUP%' escape '\'
                and t.table_name not like 'HALO\_DB\_LOG%' escape '\'
                and t.table_name not in ( 'TOAD_PLAN_TABLE', 'TABLE_DDL_METADATA', 'TABLE_COL_DDL_METADATA' )
            order by
                t.table_name
        ) loop
            fhandle := utl_file.fopen('DIR_EXPORTS', c_rec.view_name, 'w');
            utl_file.put_line(fhandle, c_rec.squirrel);
            utl_file.fclose(fhandle);
        end loop;

        log_debug('EXPORT_ETL_VIEWS', 'END');
    exception
        when others then
            log_error('EXPORT_ETL_VIEWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end export_etl_views;

end ddl_util;
/

