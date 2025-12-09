-- liquibase formatted sql
-- changeset HALODB:1764329255339 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_whodd_b_new_version_id_e.sql:null:df89662e8d1f51d2d94c94af00f27bada21f908b:create

create index halodb.idx_whodd_b_countries_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_countries_cd (
        whodd_b_new_version_id,
        entity_id
    );

