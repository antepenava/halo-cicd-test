-- liquibase formatted sql
-- changeset HALODB:1764329121495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_last_modified_date.sql:null:e808e3a8966ffd0d80ed851c29d8db2d135c7758:create

create index halodb.idx_gom_e2br3_d_8_r_substance_last_modified_date on
    halodb.gom_e2br3_d_8_r_substance (
        last_modified_date
    );

