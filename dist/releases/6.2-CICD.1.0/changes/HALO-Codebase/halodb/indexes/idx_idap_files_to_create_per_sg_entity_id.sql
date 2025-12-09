-- liquibase formatted sql
-- changeset HALODB:1764329166733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idap_files_to_create_per_sg_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idap_files_to_create_per_sg_entity_id.sql:null:9806670c0b8db2cdc594d88919c0548c884a12a2:create

create index halodb.idx_idap_files_to_create_per_sg_entity_id on
    halodb.idap_files_to_create_per_sg (
        entity_id
    );

