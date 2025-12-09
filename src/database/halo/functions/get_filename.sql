create or replace function halo.get_filename (
    p_path in varchar2
) return varchar2 is
    v_file varchar2(1000);
begin 
 
   -- Parse string for UNIX system 
    if instr(p_path, '/') > 0 then
        v_file := substr(p_path,
                         (instr(p_path, '/', -1, 1) + 1),
                         length(p_path)); 
 
   -- Parse string for Windows system 
    elsif instr(p_path, '\') > 0 then
        v_file := substr(p_path,
                         (instr(p_path, '\', -1, 1) + 1),
                         length(p_path)); 
 
   -- If no slashes were found, return the original string 
    else
        v_file := p_path;
    end if;

    return v_file;
end;
/


-- sqlcl_snapshot {"hash":"86fe51b8829ef8c115d44bf2100031e0f7d7f1d4","type":"FUNCTION","name":"GET_FILENAME","schemaName":"HALO","sxml":""}