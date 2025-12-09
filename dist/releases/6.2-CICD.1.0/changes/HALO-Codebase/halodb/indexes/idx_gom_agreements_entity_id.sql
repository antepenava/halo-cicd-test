-- liquibase formatted sql
-- changeset HALODB:1764329108502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_entity_id.sql:null:5b9b28e0fa65b105228f49f55f86b0b4ac19aabd:create

create index halodb.idx_gom_agreements_entity_id on
    halodb.gom_agreements (
        entity_id
    );

