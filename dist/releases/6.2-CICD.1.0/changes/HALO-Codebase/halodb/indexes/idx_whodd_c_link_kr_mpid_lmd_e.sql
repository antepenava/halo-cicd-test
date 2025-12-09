-- liquibase formatted sql
-- changeset HALODB:1764329268232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_lmd_e.sql:null:2203013e1a029ebd616940c2ce766838663eb8af:create

create index halodb.idx_whodd_c_link_kr_mpid_lmd_e on
    halodb.whodd_c_link_korea_mpid (
        last_modified_date,
        entity_id
    );

