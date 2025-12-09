-- liquibase formatted sql
-- changeset HALODB:1764329248921 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_pdf_poc_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_pdf_poc_entity_id.sql:null:d3dad995f1e57c0eee0376325f605ec6467f6edc:create

create index halodb.idx_pdf_poc_entity_id on
    halodb.pdf_poc (
        entity_id
    );

