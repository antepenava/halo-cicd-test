-- liquibase formatted sql
-- changeset HALODB:1764329224364 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_last_modified_date.sql:null:7e571bb663986eb185ed46d47368d82a83ec2c45:create

create index halodb.idx_mpd_mp_license_last_modified_date on
    halodb.mpd_mp_license (
        last_modified_date
    );

