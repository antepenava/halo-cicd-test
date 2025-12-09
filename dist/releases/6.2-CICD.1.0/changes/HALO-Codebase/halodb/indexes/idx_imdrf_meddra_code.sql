-- liquibase formatted sql
-- changeset HALODB:1764329170674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_meddra_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_meddra_code.sql:null:5309958fca3cb3c3523c6c2313f11095c24990b5:create

create index halodb.idx_imdrf_meddra_code on
    halodb.imdrf (
        entity_id,
        meddra_code
    );

