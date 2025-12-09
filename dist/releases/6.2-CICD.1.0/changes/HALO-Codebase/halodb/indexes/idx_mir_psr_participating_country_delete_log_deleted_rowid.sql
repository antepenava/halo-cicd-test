-- liquibase formatted sql
-- changeset HALODB:1764329214886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_delete_log_deleted_rowid.sql:null:be44c4c6426ccd0c2d131afd55089eab539df2a0:create

create index halodb.idx_mir_psr_participating_country_delete_log_deleted_rowid on
    halodb.mir_psr_participating_country_delete_log (
        deleted_rowid
    );

