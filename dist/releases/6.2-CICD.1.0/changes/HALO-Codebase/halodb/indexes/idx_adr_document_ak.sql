-- liquibase formatted sql
-- changeset HALODB:1764329100044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_document_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_document_ak.sql:null:3270208775b238db28fd4848ef7377bfd32daf22:create

create index halodb.idx_adr_document_ak on
    halodb.gom_e2br3_c_1_6_1_r (
        master_id,
        revision
    );

