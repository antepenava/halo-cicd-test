-- liquibase formatted sql
-- changeset HALO:1764328441362 stripComments:false  logicalFilePath:HALO-Codebase\halo\indexes\idx_whodd_c_full_lang_ver.sql
-- sqlcl_snapshot src/database/halo/indexes/idx_whodd_c_full_lang_ver.sql:null:2efc018b170eab548950525ff11b24306d14bc95:create

create index halo.idx_whodd_c_full_lang_ver on
    halodb.whodd_c_full (
        language_code,
        whodd_c_version_id
    );

