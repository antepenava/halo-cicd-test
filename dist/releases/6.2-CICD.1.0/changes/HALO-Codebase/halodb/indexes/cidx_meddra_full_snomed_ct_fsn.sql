-- liquibase formatted sql
-- changeset HALODB:1764329093947 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_snomed_ct_fsn.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_snomed_ct_fsn.sql:null:8908720718db0ce98cb3ef8e2452a63885971b1e:create

create index halodb.cidx_meddra_full_snomed_ct_fsn on
    halodb.meddra_full (
        snomed_ct_fsn
    )
        indextype is ctxsys.context;

