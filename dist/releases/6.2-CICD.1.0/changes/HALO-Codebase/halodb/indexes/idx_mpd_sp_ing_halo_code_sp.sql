-- liquibase formatted sql
-- changeset HALODB:1764329237139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_halo_code_sp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_halo_code_sp.sql:null:c4a902ea6024f962ff3ad3ce61ccce99ab53d06a:create

create index halodb.idx_mpd_sp_ing_halo_code_sp on
    halodb.mpd_sp_ing (
        halo_code_sp
    );

