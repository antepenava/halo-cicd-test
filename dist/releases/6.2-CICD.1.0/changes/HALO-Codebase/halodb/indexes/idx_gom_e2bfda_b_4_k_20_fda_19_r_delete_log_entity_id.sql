-- liquibase formatted sql
-- changeset HALODB:1764329115511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_entity_id.sql:null:26bbaea447eb9e54234d837fe5e9104d0b679777:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_entity_id on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        entity_id
    );

