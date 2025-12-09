-- liquibase formatted sql
-- changeset HALODB:1764329134237 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_slc.sql:null:e527da4205db743c1efd675601b5d882a97708f2:create

create index halodb.idx_gom_orgentities_slc on
    halodb.gom_orgentities (
        sender_local_code
    );

