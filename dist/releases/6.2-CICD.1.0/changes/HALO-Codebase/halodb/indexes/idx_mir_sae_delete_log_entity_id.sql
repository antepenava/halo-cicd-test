-- liquibase formatted sql
-- changeset HALODB:1764329215778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_delete_log_entity_id.sql:null:c26d6f943f98521386b5cd2e80c24823f5fb16eb:create

create index halodb.idx_mir_sae_delete_log_entity_id on
    halodb.mir_sae_delete_log (
        entity_id
    );

