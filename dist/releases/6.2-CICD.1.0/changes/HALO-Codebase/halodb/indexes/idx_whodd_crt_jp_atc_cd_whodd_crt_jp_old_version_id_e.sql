-- liquibase formatted sql
-- changeset HALODB:1764329280083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_whodd_crt_jp_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_whodd_crt_jp_old_version_id_e.sql:null:89dada734a135b06e3bc2475b7d1a39250d46a9e:create

create index halodb.idx_whodd_crt_jp_atc_cd_whodd_crt_jp_old_version_id_e on
    halodb.whodd_crt_jp_atc_cd (
        whodd_crt_jp_old_version_id,
        entity_id
    );

