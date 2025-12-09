-- liquibase formatted sql
-- changeset HALODB:1764329251417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sg_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sg_entity_id.sql:null:26f0ba5ae2ca273596158926e3cf25ae7d706092:create

create index halodb.idx_sg_entity_id on
    halodb.sg (
        entity_id
    );

