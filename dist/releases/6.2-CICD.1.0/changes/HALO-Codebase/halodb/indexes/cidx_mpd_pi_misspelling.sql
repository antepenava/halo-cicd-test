-- liquibase formatted sql
-- changeset HALODB:1764329094330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_mpd_pi_misspelling.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_mpd_pi_misspelling.sql:null:6a3e3bd7aa058b29d7a6ea756b1d1cc0325b749c:create

create index halodb.cidx_mpd_pi_misspelling on
    halodb.mpd_pi_misspelling (
        misspelling_name
    )
        indextype is ctxsys.context;

