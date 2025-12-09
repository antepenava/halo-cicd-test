-- liquibase formatted sql
-- changeset HALO:1764324909182 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\data_load_get_value.sql
-- sqlcl_snapshot src/database/halo/procedures/data_load_get_value.sql:null:5a6ef40ba9cfaaa17ec7d59a70aef37a0d4b3675:create

create or replace procedure halo.data_load_get_value (
    p_page_id           in number,
    p_header_name       in varchar2,
    p_value             in varchar2,
    p_decode_value      out varchar2,
    p_target_field      in varchar2,
    p_target_field_type in varchar2,
    p_lov_query         in varchar2 default null,
    p_split_on_char     varchar2 default ','
) is
------------------------------------------------
-- Purpose:            Converts the text data in an Excel load document to the corresponding HALO value. For text fields, nothing is changed - for lookup fields, the ID of the lookup value is found
-- Input/Output:       p_page_id: Target page 
--                     p_header_name: Header name from load file (matched against the HALO page item name)
--                     p_value: Value to be loaded
--                     p_decode_value: Decoded value (for text field items, this is the same as p_value)
--                     p_target_field: Returns the actual database target field 
--                     p_lov_query: Name of the LOV to use for coding the text value provided. If blank, it is assumed that the value is a text value and no recoding is needed.
-- Changes:            1.0, 2020-01-30 Created (PSP)  [HALO Patch 2.1.1 / CSSERVICE-21896]
--                     2.0, 2020-02-23 PSP, Updated logic to handle date values in both formats: yyyy-mm-dd and dd-Mon-yyyy (the latter being expected by HALO)
--                                          Added support for multiple values in shuttle fields (must be separated by "," in the input file) 
------------------------------------------------
    l_decode_value   varchar2(32767);
    l_multi_list     apex_t_varchar2;
    l_excelstyledate date;
begin
    if p_target_field_type = 'Text Field' then
        p_decode_value := replace(p_value, '''', '''''');
    else
        if
            p_lov_query is not null
            and p_target_field_type != 'Shuttle'
        then 
        
        -- LOV text value (must be decoded to HALO ID)
            if p_value is not null then
                p_decode_value := data_load_decode_value(
                    p_text_value => p_value,
                    p_lov_sql    => p_lov_query
                );
                if p_decode_value is null then
                    raise_application_error(-20001, 'The following value could not be found in the HALO code list: "'
                                                    || p_value
                                                    || '"');
                end if;

            end if;

        elsif p_target_field_type = 'Date Picker' then
        -- Data field value (Data loader input must be in the format dd-mon-yyyy or yyyy-mm-dd. * is treated as blank and ignored)
            if
                p_value is not null
                and p_value != '*'
            then
                begin
          -- Attempt to format from yyyy-mm-dd to dd-Mon-yyyy
                    p_decode_value := to_char(to_date(lower(p_value),
        'yyyy-mm-dd'),
                                              'dd-Mon-yyyy');
          
          -- If it fails, we assume that value is already formatted to dd-Mon-yyyy
                exception
                    when others then
                        begin
                            p_decode_value := to_char(to_date(lower(p_value),
        'dd-Mon-yyyy'),
                                                      'dd-Mon-yyyy');
                        exception
                            when others then
                                begin
                                    select
                                        to_date('31-12-1899', 'dd-mm-yyyy') + p_value - 1
                                    into l_excelstyledate
                                    from
                                        dual;

                                    p_decode_value := to_char(l_excelstyledate, 'dd-Mon-yyyy');
                                exception
                                    when others then
                                        null; -- Date formats must match a HALO format - otherwise it is not loaded (skipped without warning) 
                                end;
                        end;
                end;

            end if;
     -- Multiselect - decode all values, separated by p_split_on_char
        elsif
            p_target_field_type = 'Shuttle'
            and p_lov_query is not null
        then
            l_multi_list := apex_string.split(p_value, p_split_on_char);
            for i in 1..l_multi_list.count loop
                p_decode_value := p_decode_value
                                  || ':'
                                  || ( data_load_decode_value(
                    p_text_value => trim(l_multi_list(i)),
                    p_lov_sql    => p_lov_query
                ) );
            end loop;

            p_decode_value := trim(':' from p_decode_value);
        else 
        -- Text value
            p_decode_value := replace(p_value, '''', '''''');
        end if;
    end if;
end;
/

