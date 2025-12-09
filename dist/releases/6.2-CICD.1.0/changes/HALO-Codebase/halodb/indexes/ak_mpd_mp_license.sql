-- liquibase formatted sql
-- changeset HALODB:1764329092432 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mpd_mp_license.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mpd_mp_license.sql:null:e2f153a45dda019a4d4db80bd9812b6f35afbae2:create

create unique index halodb.ak_mpd_mp_license on
    halodb.mpd_mp_license (
        master_id,
        revision,
        entity_id
    );

