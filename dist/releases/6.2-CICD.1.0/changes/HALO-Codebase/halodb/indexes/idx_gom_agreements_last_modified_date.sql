-- liquibase formatted sql
-- changeset HALODB:1764329108569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_last_modified_date.sql:null:d5e7a9999f3e71fcf0634034d4f812630a0b527c:create

create index halodb.idx_gom_agreements_last_modified_date on
    halodb.gom_agreements (
        last_modified_date
    );

