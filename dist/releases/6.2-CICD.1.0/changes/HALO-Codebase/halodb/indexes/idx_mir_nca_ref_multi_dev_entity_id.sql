-- liquibase formatted sql
-- changeset HALODB:1764329213062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_entity_id.sql:null:35793a31f22c2ce863c1ba6fd7c32be4ae4d399c:create

create index halodb.idx_mir_nca_ref_multi_dev_entity_id on
    halodb.mir_nca_ref_multi_dev (
        entity_id
    );

