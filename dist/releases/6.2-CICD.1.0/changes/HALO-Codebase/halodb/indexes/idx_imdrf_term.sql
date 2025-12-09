-- liquibase formatted sql
-- changeset HALODB:1764329170948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_term.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_term.sql:null:b35aa0d9b1dacc2dd6840debb72553b813ab5ea0:create

create index halodb.idx_imdrf_term on
    halodb.imdrf (
        entity_id,
        term
    );

