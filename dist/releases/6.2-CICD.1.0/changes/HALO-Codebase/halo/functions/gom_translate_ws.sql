-- liquibase formatted sql
-- changeset HALO:1764246100249 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_translate_ws.sql
-- sqlcl_snapshot src/database/halo/functions/gom_translate_ws.sql:null:4970ec8590677a64bce15133c03aeb06aa58c9a4:create

create or replace function halo.gom_translate_ws (
    inputtext     in clob,
    p_source_lang in varchar2 default 'auto'
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the AWS Translate microservice 
-- Input/Output:       text: Input string, returns CLOB with the JSON result 
-- Version:            2.0  
-- Changes:            1.0, 2018-02-03 Created (PSP) 
-- Changes:            2.0, 2019-08-01 Added closure of http request (PSP)
--                     3.0, 2022-07-31 Updated to use APEX webservice (PSP)  
--                     4.0, 2022-11-01 PSP, Updated error handling (general update)
--                     5.0, 2023-04-25 PSP, Updated to chop text components into 4000 char chunks (AWS only supports a limited no of chars in each call) 
--                     6.0, 2024-01-31 VK, Added the LV switch to disable the service
--                     7.0, 2024-04-23 SB, Fixed call to AWS API (missing header for Lambda)
--                     8.0, 2024-05-20 PSP: now defaults to 'auto' (auto-select language)       
--                     9.0, 2024-11-22 PSP: HLP-11129 Removed to debugging log statements as they fail when narrative / input is more than 4000 chars and unicode                   

------------------------------------------------ 
    l_url                varchar2(4000) := gom_get_common_profile_value('Translate', 'URL');
    l_name               varchar2(4000);
    l_response           clob;
    l_pos                number;
    l_translatedtext     clob;
    l_text               clob;
    l_input              clob;
    l_should_i_translate number := nvl(
        gom_get_common_profile_value('Translate', 'Enabled'),
        0
    );
begin
    if l_should_i_translate = 1 then
        begin
            dbms_lob.createtemporary(l_input, false);
            dbms_lob.createtemporary(l_translatedtext, false);
            dbms_lob.createtemporary(l_text, false);
            l_input := inputtext;
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := 'application/json';
            apex_web_service.g_request_headers(2).name := 'x-api-key';
            apex_web_service.g_request_headers(2).value := gom_get_common_profile_value('Translate', 'API Key');
            apex_web_service.g_request_headers(3).name := 'user-agent';
            apex_web_service.g_request_headers(3).value := 'mozilla/4.0';
            apex_web_service.g_request_headers(4).name := 'SourceLanguageCode';
            apex_web_service.g_request_headers(4).value := lower(p_source_lang);
            l_pos := 1;
            for i in 1..ceil(dbms_lob.getlength(l_input) / 4000) loop
                begin
                    l_response := apex_web_service.make_rest_request(
                        p_url         => l_url,
                        p_body        => dbms_lob.substr(l_input, 4000, l_pos),
                        p_http_method => 'POST'
                    );

                    with json as (
                        select
                            l_response
                        from
                            dual
                    )
                    select
                        jt."TranslatedText"
                    into l_text
                    from
                        json so,
                        json_table ( so.l_response, '$'
                                columns (
                                    "TranslatedText" path '$."TranslatedText"'
                                )
                            )
                        as jt;

                    dbms_lob.append(l_translatedtext, l_text);
                    l_pos := l_pos + ( 4000 * i );
                end;
            end loop;

            return l_translatedtext;
        exception
            when others then
                return 'Translation failed ('
                       || dbms_utility.format_error_backtrace
                       || ')'
                       || ' '
                       || sqlerrm;
        end;

    else
        return null;
    end if;
end;
/

