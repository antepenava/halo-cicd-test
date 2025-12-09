-- liquibase formatted sql
-- changeset HALODB:1764329287797 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_prev_dev_prd_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_prev_dev_prd_id.sql:null:cb4550d15d30a22aaf669e6083c2febad2758c6b:create

create unique index halodb.pk_mpd_mp_prev_dev_prd_id on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_prev_dev_prd_id
    );

