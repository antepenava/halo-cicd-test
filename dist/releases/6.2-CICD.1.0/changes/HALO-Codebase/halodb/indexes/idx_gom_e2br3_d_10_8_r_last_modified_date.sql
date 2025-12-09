-- liquibase formatted sql
-- changeset HALODB:1764329119908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_last_modified_date.sql:null:3d91e8f05aa724e71ce0cd8ed44a1319734d2d71:create

create index halodb.idx_gom_e2br3_d_10_8_r_last_modified_date on
    halodb.gom_e2br3_d_10_8_r (
        last_modified_date
    );

