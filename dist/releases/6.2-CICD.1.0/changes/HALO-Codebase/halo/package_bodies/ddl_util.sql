-- liquibase formatted sql
-- changeset HALO:1764246164375 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\ddl_util.sql
-- sqlcl_snapshot src/database/halo/package_bodies/ddl_util.sql:null:499cc0489bf83108860feac680e54584ed08a6e3:create

create or replace package body halo.ddl_util as
/******************************************************************************
   NAME:       DDL_UTIL
   PURPOSE:    Helps track tables, sequences, constraints, indexes.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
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

   -- *************************************************** MAIN CODE ***************************************************

    procedure dedup is
    begin
        merge into table_ddl_metadata tgt
        using (
            select
                s.rowid rid,
                row_number()
                over(partition by s.table_owner, table_name
                     order by
                         s.rowid
                )       rn
            from
                table_ddl_metadata s
            where
                nullified_date is null
        ) src on ( ( src.rid = tgt.rowid ) )
        when matched then update
        set tgt.nullified_date =
            case src.rn
                when 1 then
                    null
                else
                    current_timestamp
            end;

        commit;
    end;

    procedure initialize is
    begin

      -- Capture Table Level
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
                    t.owner in ( 'HALO', 'HALODB' )
                    and t.table_name not like 'ZZ%'
                    and t.table_name not like 'DR$%'
                    and t.table_name not like 'HALO_DB_LOG_TBL_%'
                    and t.table_name not like 'TMP%'
                    and t.table_name not in ( 'TOAD_PLAN_TABLE' )
                    and not exists (
                        select
                            1
                        from
                            all_views v
                        where
                                v.owner = t.owner
                            and v.view_name = t.table_name
                    )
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
        set tgt.pk_column_name = src.pk_column_name,
            tgt.num_rows = src.num_rows,
            tgt.last_analyzed = src.last_analyzed,     
--            TGT.MAIN_PAGE_NUM         = SRC.MAIN_PAGE_NUM,
--            TGT.IS_IN_MART            = SRC.IS_IN_MART,        
--            TGT.IS_ROOT_MASTERED      = SRC.IS_ROOT_MASTERED,  
--            TGT.IS_MASTERED           = SRC.IS_MASTERED,
--            TGT.IS_AUDIT              = SRC.IS_AUDIT,          
--            TGT.IS_DELETE_LOG         = SRC.IS_DELETE_LOG,     
--            TGT.HAS_AUDIT_TRG         = SRC.HAS_AUDIT_TRG,
--            TGT.HAS_PK_TRG            = SRC.HAS_PK_TRG,        
--            TGT.HAS_LAST_MOD_TRG      = SRC.HAS_LAST_MOD_TRG,  
--            TGT.HAS_DELETE_LOG_TRG    = SRC.HAS_DELETE_LOG_TRG,
--            TGT.TABLESPACE_NAME       = SRC.TABLESPACE_NAME,   
            tgt.logging = src.logging,
            tgt.partitioned = src.partitioned,
            tgt.is_in_memory = src.is_in_memory,
            tgt.comments = src.comments
        when not matched then
        insert (
            tgt.table_owner,
            tgt.table_name,
            tgt.pk_column_name,
            tgt.num_rows,
            tgt.last_analyzed,
            tgt.logging,
            tgt.partitioned,
            tgt.is_in_memory,
            tgt.comments )
        values
            ( src.table_owner,
              src.table_name,
              src.pk_column_name,
              src.num_rows,
              src.last_analyzed,
              src.logging,
              src.partitioned,
              src.is_in_memory,
              src.comments );

        commit;

      -- Capture Column Level
        merge into table_col_ddl_metadata tgt
        using (
            select distinct
                c.owner       as table_owner,
                c.table_name,
                c.column_name column_name_mart,
                c.column_name,
                c.data_type,
                c.data_length,
                c.nullable    is_nullable,
                c.column_id,
                cc.comments
            from
                all_tab_columns    c
                left join all_col_comments   cc on c.owner = cc.owner
                                                 and c.table_name = cc.table_name
                                                 and c.column_name = cc.column_name
                left join table_ddl_metadata m on c.owner = m.table_owner
                                                  and c.table_name = m.table_name
            where
                c.owner in ( 'HALO', 'HALODB' )
                and c.table_name not like 'ZZ%'
                and c.table_name not like 'DR$%'
                and c.table_name not like 'HALO_DB_LOG_TBL_%'
                and c.table_name not like 'TMP%'
                and c.table_name not in ( 'TOAD_PLAN_TABLE' )
                and c.column_name not like 'ZZ%'
            order by
                c.owner,
                nvl(m.table_name_mart, c.table_name),
                c.column_id
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( src.column_name = tgt.column_name ) ) -- AND (TGT.NULLIFIED_DATE IS NULL))
        when matched then update
        set tgt.column_name_mart = src.column_name_mart,
            tgt.data_type = src.data_type,
            tgt.data_length = src.data_length,
            tgt.is_nullable = src.is_nullable,
            tgt.column_id = src.column_id,
            tgt.comments = src.comments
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
            tgt.comments )
        values
            ( src.table_owner,
              src.table_name,
              src.column_name_mart,
              src.column_name,
              src.data_type,
              src.data_length,
              src.is_nullable,
              src.column_id,
              src.comments );

        commit;
    end initialize;

    procedure detect_sequences is
    begin
      -- Add Sequences in using table name
        merge into table_ddl_metadata tgt
        using (
            with tbl as (
                select
                    a.owner,
                    a.table_name
                from
                    all_tables a
                where
                    a.owner in ( 'HALO', 'HALODB' )
                    and not exists (
                        select
                            1
                        from
                            all_views v
                        where
                                v.owner = a.owner
                            and v.view_name = a.table_name
                    )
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
        set tgt.sequence_name = src.sequence_name;

        commit;

      -- Add Sequences in using PK column name
        merge into table_ddl_metadata tgt
        using (
            with tbl as (
                select
                    a.owner as table_owner,
                    a.table_name
                from
                    all_tables a
                where
                    a.owner in ( 'HALO', 'HALODB' )
                    and not exists (
                        select
                            1
                        from
                            all_views v
                        where
                                v.owner = a.owner
                            and v.view_name = a.table_name
                    )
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
        set tgt.sequence_name = src.sequence_name;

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
                        s.sequence_owner in ( 'HALO', 'HALODB' )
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
                        t.owner in ( 'HALO', 'HALODB' )
                        and t.table_name not like 'ZZ%'
                        and t.table_name not like '%$%'
                        and t.table_name not like '%BAK'
                        and not exists (
                            select
                                1
                            from
                                all_views v
                            where
                                    v.owner = t.owner
                                and v.view_name = t.table_name
                        )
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
        set tgt.sequence_name = src.seq_name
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
--            TGT.SEQUENCE_NAME = SRC.SEQUENCE_NAME;     
    end detect_sequences;

--   PROCEDURE DETECT_PKS IS
--
--   BEGIN
--
--      MERGE
--      INTO  TABLE_DDL_METADATA TGT
--      USING
--      (
--         
--
--      ) SRC
--      ON ((SRC.TABLE_OWNER = TGT.TABLE_OWNER) AND (SRC.TABLE_NAME = TGT.TABLE_NAME) AND (TGT.NULLIFIED_DATE IS NULL))
--      WHEN MATCHED THEN
--         UPDATE SET   
--            TGT.PK_COLUMN_NAME        = SRC.PK_COLUMN_NAME,      
--            TGT.NUM_ROWS              = SRC.NUM_ROWS,          
--            TGT.LAST_ANALYZED         = SRC.LAST_ANALYZED,     
----            TGT.MAIN_PAGE_NUM         = SRC.MAIN_PAGE_NUM,
----            TGT.IS_IN_MART            = SRC.IS_IN_MART,        
----            TGT.IS_ROOT_MASTERED      = SRC.IS_ROOT_MASTERED,  
----            TGT.IS_MASTERED           = SRC.IS_MASTERED,
----            TGT.IS_AUDIT              = SRC.IS_AUDIT,          
----            TGT.IS_DELETE_LOG         = SRC.IS_DELETE_LOG,     
----            TGT.HAS_AUDIT_TRG         = SRC.HAS_AUDIT_TRG,
----            TGT.HAS_PK_TRG            = SRC.HAS_PK_TRG,        
----            TGT.HAS_LAST_MOD_TRG      = SRC.HAS_LAST_MOD_TRG,  
----            TGT.HAS_DELETE_LOG_TRG    = SRC.HAS_DELETE_LOG_TRG,
----            TGT.TABLESPACE_NAME       = SRC.TABLESPACE_NAME,   
--            TGT.LOGGING               = SRC.LOGGING,
--            TGT.PARTITIONED           = SRC.PARTITIONED,       
--            TGT.IS_IN_MEMORY          = SRC.IS_IN_MEMORY
--      WHEN NOT MATCHED THEN
--         INSERT (TGT.TABLE_OWNER, TGT.TABLE_NAME, TGT.PK_COLUMN_NAME, TGT.NUM_ROWS, TGT.LAST_ANALYZED, TGT.LOGGING, TGT.PARTITIONED, TGT.IS_IN_MEMORY)
--         VALUES (SRC.TABLE_OWNER, SRC.TABLE_NAME, SRC.PK_COLUMN_NAME, SRC.NUM_ROWS, SRC.LAST_ANALYZED, SRC.LOGGING, SRC.PARTITIONED, SRC.IS_IN_MEMORY);
--
--   END DETECT_PKS;

--SELECT PAGE_ID, ITEM_SOURCE
--FROM   APEX_APPLICATION_PAGE_ITEMS
--WHERE  PAGE_ID = 215
--AND    ITEM_SOURCE IS NOT NULL

    procedure detect_pages is
    begin

      -- Pass 1
        merge into table_ddl_metadata tgt
        using (
            select
                'HALODB'                           as table_owner,
                replace(a.table_name, 'ZZPH_', '') as table_name,
                min(a.page_id)                     as main_page_num
            from
                     halo.vw_apex_tbl_col_items a
                join all_tables t on a.table_name = t.table_name --AND T.OWNER = 'HALO'
            where
                not exists (
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = t.owner
                        and v.view_name = t.table_name
                )
            group by
                replace(a.table_name, 'ZZPH_', '')
            having
                min(a.page_id) = max(a.page_id)
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.main_page_num = src.main_page_num
        where
            tgt.main_page_num is null;

        commit;

      -- Pass 2
        merge into table_ddl_metadata tgt
        using (
            select
                c.owner        as table_owner,
                c.table_name,
                min(a.page_id) as page_id
            from
                     apex_application_page_items a
                join all_tab_cols c on a.item_source = c.column_name
            where
                    a.application_id = 100
                and c.owner = 'HALODB'
                and c.table_name not like 'ZZ%'
                and c.table_name not like 'WWV%'
                and c.table_name not like '%$%'
                and c.table_name not like 'MV_%'
                and c.table_name not like 'HALO_DB_LOG%'
                and c.table_name not in ( 'TOAD_PLAN_TABLE' )
                and c.column_name not in ( 'SESSION_ID', 'DELETED_ROWID', 'DELETED_BY', 'DELETED_TIMESTAMP', 'LANGUAGE_CODE',
                                           'CREATED_DATE', 'SENDER_LOCAL_CODE', 'PK', 'SEQ_NUM', 'ENTITY_ID',
                                           'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'ID', 'NULLIFIED_DATE',
                                           'REPLACED_DATE' )
                and not exists (
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = c.owner
                        and v.view_name = c.table_name
                )
            group by
                c.owner,
                c.table_name
            having
                count(distinct a.page_id) = 1
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.main_page_num = src.page_id
        where
            tgt.main_page_num is null;

        commit;
    end detect_pages;

    procedure detect_audit_triggers is
    begin
        merge into table_ddl_metadata tgt
        using (
            select distinct
                'HALODB'                           as table_owner,
                replace(a.table_name, 'ZZPH_', '') as table_name
            from
                all_triggers a
            where
                    a.owner = 'HALODB'
                and a.table_owner = 'HALODB'
                and a.trigger_name like '%AUDIT%'
        ) src on ( ( src.table_owner = tgt.table_owner )
                   and ( src.table_name = tgt.table_name )
                   and ( tgt.nullified_date is null ) )
        when matched then update
        set tgt.has_audit_trg = 1;

    end detect_audit_triggers;

    procedure move_index_schema (
        p_index_name in varchar2,
        p_old_owner  in varchar2,
        p_new_owner  in varchar2
    ) is
        v_ddl clob;
    begin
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
                and i.table_name not like '%$%'
                and i.table_name not like '%BAK'
                and i.table_name not like '%BAK2'
                and i.table_name not like '%_TMP'
                and i.table_name not like '%_OLD'
                and i.table_name not like '%_LOAD'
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
        halo.halo_db_util.set_lock_timeout(30);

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
                || ' IS ''Updated timestamp set by trigger upon update of record.  Used for ETL.'';' squirrel
            from
                all_tab_cols c
            where
                    c.owner = 'HALO'
                and c.table_name not like '%$%'
                and c.table_name not like '%BAK'
                and c.table_name not like '%BAK2'
                and c.table_name not like '%_TMP'
                and c.table_name not like '%_OLD'
                and c.table_name not like '%_LOAD'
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
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = c.owner
                        and v.view_name = c.table_name
                )
         --ORDER BY C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo.halo_db_util.exec_no_err(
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
                    c.owner = 'HALO'
                and c.constraint_name like '%_LAST_MODIFIED_DATE_NN'
                and c.validated <> 'VALIDATED'
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo.halo_db_util.exec_no_err_commit(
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
                    c.owner = 'HALO'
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
                        and ac.search_condition_vc like '%NOT NULL'
                        and acc.column_name = c.column_name
                )
                and not exists (
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = c.owner
                        and v.view_name = c.table_name
                )
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo.halo_db_util.exec_no_err(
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
                    c.owner = 'HALO'
                and c.constraint_name like '%_LAST_MODIFIED_DATE_NN'
                and c.validated <> 'VALIDATED'    
         --ORDER BY C.OWNER, C.TABLE_NAME, C.CONSTRAINT_NAME
        ) loop
            halo.halo_db_util.exec_no_err(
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
        log_debug('FIXUP_LAST_MODIFIED_DATE', 'Granting SELECT on all tables having LAST_MODIFIED_DATE cols, to INTERFACE_DATAMART...'
        );
        v_count := 0;
        for c_rec in (
            select --C.OWNER, C.TABLE_NAME, C.COLUMN_NAME, C.DATA_TYPE, C.DATA_LENGTH, C.COLUMN_ID,
                'GRANT SELECT ON '
                || c.owner
                || '.'
                || c.table_name
                || ' TO INTERFACE_DATAMART;' as squirrel
            from
                all_tab_cols c
            where
                    c.owner = 'HALO'
                and c.table_name not like 'ZZ%'
                and c.column_name = 'LAST_MODIFIED_DATE'
         --ORDER BY C.OWNER, C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo.halo_db_util.exec_no_err(
                p_modulename  => null,
                p_packagename => null,
                p_procname    => 'Anonymous block',
                p_cmd         => c_rec.squirrel
            );

            dbms_output.put_line(c_rec.squirrel);
            v_count := v_count + 1;
        end loop;

        log_info('FIXUP_LAST_MODIFIED_DATE',
                 'Granting SELECT on all tables having LAST_MODIFIED_DATE cols, to INTERFACE_DATAMART...   ...'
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
                and c.table_owner = 'HALO'
                and c.index_name like '%LAST_MODIFIED_DATE'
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
                    c.owner = 'HALO'
                and c.table_name not like '%$%'
                and c.table_name not like '%BAK'
                and c.table_name not like '%BAK2'
                and c.table_name not like '%_TMP'
                and c.table_name not like '%_OLD'
                and c.table_name not like '%_LOAD'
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
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = c.owner
                        and v.view_name = c.table_name
                )
         --ORDER BY C.TABLE_NAME, C.COLUMN_NAME
        ) loop
            halo.halo_db_util.exec_no_err(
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
                and c.table_name not in ( 'TOAD_PLAN_TABLE' )
                and c.table_name not like '%$%'
                and c.table_name not like '%BAK'
                and c.table_name not like '%BAK2'
                and c.table_name not like '%_TMP'
                and c.table_name not like '%_OLD'
                and c.table_name not like '%_LOAD'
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
                all_triggers c
            where
                ( ( owner = k_user_name )
                  or ( table_owner = k_user_name ) )
                and ( status <> 'ENABLED' )
                and c.table_name not in ( 'TOAD_PLAN_TABLE' )
                and c.table_name not like '%$%'
                and c.table_name not like '%BAK'
                and c.table_name not like '%BAK2'
                and c.table_name not like '%_TMP'
                and c.table_name not like '%_OLD'
                and c.table_name not like '%_LOAD'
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
                and i.table_name not in ( 'TOAD_PLAN_TABLE' )
                and i.table_name not like '%$%'
                and i.table_name not like '%BAK'
                and i.table_name not like '%BAK2'
                and i.table_name not like '%_TMP'
                and i.table_name not like '%_OLD'
                and i.table_name not like '%_LOAD'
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
                and i.table_name not in ( 'TOAD_PLAN_TABLE' )
                and i.table_name not like '%$%'
                and i.table_name not like '%BAK'
                and i.table_name not like '%BAK2'
                and i.table_name not like '%_TMP'
                and i.table_name not like '%_OLD'
                and i.table_name not like '%_LOAD'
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
                and c.table_name not in ( 'TOAD_PLAN_TABLE' )
                and c.table_name not like '%$%'
                and c.table_name not like '%BAK'
                and c.table_name not like '%BAK2'
                and c.table_name not like '%_TMP'
                and c.table_name not like '%_OLD'
                and c.table_name not like '%_LOAD'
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
                all_triggers i
            where
                ( ( i.owner = k_user_name )
                  or ( i.table_owner = k_user_name ) )
                and i.owner <> i.table_owner
                and i.table_name not in ( 'TOAD_PLAN_TABLE' )
                and i.table_name not like '%$%'
                and i.table_name not like '%BAK'
                and i.table_name not like '%BAK2'
                and i.table_name not like '%_TMP'
                and i.table_name not like '%_OLD'
                and i.table_name not like '%_LOAD'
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
                all_tab_cols a
            where
                    a.owner = k_user_name
                and a.table_name not in ( 'TOAD_PLAN_TABLE' )
                and a.table_name not like '%$%'
                and a.table_name not like '%BAK'
                and a.table_name not like '%BAK2'
                and a.table_name not like '%_TMP'
                and a.table_name not like '%_OLD'
                and a.table_name not like '%_LOAD'
                and a.column_name not like '%$%'
                and a.char_used <> 'C'
                and a.virtual_column <> 'YES'
                and not exists (
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = a.owner
                        and v.view_name = a.table_name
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
                all_tab_cols a
            where
                    a.owner = k_user_name
                and a.table_name not in ( 'TOAD_PLAN_TABLE' )
                and a.table_name not like '%$%'
                and a.table_name not like '%BAK'
                and a.table_name not like '%BAK2'
                and a.table_name not like '%_TMP'
                and a.table_name not like '%_OLD'
                and a.table_name not like '%_LOAD'
                and a.column_name not like '%$%'
                and a.identity_column = 'YES'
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
                a.owner,
                a.table_name,
                round(((blocks * 16 / 1024)), 2)                                                                                                   as
                space_consumed_mb,
                round((a.num_rows * a.avg_row_len / 1024 / 1024), 2)                                                                               as
                actual_size_mb,
                round(((a.blocks * 16 / 1024) -(a.num_rows * a.avg_row_len / 1024 / 1024)), 2)                                                     as
                wasted_space_mb,
                trunc((round(((a.blocks * 16 / 1024) -(a.num_rows * a.avg_row_len / 1024 / 1024)), 2) / round(((a.blocks * 16 / 1024)
                ), 2)) * 100) as fragmentation,
                a.monitoring
            from
                all_tables a
            where
                    a.blocks > 0
                and a.owner = k_user_name
                and a.table_name not in ( 'TOAD_PLAN_TABLE' )
                and a.table_name not like '%$%'
                and a.table_name not like '%BAK'
                and a.table_name not like '%BAK2'
                and a.table_name not like '%_TMP'
                and a.table_name not like '%_OLD'
                and a.table_name not like '%_LOAD'
                and a.table_name not like 'ZZ%'
                and a.table_name not like 'HALO_DB_LOG%'
                and not exists (
                    select
                        1
                    from
                        all_views v
                    where
                            v.owner = a.owner
                        and v.view_name = a.table_name
                )
                and round(((blocks * 16 / 1024) -(num_rows * avg_row_len / 1024 / 1024)), 2) > 1
         --AND   A.TABLE_NAME LIKE 'GOM_E2BR3_%'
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
                       || chr(13);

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
                lk.entity_id                                        as entity_id,
                lk.lv_id                                            as pk,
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
                           || '</td>'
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
        halo.halo_mail.send_mail(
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

    procedure capture is
    begin
        dedup;
        initialize;
        detect_sequences;
        detect_pages;
        detect_audit_triggers;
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
        v_result := dbms_metadata.get_ddl(
            object_type => upper(trim(p_type)),
            name        => trim(p_name),
            schema      => trim(p_schema)
        );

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
    end get_ddl;

    function get_remote_ddl (
        p_type   in varchar2,
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    ) return clob is
        v_result clob;
    begin
        execute immediate ( 'SELECT dbms_metadata.get_ddl (object_type => UPPER(TRIM('
                            || p_type
                            || ')), name => TRIM('
                            || p_name
                            || '), schema => TRIM('
                            || p_schema
                            || ')) FROM DUAL@'
                            || trim(p_dblink) || ';' )
        into v_result;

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
        if p_schema is not null then
            open c_tabs for 'SELECT T.VIEW_NAME FROM ALL_VIEWS@'
                            || trim(p_dblink)
                            || ' T WHERE T.OWNER='
                            || p_schema
                            || ';';

        else
            open c_tabs for 'SELECT T.VIEW_NAME FROM USER_VIEWS@'
                            || trim(p_dblink)
                            || ' T;';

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
    end pull_views;

end ddl_util;
/

