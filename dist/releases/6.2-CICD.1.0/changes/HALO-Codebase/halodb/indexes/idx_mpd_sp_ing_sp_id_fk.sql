-- liquibase formatted sql
-- changeset HALODB:1764329237345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_sp_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_sp_id_fk.sql:null:557a695a56ad73b0c72bbdc60b63512c8049f843:create

create index halodb.idx_mpd_sp_ing_sp_id_fk on
    halodb.mpd_sp_ing (
        mpd_sp_id
    );

