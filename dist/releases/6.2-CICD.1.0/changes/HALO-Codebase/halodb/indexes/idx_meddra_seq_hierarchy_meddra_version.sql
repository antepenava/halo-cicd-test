-- liquibase formatted sql
-- changeset HALODB:1764329186233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_meddra_version.sql:null:0de7d584244d1731ea6c70be211798e400c2205d:create

create index halodb.idx_meddra_seq_hierarchy_meddra_version on
    halodb.meddra_seq_hierarchy (
        meddra_version
    );

