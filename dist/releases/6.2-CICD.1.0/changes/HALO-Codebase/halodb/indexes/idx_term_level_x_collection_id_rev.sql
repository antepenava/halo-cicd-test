-- liquibase formatted sql
-- changeset HALODB:1764329252067 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_id_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_id_rev.sql:null:033c99c094503feca133134a12448ae932806597:create

create index halodb.idx_term_level_x_collection_id_rev on
    halodb.term_level_x_collection (
        collection_id,
        collection_revision
    );

