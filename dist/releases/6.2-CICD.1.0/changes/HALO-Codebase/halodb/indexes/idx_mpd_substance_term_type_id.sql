-- liquibase formatted sql
-- changeset HALODB:1764329248140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_term_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_term_type_id.sql:null:4abb6dc6bb3d50dc414cad5bf1a2e5d0588ce1ff:create

create index halodb.idx_mpd_substance_term_type_id on
    halodb.mpd_substance (
        term_type_id
    );

