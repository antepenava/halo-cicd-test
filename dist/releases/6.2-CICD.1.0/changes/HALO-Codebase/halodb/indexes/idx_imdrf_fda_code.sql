-- liquibase formatted sql
-- changeset HALODB:1764329169495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_fda_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_fda_code.sql:null:f0e3179338bc1cb426db4522145add7a27f68642:create

create index halodb.idx_imdrf_fda_code on
    halodb.imdrf (
        entity_id,
        fda_code
    );

