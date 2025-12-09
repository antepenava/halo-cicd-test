-- liquibase formatted sql
-- changeset HALODB:1764329262674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_whodd_c_old_version_id_e.sql:null:88e3774f9d5bb17ce9c3dd25499b1ccc27f19402:create

create index halodb.idx_whodd_c_countries_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_countries_cd (
        whodd_c_old_version_id,
        entity_id
    );

