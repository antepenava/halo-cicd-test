-- liquibase formatted sql
-- changeset HALODB:1764329120136 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_delete_log_entity_id.sql:null:ca45866593420e761e8cd01a697ab72562df8608:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_entity_id on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        entity_id
    );

