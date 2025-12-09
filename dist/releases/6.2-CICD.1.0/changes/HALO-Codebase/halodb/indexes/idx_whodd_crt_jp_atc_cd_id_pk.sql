-- liquibase formatted sql
-- changeset HALODB:1764329279781 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_id_pk.sql:null:d6b9f95df18d668085581e7dc52d84638fbcea21:create

create unique index halodb.idx_whodd_crt_jp_atc_cd_id_pk on
    halodb.whodd_crt_jp_atc_cd (
        whodd_crt_jp_atc_cd_id
    );

