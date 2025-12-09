-- liquibase formatted sql
-- changeset HALODB:1764246825964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\prohalo_authenticator.sql
-- sqlcl_snapshot src/database/halodb/package_specs/prohalo_authenticator.sql:null:4b26e98de9e571c6851638f5026d3fc48c67b70e:create

create or replace package halodb.prohalo_authenticator is /******************************************************************************
   NAME:       PROHALO_AUTHENTICATOR
   PURPOSE:    Provides a GRANTable package to securely expose just the
               authentication functions/procedures.  This is needed because we
               should not GRANT execute on the PROHALO_ROOT package to other
               external connections.

               The following grants/revocations can and should be ran:
                  GRANT EXECUTE ON HALODB.PROHALO_AUTHENTICATOR TO INTERFACE_DATAMART;
                  REVOKE EXECUTE ON HALODB.PROHALO_ROOT FROM INTERFACE_DATAMART;
                  REVOKE EXECUTE ON HALODB.HALO_CTX FROM INTERFACE_DATAMART;
                  REVOKE EXECUTE ON HALO.HALO_CTX FROM INTERFACE_DATAMART;

               This is needed for the tenant-specific Data Mart.
   AUTHOR:     David Lomax

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/10/07  lomaxd     1. Created this package
******************************************************************************/

    function authenticate_internal (
        p_tenant_id in number,
        p_api_key   in varchar2
    ) return boolean;

end prohalo_authenticator;
/

