-- liquibase formatted sql
-- changeset HALODB:1764329259488 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_pharm_form_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_pharm_form_ver_e.sql:null:912a06285e23692e5e08f7aa1f28d08e5365c846:create

create index halodb.idx_whodd_b_link_kr_mpid_pharm_form_ver_e on
    halodb.whodd_b_link_korea_mpid (
        pharm_form,
        whodd_b_link_korea_version_id,
        entity_id
    );

