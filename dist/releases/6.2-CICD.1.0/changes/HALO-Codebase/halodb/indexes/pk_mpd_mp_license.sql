-- liquibase formatted sql
-- changeset HALODB:1764329287468 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_license.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_license.sql:null:b904880d15d08dfe561d6ab088c226879e651b96:create

create unique index halodb.pk_mpd_mp_license on
    halodb.mpd_mp_license (
        mpd_mp_license_id
    );

