-- liquibase formatted sql
-- changeset HALODB:1764329246977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_owner_org_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_owner_org_id.sql:null:097b512ecb0362b68a2c631aabda440dca47d9ad:create

create index halodb.idx_mpd_substance_owner_org_id on
    halodb.mpd_substance (
        owner_org_id
    );

