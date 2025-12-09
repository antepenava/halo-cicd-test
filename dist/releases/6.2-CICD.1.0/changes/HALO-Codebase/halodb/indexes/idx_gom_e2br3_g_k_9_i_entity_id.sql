-- liquibase formatted sql
-- changeset HALODB:1764329126155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_entity_id.sql:null:7cdadbd2580817a1a721f284706fb287810ea60c:create

create index halodb.idx_gom_e2br3_g_k_9_i_entity_id on
    halodb.gom_e2br3_g_k_9_i (
        entity_id
    );

