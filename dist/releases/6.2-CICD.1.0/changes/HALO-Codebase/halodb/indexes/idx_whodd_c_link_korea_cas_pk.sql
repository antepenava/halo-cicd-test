-- liquibase formatted sql
-- changeset HALODB:1764329267284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_pk.sql:null:d2bc2892abb6f384a2ced18c3b14f3803ac3b301:create

create unique index halodb.idx_whodd_c_link_korea_cas_pk on
    halodb.whodd_c_link_korea_cas (
        whodd_c_link_korea_cas_id
    );

