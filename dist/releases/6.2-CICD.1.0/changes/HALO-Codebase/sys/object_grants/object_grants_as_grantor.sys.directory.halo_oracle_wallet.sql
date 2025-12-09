-- liquibase formatted sql
-- changeset SYS:1764325193487 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.directory.halo_oracle_wallet.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.directory.halo_oracle_wallet.sql:null:806151c24071ffb8a01bb851bea252ca30a70bc7:create

grant read on directory sys.halo_oracle_wallet to halodb;

grant write on directory sys.halo_oracle_wallet to halodb;

