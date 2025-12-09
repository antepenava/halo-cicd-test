-- liquibase formatted sql
-- changeset HALODB:1764329171071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_import_qmsdocs_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_import_qmsdocs_entity_id.sql:null:d2aa405b98b597c5410d8470b92121dff522629e:create

create index halodb.idx_import_qmsdocs_entity_id on
    halodb.import_qmsdocs (
        entity_id
    );

