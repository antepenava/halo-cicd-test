-- liquibase formatted sql
-- changeset HALODB:1764329204725 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_delete_log_deleted_rowid.sql:null:2b901a6ea703aa17856c358f8e93acea54a55f8e:create

create index halodb.idx_mir_dev_distrib_country_delete_log_deleted_rowid on
    halodb.mir_dev_distrib_country_delete_log (
        deleted_rowid
    );

