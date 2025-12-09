-- liquibase formatted sql
-- changeset HALODB:1764329226316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_slc.sql:null:0f1b8e48459316bbec496711fb79154add7b8491:create

create index halodb.idx_mpd_mp_package_slc on
    halodb.mpd_mp_package (
        sender_local_code
    );

