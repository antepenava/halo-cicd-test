-- liquibase formatted sql
-- changeset HALODB:1764329166775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idap_files_to_include_always_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idap_files_to_include_always_entity_id.sql:null:eb32a2aa0270584d64b203eeddb428709ebec77e:create

create index halodb.idx_idap_files_to_include_always_entity_id on
    halodb.idap_files_to_include_always (
        entity_id
    );

