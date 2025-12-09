-- liquibase formatted sql
-- changeset HALODB:1764329255271 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_type_e.sql:null:db64c24720e3d01135f27d601f645960716cf5f4:create

create index halodb.idx_whodd_b_countries_cd_type_e on
    halodb.whodd_b_countries_cd (
        cd_type,
        entity_id
    );

