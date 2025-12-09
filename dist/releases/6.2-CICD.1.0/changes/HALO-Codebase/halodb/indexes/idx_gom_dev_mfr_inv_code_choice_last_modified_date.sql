-- liquibase formatted sql
-- changeset HALODB:1764329113222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_code_choice_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_code_choice_last_modified_date.sql:null:c594a7bf7a23d529f63781f9b6613fbed163fc05:create

create index halodb.idx_gom_dev_mfr_inv_code_choice_last_modified_date on
    halodb.gom_dev_mfr_inv_code_choice (
        last_modified_date
    );

