-- liquibase formatted sql
-- changeset HALODB:1764329238922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_pharm_form_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_pharm_form_fk.sql:null:3fd122f1a69786b09ac2095605f8081d0482e1d4:create

create index halodb.idx_mpd_sp_pharm_form_fk on
    halodb.mpd_sp (
        mpd_st_pharm_form_id
    );

