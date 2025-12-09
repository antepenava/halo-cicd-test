-- liquibase formatted sql
-- changeset HALODB:1764329268443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mah_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mah_u_ver_e.sql:null:d001606f78720614fc827bee4ff48a058eab563b:create

create index halodb.idx_whodd_c_link_kr_mpid_mah_u_ver_e on
    halodb.whodd_c_link_korea_mpid ( upper(marketing_auth_holder),
        whodd_c_link_korea_version_id,
        entity_id
    );

