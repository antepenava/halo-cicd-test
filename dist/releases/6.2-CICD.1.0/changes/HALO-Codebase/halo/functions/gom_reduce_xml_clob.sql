-- liquibase formatted sql
-- changeset HALO:1764246098009 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_reduce_xml_clob.sql
-- sqlcl_snapshot src/database/halo/functions/gom_reduce_xml_clob.sql:null:f5dcbf3e5a75eec51e7d1109e2720469a5be1c48:create

create or replace function halo.gom_reduce_xml_clob (
    p_clob in clob
)
/******************************************************************************************************   
   Purpose              : Takes in a clob file and reduces byte using UNISTR function to replace Unicode characters(multibyte in UTF-8) with simpler ASCII (1 byte in UTF-8)
                          Created primarily for xmltable functions where the passed column must be clob and returned as varchar2(4000 bytes) to prevent ORA-01706: user function result value was too large
                          \2026 - Elipsis
                          \2014 - Em dash
                          \2013 - En dash
                          \201C - Left double quote
                          \201D - Right double quote
                          \2018 - Left single quote
                          \2019 - Righ single quote
   Input                : MIR XML data as CLOB    
   Created by           : 1.0 , 26-05-2025, Dorian Habek
******************************************************************************************************/ return clob is

    v_clob   clob;
    v_chunk  varchar2(32767);
    v_pos    integer := 1;
    v_length integer := dbms_lob.getlength(p_clob);
begin
    dbms_lob.createtemporary(v_clob, true);
    while v_pos <= v_length loop
        v_chunk := dbms_lob.substr(p_clob, 32767, v_pos);
        v_chunk := replace(v_chunk,
                           unistr('\2026'),
                           '...');
        v_chunk := replace(v_chunk,
                           unistr('\2014'),
                           '-');
        v_chunk := replace(v_chunk,
                           unistr('\2013'),
                           '-');
        v_chunk := replace(v_chunk,
                           unistr('\201C'),
                           '"');
        v_chunk := replace(v_chunk,
                           unistr('\201D'),
                           '"');
        v_chunk := replace(v_chunk,
                           unistr('\2018'),
                           '''');
        v_chunk := replace(v_chunk,
                           unistr('\2019'),
                           '''');
        dbms_lob.writeappend(v_clob,
                             length(v_chunk),
                             v_chunk);
        v_pos := v_pos + 32767;
    end loop;

    return v_clob;
exception
    when others then
        halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_REDUCE_XML_CLOB', 4,
                                 'ERROR: GOM_REDUCE_XML_CLOB. ' || dbms_utility.format_error_backtrace);
end;
/

