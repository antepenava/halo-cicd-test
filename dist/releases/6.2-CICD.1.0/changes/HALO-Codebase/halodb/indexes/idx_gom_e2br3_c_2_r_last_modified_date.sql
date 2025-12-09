-- liquibase formatted sql
-- changeset HALODB:1764329117675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_last_modified_date.sql:null:762d31f3454100c1f7e488920213e09d75b5b0b5:create

create index halodb.idx_gom_e2br3_c_2_r_last_modified_date on
    halodb.gom_e2br3_c_2_r (
        last_modified_date
    );

