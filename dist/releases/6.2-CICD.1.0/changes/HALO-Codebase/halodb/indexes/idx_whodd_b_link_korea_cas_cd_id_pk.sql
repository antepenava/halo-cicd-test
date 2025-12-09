-- liquibase formatted sql
-- changeset HALODB:1764329257871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_id_pk.sql:null:020ee8f4efe1d585bceb29f5ba38084854c05c22:create

create unique index halodb.idx_whodd_b_link_korea_cas_cd_id_pk on
    halodb.whodd_b_link_korea_cas_cd (
        whodd_b_link_korea_cas_cd_id
    );

