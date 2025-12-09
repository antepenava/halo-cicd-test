-- liquibase formatted sql
-- changeset HALODB:1764329127539 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_entity_id.sql:null:02d9949983e02bfc024026ad3a498ecf9288e20f:create

create index halodb.idx_gom_e2br3_h_3_r_entity_id on
    halodb.gom_e2br3_h_3_r (
        entity_id
    );

