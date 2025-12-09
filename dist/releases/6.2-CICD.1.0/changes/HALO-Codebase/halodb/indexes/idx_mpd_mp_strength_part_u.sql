-- liquibase formatted sql
-- changeset HALODB:1764329229857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_strength_part_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_strength_part_u.sql:null:f95f5048fe11bcc39fedc1c47896003603918e72:create

create index halodb.idx_mpd_mp_strength_part_u on
    halodb.mpd_mp (
        strength_part
    );

