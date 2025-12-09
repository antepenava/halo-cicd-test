-- liquibase formatted sql
-- changeset HALODB:1764329181668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_meddra_version.sql:null:1d3d5adf168d141bfe2f28683bc2f03b0c156957:create

create index halodb.idx_meddra_hlt_pref_comp_meddra_version on
    halodb.meddra_hlt_pref_comp (
        meddra_version
    );

