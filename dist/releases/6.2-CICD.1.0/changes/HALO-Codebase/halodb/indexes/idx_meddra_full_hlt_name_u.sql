-- liquibase formatted sql
-- changeset HALODB:1764329175952 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlt_name_u.sql:null:47824798aaab93ce00073901a79754c2e5584075:create

create index halodb.idx_meddra_full_hlt_name_u on
    halodb.meddra_full (
        hlt_name_u
    );

