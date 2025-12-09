-- liquibase formatted sql
-- changeset HALODB:1764329267156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_num_sub_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_num_sub_ver_e.sql:null:4210115107a71cc1687718127b6db9fe7ba10476:create

create unique index halodb.idx_whodd_c_link_korea_cas_num_sub_ver_e on
    halodb.whodd_c_link_korea_cas (
        cas_num,
        kr_substance_code,
        whodd_c_link_korea_version_id,
        entity_id
    );

