-- liquibase formatted sql
-- changeset HALODB:1764329119459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_entity_id.sql:null:29fb1e4f3308e11e16c16dc5cb63b75a9669eb7f:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_entity_id on
    halodb.gom_e2br3_d_10_7_1_r (
        entity_id
    );

