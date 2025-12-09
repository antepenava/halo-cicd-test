-- liquibase formatted sql
-- changeset HALODB:1764329287362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_group.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_group.sql:null:a631a9ffcac7f0a4f18ed03b4d3886eeaadac6b5:create

create unique index halodb.pk_mpd_mp_group on
    halodb.mpd_mp_group (
        mpd_mp_group_id
    );

