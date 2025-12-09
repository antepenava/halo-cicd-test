-- liquibase formatted sql
-- changeset HALODB:1764329252517 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_translations_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_translations_id.sql:null:44c545f2c1f643142ac0490d2afedeb2c70872bd:create

create unique index halodb.idx_translations_id on
    halodb.translations (
        translations_id
    );

