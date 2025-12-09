-- liquibase formatted sql
-- changeset HALODB:1764329124757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_entity_id.sql:null:94e32d4ab0fb5bfe36ca5546291ddff9a4a462ad:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_entity_id on
    halodb.gom_e2br3_g_k_2_3_r (
        entity_id
    );

