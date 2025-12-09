-- liquibase formatted sql
-- changeset HALODB:1764329275287 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_id_pk.sql:null:89ea7c525aafeaafe16c32f4efd2e5d534374f2d:create

create unique index halodb.idx_whodd_c_strength_cd_id_pk on
    halodb.whodd_c_strength_cd (
        whodd_c_strength_cd_id
    );

