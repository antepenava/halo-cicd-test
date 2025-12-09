-- liquibase formatted sql
-- changeset HALODB:1764329177274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_snomed_ct_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_snomed_ct_code.sql:null:bc8dc0c44fcdb47caad626924e6060646c4c39dc:create

create index halodb.idx_meddra_full_snomed_ct_code on
    halodb.meddra_full (
        snomed_ct_code
    );

