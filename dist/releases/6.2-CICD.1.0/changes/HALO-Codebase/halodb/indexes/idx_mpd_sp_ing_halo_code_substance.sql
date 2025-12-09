-- liquibase formatted sql
-- changeset HALODB:1764329237206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_halo_code_substance.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_halo_code_substance.sql:null:4526ccc998d75c2e5f70521441e786ab1e497644:create

create index halodb.idx_mpd_sp_ing_halo_code_substance on
    halodb.mpd_sp_ing (
        halo_code_substance
    );

