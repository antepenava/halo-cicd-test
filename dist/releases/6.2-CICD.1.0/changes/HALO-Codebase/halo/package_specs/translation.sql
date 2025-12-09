-- liquibase formatted sql
-- changeset HALO:1764246450943 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\translation.sql
-- sqlcl_snapshot src/database/halo/package_specs/translation.sql:null:2b40754c68e06536ff1d6b5edd78b15a8b097409:create

create or replace package halo.translation is
/******************************************************************************
   NAME:       TRANSLATION
   PURPOSE:    Wrapper for caching translations
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/10/25  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'TRANSLATION';

   -- Other
    k_default_lang constant varchar2(50 char) := 'EN';
    k_ws_jeff_bezos constant varchar2(50 char) := 'AWS';
    k_ws_john_snor constant varchar2(50 char) := 'JS';
    k_ws_google constant varchar2(50 char) := 'GOOGLE';
    k_ws_cache_only constant varchar2(50 char) := 'NONE';
    k_ws_obfuscate constant varchar2(50 char) := 'OBFUSCATE';
    k_ws_auto constant varchar2(50 char) := 'AUTO';
    k_ws_to_use constant varchar2(50 char) := k_ws_auto;
    k_ws_timeout_secs constant number := 5;
    k_progressive_replace constant boolean := false;
    k_use_web_service constant boolean := true;
    k_crude_split_clob constant boolean := false;
    k_test_with_obfuscation constant boolean := false;

   --k_URL_JS_WS               CONSTANT VARCHAR2 (2000 CHAR) := 'http://ec2-54-194-74-223.eu-west-1.compute.amazonaws.com:8000/translate/';
    k_url_js_ws constant varchar2(2000 char) := 'http://ec2-54-194-74-223.eu-west-1.compute.amazonaws.com:8000/translate/';
    k_url_aws_ws constant varchar2(2000 char) := 'https://w10wij8qej.execute-api.eu-west-1.amazonaws.com/PROD/InsifeTranslate';
    k_api_key_aws_ws constant varchar2(2000 char) := 'QYQuHGfflM3i04PaOY6BJqn73eQBGRl6AKbzrz81';
    k_test_encoding constant varchar2(50 char) := 'Japanese Kana: ｼﾞﾝｴｷｹﾝｻﾖｳｼﾔｸ, Kanji: 腎液検査用試薬';

   -- Everyday use
    procedure recompile_me;

    function lookup_translation (
        p_phrase    in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic;

    function translate_ws_aws (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic;

    function translate_ws_js (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic;

    function translate_ws_google (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic;

    function translate_ws (
        p_input     in varchar2,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return varchar2
        deterministic;

    function translate_split (
        p_document  in clob,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return clob
        deterministic;

    function translate_text (
        p_document  in clob,
        p_from_lang in varchar2,
        p_to_lang   in varchar2
    ) return clob
        deterministic;

end translation;
/

