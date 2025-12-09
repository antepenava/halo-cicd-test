-- liquibase formatted sql
-- changeset HALODB:1764329275229 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_str_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_str_pk.sql:null:295db469443050d1e19ffccc909f3c0db416b010:create

create unique index halodb.idx_whodd_c_str_pk on
    halodb.whodd_c_strength (
        whodd_c_strength_id
    );

