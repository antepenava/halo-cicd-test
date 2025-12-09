-- liquibase formatted sql
-- changeset HALODB:1764329119510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_last_modified_date.sql:null:ad088e421dea3bb85c48c3283e5d72bc13a01238:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_last_modified_date on
    halodb.gom_e2br3_d_10_7_1_r (
        last_modified_date
    );

