-- liquibase formatted sql
-- changeset HALODB:1764329287846 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_st_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_st_pharm_form.sql:null:58eb990b925e277d7cc0136f309fb5190c13a4c8:create

create unique index halodb.pk_mpd_st_pharm_form on
    halodb.mpd_st_pharm_form (
        mpd_st_pharm_form_id
    );

