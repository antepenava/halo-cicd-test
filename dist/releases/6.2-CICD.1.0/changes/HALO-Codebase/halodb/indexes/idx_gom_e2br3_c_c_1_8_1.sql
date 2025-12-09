-- liquibase formatted sql
-- changeset HALODB:1764329118534 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_c_1_8_1.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_c_1_8_1.sql:null:67fa49d5191be568d3d74fef93dc5e860a205628:create

create index halodb.idx_gom_e2br3_c_c_1_8_1 on
    halodb.gom_e2br3_c (
        c_1_8_1
    );

