-- liquibase formatted sql
-- changeset HALODB:1764329121354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_delete_log_entity_id.sql:null:ae3e6325648f294b0e64d404ae4eed901cd4d0fc:create

create index halodb.idx_gom_e2br3_d_8_r_substance_delete_log_entity_id on
    halodb.gom_e2br3_d_8_r_substance_delete_log (
        entity_id
    );

