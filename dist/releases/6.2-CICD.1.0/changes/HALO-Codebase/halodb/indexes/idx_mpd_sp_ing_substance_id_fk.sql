-- liquibase formatted sql
-- changeset HALODB:1764329237411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_substance_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_substance_id_fk.sql:null:198a61f4afbe42dd433f6c11c77fd22b4245943f:create

create index halodb.idx_mpd_sp_ing_substance_id_fk on
    halodb.mpd_sp_ing (
        mpd_substance_id
    );

