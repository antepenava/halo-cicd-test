-- liquibase formatted sql
-- changeset HALO:1764324624661 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.halo_db_logger.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.halo_db_logger.sql:null:625c42c3e81858a0562c9c86a0c81b26d207d0cc:create

grant debug on halo.halo_db_logger to halodb;

grant execute on halo.halo_db_logger to halodb;

-- grant execute on halo.halo_db_logger to insiferoot;

-- grant execute on halo.halo_db_logger to utplsql3;

