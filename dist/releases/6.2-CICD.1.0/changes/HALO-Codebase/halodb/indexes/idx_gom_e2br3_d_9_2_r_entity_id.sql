-- liquibase formatted sql
-- changeset HALODB:1764329121793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_entity_id.sql:null:d17946e7caaff6123f218e60b460273e131fd254:create

create index halodb.idx_gom_e2br3_d_9_2_r_entity_id on
    halodb.gom_e2br3_d_9_2_r (
        entity_id
    );

