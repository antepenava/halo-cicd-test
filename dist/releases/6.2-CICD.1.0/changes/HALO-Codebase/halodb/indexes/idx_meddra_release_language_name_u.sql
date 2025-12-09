-- liquibase formatted sql
-- changeset HALODB:1764329185269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_language_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_language_name_u.sql:null:da220ceae8c1c23ee0be81845e1ec65db1910bfd:create

create index halodb.idx_meddra_release_language_name_u on
    halodb.meddra_release ( upper(language_name) );

