-- liquibase formatted sql
-- changeset HALODB:1764329251351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sdb_x_gom_regreq_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sdb_x_gom_regreq_entity_id.sql:null:e5431d58e8ac3151abe17838415b3ab3fc54b233:create

create index halodb.idx_sdb_x_gom_regreq_entity_id on
    halodb.sdb_x_gom_regreq (
        entity_id
    );

