-- liquibase formatted sql
-- changeset HALODB:1764329228282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_last_modified_date.sql:null:16015975ea81166cb8f5faee15cb44e5763fedd5:create

create index halodb.idx_mpd_mp_pp_roa_last_modified_date on
    halodb.mpd_mp_pp_roa (
        last_modified_date
    );

