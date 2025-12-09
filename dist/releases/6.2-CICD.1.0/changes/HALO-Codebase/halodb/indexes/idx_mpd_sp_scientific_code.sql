-- liquibase formatted sql
-- changeset HALODB:1764329239219 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_scientific_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_scientific_code.sql:null:a69b2bec9f6d09ce5f297d41cafdd4ec0ac2e559:create

create index halodb.idx_mpd_sp_scientific_code on
    halodb.mpd_sp (
        scientific_code
    );

