-- liquibase formatted sql
-- changeset HALODB:1764329258932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_cas_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_cas_pk.sql:null:a705a3403c82c43a1dc8fc3f7f344b53c446a4fb:create

create unique index halodb.idx_whodd_b_link_kr_cas_pk on
    halodb.whodd_b_link_korea_cas (
        whodd_b_link_korea_cas_id
    );

