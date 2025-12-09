-- liquibase formatted sql
-- changeset HALODB:1764329259548 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_pk.sql:null:bb1d6f3d2a841fcd08b1675fe6269e256343e4f6:create

create unique index halodb.idx_whodd_b_link_kr_mpid_pk on
    halodb.whodd_b_link_korea_mpid (
        whodd_b_link_korea_mpid_id
    );

