-- liquibase formatted sql
-- changeset HALODB:1764329130821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_entid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_entid.sql:null:51dd03930c1d8a4c577b7a9b90b39497ffbd0251:create

create index halodb.idx_gom_lv_entid on
    halodb.gom_lv (
        entity_id
    );

