-- liquibase formatted sql
-- changeset HALODB:1764329177215 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_pt_name_u.sql:null:362df97becd3ab3fb373e129e000baa3a17cae50:create

create index halodb.idx_meddra_full_pt_name_u on
    halodb.meddra_full (
        pt_name_u
    );

