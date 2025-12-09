-- liquibase formatted sql
-- changeset HALODB:1764329120716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_7_1_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_7_1_r_last_modified_date.sql:null:5d719f8ace096fc3f8f3b7ee6f9f1f8928d80936:create

create index halodb.idx_gom_e2br3_d_7_1_r_last_modified_date on
    halodb.gom_e2br3_d_7_1_r (
        last_modified_date
    );

