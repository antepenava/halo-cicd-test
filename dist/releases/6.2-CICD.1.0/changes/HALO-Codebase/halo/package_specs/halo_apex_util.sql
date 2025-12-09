-- liquibase formatted sql
-- changeset HALO:1764246440202 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_apex_util.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_apex_util.sql:null:84ea9281c0d4c91230d8dd81736cb06e1d2f7b1a:create

create or replace package halo.halo_apex_util is
/******************************************************************************
   NAME:       HALO_APEX_UTIL - don't call it APEX_UTIL as it takes precedence over Oracle APEX_UTIL
   PURPOSE:    Proxy for access to some important Apex procedures.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023-12-22  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'HALO_APEX_UTIL';

   -- Preferences
    k_delete_before_create constant boolean := true;
    procedure register_api_schema (
        p_schema_name in varchar2
    );

    procedure register_api_module (
        p_module_name in varchar2
    );

    procedure delete_rest_api (
        p_module_name in varchar2,
        p_pattern     in varchar2
    );

    procedure register_rest_api (
        p_module_name   in varchar2,
        p_pattern       in varchar2,
        p_method        in varchar2,
        p_source_type   in varchar2,
        p_mimes_allowed in varchar2,
        p_priority      in number,
        p_etag_type     in varchar2,
        p_etag_query    in varchar2,
        p_comments      in varchar2,
        p_source        in clob
    );

    procedure register_rest_apis;

    procedure recompile_me;

end halo_apex_util;
/

