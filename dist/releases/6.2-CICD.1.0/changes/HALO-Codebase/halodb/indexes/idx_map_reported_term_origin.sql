-- liquibase formatted sql
-- changeset HALODB:1764329172217 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_origin.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_origin.sql:null:dd5f8e6f57d07a78848fe2251a4391ff7a4a3585:create

create index halodb.idx_map_reported_term_origin on
    halodb.map_reported_term (
        origin
    );

