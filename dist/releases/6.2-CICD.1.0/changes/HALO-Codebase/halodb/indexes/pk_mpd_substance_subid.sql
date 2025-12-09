-- liquibase formatted sql
-- changeset HALODB:1764329287953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_substance_subid.sql:null:8fae0892cc4684582b6e8b11b1678435f3ee5c2d:create

create unique index halodb.pk_mpd_substance_subid on
    halodb.mpd_substance_subid (
        mpd_substance_subid_id
    );

