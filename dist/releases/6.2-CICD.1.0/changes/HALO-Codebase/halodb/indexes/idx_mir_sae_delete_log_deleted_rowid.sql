-- liquibase formatted sql
-- changeset HALODB:1764329215650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_delete_log_deleted_rowid.sql:null:27721a9c651a78461000589f7871779fc0d22220:create

create index halodb.idx_mir_sae_delete_log_deleted_rowid on
    halodb.mir_sae_delete_log (
        deleted_rowid
    );

