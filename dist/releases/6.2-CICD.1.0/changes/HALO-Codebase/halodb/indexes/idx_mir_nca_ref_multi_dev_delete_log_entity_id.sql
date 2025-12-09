-- liquibase formatted sql
-- changeset HALODB:1764329212951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_delete_log_entity_id.sql:null:01851610234c4d2ee7d4fe181f257b2f81d7f767:create

create index halodb.idx_mir_nca_ref_multi_dev_delete_log_entity_id on
    halodb.mir_nca_ref_multi_dev_delete_log (
        entity_id
    );

