-- liquibase formatted sql
-- changeset HALODB:1764329123896 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_last_modified_date.sql:null:2094a2d8546369af66e913a20156f10261ddd86d:create

create index halodb.idx_gom_e2br3_f_r_last_modified_date on
    halodb.gom_e2br3_f_r (
        last_modified_date
    );

