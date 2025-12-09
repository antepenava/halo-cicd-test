-- liquibase formatted sql
-- changeset HALODB:1764329225884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_owner_org_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_owner_org_id.sql:null:b288911d8a60d1bf75ac4c284a3067cad99aeb37:create

create index halodb.idx_mpd_mp_owner_org_id on
    halodb.mpd_mp (
        mah_org_id
    );

