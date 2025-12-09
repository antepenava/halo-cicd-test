-- liquibase formatted sql
-- changeset HALODB:1764329250579 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_revision.sql:null:0bf910db2bee90a604648bd7cdc5649a7e267b7a:create

create index halodb.idx_revision on
    halodb.gom_safety_topic (
        revision
    );

