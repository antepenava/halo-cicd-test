-- liquibase formatted sql
-- changeset HALODB:1764329168964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_annex.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_annex.sql:null:721d82bf03b6426b9b05e342adbc96dad0c4de8d:create

create index halodb.idx_imdrf_annex on
    halodb.imdrf (
        entity_id,
        annex
    );

