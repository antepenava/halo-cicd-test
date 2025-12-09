-- liquibase formatted sql
-- changeset HALODB:1764329177690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_soc_name_u.sql:null:16d58e37305782417e895baac1d8ff2f43cdbf1a:create

create index halodb.idx_meddra_full_soc_name_u on
    halodb.meddra_full (
        soc_name_u
    );

