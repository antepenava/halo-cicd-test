-- liquibase formatted sql
-- changeset HALODB:1764329275058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_whodd_c_old_version_id_e.sql:null:fd6bdbea97225df606e173d5c1772d6f2af58c77:create

create index halodb.idx_whodd_c_reference_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_reference_cd (
        whodd_c_old_version_id,
        entity_id
    );

