-- liquibase formatted sql
-- changeset HALODB:1764329116758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_delete_log_entity_id.sql:null:fab7e9cd0a4716dfba8b02ee823fc0ce43acabb6:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_entity_id on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        entity_id
    );

