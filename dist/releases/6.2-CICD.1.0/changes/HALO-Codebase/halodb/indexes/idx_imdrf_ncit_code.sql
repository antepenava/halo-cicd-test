-- liquibase formatted sql
-- changeset HALODB:1764329170745 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_ncit_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_ncit_code.sql:null:68df88f2e7db144a13f236e6b7f0bbd5c65f8162:create

create index halodb.idx_imdrf_ncit_code on
    halodb.imdrf (
        entity_id,
        ncit_code
    );

