-- liquibase formatted sql
-- changeset HALODB:1764329128050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_last_modified_date.sql:null:8728b00f40f9e40921622878f12474d39cffef65:create

create index halodb.idx_gom_e2br3_h_5_r_last_modified_date on
    halodb.gom_e2br3_h_5_r (
        last_modified_date
    );

