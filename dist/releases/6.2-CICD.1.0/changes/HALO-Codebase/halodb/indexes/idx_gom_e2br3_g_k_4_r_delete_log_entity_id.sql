-- liquibase formatted sql
-- changeset HALODB:1764329125075 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_delete_log_entity_id.sql:null:e265c0e2ebc86497f75c95c9296c203bfae78825:create

create index halodb.idx_gom_e2br3_g_k_4_r_delete_log_entity_id on
    halodb.gom_e2br3_g_k_4_r_delete_log (
        entity_id
    );

