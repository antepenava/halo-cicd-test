-- liquibase formatted sql
-- changeset HALODB:1764329215134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_entity_id.sql:null:f54e4c11dce751abca582dd9d6f2e9484c629c8e:create

create index halodb.idx_mir_psr_participating_country_entity_id on
    halodb.mir_psr_participating_country (
        entity_id
    );

