-- liquibase formatted sql
-- changeset HALODB:1764329118391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_entity_id.sql:null:a372e96f73544ce40c7f1b2e848d424937c4628c:create

create index halodb.idx_gom_e2br3_c_5_1_r_entity_id on
    halodb.gom_e2br3_c_5_1_r (
        entity_id
    );

