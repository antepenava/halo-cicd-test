-- liquibase formatted sql
-- changeset HALODB:1764329198696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_meddra_version.sql:null:bf72d57432470be3b19ea3463a97d3a52994d720:create

create index halodb.idx_meddra_soc_term_meddra_version on
    halodb.meddra_soc_term (
        meddra_version
    );

