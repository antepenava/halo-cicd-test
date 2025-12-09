-- liquibase formatted sql
-- changeset HALODB:1764329103317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_last_modified_date.sql:null:a8f38db8a0a69221f62006c66459a17d3502d700:create

create index halodb.idx_adr_safety_report_rfi_last_modified_date on
    halodb.adr_safety_report_rfi (
        last_modified_date
    );

