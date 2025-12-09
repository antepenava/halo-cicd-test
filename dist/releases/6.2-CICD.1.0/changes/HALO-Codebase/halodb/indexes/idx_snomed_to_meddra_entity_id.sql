-- liquibase formatted sql
-- changeset HALODB:1764329251552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_snomed_to_meddra_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_snomed_to_meddra_entity_id.sql:null:452364d293c3406f03449499747a242c07bb66e9:create

create index halodb.idx_snomed_to_meddra_entity_id on
    halodb.snomed_to_meddra (
        entity_id
    );

