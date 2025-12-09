-- liquibase formatted sql
-- changeset HALODB:1764329242309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_name.sql:null:ec97a1b46a63e6e8442f72d2b44855daeba1c2ef:create

create index halodb.idx_mpd_st_pharm_form_name on
    halodb.mpd_st_pharm_form (
        pharm_form_name
    );

