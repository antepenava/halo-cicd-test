-- liquibase formatted sql
-- changeset HALODB:1764329118006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_entity_id.sql:null:2dac382088d3075ace4216e77d0ebee72b43bcd5:create

create index halodb.idx_gom_e2br3_c_4_r_entity_id on
    halodb.gom_e2br3_c_4_r (
        entity_id
    );

