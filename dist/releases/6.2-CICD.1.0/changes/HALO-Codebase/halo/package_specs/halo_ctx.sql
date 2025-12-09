-- liquibase formatted sql
-- changeset HALO:1764324897468 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_ctx.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_ctx.sql:null:22eb636fd8e0954b1fcf267f119b56f2a59eb6ce:create

create or replace package halo.halo_ctx is /******************************************************************************
   NAME:       HALO_CTX
   PURPOSE:    Handles the multi-tenant context variable
               (Set the secret app variable to the current Tenant ID to limit access.)
   AUTHOR:     David Lomax
   REVISIONS:
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.1        2024/09/21  lomaxd     2. HLP-6688: Added new internal Authentication for Mart/ETL.
   1.0        2023/??/??  somebody   1. Created this package
******************************************************************************/

    procedure set_context (
        p_name  in varchar2,
        p_value in varchar2
    );

    procedure set_halo_entity_id (
        p_value in varchar2
    );

    procedure set_halo_user_ctx;
   
   -- For OLTP only:
    function authenticate_internal (
        p_tenant_id in number,
        p_api_key   in varchar2
    ) return boolean;

end halo_ctx;
/

