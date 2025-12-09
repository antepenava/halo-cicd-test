-- liquibase formatted sql
-- changeset HALODB:1764329139434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_entity_id.sql:null:42f5a8eb019fdd55695097fabee0b25df8bcffeb:create

create index halodb.idx_gom_rca_capa_entity_id on
    halodb.gom_rca_capa (
        entity_id
    );

