-- liquibase formatted sql
-- changeset HALODB:1764329243720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_type_id.sql:null:f780dbbb9aec71c0d9ca270ffa06261eb2b2ce17:create

create index halodb.idx_mpd_sub_grp_type_id on
    halodb.mpd_substance_group (
        substance_group_type_id
    );

