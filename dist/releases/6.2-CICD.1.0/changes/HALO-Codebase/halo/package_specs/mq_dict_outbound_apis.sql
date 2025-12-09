-- liquibase formatted sql
-- changeset HALO:1764246449227 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mq_dict_outbound_apis.sql
-- sqlcl_snapshot src/database/halo/package_specs/mq_dict_outbound_apis.sql:null:855c8415941106d07b09ce512362e349cd2179f3:create

create or replace package halo.mq_dict_outbound_apis as
/******************************************************************************
   NAME:       MQ_DICT_OUTBOUND_APIS
   PURPOSE:    
   AUTHOR:     Madan Lal

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023/9/28    Madan     1. Created this package
******************************************************************************/
   -- Logging
--   k_USER_NAME                    CONSTANT VARCHAR2 (50 CHAR) := 'HALO';
--   k_MODULE_NAME                  CONSTANT VARCHAR2 (50 CHAR) := 'MPD';
--   k_PACKAGE_NAME                 CONSTANT VARCHAR2(50 CHAR) := 'MPD_EXPORT_JSON';

    k_page_size constant number := 51;
    function halo_meddra_query_list (
        p_request_json in clob
    ) return clob;

    function halo_mq_json (
        p_mq_type              in varchar2,
        p_meddra_version       in number,
        p_language_code        in varchar2,
        p_start_date           in timestamp,
        p_end_date             in timestamp,
        p_resume_code          in number,
        p_only_latest_revision in varchar2
    ) return clob;

    procedure halo_call_meddra_query_content (
        p_input_json  clob,
        p_result      out clob,
        p_status_code out number
    );

    function halo_meddra_smq_content (
        p_mq_type        in varchar2,
        p_meddra_version in number,
        p_language_code  in varchar2,
        p_mq_code        in number
    ) return clob;

    function halo_meddra_mq_content (
        p_mq_type       in varchar2,
        p_language_code in varchar2,
        p_mq_code       in number,
        p_mq_revision   in number
    ) return clob;

    function smq_term_content_json (
        p_meddra_version in number,
        p_mq_code        in number,
        p_language_code  in varchar2
    ) return clob;

    function mq_content_json (
        p_mq_code     in number,
        p_mq_revision in number
    ) return clob;

end;
/

