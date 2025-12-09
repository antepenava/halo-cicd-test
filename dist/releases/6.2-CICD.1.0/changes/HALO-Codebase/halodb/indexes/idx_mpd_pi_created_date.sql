-- liquibase formatted sql
-- changeset HALODB:1764329230789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_created_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_created_date.sql:null:099463978945b1a7566ef997f9a19c1b3190f93a:create

create index halodb.idx_mpd_pi_created_date on
    halodb.mpd_pi (
        created_date
    );

