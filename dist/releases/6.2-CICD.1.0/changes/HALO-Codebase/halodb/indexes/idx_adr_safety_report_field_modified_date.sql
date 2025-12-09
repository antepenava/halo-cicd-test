-- liquibase formatted sql
-- changeset HALODB:1764329102512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_modified_date.sql:null:1f6ecce53b84a0ed7f9db5c2d36600fc9f6a15a3:create

create index halodb.idx_adr_safety_report_field_modified_date on
    halodb.adr_safety_report_field (
        last_modified_date
    );

