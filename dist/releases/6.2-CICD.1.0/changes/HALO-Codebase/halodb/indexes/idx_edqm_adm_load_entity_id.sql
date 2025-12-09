-- liquibase formatted sql
-- changeset HALODB:1764329104017 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_edqm_adm_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_edqm_adm_load_entity_id.sql:null:203c7fd6ee298a6c46b46f5a488dd1b9b6874e83:create

create index halodb.idx_edqm_adm_load_entity_id on
    halodb.edqm_adm_load (
        entity_id
    );

