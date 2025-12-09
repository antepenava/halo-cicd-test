-- liquibase formatted sql
-- changeset HALODB:1764329102147 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_ak.sql:null:ff5150564fa54b52aaef084af929ad4b6635a318:create

create unique index halodb.idx_adr_safety_report_ak on
    halodb.gom_e2br3_c (
        master_id,
        revision
    );

