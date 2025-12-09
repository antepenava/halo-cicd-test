-- liquibase formatted sql
-- changeset HALODB:1764329217958 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_pp_phpid_public_phpip.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_pp_phpid_public_phpip.sql:null:e426a05a83291182e85acc17568a46921dc22e2b:create

create index halodb.idx_mp_pp_phpid_public_phpip on
    halodb.mpd_mp_pp_phpid (
        public_phpid
    );

