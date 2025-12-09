-- liquibase formatted sql
-- changeset HALODB:1764329127988 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_entity_id.sql:null:78f8843ee60cc153045d52dbb50f3c2c45f87ce1:create

create index halodb.idx_gom_e2br3_h_5_r_entity_id on
    halodb.gom_e2br3_h_5_r (
        entity_id
    );

