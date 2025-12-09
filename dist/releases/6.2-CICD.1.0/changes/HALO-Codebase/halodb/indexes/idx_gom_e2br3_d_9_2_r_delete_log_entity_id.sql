-- liquibase formatted sql
-- changeset HALODB:1764329121681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_delete_log_entity_id.sql:null:e65c3d988ce158376e0fdb8a02a94df441f535dc:create

create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_entity_id on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        entity_id
    );

