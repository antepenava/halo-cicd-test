-- liquibase formatted sql
-- changeset HALODB:1764329234948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_wf_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_wf_id.sql:null:ff4533c217dba6354b071184ad458537995b1845:create

create index halodb.idx_mpd_pi_wf_id on
    halodb.mpd_pi (
        wf_id
    );

