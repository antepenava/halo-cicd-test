-- liquibase formatted sql
-- changeset HALODB:1764329266083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ppid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ppid_ver_e.sql:null:308956e32513e2d2ac02118e93a9bd34af1aa026:create

create index halodb.idx_whodd_c_ing_ppid_ver_e on
    halodb.whodd_c_ingredient (
        pharm_prod_id,
        whodd_c_version_id,
        entity_id
    );

