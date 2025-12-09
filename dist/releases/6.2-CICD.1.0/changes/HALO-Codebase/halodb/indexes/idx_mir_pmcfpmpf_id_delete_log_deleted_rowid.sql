-- liquibase formatted sql
-- changeset HALODB:1764329213850 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_delete_log_deleted_rowid.sql:null:2aacbc9bd17e54e8e5ee613a57907fe11ad1b656:create

create index halodb.idx_mir_pmcfpmpf_id_delete_log_deleted_rowid on
    halodb.mir_pmcfpmpf_id_delete_log (
        deleted_rowid
    );

