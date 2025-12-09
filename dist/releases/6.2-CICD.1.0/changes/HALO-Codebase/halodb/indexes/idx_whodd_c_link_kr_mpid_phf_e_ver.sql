-- liquibase formatted sql
-- changeset HALODB:1764329268735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_phf_e_ver.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_phf_e_ver.sql:null:cc2a5f17fc7779c852b3f9ff07cb69c120f86fa9:create

create index halodb.idx_whodd_c_link_kr_mpid_phf_e_ver on
    halodb.whodd_c_link_korea_mpid (
        pharm_form,
        whodd_c_link_korea_version_id,
        entity_id
    );

