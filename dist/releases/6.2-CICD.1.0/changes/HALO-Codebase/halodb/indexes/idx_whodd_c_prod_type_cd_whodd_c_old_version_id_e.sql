-- liquibase formatted sql
-- changeset HALODB:1764329274534 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_whodd_c_old_version_id_e.sql:null:4e47893cbd809f1e9292378140b52e49b0b21d38:create

create index halodb.idx_whodd_c_prod_type_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_prod_type_cd (
        whodd_c_old_version_id,
        entity_id
    );

