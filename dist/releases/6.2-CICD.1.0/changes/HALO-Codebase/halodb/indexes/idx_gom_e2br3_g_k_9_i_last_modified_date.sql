-- liquibase formatted sql
-- changeset HALODB:1764329126216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_last_modified_date.sql:null:71b841b8c16d4efe6fbf42158acc28992bcef337:create

create index halodb.idx_gom_e2br3_g_k_9_i_last_modified_date on
    halodb.gom_e2br3_g_k_9_i (
        last_modified_date
    );

