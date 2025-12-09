-- liquibase formatted sql
-- changeset HALODB:1764246568950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.package_spec.prohalo_authenticator.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.package_spec.prohalo_authenticator.sql:null:dce69bbc6343ccd194e5a49525ee80603527a761:create

grant execute on halodb.prohalo_authenticator to interface_datamart;

