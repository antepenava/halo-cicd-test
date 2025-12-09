-- liquibase formatted sql
-- changeset HALODB:1764329258834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_cas_cas_num_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_cas_cas_num_ver_e.sql:null:5ef9bfa62fbb46ea0c5e4bd1dc7c1785de58f871:create

create unique index halodb.idx_whodd_b_link_kr_cas_cas_num_ver_e on
    halodb.whodd_b_link_korea_cas (
        cas_num,
        whodd_b_link_korea_version_id,
        entity_id
    );

