-- liquibase formatted sql
-- changeset HALODB:1764329121125 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_last_modified_date.sql:null:4f11f0c1ca7f23a2361d32cd6bd97fd01ee8c1e4:create

create index halodb.idx_gom_e2br3_d_8_r_last_modified_date on
    halodb.gom_e2br3_d_8_r (
        last_modified_date
    );

