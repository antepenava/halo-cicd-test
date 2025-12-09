-- liquibase formatted sql
-- changeset HALODB:1764329120303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_last_modified_date.sql:null:f63932491bd61dc9a6fdf9bf24cbdd847e21793b:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_last_modified_date on
    halodb.gom_e2br3_d_10_8_r_substance (
        last_modified_date
    );

