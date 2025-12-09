-- liquibase formatted sql
-- changeset HALODB:1764329282242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_id_pk.sql:null:920d87fb6ba296619b11c972c6047d2b15d686a2:create

create unique index halodb.idx_whodd_crt_jp_id_type_cd_id_pk on
    halodb.whodd_crt_jp_id_type_cd (
        whodd_crt_jp_id_type_cd_id
    );

