-- liquibase formatted sql
-- changeset HALODB:1764246568833 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.package_spec.halo_db_logger.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.package_spec.halo_db_logger.sql:null:a9c046b608590c1de690d27804e89c676f56546e:create

grant execute on halodb.halo_db_logger to halo;

grant execute on halodb.halo_db_logger to interface_datamart;

