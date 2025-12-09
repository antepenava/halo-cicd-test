-- liquibase formatted sql
-- changeset HALODB:1764329249881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_delete_log_entity_id.sql:null:a1a67be36d40913a38e61ae958084d2c6edaaac6:create

create index halodb.idx_psr_batch_delete_log_entity_id on
    halodb.psr_batch_delete_log (
        entity_id
    );

