-- liquibase formatted sql
-- changeset HALODB:1764329096555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_lv_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_lv_idx1.sql:null:3be3ceaede93ef9db083b34d56128f33c65d4f0d:create

create index halodb.gom_lv_idx1 on
    halodb.gom_lv (
        lv_numval1,
        lv_refid
    );

