-- liquibase formatted sql
-- changeset HALO:1764324609977 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_translate_js.sql
-- sqlcl_snapshot src/database/halo/functions/gom_translate_js.sql:null:7e86c12562a5f8b19ff66ce59566529211a22b7d:create

create or replace function halo.gom_translate_js (
    inputtext     in clob,
    p_source_lang in varchar2 default null,
    p_target_lang in varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the John Snow Translate API 
-- Input/Output:       text: Input string, returns CLOB with the JSON result 
-- Changes:            1.0, 2024-07-04 Created (AJ) 

------------------------------------------------ 
   -- l_url				VARCHAR2(4000) := 'http://ec2-34-252-238-237.eu-west-1.compute.amazonaws.com:8000/translate/'; --gom_get_common_profile_value('Translate','URL'); 
  --  l_url				VARCHAR2(4000) :=  'http://ec2-34-255-121-57.eu-west-1.compute.amazonaws.com:8000/translate/'; --gom_get_common_profile_value('Translate','URL');
 --UPdated as per new changes in IP 04/sep2024
    l_url                varchar2(4000) := 'http://ec2-54-194-74-223.eu-west-1.compute.amazonaws.com:8000/translate/'; --gom_get_common_profile_value('Translate','URL');;

    l_name               varchar2(4000);
    l_response           clob;
    l_pos                number;
    l_translatedtext     clob;
    l_text               clob;
    l_input              clob;
    l_requestbody        clob;
    l_should_i_translate number := 1; --nvl(gom_get_common_profile_value('Translate','Enabled'),0);
begin
    gom_write_log('INFO: GOM_TRANSLATE_JS: start: ');
    if l_should_i_translate = 1 then
        begin
            dbms_lob.createtemporary(l_input, false);
            dbms_lob.createtemporary(l_translatedtext, false);
            dbms_lob.createtemporary(l_text, false);
            dbms_lob.createtemporary(l_requestbody, false);
            l_input := inputtext;
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := 'application/json';
            apex_web_service.g_request_headers(2).name := 'Authorization';
            apex_web_service.g_request_headers(2).value := 'b07bcc4d-1ec1-4222-8c11-efe302074cb7';
            l_pos := 1;

			--GOM_WRITE_LOG('INFO: GOM_TRANSLATE_JS: befoe loop: ' );
            for i in 1..ceil(dbms_lob.getlength(l_input) / 4000) loop
                begin
                    gom_write_log('INFO: GOM_TRANSLATE_JS: befoe l_requestBody: ');
                    select
                        json_object(
                            'text' value dbms_lob.substr(l_input, 4000, l_pos),
                                    'source_language' value p_source_lang,
                                    'target_language' value p_target_lang
                        returning clob)
                    into l_requestbody
                    from
                        dual;

					--GOM_WRITE_LOG('INFO: GOM_TRANSLATE_JS: l_url: '|| l_url ||', l_requestBody: ' || l_requestBody);
                    l_response := apex_web_service.make_rest_request(
                        p_url         => l_url,
                        p_body        => l_requestbody,
                        p_http_method => 'POST'
                    );

                    gom_write_log('INFO: GOM_TRANSLATE_JS: apex_web_service.g_status_code:'
                                  || apex_web_service.g_status_code
                                  || ' APEX_WEB_SERVICE.G_REASON_PHRASE: ' || apex_web_service.g_reason_phrase);
                    if apex_web_service.g_status_code != 200 then
                        gom_write_log('ERROR: GOM_TRANSLATE_JS: apex_web_service.g_status_code:'
                                      || apex_web_service.g_status_code
                                      || ' APEX_WEB_SERVICE.G_REASON_PHRASE: '
                                      || apex_web_service.g_reason_phrase
                                      || ', p_url: '
                                      || l_url
                                      || ', p_body: ' || dbms_lob.substr(l_requestbody, 3600, 1));
                    end if;

                    gom_write_log('INFO: GOM_TRANSLATE_JS: l_response: ' || l_response);
                    if apex_web_service.g_status_code = 200 then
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
                                        "TranslatedText" path '$."traslated_text"'
                                    )
                                )
                            as jt; 
    
                        --GOM_WRITE_LOG('INFO: GOM_TRANSLATE_JS: translated text:' || l_text || ' input text: '||l_input); 
                        if dbms_lob.getlength(l_text) > 0 then
                            dbms_lob.append(l_translatedtext, l_text);
                            l_pos := l_pos + ( 4000 * i );
                        end if;

                    end if;

                end;
            end loop;

            return l_translatedtext;
        exception
            when others then
                gom_write_log('ERROR: GOM_TRANSLATE_JS: ' || sqlerrm);
                return 'Translation failed ('
                       || dbms_utility.format_error_backtrace
                       || ')';
        end;

    else
        return null;
    end if;

end;
/

