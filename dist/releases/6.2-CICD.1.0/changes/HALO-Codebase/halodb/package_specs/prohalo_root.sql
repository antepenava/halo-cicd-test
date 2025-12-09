-- liquibase formatted sql
-- changeset HALODB:1764246826075 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\prohalo_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/prohalo_root.sql:null:64a1f5f5e5f67c5cc9f9770a4ac666189a6988bc:create

create or replace package halodb.prohalo_root is

/******************************************************************************
   NAME:       PROHALO_ROOT
   PURPOSE:    ProHalo multitenancy specific util package
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.8        2024/09/21  lomaxd     10. Added new internal Authentication for Mart/ETL.
   1.7        2024/04/08  lomaxd     9. Renamed GET_ROOT_ENTITY to GET_ROOT_ORG to avoid confusion.
   1.6        2024/01/23  lomaxd     8. Added GET_ROOT_ENTITY to get the Root Org ID per Tenant the proper way.
   1.5        2024/01/10  lomaxd     7. Added constant k_AUTHENTICATION_DISABLED for debugging.
   1.4        2023/12/20  lomaxd     6. Added API_AUTHENTICATE.
   1.3        2023/11/10  jd         5. Added INITIALIZE_ENTITIES.
   1.2        2023/10/26  jd         3. Added CREATE_NEW_ENTITY.
   1.1        2023/10/10  lomaxd     2. Added POPULATE_TENANTS.
   1.0        2023/09/27  lomaxd     1. Created this package.
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'PROHALO_ROOT';

   -- Preferences
    k_root_entity_id constant number := 1;
    k_default_entity_id constant number := 1;
    k_default_owner_id constant number := 1;
    k_default_language constant varchar2(5 char) := 'EN';
    k_authentication_disabled constant boolean := false;
    k_authentication_expiry constant number := 2 * 60 * 60;  -- 2 hours

    procedure regenerate_views (
        p_pattern in varchar2
    );

    procedure regenerate_views;

    procedure set_context (
        p_name  in varchar2,
        p_value in varchar2
    );

    procedure set_halo_entity_id (
        p_value in varchar2
    );

    procedure set_halo_user_ctx;

    procedure populate_entity_id (
        p_table_pattern in varchar2,
        p_from          in number,
        p_to            in number
    );

    procedure populate_entity_id (
        p_table_pattern in varchar2,
        p_to            in number
    );

    procedure populate_tenants;

    procedure recompile_me;

    procedure create_new_entity (
        p_entity_name        in varchar2,
        p_entity_id          in number,
        p_ent_root_org_name  in varchar2,
        p_ent_admin_name     in varchar2,
        p_ent_admin_fullname in varchar2,
        p_ent_admin_email    in varchar2 default null,
        p_ent_admin_pw       in varchar2 default null
    );

    procedure initialize_entities (
        p_client_entity_name        in varchar2,
        p_client_entity_id          in number,
        p_client_ent_root_org_id    in number,
        p_client_ent_admin_name     in varchar2,
        p_client_ent_admin_fullname in varchar2,
        p_client_ent_admin_email    in varchar2 default null,
        p_client_ent_admin_pw       in varchar2 default null
    );

    function get_root_org (
        p_tenant_id in number
    ) return number;

    function authenticate_internal (
        p_tenant_id in number,
        p_api_key   in varchar2
    ) return boolean;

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

end prohalo_root;
/

