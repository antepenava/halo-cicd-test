-- liquibase formatted sql
-- changeset HALODB:1764329114808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_doc_temp_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_doc_temp_entity_id.sql:null:e19262a70caf0e8058e8f90f3c5b8e5636384c33:create

create index halodb.idx_gom_doc_temp_entity_id on
    halodb.gom_doc_temp (
        entity_id
    );

