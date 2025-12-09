-- liquibase formatted sql
-- changeset HALODB:1764329272093 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_organization_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_organization_cd_whodd_c_old_version_id_e.sql:null:947e64b5c8a1f8027cc72a098a68709bd701c276:create

create index halodb.idx_whodd_c_organization_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_organization_cd (
        whodd_c_old_version_id,
        entity_id
    );

