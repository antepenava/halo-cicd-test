-- liquibase formatted sql
-- changeset HALODB:1764329261123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_type_e.sql:null:73c2a7fedda0d75b045822b756e4b0692ee6d4e2:create

create index halodb.idx_whodd_b_substances_cd_type_e on
    halodb.whodd_b_substances_cd (
        cd_type,
        entity_id
    );

