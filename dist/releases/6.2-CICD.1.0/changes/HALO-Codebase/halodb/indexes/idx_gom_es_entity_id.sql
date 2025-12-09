-- liquibase formatted sql
-- changeset HALODB:1764329128697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_es_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_es_entity_id.sql:null:e25a696f994c8e379edeeb552df7392422aa3c0e:create

create index halodb.idx_gom_es_entity_id on
    halodb.gom_es (
        entity_id
    );

