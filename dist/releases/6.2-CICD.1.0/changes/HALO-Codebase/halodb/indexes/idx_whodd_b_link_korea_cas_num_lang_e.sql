-- liquibase formatted sql
-- changeset HALODB:1764329258160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_num_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_num_lang_e.sql:null:454acf48460a0355b4f7f435cfb443c7fcb671a4:create

create index halodb.idx_whodd_b_link_korea_cas_num_lang_e on
    halodb.whodd_b_link_korea_cas (
        cas_num,
        entity_id
    );

