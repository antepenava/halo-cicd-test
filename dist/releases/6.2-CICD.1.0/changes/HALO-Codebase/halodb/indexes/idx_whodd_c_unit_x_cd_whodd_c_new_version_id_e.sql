-- liquibase formatted sql
-- changeset HALODB:1764329278760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_whodd_c_new_version_id_e.sql:null:808c9b350584d6d99a87e2010ddae59bdc8abc18:create

create index halodb.idx_whodd_c_unit_x_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_unit_x_cd (
        whodd_c_new_version_id,
        entity_id
    );

