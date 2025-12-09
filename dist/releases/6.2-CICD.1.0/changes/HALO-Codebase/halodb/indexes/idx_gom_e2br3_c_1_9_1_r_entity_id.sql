-- liquibase formatted sql
-- changeset HALODB:1764329117254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_entity_id.sql:null:5fcb4d2545c52221c1ad2e2377fec7e777d9cc9e:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_entity_id on
    halodb.gom_e2br3_c_1_9_1_r (
        entity_id
    );

