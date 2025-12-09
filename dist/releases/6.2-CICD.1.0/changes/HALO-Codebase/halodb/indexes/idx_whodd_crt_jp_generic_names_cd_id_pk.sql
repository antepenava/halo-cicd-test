-- liquibase formatted sql
-- changeset HALODB:1764329280518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_id_pk.sql:null:85de6812ff088831ceb0fca551fb1235a28aadb1:create

create unique index halodb.idx_whodd_crt_jp_generic_names_cd_id_pk on
    halodb.whodd_crt_jp_generic_names_cd (
        whodd_crt_jp_generic_names_cd_id
    );

