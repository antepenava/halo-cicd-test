-- liquibase formatted sql
-- changeset HALO:1764324624761 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.halo_mail.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.halo_mail.sql:null:e6f50296cb7c6d7189e71fef31242278de77b717:create

grant execute on halo.halo_mail to halodb;

grant execute on halo.halo_mail to interface_datamart;

-- grant execute on halo.halo_mail to utplsql3;

