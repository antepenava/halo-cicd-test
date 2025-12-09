-- liquibase formatted sql
-- changeset HALODB:1764329213898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_pmcfpmpf_id_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_pmcfpmpf_id_delete_log_deleted_timestamp.sql:null:7eb221ac815178e8bc22bddfa414c4b21fb962a2:create

create index halodb.idx_mir_pmcfpmpf_id_delete_log_deleted_timestamp on
    halodb.mir_pmcfpmpf_id_delete_log (
        deleted_timestamp
    );

