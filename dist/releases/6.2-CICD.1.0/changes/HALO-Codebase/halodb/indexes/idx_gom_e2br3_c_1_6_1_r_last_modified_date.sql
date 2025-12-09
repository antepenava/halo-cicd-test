-- liquibase formatted sql
-- changeset HALODB:1764329116925 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_last_modified_date.sql:null:2581daf988652c6eb8549fda46479b522a4579e5:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_last_modified_date on
    halodb.gom_e2br3_c_1_6_1_r (
        last_modified_date
    );

