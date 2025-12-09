-- liquibase formatted sql
-- changeset HALODB:1764329251024 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_entity_id.sql:null:7591cf67dd787d188af6af952cd1670013afaf2e:create

create index halodb.idx_sae_batch_entity_id on
    halodb.sae_batch (
        entity_id
    );

