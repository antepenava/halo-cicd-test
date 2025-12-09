-- liquibase formatted sql
-- changeset HALODB:1764329177028 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_pt_code.sql:null:665890c2d8a359e8d6cd5182e63217fbf70a2053:create

create index halodb.idx_meddra_full_pt_code on
    halodb.meddra_full (
        pt_code
    );

