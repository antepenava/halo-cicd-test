-- liquibase formatted sql
-- changeset HALODB:1764329252333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_tlxc_collection_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_tlxc_collection_revision.sql:null:03f38436d25372044c9f037eed703288e3a949f5:create

create index halodb.idx_tlxc_collection_revision on
    halodb.term_level_x_collection (
        collection_revision
    );

