-- liquibase formatted sql
-- changeset HALODB:1764246779068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\prohalo_authenticator.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/prohalo_authenticator.sql:null:f199f6935be9ac24e42ecce47bb1d4bd5f1a0b95:create

create or replace package body halodb.prohalo_authenticator is
/******************************************************************************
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
    ) return boolean is
    begin
        return prohalo_root.authenticate_internal(
            p_tenant_id => p_tenant_id,
            p_api_key   => p_api_key
        );
    end authenticate_internal;

end prohalo_authenticator;
/

