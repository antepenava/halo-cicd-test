-- liquibase formatted sql
-- changeset HALODB:1764329234351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_owner_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_owner_id.sql:null:035678153d65a72de19d48260f832c2b553479df:create

create index halodb.idx_mpd_pi_owner_id on
    halodb.mpd_pi (
        owner_org_id
    );

