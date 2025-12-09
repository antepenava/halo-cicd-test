-- liquibase formatted sql
-- changeset HALODB:1764329172108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_modified_date.sql:null:5b94a37712e7a6aa4cef56a7256d28d79044fdcd:create

create index halodb.idx_map_reported_term_modified_date on
    halodb.map_reported_term (
        modified_date
    );

