-- liquibase formatted sql
-- changeset HALODB:1764329127602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_last_modified_date.sql:null:f016f1f8108b48fb8e73de5a0e24280c0d2dca70:create

create index halodb.idx_gom_e2br3_h_3_r_last_modified_date on
    halodb.gom_e2br3_h_3_r (
        last_modified_date
    );

