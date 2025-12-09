-- liquibase formatted sql
-- changeset HALO:1764246485294 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_format_date_fields.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_format_date_fields.sql:null:0566af714c64615032e9ab162a1d1cb61e457b80:create

create or replace procedure halo.gom_format_date_fields (
    p_input_format  in varchar2,
    p_output_format in varchar2,
    p_value         in out varchar2
) is 
------------------------------------------------ 
-- Purpose:            Formats APEX date fields that are VARCHAR2 columns in the DB to look differently on the UI then are stored in the DB
-- Input/Output:       P_VALUE
-- Changes:            1.0, 2025-01-31 GK HLP-11892 after HLP-8965:  HALO 6.1
--                     1.1, 2025-03-11 VK HLP-12653 extended l_starting_value to 1000 chars to comply with MPID/PHPID version fields
------------------------------------------------  

    l_starting_value varchar2(1000 char) := p_value;
    l_date           date;
begin
    if
        p_input_format is not null
        and p_output_format is not null
        and p_value is not null
    then
        l_date := to_date ( p_value,
                            p_input_format );
        p_value := to_char(l_date, p_output_format);
    end if;
exception
    when others then
        p_value := l_starting_value;
end gom_format_date_fields;
/

