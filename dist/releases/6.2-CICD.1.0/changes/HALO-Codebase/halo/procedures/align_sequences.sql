-- liquibase formatted sql
-- changeset HALO:1764246453749 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\align_sequences.sql
-- sqlcl_snapshot src/database/halo/procedures/align_sequences.sql:null:9f2d579b1f730bc5d664dc802c67d805cdbc358f:create

create or replace procedure halo.align_sequences is
    v_cons_name varchar2(2000 char);
    v_max_id    number;
begin
    for c_recs in (
        select
            c.owner,
            c.table_name,
            c.column_name,
            c.data_type,
            c.data_length,
            c.column_id
               --'ALTER TABLE ' || C.OWNER || '.' || C.TABLE_NAME || ' DROP COLUMN ' || C.COLUMN_NAME || ';' SQUIRREL
        from
            all_tab_cols c
        where
                owner = 'HALO'
            and ( ( table_name like 'MPD_%' )
                  or ( table_name like 'MIR_%' ) )
            and data_type = 'NUMBER'
            and nvl(identity_column, 'N') <> 'YES'
            and c.column_name = c.table_name || '_ID'
        --AND    TABLE_NAME = 'MIR_INCIDENT'
    ) loop
        begin
            -- Find the max PK value
            execute immediate 'SELECT NVL(MAX('
                              || c_recs.table_name
                              || '_ID), 0) FROM '
                              || c_recs.owner
                              || '.'
                              || c_recs.table_name
                              || ''
            into v_max_id;
            -- Restart the sequence from the above value + 1
            halo_db_util.exec_no_err('FIX',
                                     null,
                                     'ALIGN_SEQUENCES',
                                     'ALTER SEQUENCE '
                                     || c_recs.owner
                                     || '.SEQ_'
                                     || c_recs.table_name
                                     || '_PK RESTART START WITH '
                                     || to_char(v_max_id + 1)
                                     || ';');
            -- Or create a new sequence
            --HALO_DB_UTIL.EXEC_NO_ERR ('FIX', NULL, 'ALIGN_SEQUENCES', 'CREATE SEQUENCE ' || c_recs.OWNER || '.SEQ_' || c_recs.TABLE_NAME || ' START WITH ' || TO_CHAR(v_max_id) || ';');
        exception
            when others then
                -- Log Error
                halo_db_logger.write_log('FIX',
                                         null,
                                         null,
                                         'ALIGN_SEQUENCES',
                                         4,
                                         sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;
    end loop;
end align_sequences;
/

