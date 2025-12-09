-- liquibase formatted sql
-- changeset HALODB:1764329127861 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_delete_log_entity_id.sql:null:f5a7d2c24ea4414e33a737ecefbe8acd49ba8420:create

create index halodb.idx_gom_e2br3_h_5_r_delete_log_entity_id on
    halodb.gom_e2br3_h_5_r_delete_log (
        entity_id
    );

