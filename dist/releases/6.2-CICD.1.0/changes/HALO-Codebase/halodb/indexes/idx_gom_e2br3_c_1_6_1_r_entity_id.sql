-- liquibase formatted sql
-- changeset HALODB:1764329116870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_entity_id.sql:null:fadfd2b26928383892de29abf124b35662a05844:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_entity_id on
    halodb.gom_e2br3_c_1_6_1_r (
        entity_id
    );

