-- liquibase formatted sql
-- changeset HALODB:1764329209655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_delete_log_entity_id.sql:null:f10129970754e023426d4e184975a06d2b6e2a77:create

create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_entity_id on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        entity_id
    );

