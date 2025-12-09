-- liquibase formatted sql
-- changeset HALODB:1764329233574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_owner.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_owner.sql:null:1c3f1c1a9abd5459834a08e5d9dc4ecddc258017:create

create index halodb.idx_mpd_pi_misspelling_owner on
    halodb.mpd_pi_misspelling (
        owner_org_id
    );

