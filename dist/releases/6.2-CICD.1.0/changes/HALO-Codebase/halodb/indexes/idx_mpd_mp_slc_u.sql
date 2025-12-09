-- liquibase formatted sql
-- changeset HALODB:1764329229743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_slc_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_slc_u.sql:null:32789109c5855ad68c16fce1e5f6cdd25f4f2578:create

create index halodb.idx_mpd_mp_slc_u on
    halodb.mpd_mp ( upper(sender_local_code) );

