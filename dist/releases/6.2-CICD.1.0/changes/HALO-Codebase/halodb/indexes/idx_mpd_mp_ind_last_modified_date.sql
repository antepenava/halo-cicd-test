-- liquibase formatted sql
-- changeset HALODB:1764329223722 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_last_modified_date.sql:null:e3f7a4beccf29d767e702ba88a24f6dfc5149124:create

create index halodb.idx_mpd_mp_ind_last_modified_date on
    halodb.mpd_mp_ind (
        last_modified_date
    );

