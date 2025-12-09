-- liquibase formatted sql
-- changeset HALO:1764246103538 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\sf_parse.sql
-- sqlcl_snapshot src/database/halo/functions/sf_parse.sql:null:1ddb0140774162b7fde38e7da11dc6878384bd45:create

create or replace function halo.sf_parse (
    p_clob      clob,
    p_separator varchar2
) return sys.odcivarchar2list
    pipelined
as

    v_size         number;
    v_start_pos    number := 1;
    v_new_position number := 0;
    v_line         varchar2(4000);
    x_clob         clob := p_clob || to_clob(p_separator);
begin
    v_size := dbms_lob.getlength(x_clob);
    while v_start_pos <= v_size loop
        v_new_position := nvl(
            instr(x_clob, p_separator, v_start_pos),
            4000
        );
        v_line := substr(x_clob, v_start_pos, v_new_position - v_start_pos);
        v_start_pos := v_new_position + length(p_separator);
        pipe row ( v_line );
    end loop;

    return;
end;
/

