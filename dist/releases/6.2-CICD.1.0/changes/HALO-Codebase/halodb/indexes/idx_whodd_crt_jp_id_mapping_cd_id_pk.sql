-- liquibase formatted sql
-- changeset HALODB:1764329281477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_id_pk.sql:null:c2e977ab058de26180b7903e29dce0803a3c8ad2:create

create unique index halodb.idx_whodd_crt_jp_id_mapping_cd_id_pk on
    halodb.whodd_crt_jp_id_mapping_cd (
        whodd_crt_jp_id_mapping_cd_id
    );

