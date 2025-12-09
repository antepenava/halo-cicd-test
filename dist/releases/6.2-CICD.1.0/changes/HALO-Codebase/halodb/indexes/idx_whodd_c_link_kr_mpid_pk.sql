-- liquibase formatted sql
-- changeset HALODB:1764329268802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_pk.sql:null:e272ffa53fc55b4195e216574ad84eb1889fc7e5:create

create unique index halodb.idx_whodd_c_link_kr_mpid_pk on
    halodb.whodd_c_link_korea_mpid (
        whodd_c_link_korea_mpid_id
    );

