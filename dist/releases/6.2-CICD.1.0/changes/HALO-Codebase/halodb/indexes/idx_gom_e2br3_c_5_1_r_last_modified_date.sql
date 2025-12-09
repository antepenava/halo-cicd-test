-- liquibase formatted sql
-- changeset HALODB:1764329118442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_last_modified_date.sql:null:a15617ae117f252acb16307f483ae68d1180333e:create

create index halodb.idx_gom_e2br3_c_5_1_r_last_modified_date on
    halodb.gom_e2br3_c_5_1_r (
        last_modified_date
    );

