-- liquibase formatted sql
-- changeset HALODB:1764329127412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_delete_log_entity_id.sql:null:f9f37921f842b1dfe74714e4ac7f12fbf6d53e76:create

create index halodb.idx_gom_e2br3_h_3_r_delete_log_entity_id on
    halodb.gom_e2br3_h_3_r_delete_log (
        entity_id
    );

