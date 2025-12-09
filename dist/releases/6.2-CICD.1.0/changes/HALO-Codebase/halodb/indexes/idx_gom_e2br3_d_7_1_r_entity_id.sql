-- liquibase formatted sql
-- changeset HALODB:1764329120657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_7_1_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_7_1_r_entity_id.sql:null:bad13a709894f27a2e4c39174b9b6fe4be821bdc:create

create index halodb.idx_gom_e2br3_d_7_1_r_entity_id on
    halodb.gom_e2br3_d_7_1_r (
        entity_id
    );

