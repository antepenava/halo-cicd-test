-- liquibase formatted sql
-- changeset HALODB:1764329213795 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_delete_log_deleted_by.sql:null:18ed56ec674d37235fdbf6f1b3131a983316f7b8:create

create index halodb.idx_mir_pmcfpmpf_id_delete_log_deleted_by on
    halodb.mir_pmcfpmpf_id_delete_log (
        deleted_by
    );

