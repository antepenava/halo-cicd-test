-- liquibase formatted sql
-- changeset HALODB:1764329108275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_delete_log_deleted_rowid.sql:null:e63def560cda7ad83068013f30d917312d35fc23:create

create index halodb.idx_gom_agreements_delete_log_deleted_rowid on
    halodb.gom_agreements_delete_log (
        deleted_rowid
    );

