-- liquibase formatted sql
-- changeset HALODB:1764329209752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_entity_id.sql:null:9a2e0bab717327ec8a987f73645e4d5eb7db1422:create

create index halodb.idx_mir_eudamed_ref_multi_dev_entity_id on
    halodb.mir_eudamed_ref_multi_dev (
        entity_id
    );

