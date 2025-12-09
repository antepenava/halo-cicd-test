-- liquibase formatted sql
-- changeset HALODB:1764329115646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_entity_id.sql:null:efa2df6ed4b69eb24eebb766cf575fc78982825e:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_entity_id on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r (
        entity_id
    );

