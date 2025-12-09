-- liquibase formatted sql
-- changeset HALODB:1764329096983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_orgentities_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_orgentities_idx1.sql:null:59c88f8a9dd1bf809076629b081a43a0f9cd5657:create

create index halodb.gom_orgentities_idx1 on
    halodb.gom_orgentities (
        current_revision
    );

