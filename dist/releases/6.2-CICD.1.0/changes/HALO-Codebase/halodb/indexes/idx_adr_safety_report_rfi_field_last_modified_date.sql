-- liquibase formatted sql
-- changeset HALODB:1764329103248 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_last_modified_date.sql:null:adf4fdd29e68741bf373d64b009eade1a1821a35:create

create index halodb.idx_adr_safety_report_rfi_field_last_modified_date on
    halodb.adr_safety_report_rfi_field (
        last_modified_date
    );

