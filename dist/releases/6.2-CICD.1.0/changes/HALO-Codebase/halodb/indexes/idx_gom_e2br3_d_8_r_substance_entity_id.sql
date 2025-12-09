-- liquibase formatted sql
-- changeset HALODB:1764329121445 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_entity_id.sql:null:cd76b9f46147d484984641afda907455b9474916:create

create index halodb.idx_gom_e2br3_d_8_r_substance_entity_id on
    halodb.gom_e2br3_d_8_r_substance (
        entity_id
    );

