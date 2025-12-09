-- liquibase formatted sql
-- changeset HALODB:1764329116505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_last_modified_date.sql:null:5d68a5825cce5311b3df5afd8b54dc22b0284ee9:create

create index halodb.idx_gom_e2br3_c_1_10_r_last_modified_date on
    halodb.gom_e2br3_c_1_10_r (
        last_modified_date
    );

