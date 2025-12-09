-- liquibase formatted sql
-- changeset HALODB:1764329194466 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_mv.sql:null:cb6fe8106cb2fdf667a4028aff3d2a567f59312e:create

create index halodb.idx_meddra_seq_soc_term_mv on
    halodb.meddra_seq_soc_term (
        meddra_version
    );

