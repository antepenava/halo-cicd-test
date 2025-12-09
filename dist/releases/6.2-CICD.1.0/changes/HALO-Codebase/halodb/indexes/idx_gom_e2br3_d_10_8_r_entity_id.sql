-- liquibase formatted sql
-- changeset HALODB:1764329119848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_entity_id.sql:null:6e5de9301b58cf1d64b4450176c57ce9d149ad7e:create

create index halodb.idx_gom_e2br3_d_10_8_r_entity_id on
    halodb.gom_e2br3_d_10_8_r (
        entity_id
    );

