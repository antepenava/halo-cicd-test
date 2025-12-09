-- liquibase formatted sql
-- changeset HALODB:1764329259264 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_drn_ver_e.sql:null:10bbc3213f9b10028bea617b78587236a53b63e2:create

create index halodb.idx_whodd_b_link_kr_mpid_drn_ver_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        whodd_b_link_korea_version_id,
        entity_id
    );

