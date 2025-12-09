-- liquibase formatted sql
-- changeset HALODB:1764329118489 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_c_1_1.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_c_1_1.sql:null:9107a6cea4566ceb75865dec8e09a8e0a6330762:create

create index halodb.idx_gom_e2br3_c_c_1_1 on
    halodb.gom_e2br3_c (
        c_1_1
    );

