-- liquibase formatted sql
-- changeset HALO:1764328441438 stripComments:false  logicalFilePath:HALO-Codebase\halo\indexes\idx_whodd_c_version_lang_ver.sql
-- sqlcl_snapshot src/database/halo/indexes/idx_whodd_c_version_lang_ver.sql:null:f30461556ea43440517e25967089d5a59c66a48b:create

create index halo.idx_whodd_c_version_lang_ver on
    halodb.whodd_c_version (
        language_code,
        whodd_c_version_id
    );

