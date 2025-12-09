-- liquibase formatted sql
-- changeset HALODB:1764329115251 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_entity_id.sql:null:72193d23fbfdad6b4f08449bd50db753eee7ee35:create

create index halodb.idx_gom_e2bfda_b_4_k_20_entity_id on
    halodb.gom_e2bfda_b_4_k_20 (
        entity_id
    );

