-- liquibase formatted sql
-- changeset HALODB:1764329246917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_variation_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_variation_type_id.sql:null:308562a59b2819d15bf02d71c9b6300ab4450ac6:create

create index halodb.idx_mpd_substance_name_variation_type_id on
    halodb.mpd_substance (
        name_variation_type_id
    );

