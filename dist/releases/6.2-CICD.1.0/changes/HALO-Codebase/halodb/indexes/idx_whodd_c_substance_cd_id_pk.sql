-- liquibase formatted sql
-- changeset HALODB:1764329276033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_id_pk.sql:null:40b8385a8ade0a0f4038f8b2e7593702a183e3d5:create

create unique index halodb.idx_whodd_c_substance_cd_id_pk on
    halodb.whodd_c_substance_cd (
        whodd_c_substance_cd_id
    );

