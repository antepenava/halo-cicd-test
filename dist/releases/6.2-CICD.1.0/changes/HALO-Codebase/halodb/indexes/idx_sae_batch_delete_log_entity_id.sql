-- liquibase formatted sql
-- changeset HALODB:1764329250886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_delete_log_entity_id.sql:null:57b1333836385921ca8e31e429938f8cdf3d341c:create

create index halodb.idx_sae_batch_delete_log_entity_id on
    halodb.sae_batch_delete_log (
        entity_id
    );

