-- liquibase formatted sql
-- changeset HALODB:1764329117888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_delete_log_entity_id.sql:null:481cad146d54e85a3f70713fb40e4f9dd909e535:create

create index halodb.idx_gom_e2br3_c_4_r_delete_log_entity_id on
    halodb.gom_e2br3_c_4_r_delete_log (
        entity_id
    );

