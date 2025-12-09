-- liquibase formatted sql
-- changeset HALODB:1764329177330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_snomed_ct_fsn.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_snomed_ct_fsn.sql:null:909ee37ff1a2cdcfa131da1113b1bedf80509f1a:create

create index halodb.idx_meddra_full_snomed_ct_fsn on
    halodb.meddra_full (
        snomed_ct_fsn
    );

