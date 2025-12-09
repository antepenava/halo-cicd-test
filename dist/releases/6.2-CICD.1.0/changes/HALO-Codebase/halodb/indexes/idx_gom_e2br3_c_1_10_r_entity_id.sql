-- liquibase formatted sql
-- changeset HALODB:1764329116441 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_entity_id.sql:null:ade1707e79017139804ebd994dbba3c113dfb01b:create

create index halodb.idx_gom_e2br3_c_1_10_r_entity_id on
    halodb.gom_e2br3_c_1_10_r (
        entity_id
    );

