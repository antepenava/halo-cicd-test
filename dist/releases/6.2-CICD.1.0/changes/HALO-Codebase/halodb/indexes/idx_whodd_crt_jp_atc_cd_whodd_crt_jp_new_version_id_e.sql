-- liquibase formatted sql
-- changeset HALODB:1764329280016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_whodd_crt_jp_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_whodd_crt_jp_new_version_id_e.sql:null:9272abdda7f8d73b07e639f156197f115317f195:create

create index halodb.idx_whodd_crt_jp_atc_cd_whodd_crt_jp_new_version_id_e on
    halodb.whodd_crt_jp_atc_cd (
        whodd_crt_jp_new_version_id,
        entity_id
    );

