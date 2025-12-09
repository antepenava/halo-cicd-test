-- liquibase formatted sql
-- changeset HALODB:1764329122252 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_last_modified_date.sql:null:a7f1a5f5cf42d393b4d323a08384991c47207722:create

create index halodb.idx_gom_e2br3_d_9_4_r_last_modified_date on
    halodb.gom_e2br3_d_9_4_r (
        last_modified_date
    );

