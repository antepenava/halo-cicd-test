-- liquibase formatted sql
-- changeset HALODB:1764329215006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_delete_log_entity_id.sql:null:f2b6b054d4d16e8f6d4f4adfacb6e0af5502d712:create

create index halodb.idx_mir_psr_participating_country_delete_log_entity_id on
    halodb.mir_psr_participating_country_delete_log (
        entity_id
    );

