-- liquibase formatted sql
-- changeset HALODB:1764329259378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_lmd_e.sql:null:c482e5414a37e5f77690aaddc920817963beba97:create

create index halodb.idx_whodd_b_link_kr_mpid_lmd_e on
    halodb.whodd_b_link_korea_mpid (
        last_modified_date,
        entity_id
    );

