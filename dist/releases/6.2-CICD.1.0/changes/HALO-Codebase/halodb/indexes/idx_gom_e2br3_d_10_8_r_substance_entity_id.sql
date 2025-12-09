-- liquibase formatted sql
-- changeset HALODB:1764329120249 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_entity_id.sql:null:3daa2647086298f2e2dc4d89f97ee30b4124769a:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_entity_id on
    halodb.gom_e2br3_d_10_8_r_substance (
        entity_id
    );

