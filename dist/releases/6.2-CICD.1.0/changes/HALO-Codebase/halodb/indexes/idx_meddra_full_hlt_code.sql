-- liquibase formatted sql
-- changeset HALODB:1764329175768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlt_code.sql:null:864c3505fad17c05f7b8ddddf9d6e375aa06486d:create

create index halodb.idx_meddra_full_hlt_code on
    halodb.meddra_full (
        hlt_code
    );

