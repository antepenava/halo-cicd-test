-- liquibase formatted sql
-- changeset HALO:1764243453796 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_clob_form_editor.sql
-- sqlcl_snapshot src/database/halo/functions/gom_clob_form_editor.sql:null:f92f47f98a33c0a7cfa3dd4341bbf4de98bd0bef:create

create or replace function halo.gom_clob_form_editor (
    table_name    in varchar2,
    table_pk      in varchar2,
    table_pk_name in varchar2,
    table_column  in varchar2,
    v_type        in varchar2,
    v_clob        in clob
) return clob is
    v_res clob;
begin
    if v_type = 'LOAD' then
        execute immediate 'select '
                          || table_column
                          || '   from '
                          || table_name
                          || ' where '
                          || table_pk_name
                          || ' = '
                          || table_pk
                          || ' '
        into v_res;
    elsif v_type = 'SAVE' then
        execute immediate 'UPDATE '
                          || table_name
                          || ' SET '
                          || table_column
                          || '= :1 where '
                          || table_pk_name
                          || ' = '
                          || table_pk
                          || ' '
            using to_clob(v_clob);

        v_res := v_clob;
    end if;

    return v_res;
end;
/

