-- liquibase formatted sql
-- changeset HALODB:1764329185430 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_meddra_version.sql:null:b1de3058c0a4a167519896448af3d7ee3247324a:create

create index halodb.idx_meddra_release_meddra_version on
    halodb.meddra_release (
        meddra_version
    );

