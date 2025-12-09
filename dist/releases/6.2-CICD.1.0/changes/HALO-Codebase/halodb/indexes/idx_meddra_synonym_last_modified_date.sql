-- liquibase formatted sql
-- changeset HALODB:1764329199555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_last_modified_date.sql:null:b10ff96cfa43f9311114aef13025b4bad1d97cf1:create

create index halodb.idx_meddra_synonym_last_modified_date on
    halodb.meddra_synonym (
        last_modified_date
    );

