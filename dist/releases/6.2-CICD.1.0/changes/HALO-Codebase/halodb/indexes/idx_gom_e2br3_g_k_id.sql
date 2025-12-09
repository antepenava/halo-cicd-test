-- liquibase formatted sql
-- changeset HALODB:1764329127062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_id.sql:null:bf4aa83bddf2414b3d99eca2bf2a9dd77a34134e:create

create index halodb.idx_gom_e2br3_g_k_id on
    halodb.gom_e2br3_g_k_device (
        gom_e2br3_g_k_id
    );

