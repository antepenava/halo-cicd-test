-- liquibase formatted sql
-- changeset HALODB:1764329225375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mr_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mr_ak.sql:null:ad13b4d50d451c9697d4878d965f4d7f9121448d:create

create unique index halodb.idx_mpd_mp_mr_ak on
    halodb.mpd_mp (
        master_id,
        revision
    );

