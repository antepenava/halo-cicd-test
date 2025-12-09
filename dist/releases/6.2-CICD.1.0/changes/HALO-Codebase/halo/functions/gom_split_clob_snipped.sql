-- liquibase formatted sql
-- changeset HALO:1764246099292 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_split_clob_snipped.sql
-- sqlcl_snapshot src/database/halo/functions/gom_split_clob_snipped.sql:null:31dc93ab1ba9413b5c0bb6c5219c04d98d86b202:create

create or replace function halo.gom_split_clob_snipped (
    p_str             clob,
    p_start_split_pos number,
    p_inc_split_pos   number,
    p_snipped         number
) return clob as
    l_length       number;
    l_snip_length  number;
    l_length_start number;
    l_length_end   number;
    l_subc         clob;
----------------------------------  
-- Parameters:

----------------------------------
begin
    l_length := dbms_lob.getlength(p_str);
    l_length_start := dbms_lob.instr(p_str, ' ', p_start_split_pos, p_snipped);
    l_length_end := dbms_lob.instr(p_str, ' ', p_start_split_pos + p_inc_split_pos, p_snipped);
    l_snip_length := l_length_end - l_length_start + 1;
    if ( l_length = 0 ) then
        l_subc := p_str;
    elsif l_length_start = 0 then
        l_subc := dbms_lob.substr(p_str, l_length - p_start_split_pos, p_start_split_pos);
    elsif ( l_length_end = 0 ) then
        l_subc := dbms_lob.substr(p_str, l_length - l_length_start, l_length_start);
    else
        l_subc := dbms_lob.substr(p_str, l_snip_length, l_length_start);
    end if;

    return l_subc;
end;
/

