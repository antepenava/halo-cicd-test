-- liquibase formatted sql
-- changeset HALODB:1764329179381 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_language_code.sql:null:7b19156afcf719a91b1d414c927c98ad64eebfe0:create

create index halodb.idx_meddra_history_language_code on
    halodb.meddra_history (
        language_code
    );

