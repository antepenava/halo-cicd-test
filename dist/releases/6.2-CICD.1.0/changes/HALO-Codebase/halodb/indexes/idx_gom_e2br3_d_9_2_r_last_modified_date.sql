-- liquibase formatted sql
-- changeset HALODB:1764329121849 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_last_modified_date.sql:null:7f3c4bffe6bb40e2557ce598f885d96c7847e60b:create

create index halodb.idx_gom_e2br3_d_9_2_r_last_modified_date on
    halodb.gom_e2br3_d_9_2_r (
        last_modified_date
    );

