-- liquibase formatted sql
-- changeset HALODB:1764329275456 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_strength_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_strength_cd_type_e.sql:null:ccca57cd58d0c8550613a1d9d0fe5fa89924f4e8:create

create index halodb.idx_whodd_c_strength_cd_type_e on
    halodb.whodd_c_strength_cd (
        cd_type,
        entity_id
    );

