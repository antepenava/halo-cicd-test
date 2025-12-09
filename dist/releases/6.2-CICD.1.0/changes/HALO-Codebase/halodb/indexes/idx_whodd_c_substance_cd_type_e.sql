-- liquibase formatted sql
-- changeset HALODB:1764329276207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_type_e.sql:null:e8ee55d813e9a9717494f86300e1cbb059d85878:create

create index halodb.idx_whodd_c_substance_cd_type_e on
    halodb.whodd_c_substance_cd (
        cd_type,
        entity_id
    );

