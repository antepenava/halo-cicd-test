-- liquibase formatted sql
-- changeset HALODB:1764329215511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_entity_id.sql:null:f0a0b775643fcfa79f69da6d2e0cd541b9227936:create

create index halodb.idx_mir_reporter_details_entity_id on
    halodb.mir_reporter_details (
        entity_id
    );

