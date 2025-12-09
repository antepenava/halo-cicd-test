-- liquibase formatted sql
-- changeset HALO:1764324882947 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\translation.sql
-- sqlcl_snapshot src/database/halo/package_bodies/translation.sql:null:b7b44c21656da6e9663a16bede3abdf511496769:create

create or replace package body halo.translation is
/******************************************************************************
   NAME:       TRANSLATION
   PURPOSE:    Wrapper for caching translations
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/10/25  lomaxd     1. Created this package
******************************************************************************/

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    exception
        when others then
         -- Workaround for persistent error ORA-06508: PL/SQL: could not find program unit being called, when logging called
            if sqlcode = -6508 then
            -- Retry once
                begin
                    halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                             p_text);
                exception
                    when others then
                        null;
                end;

            end if;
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

    procedure log_info_warn (
        p_procname  in varchar2,
        p_logtext   varchar2,
        p_condition in boolean
    ) is
    begin
        if p_condition then
            write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
        else
            write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
        end if;
    end log_info_warn;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

    function case_type (
        p_input in varchar2
    ) return varchar2 is

        v_input    varchar2(2000 char) := trim(p_input);
        v_length   number;
        v_pc_upper number;
        v_pc_lower number;
    begin
        v_length := regexp_count(v_input, '[A-Za-z]');
        v_pc_upper := regexp_count(v_input, '[A-Z]') / v_length;
        v_pc_lower := regexp_count(v_input, '[a-z]') / v_length;
        if v_pc_upper > 0.8 then
            return 'UPPER';
        end if;
        if v_pc_lower = 1 then
            return 'LOWER';
        end if;
        return 'MIXED';
    end case_type;

   -- To do
    function match_case (
        p_input     in varchar2,
        p_case_type in varchar2
    ) return varchar2 is

        v_result    varchar2(2000 char) := trim(p_input);
        v_case_type varchar2(100 char) := upper(trim(p_case_type));
    begin
        case v_case_type
            when 'UPPER' then
                v_result := upper(v_result);
            when 'LOWER' then
                v_result := lower(v_result);
            when 'CAMEL' then
                v_result := v_result;
            else
                v_result := v_result;
         --WHEN 'MIXED' THEN v_Result := CAMELCASE(v_Result);
        end case;

        return v_result;
    end match_case;

    procedure create_acls is
    begin
      /*
      DBMS_NETWORK_ACL_ADMIN.CREATE_ACL
      (
         acl => 'network_services.xml',
         description => 'SITE ACL',
         principal => 'SCOTT',
         is_grant => true,
         privilege => 'connect'
      );
      DBMS_NETWORK_ACL_ADMIN.ASSIGN_ACL
      (
         acl => 'network_services.xml',
         host => '*'
      );
      dbms_network_acl_admin.create_acl
      (
         acl	      => 'utl_http.xml',
         description => 'HTTP Access',
         principal   => 'SCOTT',
         is_grant    => true,
         privilege   => 'connect'
      );
      dbms_network_acl_admin.assign_acl
      (
         acl	     => 'utl_http.xml',
         host	     => 'translate.google.com',
         lower_port => 80,
         upper_port => 80
      );
      */
        commit;
    end create_acls;

    function translations_exist (
        p_from_lang in varchar2,
        p_to_lang   in varchar2,
        p_phrase    in varchar2
    ) return boolean is

        v_input     varchar2(4000 char) := upper(trim(p_phrase));
        v_from_lang varchar2(50 char) := upper(trim(p_from_lang));
        v_to_lang   varchar2(50 char) := upper(trim(p_to_lang));
        v_count     number;
        v_result    boolean := false;
    begin

      -- Quick check translations exist for this combination of languages
        if v_input is not null then
            log_debug('TRANSLATIONS_EXIST', 'Checking if we have any translations in the cache from lang: "'
                                            || v_from_lang
                                            || '" to lang: "'
                                            || v_to_lang
                                            || '"...');

            begin
                select /*+ FIRST_ROWS */
                    1
                into v_count
                from
                    dual
                where
                    exists (
                        select /*+ INDEX(T,IDX_TRANSLATIONS_ESC) FIRST_ROWS */
                            1
                        from
                            translations t
                        where
                                t.source_lang = v_from_lang
                            and t.target_lang = v_to_lang
                            and regexp_like ( nvl(v_input, t.source_phrase_esc),
                                              '(\W|^)'
                                              || t.source_phrase_esc || '(\W|$)' )   -- Are there any substrings in the TRANSLATIONS table which are contained in the doc?
                            and t.nullified_date is null
                    );

            exception
                when others then
                    v_count := 0;
            end;

            log_info('TRANSLATIONS_EXIST',
                     'Checking if we have any translations in the cache from lang: "'
                     || v_from_lang
                     || '" to lang: "'
                     || v_to_lang
                     || '"...   ...Result: '
                     || halo_db_util.format_number(v_count));

            v_result := ( v_count > 0 );
        else
            log_debug('TRANSLATIONS_EXIST', 'Input is empty, so we have translations for that! :-)');
            v_result := true;
        end if;

        return v_result;
    end translations_exist;

    function lookup_translation (
        p_phrase    in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic
    is

        v_input     varchar2(4000 char) := upper(trim(p_phrase));
        v_from_lang varchar2(50 char) := upper(trim(p_from_lang));
        v_to_lang   varchar2(50 char) := upper(trim(p_to_lang));
        v_length    number;
        v_result    varchar2(4000 char);
        pragma autonomous_transaction;
    begin
      -- Get length for index helper
        v_length := length(v_input);

      -- Look for exact match
        log_debug('TRANSLATE_TEXT', 'Searching for exact match from lang: "'
                                    || v_from_lang
                                    || '" to lang: "'
                                    || v_to_lang
                                    || '"');

        select
            t.target_phrase
        into v_result
        from
            translations t
        where
                t.source_lang = v_from_lang
            and t.target_lang = v_to_lang
            and t.source_phrase = upper(v_input)
            and t.source_phrase_len = v_length;

      -- Jackpot!
      -- Update uses
        log_debug('TRANSLATE_TEXT', 'Exact match for phrase from lang: "'
                                    || v_from_lang
                                    || '" to lang: "'
                                    || v_to_lang
                                    || '" found - Jackpot!  Updating uses in table...');

        update translations t
        set
            t.usage_count = nvl(t.usage_count, 0) + 1
        where
                t.source_lang = v_from_lang
            and t.target_lang = v_to_lang
            and t.source_phrase = upper(v_input);

        commit;
        return v_result;
    exception
        when others then
            null;
    end lookup_translation;

   -- Translate with Amazon service
    function translate_ws_aws (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic
    is

        v_from_lang varchar2(50 char) := nvl(
            lower(trim(p_from_lang)),
            'auto'
        );   -- Must be lower case
        v_to_lang   varchar2(50 char) := nvl(
            lower(trim(p_to_lang)),
            'auto'
        );     -- Must be lower case
        v_response  clob;
        v_result    varchar2(4000 char);
    begin
        log_debug('TRANSLATE_WS_AWS', 'BEGIN');

      -- Call web service
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        apex_web_service.g_request_headers(2).name := 'x-api-key';
        apex_web_service.g_request_headers(2).value := k_api_key_aws_ws;
        apex_web_service.g_request_headers(3).name := 'user-agent';
        apex_web_service.g_request_headers(3).value := 'mozilla/4.0';
        apex_web_service.g_request_headers(4).name := 'SourceLanguageCode';
        apex_web_service.g_request_headers(4).value := v_from_lang;
        apex_web_service.g_request_headers(5).name := 'TargetLanguageCode';   -- DL: Experiment
        apex_web_service.g_request_headers(5).value := v_to_lang;             -- DL: Experiment
        v_response := apex_web_service.make_rest_request(
            p_url              => k_url_aws_ws,
            p_body             => p_input,
            p_http_method      => 'POST',
            p_transfer_timeout => k_ws_timeout_secs
        );

        log_debug('TRANSLATE_WS_AWS', 'apex_web_service.g_status_code:'
                                      || apex_web_service.g_status_code
                                      || ' APEX_WEB_SERVICE.G_REASON_PHRASE: '
                                      || apex_web_service.g_reason_phrase); 

      -- Extract result from response
        begin
            log_debug('TRANSLATE_WS_AWS', 'Extracting translated text...');
            select
                trim(jt."TranslatedText")
            into v_result
            from
                dual,
                json_table ( v_response, '$'
                        columns (
                            "TranslatedText" path '$."TranslatedText"'
                        )
                    )
                as jt;

        exception
            when others then
                log_error('TRANSLATE_WS_AWS',
                          'Error extracting result from response, Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                v_result := null;
        end;

      -- GOM_TRANSLATE_WS swallows exceptions but returns 'Unable to reach the REST endpoint' in case of any exception.
        if v_result = 'Unable to reach the REST endpoint' then
            log_error('TRANSLATE_WS_AWS', 'Error from web service, trying to translate from "'
                                          || v_from_lang
                                          || '" to "'
                                          || v_to_lang
                                          || '".  Message is: '
                                          || v_result);

            v_result := null;
        end if;

        return v_result;
    exception
        when others then
            log_error('TRANSLATE_WS_AWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end translate_ws_aws;

   -- Translate with John Snow Web Service
    function translate_ws_js (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic
    is

        v_from_lang     varchar2(50 char) := lower(trim(p_from_lang));   -- Must be lower case
        v_to_lang       varchar2(50 char) := lower(trim(p_to_lang));     -- Must be lower case
        v_response_json clob;
        v_result        varchar2(4000 char);
        v_request       clob;
    begin
        log_debug('TRANSLATE_WS_JS', 'BEGIN');
   
      -- Prepare request
        log_debug('TRANSLATE_WS_JS', 'Preparing request...');
        dbms_lob.createtemporary(v_request, false);
        select
            json_object(
                'text' value p_input,
                'source_language' value v_from_lang,
                'target_language' value v_to_lang
            returning clob)
        into v_request
        from
            dual;

      -- Call web service
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        log_debug('TRANSLATE_WS_JS', 'Making Apex WS request...');
        v_response_json := apex_web_service.make_rest_request(
            p_url              => k_url_js_ws,
            p_body             => v_request,
            p_http_method      => 'POST',
            p_transfer_timeout => k_ws_timeout_secs
        );

        log_debug('TRANSLATE_WS_JS', 'apex_web_service.g_status_code:'
                                     || apex_web_service.g_status_code
                                     || ' APEX_WEB_SERVICE.G_REASON_PHRASE: '
                                     || apex_web_service.g_reason_phrase
                                     || ', Result: '
                                     || v_response_json); 

      -- Extract result from response
        log_debug('TRANSLATE_WS_JS', 'Extracting translated text...');
        begin
            select
                trim(nvl(translated_text1, translated_text2)) as translated_text
            into v_result
            from
                dual,
                json_table ( v_response_json, '$'
                        columns (
                            translated_text1 path '$."translated_text"',   -- This one does not work
                            translated_text2 path '$."traslated_text"'   -- This one works
                        )
                    )
                as jt;

        exception
            when others then
                log_error('TRANSLATE_WS_JS',
                          'Error extracting result from response, exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                v_result := null;
        end;

      -- GOM_TRANSLATE_WS swallows exceptions but returns 'Unable to reach the REST endpoint' in case of any exception.
        if v_result = 'Unable to reach the REST endpoint' then
            log_error('TRANSLATE_WS_JS', 'Error from web service, trying to translate from "'
                                         || v_from_lang
                                         || '" to "'
                                         || v_to_lang
                                         || '".');

            v_result := null;
        end if;

        return v_result;
    exception
        when others then
            log_error('TRANSLATE_WS_JS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end translate_ws_js;

   -- Translate with Professor Google
    function translate_ws_google (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic
    is
        v_result clob;
    begin
        log_debug('TRANSLATE_WS_GOOGLE', 'BEGIN');

      -- Original method
      /*
      v_Result := httpuritype ('http://translate.google.com/?hl=' || p_From_Lang || '&layout=1&eotf=1&sl=' || p_From_Lang || '&tl=' || p_To_Lang || '&text=' || utl_url.escape (p_Input) || '#').getclob();
      v_Result := REGEXP_SUBSTR (v_Result, '<span id=result_box class="short_text"><span[^>]*>(.*)</span></span>', 1, 1, 'i', 1);
      */

      -- Call web service
        apex_web_service.g_request_headers.delete();
        v_result := apex_web_service.make_rest_request(
            p_url              => 'http://translate.google.com/?hl='
                     || p_from_lang
                     || '&layout=1&eotf=1&sl='
                     || p_from_lang
                     || '&tl='
                     || p_to_lang
                     || '&text='
                     || utl_url.escape(p_input)
                     || '#',
            p_body             => null,
            p_http_method      => 'GET',
            p_transfer_timeout => k_ws_timeout_secs
        );

        log_debug('TRANSLATE_WS_GOOGLE', 'apex_web_service.g_status_code:'
                                         || apex_web_service.g_status_code
                                         || ' APEX_WEB_SERVICE.G_REASON_PHRASE: '
                                         || apex_web_service.g_reason_phrase);

        return v_result;
    exception
        when others then
            log_error('TRANSLATE_WS_GOOGLE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end translate_ws_google;

   -- Wrapper used to delegate to the chosen Web Service
   -- Must be split already into VARCHAR2
    function translate_ws (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic
    is

        v_input     varchar2(4000 char) := trim(p_input);
        v_from_lang varchar2(50 char) := upper(trim(p_from_lang));
        v_to_lang   varchar2(50 char) := upper(trim(p_to_lang));
        v_ws_to_use varchar2(4000 char) := k_ws_to_use;
        v_result    varchar2(4000 char);
    begin
        log_debug('TRANSLATE_WS', 'BEGIN');

      -- Translate - call the WS
        if
            k_use_web_service
            and ( v_input is not null )
            and ( v_from_lang is not null )
            and ( v_to_lang is not null )
            and ( v_from_lang <> v_to_lang )
        then

         -- Auto mode?
            if
                ( v_ws_to_use = k_ws_auto )
                and ( v_to_lang = 'EN' )
            then
                log_debug('TRANSLATE_WS', 'Auto mode: Target lang is EN, so using AWS...');
                v_ws_to_use := k_ws_jeff_bezos;
            else
                log_debug('TRANSLATE_WS', 'Auto mode: Target lang is not EN, so using JS...');
                v_ws_to_use := k_ws_john_snor;
            end if;

         -- Delegate to the right WS
            case v_ws_to_use
                when k_ws_jeff_bezos then
                    log_debug('TRANSLATE_WS', 'Invoking TRANSLATE_WS_AWS...');
                    v_result := translate_ws_aws(
                        p_input     => p_input,
                        p_from_lang => p_from_lang,
                        p_to_lang   => p_to_lang
                    );

                when k_ws_john_snor then
                    log_debug('TRANSLATE_WS', 'Invoking TRANSLATE_WS_JS...');
                    v_result := translate_ws_js(
                        p_input     => p_input,
                        p_from_lang => p_from_lang,
                        p_to_lang   => p_to_lang
                    );

                when k_ws_google then
                    log_debug('TRANSLATE_WS', 'Invoking TRANSLATE_WS_GOOGLE...');
                    v_result := translate_ws_google(
                        p_input     => p_input,
                        p_from_lang => p_from_lang,
                        p_to_lang   => p_to_lang
                    );

                else
                    log_debug('TRANSLATE_WS', 'Not invoking any web service (disabled)...');
            end case;

        end if;

        log_debug('TRANSLATE_WS', 'END');
        return v_result;
    end translate_ws;

   -- Also split the CLOB into separate WS calls of max 4000 chars each.
    function translate_split (
        p_document  in clob,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return clob
        deterministic
    is

        v_pos        number;
        v_pos_from   number;
        v_pos_to     number;
        v_pos_found  number;
        v_block      number;
        v_max_blocks number;
        v_length     number;
        v_tmp_src    varchar2(4000 char);
        v_tmp_tgt    varchar2(4000 char);
        v_result     clob;
    begin
      -- Init result CLOB
        dbms_lob.createtemporary(v_result, false);

      -- Do we need to split?
        if dbms_lob.getlength(p_document) > 4000 then

         -- Process CLOB input
            if k_crude_split_clob then

            -- Split in blocks of 4,000 regardless of content.
            -- This is the original code which can split the CLOB in the middle of a word, which will corrupt the translation.
                for i in 1..ceil(dbms_lob.getlength(p_document) / 4000) loop
               -- Get Substring
                    v_tmp_src := dbms_lob.substr(p_document, 4000, v_pos);

               -- Translate - call the WS
                    if k_test_with_obfuscation then
                        log_debug('TRANSLATE_SPLIT', 'Calling obfuscation (dummy) on crude fragment...');
                        v_tmp_tgt := halo_db_util.obfuscate(v_tmp_src);
                    else
                        log_debug('TRANSLATE_SPLIT', 'Calling translation web service on crude fragment...');
                        v_tmp_tgt := translate_ws_js(
                            p_input     => v_tmp_src,
                            p_from_lang => p_from_lang,
                            p_to_lang   => p_to_lang
                        );

                    end if;

               -- Append the result
                    if length(v_tmp_tgt) > 0 then
                        dbms_lob.append(v_result, v_tmp_tgt);
                    end if;

                    v_pos := v_pos + ( 4000 * i );
                end loop;

            else

            -- Smart split
                v_pos_from := 1;
                v_pos_to := 1;
                v_block := 0;
                v_length := dbms_lob.getlength(p_document);
                v_max_blocks := floor(v_length / 4000) + 1;
                log_debug('TRANSLATE_SPLIT', 'Outer loop.  v_length='
                                             || v_length
                                             || ', expecting v_max_blocks='
                                             || v_max_blocks);

            -- Process blocks until done
                loop
                    v_block := v_block + 1;
                    if v_block > v_max_blocks + 10 then
                        log_debug('TRANSLATE_SPLIT',
                                  'Outer loop.  Block '
                                  || to_char(v_block)
                                  || ', v_pos_from='
                                  || halo_db_util.format_number(v_pos_from)
                                  || ', v_pos_to='
                                  || halo_db_util.format_number(v_pos_to)
                                  || ', Block '
                                  || to_char(v_block)
                                  || ' is too many blocks - exiting to avoid infinite loop!');

                        exit;
                    end if;

                    log_debug('TRANSLATE_SPLIT',
                              'Outer loop.  Block '
                              || to_char(v_block)
                              || ', v_pos_from='
                              || halo_db_util.format_number(v_pos_from)
                              || ', v_pos_to='
                              || halo_db_util.format_number(v_pos_to));

               -- Get the next block of 4000 chars or less
                    v_pos_found := v_pos_to;
                    loop
                        v_pos_found := nvl(
                            regexp_instr(p_document, '\.\s+|$', v_pos_found + 1),
                            0
                        );

                        if ( v_pos_found - v_pos_from ) > 4000 then
                     -- Break if block too large
                            log_debug('TRANSLATE_SPLIT',
                                      'Inner loop.  Block '
                                      || to_char(v_block)
                                      || ', v_pos_from='
                                      || halo_db_util.format_number(v_pos_from)
                                      || ', v_pos_to='
                                      || halo_db_util.format_number(v_pos_to)
                                      || ', v_pos_found='
                                      || halo_db_util.format_number(v_pos_found)
                                      || ':  Block too large - Exiting inner loop');

                            exit;
                        else
                            log_debug('TRANSLATE_SPLIT',
                                      'Inner loop.  Block '
                                      || to_char(v_block)
                                      || ', v_pos_from='
                                      || halo_db_util.format_number(v_pos_from)
                                      || ', v_pos_to='
                                      || halo_db_util.format_number(v_pos_to)
                                      || ', v_pos_found='
                                      || halo_db_util.format_number(v_pos_found)
                                      || ', length accumulated is '
                                      || halo_db_util.format_number(v_pos_found - v_pos_from));
                        end if;

                        if ( v_pos_found > v_length ) then
                     -- Break if found pos exceeds EOF
                            log_debug('TRANSLATE_SPLIT',
                                      'Inner loop.  Block '
                                      || to_char(v_block)
                                      || ', v_pos_from='
                                      || halo_db_util.format_number(v_pos_from)
                                      || ', v_pos_to='
                                      || halo_db_util.format_number(v_pos_to)
                                      || ', v_pos_found='
                                      || halo_db_util.format_number(v_pos_found)
                                      || ':  Found pos exceeds length - Exiting inner loop');

                            v_pos_found := v_length;
                            v_pos_to := v_pos_found;
                            exit;
                        end if;

                        if ( v_pos_found = 0 ) then
                            if v_length - v_pos_from < 4000 then
                        -- Take to EOF.
                                log_debug('TRANSLATE_SPLIT',
                                          'Inner loop.  Block '
                                          || to_char(v_block)
                                          || ', Sentence runs to EOF.');
                                v_pos_to := v_length;
                            else
                        -- Impossibly long sentence, so we'll resort to a crude split
                        -- or could be an open-ended sentence until the end of the input stream.
                                log_debug('TRANSLATE_SPLIT',
                                          'Inner loop.  Block '
                                          || to_char(v_block)
                                          || ', Impossibly long sentence.  v_pos_to IS NULL');
                                v_pos_to := v_pos_from + 4000;
                            end if;

                            exit;
                        end if;

                        v_pos_to := v_pos_found;
                    end loop;

                    if v_pos_to > v_length then
                        log_debug('TRANSLATE_SPLIT',
                                  'Inner loop.  Block '
                                  || to_char(v_block)
                                  || ', v_pos_to='
                                  || halo_db_util.format_number(v_pos_to)
                                  || ', exceeds length if input: '
                                  || halo_db_util.format_number(v_length)
                                  || ' - trimming back!');

                        v_pos_to := v_length;
                    end if;

               -- Get Substring block
                    log_debug('TRANSLATE_SPLIT',
                              'Outer loop.  Grabbing block.  Block '
                              || to_char(v_block)
                              || ', v_pos_from='
                              || halo_db_util.format_number(v_pos_from)
                              || ', v_pos_to='
                              || halo_db_util.format_number(v_pos_to)
                              || ', Size='
                              || halo_db_util.format_number(v_pos_to - v_pos_from));

                    v_tmp_src := dbms_lob.substr(p_document,(v_pos_to - v_pos_from) + 1, v_pos_from);

                    log_debug('TRANSLATE_SPLIT', v_tmp_src);

               -- Translate - call the WS
                    if k_test_with_obfuscation then
                        log_debug('TRANSLATE_SPLIT', 'Calling obfuscation (dummy) on fragment...');
                        v_tmp_tgt := halo_db_util.obfuscate(v_tmp_src);
                    else
                        log_debug('TRANSLATE_SPLIT', 'Calling translation web service on fragment...');
                        v_tmp_tgt := translate_ws(
                            p_input     => v_tmp_src,
                            p_from_lang => p_from_lang,
                            p_to_lang   => p_to_lang
                        );

                    end if;

               -- Append the result
                    if length(v_tmp_tgt) > 0 then
                        dbms_lob.append(v_result, v_tmp_tgt);
                    end if;

               -- Process the next block
                    v_pos_from := v_pos_to + 1;
                    v_pos_to := v_pos_from;

               -- Stop processing blocks when no more input left - valid to keep
                    if v_pos_from >= v_length then
                        log_debug('TRANSLATE_SPLIT', 'Outer loop.  Past end of input - processing complete - exiting outer loop!');
                        exit;
                    end if;
                end loop;

            end if;

        else -- No need to split

         -- Translate - call the WS
            log_debug('TRANSLATE_SPLIT', 'Calling translation web service without splitting...');
            v_result := translate_ws(
                p_input     => p_document,
                p_from_lang => p_from_lang,
                p_to_lang   => p_to_lang
            );

        end if;

        return v_result;
    end translate_split;

   -- Super translate!
   -- This function uses a cache table.
   -- It is recommended for users to use this function.
    function translate_text (
        p_document  in clob,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return clob
        deterministic
    is

        v_input_phrase varchar2(4000 char);
      --v_Input_case     VARCHAR2(100 CHAR);
        v_from_lang    varchar2(4000 char) := upper(nvl(
            trim(p_from_lang),
            k_default_lang
        ));
        v_to_lang      varchar2(4000 char) := upper(nvl(
            trim(p_to_lang),
            k_default_lang
        ));
        v_tmp          varchar2(4000 char);
        v_replacements number := 0;
        v_length       number;
        v_result       clob;
    begin
        log_debug('TRANSLATE_TEXT', 'BEGIN');

      -- Check if long or short
        v_length := dbms_lob.getlength(p_document);
        if v_length <= 4000 then
            v_input_phrase := trim(p_document);
            log_debug('TRANSLATE_TEXT',
                      'BEGIN.  Input is a phrase ('
                      || halo_db_util.format_number(v_length)
                      || ' chars) to translate from lang: "'
                      || v_from_lang
                      || '" to lang: "'
                      || v_to_lang
                      || '"');

        else
            log_debug('TRANSLATE_TEXT',
                      'BEGIN.  Input is a document / long CLOB ('
                      || halo_db_util.format_number(v_length)
                      || ' chars), from lang: "'
                      || v_from_lang
                      || '" to lang: "'
                      || v_to_lang
                      || '"');
        end if;

      -- If Source and Target language are the same, do nothing
        if v_from_lang = v_to_lang then
            log_warn('TRANSLATE_TEXT', 'Source lang = Target lang.  Short circuit!');
            return p_document;
        end if;

      -- Identify and remember the case type
      --v_Input_case := CASE_TYPE (p_Document);

      -- Stage 1:  Try to match whole phrase in one go (phrases only)
        if v_input_phrase is not null then
            v_result := lookup_translation(
                p_phrase    => v_input_phrase,
                p_from_lang => v_from_lang,
                p_to_lang   => v_to_lang
            );
         -- Jackpot!
         --v_Result := MATCH_CASE (v_Result, v_Input_case);
        end if;

      -- Stage 2: Perform progressive substitutions - SLOW
        if
            ( v_result is null )
            and k_progressive_replace
            and translations_exist(
                p_from_lang => v_from_lang,
                p_to_lang   => v_to_lang,
                p_phrase    => v_input_phrase
            )
        then
            if v_input_phrase is not null then
                log_debug('TRANSLATE_TEXT', 'Performing Progressive-Replace for Phrase from lang: "'
                                            || v_from_lang
                                            || '" to lang: "'
                                            || v_to_lang
                                            || '"...');
            else
                log_debug('TRANSLATE_TEXT',
                          'Performing Progressive-Replace for Document (of length '
                          || halo_db_util.format_number(v_length)
                          || ') from lang: "'
                          || v_from_lang
                          || '" to lang: "'
                          || v_to_lang
                          || '"...');
            end if;

         -- Replace all terms for which there is a synonym
            v_result := p_document;
            for c_rec in (
            -- Find translations (substring) which are contained in the term to be translated (substrings)
                select
                    t.source_phrase_esc,
                    t.target_phrase
                from
                    translations t
                where
                        t.source_lang = v_from_lang
                    and t.target_lang = v_to_lang
                    and regexp_like ( nvl(v_input_phrase, t.source_phrase_esc),
                                      '(\W|^)'
                                      || t.source_phrase_esc || '(\W|$)' )
                    and t.nullified_date is null
                order by
                    length(t.source_phrase) desc
            ) loop
            -- Go through the search term and replace this phrase (substring) with its {{target phrase}}
            -- {{curlies}} needed to prevent overlapping replacements
            -- TODO: Replace matching original case
                v_result := regexp_replace(v_result, '(\W|^)('
                                                     || c_rec.source_phrase_esc
                                                     || ')(\W|$)', '\1\{\{'
                                                                   || c_rec.target_phrase
                                                                   || '\}\}\3');

                v_replacements := v_replacements + 1;
            end loop;

            v_result := regexp_replace(v_result, '\s+', ' ');

         -- Check if it was all replaced/translated?  (Is there any untranslated portion outside of the curlies?)
            v_tmp := regexp_replace(v_result, '{{.*?}}', '');   -- Remove portions in curlies
            v_tmp := regexp_replace(v_result, '[\W\s]', '');   -- Remove non-word characters (punctuation and spaces)

         -- Was it all translated?
            if v_tmp is null then
            -- All Translated.  Just Remove curlies from final, and trim.
                v_result := trim(replace(
                    replace(v_result, '{{', ''),
                    '}}',
                    ''
                ));

                log_info('TRANSLATE_TEXT',
                         'Performing Progressive-Replace from lang: "'
                         || v_from_lang
                         || '" to lang: "'
                         || v_to_lang
                         || '"...   ...done!  Result: '
                         || v_result
                         || ' '
                         || to_char(v_replacements)
                         || ' replacement(s) made.');

            else
            -- Not all translated.  Abandon!
                v_result := null;
            end if;

        end if;

      -- Stage 3: Translate using web service if the above didnt work
        if ( v_result is null ) then

         -- Call web service to translate
            log_debug('TRANSLATE_TEXT', 'Calling web service from lang: "'
                                        || v_from_lang
                                        || '" to lang: "'
                                        || v_to_lang
                                        || '"...');

            v_result := translate_split(
                p_document  => p_document,
                p_from_lang => v_from_lang,
                p_to_lang   => v_to_lang
            );

            log_info('TRANSLATE_TEXT', 'Calling web service from lang: "'
                                       || v_from_lang
                                       || '" to lang: "'
                                       || v_to_lang
                                       || '"...   ...done!  Result: '
                                       || v_result);

         -- Cache result if a phrase
            if
                ( v_input_phrase is not null )
                and ( v_result is not null )
            then
                log_debug('TRANSLATE_TEXT', 'Adding to cache, web-service translated phrase from lang: "'
                                            || v_from_lang
                                            || '" to lang: "'
                                            || v_to_lang
                                            || '...');

                insert into translations tgt (
                    tgt.source_phrase,
                    tgt.source_phrase_esc,
                    tgt.source_lang,
                    tgt.source_phrase_len,
                    tgt.target_phrase,
                    tgt.target_lang,
                    tgt.usage_count,
                    tgt.origin
                ) values ( upper(v_input_phrase),
                           halo_db_util.escape_regex_chars(p_expression => v_input_phrase),
                           v_from_lang,
                           v_length,
                           upper(v_result),
                           v_to_lang,
                           1,
                           'WS CACHE' );

                commit;
            end if;

        end if;

      -- Return the result
      --v_Result := MATCH_CASE (v_Result, v_Input_case);
        if ( v_input_phrase is not null ) then
         -- Phrase
            if ( v_result is not null ) then
            -- Translated
                log_debug('TRANSLATE_TEXT',
                          'Phrase succesfully translated from lang: "'
                          || v_from_lang
                          || '" to lang: "'
                          || v_to_lang
                          || '" (result "'
                          || upper(v_result)
                          || '").');

            else
            -- NOT translated
                log_debug('TRANSLATE_TEXT', 'Phrase FAILED to be translated, from lang: "'
                                            || v_from_lang
                                            || '" to lang: "'
                                            || v_to_lang
                                            || '".');
            end if;
        else
         -- Document
            if ( v_result is not null ) then
            -- Translated
                log_debug('TRANSLATE_TEXT',
                          'Document successfully translated from lang: "'
                          || v_from_lang
                          || '" to lang: "'
                          || v_to_lang
                          || '" (resulting length "'
                          || dbms_lob.getlength(v_result)
                          || '").');

            else
            -- NOT translated
                log_debug('TRANSLATE_TEXT',
                          'Document FAILED to be translated, from lang: "'
                          || v_from_lang
                          || '" to lang: "'
                          || v_to_lang
                          || '".  (Length was: '
                          || halo_db_util.format_number(v_length)
                          || ')');
            end if;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('TRANSLATE_TEXT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end translate_text;

end translation;
/

