-- liquibase formatted sql
-- changeset HALODB:1764329267344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_sub_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_sub_ver_e.sql:null:511d0506cfb394ad48656d32d412d8103642e206:create

create index halodb.idx_whodd_c_link_korea_cas_sub_ver_e on
    halodb.whodd_c_link_korea_cas (
        kr_substance_code,
        whodd_c_link_korea_version_id,
        entity_id
    );

