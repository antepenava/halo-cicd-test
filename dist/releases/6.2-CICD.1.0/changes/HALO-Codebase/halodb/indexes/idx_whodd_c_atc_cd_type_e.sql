-- liquibase formatted sql
-- changeset HALODB:1764329261814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_type_e.sql:null:61697dcf8810d2d326b32d5960494ef49b90f4b2:create

create index halodb.idx_whodd_c_atc_cd_type_e on
    halodb.whodd_c_atc_cd (
        cd_type,
        entity_id
    );

