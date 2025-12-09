-- liquibase formatted sql
-- changeset HALODB:1764329115114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_delete_log_entity_id.sql:null:ea9aa2e21c86c200ce510b51f2a773b767d33d88:create

create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_entity_id on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        entity_id
    );

