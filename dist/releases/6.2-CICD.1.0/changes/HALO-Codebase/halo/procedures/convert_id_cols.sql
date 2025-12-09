-- liquibase formatted sql
-- changeset HALO:1764324909104 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\convert_id_cols.sql
-- sqlcl_snapshot src/database/halo/procedures/convert_id_cols.sql:null:6f97cbc0bbe53b2e88c0be69a043c96e113f7c12:create

create or replace procedure halo.convert_id_cols is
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
            and identity_column = 'YES'
            and c.column_name = c.table_name || '_ID'
        --AND    TABLE_NAME = 'MIR_INCIDENT'
    ) loop
        begin
            -- Find inbound referential constraints
            for c_refs in (
                select distinct
                    c.owner,
                    c.table_name,
                    c.constraint_name,
                    'ALTER TABLE '
                    || c.owner
                    || '.'
                    || c.table_name
                    || ' DROP CONSTRAINT '
                    || c.constraint_name
                    || ';' squirrel --C.*
                from
                    all_constraints  c,
                    all_cons_columns cc1,
                    all_cons_columns cc2
                where
                        c.owner = cc1.owner
                    and cc1.owner = cc2.owner
                    and c.constraint_name = cc1.constraint_name
                    and c.owner = c_recs.owner
                    and c.r_constraint_name = cc2.constraint_name
                    and cc1.position = cc2.position
                    and c.constraint_type = 'R'
                    and cc2.table_name like c_recs.table_name
                order by
                    c.owner,
                    c.table_name,
                    c.constraint_name
            ) loop
                halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', c_refs.squirrel);
            end loop;
            
            -- Get PK Constraint name
            v_cons_name := null;
            begin
                select
                    constraint_name
                into v_cons_name
                from
                    all_constraints c
                where
                        c.owner = c_recs.owner
                    and c.table_name = c_recs.table_name
                    and c.constraint_type = 'P';
                -- Drop PK Constraint
                halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'ALTER TABLE '
                                                                         || c_recs.owner
                                                                         || '.'
                                                                         || c_recs.table_name
                                                                         || ' DROP CONSTRAINT '
                                                                         || v_cons_name
                                                                         || ';');

            exception
                when no_data_found then
                    null;
            end;
            -- Rename PK column
            halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'ALTER TABLE '
                                                                     || c_recs.owner
                                                                     || '.'
                                                                     || c_recs.table_name
                                                                     || ' RENAME COLUMN '
                                                                     || c_recs.table_name
                                                                     || '_ID TO ZZ_'
                                                                     || c_recs.table_name
                                                                     || '_ID;');
            -- Add new PK column
            halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'ALTER TABLE '
                                                                     || c_recs.owner
                                                                     || '.'
                                                                     || c_recs.table_name
                                                                     || ' ADD '
                                                                     || c_recs.table_name
                                                                     || '_ID NUMBER;');
            -- Copy old PK values over
            halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'UPDATE '
                                                                     || c_recs.owner
                                                                     || '.'
                                                                     || c_recs.table_name
                                                                     || ' SET '
                                                                     || c_recs.table_name
                                                                     || '_ID = ZZ_'
                                                                     || c_recs.table_name
                                                                     || '_ID;');

            commit;
            -- Assign new PK
            halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'ALTER TABLE '
                                                                     || c_recs.owner
                                                                     || '.'
                                                                     || c_recs.table_name
                                                                     || ' MODIFY '
                                                                     || c_recs.table_name
                                                                     || '_ID PRIMARY KEY;');
            -- Drop old identity column
            halo_db_util.exec_no_err('FIX', null, 'CONVERT_ID_COLS', 'ALTER TABLE '
                                                                     || c_recs.owner
                                                                     || '.'
                                                                     || c_recs.table_name
                                                                     || ' DROP COLUMN ZZ_'
                                                                     || c_recs.table_name
                                                                     || '_ID;');
            ---- MANUAL:  Recreate constraints, example:
            --ALTER TABLE HALO.MPD_SP_LINK_PI ADD (
            --  CONSTRAINT REF_MPD_SP_LINK_PI_MPD_MP_ID_FK
            --  FOREIGN KEY (MPD_MP_ID)
            --  REFERENCES HALO.MPD_SP_LINK_PI (MPD_MP_ID)
            --  ENABLE VALIDATE);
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
                                     'CONVERT_ID_COLS',
                                     'ALTER SEQUENCE '
                                     || c_recs.owner
                                     || '.SEQ_'
                                     || c_recs.table_name
                                     || ' RESTART START WITH '
                                     || to_char(v_max_id + 1)
                                     || ';');
            -- Or create a new sequence
            --HALO_DB_UTIL.EXEC_NO_ERR ('FIX', NULL, 'CONVERT_ID_COLS', 'CREATE SEQUENCE ' || c_recs.OWNER || '.SEQ_' || c_recs.TABLE_NAME || ' START WITH ' || TO_CHAR(v_max_id) || ';');
        exception
            when others then
                -- Log Error
                halo_db_logger.write_log('FIX',
                                         null,
                                         null,
                                         'CONVERT_ID_COLS',
                                         4,
                                         sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;
    end loop;
end;
/

