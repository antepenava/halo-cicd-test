-- liquibase formatted sql
-- changeset HALODB:1764325031474 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\auditing_ddl.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/auditing_ddl.sql:null:d9093895e75c40a8d6203705e6befab2b7b57dbd:create

create or replace package body halodb.auditing_ddl as
/******************************************************************************
   NAME:       AUDITING_DDL
   PURPOSE:    Auditing control and logging.
               Only applies to GUI updates (checks APP_USER)
               Old values are the values prior to being changed.
               New values are the new values set by the user.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2025/04/08  lomaxd           1. Created this package body.   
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

    function crlf (
        p_indent_spaces in number
    ) return varchar2 is
    begin
        return halo_db_util.crlf(
            p_use_spaces_instead => k_trg_compact_lines,
            p_indent_spaces      => p_indent_spaces
        );
    end crlf;

    function crlf return varchar2 is
    begin
        return halo_db_util.crlf(p_use_spaces_instead => k_trg_compact_lines);
    end crlf;

   -- *************************************************** MAIN CODE ***************************************************

    function generate_trg_ddl (
        p_owner     in varchar2,
        p_tablename in varchar2
    ) return clob is

        v_owner     varchar2(2000 char) := p_owner;
        v_tablename varchar2(2000 char) := p_tablename;
        v_trig_name varchar2(2000 char);
        v_result    clob := '';
        v_count     number;
    begin
        dbms_output.enable(buffer_size => null);
   
      -- Loop through tables
        for c_tbl in (
            select
                c.owner,
                c.table_name,
                nvl(
                    min(a.main_page_num),
                    999999999
                ) page_id
            from
                all_tab_cols       c
         --LEFT JOIN HALO.VW_APEX_TBL_COL_ITEMS A ON ((C.TABLE_NAME = A.TABLE_NAME) AND (C.COLUMN_NAME = A.ITEM_NAME) AND (A.TBL_COL_RN=1))
                left join table_ddl_metadata a on ( ( c.table_name = a.table_name )
                                                    and ( c.owner = a.table_owner ) )
            where
                    c.owner = v_owner
                and c.table_name = v_tablename
                and a.nullified_date is null
            group by
                c.owner,
                c.table_name
            order by
                c.owner,
                c.table_name
        ) loop
         -- Get Trigger name
            v_trig_name := 'TRG_'
                           || v_tablename
                           || '_AUDIT';

         -- Check if MASTER_ID + REVISION present
            select
                count(1)
            into v_count
            from
                all_tab_cols c2
            where
                    c2.owner = v_owner
                and c2.table_name = v_tablename
                and c2.column_name in ( 'MASTER_ID', 'REVISION' );

            v_result := '';
            v_result := v_result
                        || '-- HALO'
                        || chr(13)
                        || chr(10); 
         --v_result := v_result || 'SET DEFINE OFF;' || CHR(13) || CHR(10); 
            v_result := v_result
                        || 'CREATE OR REPLACE TRIGGER HALODB.'
                        || v_trig_name
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'AFTER'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'INSERT OR UPDATE OR DELETE ON '
                        || v_owner
                        || '.'
                        || v_tablename
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'FOR EACH ROW'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'DECLARE'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_record_version     NUMBER;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_value       VARCHAR2(4000 CHAR);'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_value_old   VARCHAR2(4000 CHAR);'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_decode_label       APEX_APPLICATION_PAGE_ITEMS.LABEL%TYPE;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   v_l_revision_only    NUMBER;'
                        || chr(13)
                        || chr(10);

            if v_count <> 2 then
                v_result := v_result
                            || '   v_master_id          NUMBER;'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '   v_revision           NUMBER;'
                            || chr(13)
                            || chr(10);

            else
                v_result := v_result
                            || '   --v_master_id          NUMBER;'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '   --v_revision           NUMBER;'
                            || chr(13)
                            || chr(10);

            end if;

            v_result := v_result
                        || 'BEGIN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   HALO.HALO_DB_LOGGER.WRITE_LOG (p_ModuleName => ''AUDITING'', p_UserName => v(''APP_USER''), p_PackageName => NULL, p_ProcedureName => '''
                        || v_trig_name
                        || ''', p_LogLevel => HALO.HALO_DB_LOGGER.k_LL_DEBUG, p_Text => ''BEGIN'');'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || chr(13)
                        || chr(10);
            v_result := v_result
                        || '   IF v(''APP_USER'') IS NOT NULL THEN   -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)'
                        || chr(13)
                        || chr(10);

            if v_count <> 2 then
                v_result := v_result
                            || '      -- Get MASTER_ID + REVISION from parent tables'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      SELECT MP.MASTER_ID, MP.REVISION'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      INTO   v_master_id, v_revision'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      FROM   MPD_MP MP'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      JOIN   MPD_MP_PP TGT ON MP.MPD_MP_ID = TGT.MPD_MP_ID'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      WHERE  TGT.MPD_MP_PP_ID = NVL(:NEW.MPD_MP_PP_ID,:OLD.MPD_MP_PP_ID)'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      ORDER BY MP.MASTER_ID DESC, MP.REVISION DESC'
                            || chr(13)
                            || chr(10);

                v_result := v_result
                            || '      FETCH FIRST ROW ONLY;'
                            || chr(13)
                            || chr(10);

            end if;

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '      -- Check the REVISION-ONLY flag'
                        || chr(13)
                        || chr(10);

            if v_count <> 2 then
                v_result := v_result
                            || '      SELECT COUNT(1) INTO v_l_revision_only FROM HALO_AUDIT_REV_ONLY WHERE MASTER_ID = v_master_id;'
                            || chr(13)
                            || chr(10);
            else
                v_result := v_result
                            || '      SELECT COUNT(1) INTO v_l_revision_only FROM HALO_AUDIT_REV_ONLY WHERE MASTER_ID = :OLD.MASTER_ID;'
                            || chr(13)
                            || chr(10);
            end if;

            v_result := v_result
                        || chr(13)
                        || chr(10);
            v_result := v_result
                        || '      IF (INSERTING AND (v_l_revision_only = 0)) OR UPDATING THEN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || chr(13)
                        || chr(10);
            if v_count <> 2 then
                v_result := v_result
                            || '         v_record_version := AUDITING.GET_CURRENT_REVISION (p_Master_ID => v_master_id) + 1;'
                            || chr(13)
                            || chr(10);
            else
                v_result := v_result
                            || '         v_record_version := AUDITING.GET_CURRENT_REVISION (p_Master_ID => :NEW.MASTER_ID) + 1;'
                            || chr(13)
                            || chr(10);
            end if;

            for c_cols in (
                select
                    c2.owner,
                    c2.table_name,
                    c2.column_name,
                    c2.data_type
                from
                    all_tab_cols c2
                where
                        c2.owner = v_owner
                    and c2.table_name = v_tablename
                    and c2.column_name <> c2.table_name || '_ID'    -- Try to exclude PK
                    and c2.data_type not in ( 'CLOB', 'BLOB' )
                    and c2.column_name not in ( 'ID', 'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'CREATED_DATE' )
                    and c2.virtual_column <> 'YES'
                order by
                    c2.owner,
                    c2.table_name,
                    c2.column_id
            ) loop
                v_result := v_result
                            || chr(13)
                            || chr(10);
            --v_result := v_result || '-- Field: ' || c_cols.COLUMN_NAME || CRLF(15);
                v_result := v_result
                            || '         IF NVL(:OLD.'
                            || c_cols.column_name
                            || ', ';
                v_result := v_result
                            ||
                    case c_cols.data_type
                        when 'DATE'                        then
                            'to_date(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP'                   then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP(6)'                then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP(6) WITH TIME ZONE' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'NUMBER'                      then
                            '-1'
                        else
                            '''-1'''
                    end;

                v_result := v_result
                            || ') <> NVL(:NEW.'
                            || c_cols.column_name
                            || ', ';
                v_result := v_result
                            ||
                    case c_cols.data_type
                        when 'DATE'                        then
                            'to_date(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP'                   then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP(6)'                then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'TIMESTAMP(6) WITH TIME ZONE' then
                            'to_timestamp(''19000101'',''YYYYMMDD'')'
                        when 'NUMBER'                      then
                            '-1'
                        else
                            '''-1'''
                    end
                            || ') THEN';

                v_result := v_result || crlf(12);
                if false then
                    v_result := v_result
                                || 'HALO.GET_AUDIT_LABEL'
                                || crlf(12);
                    v_result := v_result
                                || '('
                                || crlf(15);
                    v_result := v_result
                                || 'p_source_name => '''
                                || c_cols.column_name
                                || ''','
                                || crlf(15);

                    v_result := v_result
                                || 'p_page_id => '
                                || to_char(c_tbl.page_id)
                                || ','
                                || crlf(15);

                    v_result := v_result
                                || 'p_label => v_decode_label,'
                                || crlf(15);
                    v_result := v_result
                                || 'p_interactive_grid => 0'
                                || crlf(15);
                    v_result := v_result || ');';
                    v_result := v_result || crlf(12);
                end if;

                v_result := v_result
                            || 'AUDITING.GET_AUDIT_VALUES'
                            || crlf;
                v_result := v_result
                            || '('
                            || crlf(15);
                v_result := v_result
                            || 'p_in_source_name => '''
                            || c_cols.column_name
                            || ''','
                            || crlf(15);

                v_result := v_result
                            || 'p_in_page_id => '
                            || to_char(c_tbl.page_id)
                            || ','
                            || crlf(15);

                v_result := v_result
                            || 'p_in_value => :NEW.'
                            || c_cols.column_name
                            || ','
                            || crlf(15);

                v_result := v_result
                            || 'p_out_decode_value => v_decode_value,'
                            || crlf(15);
                v_result := v_result
                            || 'p_out_label => v_decode_label,'
                            || crlf(15);
                v_result := v_result
                            || 'p_in_interactive_grid => 0,'
                            || crlf(15);
                v_result := v_result
                            || 'p_in_value_old => :OLD.'
                            || c_cols.column_name
                            || ','
                            || crlf(15);

                v_result := v_result
                            || 'p_out_decode_value_old => v_decode_value_old'
                            || crlf(12);
                v_result := v_result
                            || ');'
                            || crlf;
                v_result := v_result || crlf(12);
                v_result := v_result
                            || 'AUDITING.GOM_AUDIT_CHAR_ADD'
                            || crlf(12);
                v_result := v_result
                            || '('
                            || crlf(15);
                v_result := v_result
                            || 'p_User_ID => v(''APP_USER''),'
                            || crlf(15);
                v_result := v_result
                            || 'p_Audit_Timestamp => CURRENT_TIMESTAMP,'
                            || crlf(15);
                v_result := v_result
                            || 'p_Field_Label => v_decode_label,'
                            || crlf(15);
                v_result := v_result
                            || 'p_Field_Value => v_decode_value,'
                            || crlf(15);
                if v_count <> 2 then
                    v_result := v_result
                                || 'p_Master_ID => v_master_id,'
                                || crlf(15);
                else
                    v_result := v_result
                                || 'p_Master_ID => :NEW.MASTER_ID,'
                                || crlf(15);
                end if;

                v_result := v_result
                            || 'p_Revision => v_record_version,'
                            || crlf(15);
                v_result := v_result
                            || 'p_audit_value_old => v_decode_value_old'
                            || crlf(12);
                v_result := v_result
                            || ');'
                            || crlf(9);
                v_result := v_result || 'END IF;';
            end loop;

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10)
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '      ELSIF DELETING THEN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || ''
                        || chr(13)
                        || chr(10);

            if v_count <> 2 then
                v_result := v_result
                            || '         v_record_version := AUDITING.GET_CURRENT_REVISION (v_master_id) + 1;'
                            || chr(13)
                            || chr(10);
            else
                v_result := v_result
                            || '         v_record_version := AUDITING.GET_CURRENT_REVISION (:OLD.MASTER_ID) + 1;'
                            || chr(13)
                            || chr(10);
            end if;

            for c_cols in (
                select
                    c2.owner,
                    c2.table_name,
                    c2.column_name,
                    c2.data_type
                from
                    all_tab_cols c2
                where
                        c2.owner = v_owner
                    and c2.table_name = v_tablename
                    and c2.column_name <> c2.table_name || '_ID'   -- Try to exclude PK
                    and c2.data_type not in ( 'CLOB', 'BLOB' )
                    and c2.column_name not in ( 'ID', 'MASTER_ID', 'REVISION', 'LAST_MODIFIED_DATE', 'CREATED_DATE' )
                order by
                    c2.owner,
                    c2.table_name,
                    c2.column_id
            ) loop
                v_result := v_result
                            || chr(13)
                            || chr(10);
            --v_result := v_result || '-- Field: ' || c_cols.COLUMN_NAME || CRLF(9);
                v_result := v_result
                            || '         IF :OLD.'
                            || c_cols.column_name
                            || ' IS NOT NULL THEN'
                            || crlf;

                v_result := v_result
                            || ''
                            || crlf(12);
            -- For Delete, we only need the label
                v_result := v_result
                            || 'AUDITING.GET_AUDIT_LABEL'
                            || crlf(12);
                v_result := v_result
                            || '('
                            || crlf(15);
                v_result := v_result
                            || 'p_source_name => '''
                            || c_cols.column_name
                            || ''','
                            || crlf(15);

                v_result := v_result
                            || 'p_page_id => '
                            || to_char(c_tbl.page_id)
                            || ','
                            || crlf(15);

                v_result := v_result
                            || 'p_label => v_decode_label,'
                            || crlf(15);
                v_result := v_result
                            || 'p_interactive_grid => 0'
                            || crlf(12);
                v_result := v_result
                            || ');'
                            || crlf;
                v_result := v_result || crlf;
                if false then
               -- For Delete, it doesnt make sense to use GET_AUDIT_VALUES
                    v_result := v_result
                                || 'AUDITING.GET_AUDIT_VALUES'
                                || crlf(12);
                    v_result := v_result
                                || '('
                                || crlf(15);
                    v_result := v_result
                                || 'p_source_name => '''
                                || c_cols.column_name
                                || ''', '
                                || crlf(15);

                    v_result := v_result
                                || 'p_page_id => '
                                || to_char(c_tbl.page_id)
                                || ', '
                                || crlf(15);

                    v_result := v_result
                                || 'p_value => null, '
                                || crlf(15);
                    v_result := v_result
                                || 'p_decode_value => v_decode_value, '
                                || crlf(15);
                    v_result := v_result
                                || 'p_label => v_decode_label, '
                                || crlf(15);
                    v_result := v_result
                                || 'p_interactive_grid => 0, '
                                || crlf(15);
                    v_result := v_result
                                || 'p_value_old => :OLD.'
                                || c_cols.column_name
                                || ', '
                                || crlf(15);

                    v_result := v_result
                                || 'p_decode_value_old => v_decode_value_old'
                                || crlf(12);
                    v_result := v_result || ');';
                    v_result := v_result || crlf(12);
                end if;

                v_result := v_result
                            || 'AUDITING.GOM_AUDIT_CHAR_ADD'
                            || crlf(12);
                v_result := v_result
                            || '('
                            || crlf(15);
                v_result := v_result
                            || 'p_User_ID => v(''APP_USER''),'
                            || crlf(15);
                v_result := v_result
                            || 'p_Audit_Timestamp => CURRENT_TIMESTAMP,'
                            || crlf(15);
                v_result := v_result
                            || 'p_Field_Label => v_decode_label,'
                            || crlf(15);
                v_result := v_result
                            || 'p_Field_Value => ''[Deleted]'','
                            || crlf(15);
                if v_count <> 2 then
                    v_result := v_result
                                || 'p_Master_ID => v_master_id,'
                                || crlf(15);
                else
                    v_result := v_result
                                || 'p_Master_ID => :OLD.MASTER_ID,'
                                || crlf(15);
                end if;

                v_result := v_result
                            || 'p_Revision => v_record_version,'
                            || crlf(15);
                v_result := v_result
                            || 'p_audit_value_old => v_decode_value_old'
                            || crlf(12);
                v_result := v_result
                            || '); '
                            || crlf(9);
                v_result := v_result
                            || 'END IF;'
                            || crlf(6);
            end loop;

            v_result := v_result
                        || chr(13)
                        || chr(10)
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '      END IF;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   END IF;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'EXCEPTION'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '   WHEN OTHERS THEN'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '      HALO.HALO_DB_LOGGER.WRITE_LOG (p_ModuleName => ''AUDITING'', p_UserName => v(''APP_USER''), p_PackageName => NULL, p_ProcedureName => '''
                        || v_trig_name
                        || ''', p_LogLevel => HALO.HALO_DB_LOGGER.k_LL_ERROR, p_Text => ''Unhandled exception: '' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '      RAISE;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || 'END;'
                        || chr(13)
                        || chr(10);

            v_result := v_result
                        || '/'
                        || chr(13)
                        || chr(10);

        end loop;

        return v_result;
    end generate_trg_ddl;

    function generate_trg_ddl return clob is
        v_all_results clob := '';
    begin

      -- Loop through tables
        for c_tbl in (
            select
                a.owner as table_owner,
                a.table_name
            from
                all_tables a
            where
                    a.owner = 'HALODB'
                and ( a.table_name like 'MIR%'
                      or a.table_name like 'PSR%'
                      or a.table_name like 'SAE%'
                      or a.table_name like 'TREND%'
                      or a.table_name like 'GOM_E2BR3_%' )
                and a.table_name not like 'ZZ%'
                and a.table_name not like '%DELETE_LOG%'
                and a.table_name not like '%AUDIT%'
            union
         -- Include any tables which already have AUDIT triggers!
            select
                t.table_owner,
                t.table_name
            from
                all_triggers t
            where
                    t.table_owner = 'HALODB'
                and t.trigger_name like '%AUDIT%'
            order by
                table_owner,
                table_name
        ) loop
            v_all_results := v_all_results
                             || chr(13)
                             || chr(10)
                             || chr(13)
                             || chr(10)
                             || generate_trg_ddl(c_tbl.table_owner, c_tbl.table_name);
        end loop;

        return v_all_results;
    end generate_trg_ddl;

    procedure create_audit_triggers is
        v_result clob := '';
    begin

      -- Loop through tables
        for c_tbl in (
            select
                a.owner as table_owner,
                a.table_name
            from
                all_tables a
            where
                    a.owner = 'HALODB'
                and ( a.table_name like 'MIR%'
                      or a.table_name like 'PSR%'
                      or a.table_name like 'SAE%'
                      or a.table_name like 'TREND%'
                      or a.table_name like 'GOM_E2BR3_%' )
                and a.table_name not like '%DELETE_LOG%'
            union
         -- Include any tables which already have AUDIT triggers!
            select
                t.table_owner,
                t.table_name
            from
                all_triggers t
            where
                    t.table_owner = 'HALODB'
                and t.trigger_name like '%AUDIT%'
            order by
                table_owner,
                table_name
        ) loop
            v_result := generate_trg_ddl(c_tbl.table_owner, c_tbl.table_name);

         -- Compile it?
            halo_db_util.exec_no_err(
                p_modulename  => 'Audit Triggers',
                p_packagename => null,
                p_procname    => 'TRG_'
                              || c_tbl.table_name
                              || '_AUDIT',
                p_cmd         => v_result
            );

            commit;
        end loop;
    end create_audit_triggers;

end auditing_ddl;
/

