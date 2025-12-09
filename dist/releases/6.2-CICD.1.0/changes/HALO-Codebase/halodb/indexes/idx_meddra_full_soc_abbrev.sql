-- liquibase formatted sql
-- changeset HALODB:1764329177391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_soc_abbrev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_soc_abbrev.sql:null:cf2f66ddc1999c53297d4d0ea6a6b94410ce516f:create

create index halodb.idx_meddra_full_soc_abbrev on
    halodb.meddra_full (
        soc_abbrev
    );

