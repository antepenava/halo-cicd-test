-- liquibase formatted sql
-- changeset HALODB:1764329252264 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_tlxc_collection_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_tlxc_collection_id.sql:null:370dc7e727dbd0b7c894398c074471dfdb165ecd:create

create index halodb.idx_tlxc_collection_id on
    halodb.term_level_x_collection (
        collection_id
    );

