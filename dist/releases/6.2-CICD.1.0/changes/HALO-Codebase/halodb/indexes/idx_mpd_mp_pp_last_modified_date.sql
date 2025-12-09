-- liquibase formatted sql
-- changeset HALODB:1764329227467 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_last_modified_date.sql:null:740a2f016e631864d1a52306ef467a097718bc32:create

create index halodb.idx_mpd_mp_pp_last_modified_date on
    halodb.mpd_mp_pp (
        last_modified_date
    );

