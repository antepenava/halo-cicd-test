-- liquibase formatted sql
-- changeset HALODB:1764329225760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_last_modified_date.sql:null:0dfc94bff1609a83285e687c33fe4039becbd57e:create

create index halodb.idx_mpd_mp_name_last_modified_date on
    halodb.mpd_mp_name (
        last_modified_date
    );

