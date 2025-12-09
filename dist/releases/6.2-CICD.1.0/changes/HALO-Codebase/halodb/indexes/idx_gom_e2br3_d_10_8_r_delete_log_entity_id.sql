-- liquibase formatted sql
-- changeset HALODB:1764329119732 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_delete_log_entity_id.sql:null:abbf87ee2904fa24fa434bfd4d90c5549b2ce530:create

create index halodb.idx_gom_e2br3_d_10_8_r_delete_log_entity_id on
    halodb.gom_e2br3_d_10_8_r_delete_log (
        entity_id
    );

