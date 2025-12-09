-- liquibase formatted sql
-- changeset HALODB:1764329118849 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_last_modified_date.sql:null:354edf9ab3799bc5d38c4ac0ece30ab25e943ff3:create

create index halodb.idx_gom_e2br3_c_last_modified_date on
    halodb.gom_e2br3_c (
        last_modified_date
    );

