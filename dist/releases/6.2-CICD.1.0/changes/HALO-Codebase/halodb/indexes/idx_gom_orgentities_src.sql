-- liquibase formatted sql
-- changeset HALODB:1764329134296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_src.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_src.sql:null:87bd972cc35f548f0490594a884261a96cb8d1ae:create

create index halodb.idx_gom_orgentities_src on
    halodb.gom_orgentities (
        mpd_st_source_id
    );

