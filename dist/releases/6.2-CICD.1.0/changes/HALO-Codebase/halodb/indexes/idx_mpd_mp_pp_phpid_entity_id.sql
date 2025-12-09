-- liquibase formatted sql
-- changeset HALODB:1764329227935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_entity_id.sql:null:35138ef708abbb484f61586056843526d06feffd:create

create index halodb.idx_mpd_mp_pp_phpid_entity_id on
    halodb.mpd_mp_pp_phpid (
        entity_id
    );

