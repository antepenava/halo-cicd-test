-- liquibase formatted sql
-- changeset HALODB:1764329268881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_str_e_ver.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_str_e_ver.sql:null:8c5dfe3d4a0d0da9a39b4eb164bf0f7e0e98fdf0:create

create index halodb.idx_whodd_c_link_kr_mpid_str_e_ver on
    halodb.whodd_c_link_korea_mpid (
        strength_text,
        whodd_c_link_korea_version_id,
        entity_id
    );

