-- liquibase formatted sql
-- changeset HALODB:1764246821879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\cross_schema.sql
-- sqlcl_snapshot src/database/halodb/package_specs/cross_schema.sql:null:9ecc187405e901ff164219dc88a691926e2c7b3c:create

create or replace package halodb.cross_schema is

/******************************************************************************
   NAME:       CROSS_SCHEMA
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.2        2024-02-27  lomaxd     3. Added DO_CIDX_MPD_PI + DO_CIDX_MPD_PI_MISSPELLING, DO_CIDX_MPD_SUBSTANCE, DO_CIDX_MPD_SUBSTANCE_NAME, DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING.
   1.1        2023-12-20  lomaxd     2. Added API_AUTHENTICATE for MPD APIs.
   1.0        2023-10-18  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'CROSS_SCHEMA';
    procedure recompile_me;

   -- Generic Index Utils
    procedure rebuild_index (
        p_indexname in varchar2
    );

    procedure rebuild_tbl_indexes (
        p_tablename in varchar2
    );

    procedure rebuild_all_indexes;

    procedure rebuild_unusable_indexes;

    procedure rebuild_unusable_tbl_indexes (
        p_tablename in varchar2
    );

    procedure rebuild_unusable_tbls_indexes (
        p_pattern in varchar2
    );

    procedure refresh_domain_index (
        p_indexname in varchar2
    );

    procedure refresh_tbl_domain_indexes (
        p_tablename in varchar2
    );

    procedure refresh_tbls_domain_indexes (
        p_pattern in varchar2
    );

    procedure optimize_domain_index (
        p_indexname in varchar2
    );

    procedure optimize_tbl_domain_indexes (
        p_tablename in varchar2
    );

    procedure optimize_tbls_domain_indexes (
        p_pattern in varchar2
    );

   -- Authentication
    function api_authenticate (
        p_tenant_id      in number,
        p_auth_hash      in varchar2,
        p_auth_timestamp in timestamp
    ) return boolean;

    function api_authenticate (
        p_tenant_id          in number,
        p_auth_hash          in varchar2,
        p_auth_timestamp_str in varchar2
    ) return boolean;

    function get_root_tenant_id return number;

   -- MPD processing
    procedure event_management_start_job;

    procedure do_cidx_mpd_pi;

    procedure do_cidx_mpd_pi_misspelling;

    procedure do_cidx_mpd_substance;

    procedure do_cidx_mpd_substance_name;

    procedure do_cidx_mpd_substance_name_misspelling;

end cross_schema;
/

