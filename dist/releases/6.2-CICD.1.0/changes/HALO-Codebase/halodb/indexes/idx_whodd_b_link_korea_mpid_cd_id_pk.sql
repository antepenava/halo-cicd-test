-- liquibase formatted sql
-- changeset HALODB:1764329258267 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_id_pk.sql:null:56f6166e4c93d3ebf00335ee02eaac2e868ee982:create

create unique index halodb.idx_whodd_b_link_korea_mpid_cd_id_pk on
    halodb.whodd_b_link_korea_mpid_cd (
        whodd_b_link_korea_mpid_cd_id
    );

