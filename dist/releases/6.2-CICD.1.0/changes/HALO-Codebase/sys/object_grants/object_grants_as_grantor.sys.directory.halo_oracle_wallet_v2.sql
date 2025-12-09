-- liquibase formatted sql
-- changeset SYS:1764329998558 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.directory.halo_oracle_wallet_v2.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.directory.halo_oracle_wallet_v2.sql:null:41d8328a224076e006f5b15dec12d19c1838b1fe:create

grant read on directory sys.halo_oracle_wallet_v2 to halodb;

grant write on directory sys.halo_oracle_wallet_v2 to halodb;

