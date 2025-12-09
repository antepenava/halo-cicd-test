-- liquibase formatted sql
-- changeset HALODB:1764329259895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_whodd_b_new_version_id_e.sql:null:2e7a37cac63d58afe61258671fa9af19bb1f3c08:create

create index halodb.idx_whodd_b_manufacturers_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_manufacturers_cd (
        whodd_b_new_version_id,
        entity_id
    );

