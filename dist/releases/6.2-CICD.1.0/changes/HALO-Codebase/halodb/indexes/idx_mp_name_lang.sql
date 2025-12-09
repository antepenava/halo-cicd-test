-- liquibase formatted sql
-- changeset HALODB:1764329217572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_name_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_name_lang.sql:null:6117bd5a3fcb364511edd600d5ba6d38f2c56b63:create

create index halodb.idx_mp_name_lang on
    halodb.mpd_mp_name (
        language_code
    );

